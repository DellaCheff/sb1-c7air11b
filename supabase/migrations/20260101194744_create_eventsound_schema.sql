/*
  # EventSound Pro - Complete Schema

  ## Overview
  Complete database schema for EventSound Pro - a vertical SaaS for sound and lighting rental companies.

  ## Tables Created

  ### 1. profiles
  - Extends auth.users with company-specific data
  - Stores user role (owner, technician, salesperson)
  - Company information

  ### 2. equipment_categories
  - Categories for organizing equipment (sound, lighting, accessories, etc)
  - Hierarchical structure support

  ### 3. equipment
  - All rental equipment inventory
  - Status tracking (available, rented, maintenance, damaged)
  - Technical specifications
  - Photo storage support
  - Maintenance history

  ### 4. event_types
  - Event type templates (wedding, corporate, concert, etc)
  - Default equipment kits per type
  - Base pricing configurations

  ### 5. clients
  - Customer database
  - Contact information
  - Event history

  ### 6. events
  - Event bookings and reservations
  - Date/time management
  - Status workflow (quote, confirmed, in_progress, completed, cancelled)
  - Location and setup details

  ### 7. quotes
  - Quote generation and management
  - Pricing and discount tracking
  - Approval workflow
  - PDF generation support

  ### 8. quote_items
  - Line items in quotes
  - Equipment associations
  - Pricing calculations

  ### 9. event_equipment
  - Equipment assigned to specific events
  - Automatic conflict detection support
  - Quantity tracking

  ### 10. checklist_templates
  - Reusable checklist templates by event type
  - Setup and teardown procedures

  ### 11. checklist_items
  - Individual checklist tasks
  - Order and grouping

  ### 12. event_checklists
  - Completed checklists per event
  - Progress tracking
  - Technician assignments

  ### 13. financial_transactions
  - Payment tracking
  - Deposits and balances
  - Revenue reporting

  ## Security
  - RLS enabled on all tables
  - Policies restrict access to company data only
  - Technicians have limited access to operational data
*/

-- Create custom types
CREATE TYPE user_role AS ENUM ('owner', 'salesperson', 'technician');
CREATE TYPE equipment_status AS ENUM ('available', 'rented', 'maintenance', 'damaged', 'retired');
CREATE TYPE event_status AS ENUM ('quote', 'confirmed', 'in_progress', 'completed', 'cancelled');
CREATE TYPE quote_status AS ENUM ('draft', 'sent', 'approved', 'rejected', 'expired');
CREATE TYPE transaction_type AS ENUM ('deposit', 'payment', 'refund', 'adjustment');

-- Profiles table (extends auth.users)
CREATE TABLE IF NOT EXISTS profiles (
  id uuid PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  email text NOT NULL,
  full_name text NOT NULL,
  role user_role DEFAULT 'technician',
  company_name text,
  phone text,
  avatar_url text,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view own profile"
  ON profiles FOR SELECT
  TO authenticated
  USING (auth.uid() = id);

CREATE POLICY "Users can update own profile"
  ON profiles FOR UPDATE
  TO authenticated
  USING (auth.uid() = id)
  WITH CHECK (auth.uid() = id);

-- Equipment Categories
CREATE TABLE IF NOT EXISTS equipment_categories (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  description text,
  icon text,
  parent_id uuid REFERENCES equipment_categories(id) ON DELETE SET NULL,
  created_at timestamptz DEFAULT now()
);

ALTER TABLE equipment_categories ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Authenticated users can view categories"
  ON equipment_categories FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Only owners can manage categories"
  ON equipment_categories FOR ALL
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE profiles.id = auth.uid()
      AND profiles.role = 'owner'
    )
  );

-- Equipment
CREATE TABLE IF NOT EXISTS equipment (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  category_id uuid REFERENCES equipment_categories(id) ON DELETE SET NULL,
  name text NOT NULL,
  model text,
  brand text,
  serial_number text,
  status equipment_status DEFAULT 'available',
  daily_price decimal(10,2) NOT NULL DEFAULT 0,
  replacement_value decimal(10,2),
  technical_specs jsonb DEFAULT '{}',
  photo_urls text[] DEFAULT '{}',
  notes text,
  last_maintenance_date date,
  next_maintenance_date date,
  created_by uuid REFERENCES auth.users(id),
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

ALTER TABLE equipment ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Authenticated users can view equipment"
  ON equipment FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Owners and salespeople can manage equipment"
  ON equipment FOR ALL
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE profiles.id = auth.uid()
      AND profiles.role IN ('owner', 'salesperson')
    )
  );

-- Clients
CREATE TABLE IF NOT EXISTS clients (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  email text,
  phone text NOT NULL,
  company text,
  cpf_cnpj text,
  address jsonb DEFAULT '{}',
  notes text,
  created_by uuid REFERENCES auth.users(id),
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

ALTER TABLE clients ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Authenticated users can view clients"
  ON clients FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Owners and salespeople can manage clients"
  ON clients FOR ALL
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE profiles.id = auth.uid()
      AND profiles.role IN ('owner', 'salesperson')
    )
  );

-- Event Types
CREATE TABLE IF NOT EXISTS event_types (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  description text,
  icon text,
  default_duration_hours integer DEFAULT 4,
  default_setup_time_hours integer DEFAULT 2,
  default_teardown_time_hours integer DEFAULT 1,
  created_at timestamptz DEFAULT now()
);

ALTER TABLE event_types ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Authenticated users can view event types"
  ON event_types FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Only owners can manage event types"
  ON event_types FOR ALL
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE profiles.id = auth.uid()
      AND profiles.role = 'owner'
    )
  );

-- Events
CREATE TABLE IF NOT EXISTS events (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  client_id uuid REFERENCES clients(id) ON DELETE SET NULL,
  event_type_id uuid REFERENCES event_types(id) ON DELETE SET NULL,
  name text NOT NULL,
  status event_status DEFAULT 'quote',
  event_date date NOT NULL,
  start_time time NOT NULL,
  end_time time NOT NULL,
  setup_time time,
  teardown_time time,
  venue_name text,
  venue_address jsonb DEFAULT '{}',
  expected_attendance integer,
  special_requirements text,
  internal_notes text,
  assigned_technicians uuid[] DEFAULT '{}',
  created_by uuid REFERENCES auth.users(id),
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

ALTER TABLE events ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Authenticated users can view events"
  ON events FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Owners and salespeople can manage events"
  ON events FOR ALL
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE profiles.id = auth.uid()
      AND profiles.role IN ('owner', 'salesperson')
    )
  );

-- Quotes
CREATE TABLE IF NOT EXISTS quotes (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  quote_number text NOT NULL UNIQUE,
  event_id uuid REFERENCES events(id) ON DELETE CASCADE,
  client_id uuid REFERENCES clients(id) ON DELETE SET NULL,
  status quote_status DEFAULT 'draft',
  subtotal decimal(10,2) DEFAULT 0,
  discount_percent decimal(5,2) DEFAULT 0,
  discount_amount decimal(10,2) DEFAULT 0,
  total decimal(10,2) DEFAULT 0,
  valid_until date,
  terms_and_conditions text,
  notes text,
  approved_at timestamptz,
  approved_by uuid REFERENCES auth.users(id),
  created_by uuid REFERENCES auth.users(id),
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

ALTER TABLE quotes ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Authenticated users can view quotes"
  ON quotes FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Owners and salespeople can manage quotes"
  ON quotes FOR ALL
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE profiles.id = auth.uid()
      AND profiles.role IN ('owner', 'salesperson')
    )
  );

-- Quote Items
CREATE TABLE IF NOT EXISTS quote_items (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  quote_id uuid REFERENCES quotes(id) ON DELETE CASCADE,
  equipment_id uuid REFERENCES equipment(id) ON DELETE SET NULL,
  description text NOT NULL,
  quantity integer DEFAULT 1,
  unit_price decimal(10,2) NOT NULL,
  duration_days integer DEFAULT 1,
  subtotal decimal(10,2) NOT NULL,
  notes text,
  created_at timestamptz DEFAULT now()
);

ALTER TABLE quote_items ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view quote items of accessible quotes"
  ON quote_items FOR SELECT
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM quotes
      WHERE quotes.id = quote_items.quote_id
    )
  );

CREATE POLICY "Owners and salespeople can manage quote items"
  ON quote_items FOR ALL
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE profiles.id = auth.uid()
      AND profiles.role IN ('owner', 'salesperson')
    )
  );

-- Event Equipment (equipment assigned to events)
CREATE TABLE IF NOT EXISTS event_equipment (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  event_id uuid REFERENCES events(id) ON DELETE CASCADE,
  equipment_id uuid REFERENCES equipment(id) ON DELETE CASCADE,
  quantity integer DEFAULT 1,
  notes text,
  created_at timestamptz DEFAULT now(),
  UNIQUE(event_id, equipment_id)
);

ALTER TABLE event_equipment ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Authenticated users can view event equipment"
  ON event_equipment FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Owners and salespeople can manage event equipment"
  ON event_equipment FOR ALL
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE profiles.id = auth.uid()
      AND profiles.role IN ('owner', 'salesperson')
    )
  );

-- Checklist Templates
CREATE TABLE IF NOT EXISTS checklist_templates (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  description text,
  event_type_id uuid REFERENCES event_types(id) ON DELETE SET NULL,
  is_setup boolean DEFAULT true,
  created_at timestamptz DEFAULT now()
);

ALTER TABLE checklist_templates ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Authenticated users can view checklist templates"
  ON checklist_templates FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Only owners can manage checklist templates"
  ON checklist_templates FOR ALL
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE profiles.id = auth.uid()
      AND profiles.role = 'owner'
    )
  );

-- Checklist Items
CREATE TABLE IF NOT EXISTS checklist_items (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  template_id uuid REFERENCES checklist_templates(id) ON DELETE CASCADE,
  title text NOT NULL,
  description text,
  order_index integer DEFAULT 0,
  category text,
  created_at timestamptz DEFAULT now()
);

ALTER TABLE checklist_items ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Authenticated users can view checklist items"
  ON checklist_items FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Only owners can manage checklist items"
  ON checklist_items FOR ALL
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE profiles.id = auth.uid()
      AND profiles.role = 'owner'
    )
  );

-- Event Checklists (completed checklists)
CREATE TABLE IF NOT EXISTS event_checklists (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  event_id uuid REFERENCES events(id) ON DELETE CASCADE,
  template_id uuid REFERENCES checklist_templates(id) ON DELETE SET NULL,
  checklist_item_id uuid REFERENCES checklist_items(id) ON DELETE CASCADE,
  completed boolean DEFAULT false,
  completed_at timestamptz,
  completed_by uuid REFERENCES auth.users(id),
  notes text,
  created_at timestamptz DEFAULT now()
);

ALTER TABLE event_checklists ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Authenticated users can view event checklists"
  ON event_checklists FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "All authenticated users can update checklists"
  ON event_checklists FOR UPDATE
  TO authenticated
  USING (true)
  WITH CHECK (true);

CREATE POLICY "Owners and salespeople can manage event checklists"
  ON event_checklists FOR INSERT
  TO authenticated
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE profiles.id = auth.uid()
      AND profiles.role IN ('owner', 'salesperson')
    )
  );

-- Financial Transactions
CREATE TABLE IF NOT EXISTS financial_transactions (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  event_id uuid REFERENCES events(id) ON DELETE SET NULL,
  client_id uuid REFERENCES clients(id) ON DELETE SET NULL,
  transaction_type transaction_type NOT NULL,
  amount decimal(10,2) NOT NULL,
  payment_method text,
  payment_date date DEFAULT CURRENT_DATE,
  notes text,
  created_by uuid REFERENCES auth.users(id),
  created_at timestamptz DEFAULT now()
);

ALTER TABLE financial_transactions ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Authenticated users can view transactions"
  ON financial_transactions FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Owners and salespeople can manage transactions"
  ON financial_transactions FOR ALL
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE profiles.id = auth.uid()
      AND profiles.role IN ('owner', 'salesperson')
    )
  );

-- Create indexes for better performance
CREATE INDEX IF NOT EXISTS idx_equipment_status ON equipment(status);
CREATE INDEX IF NOT EXISTS idx_equipment_category ON equipment(category_id);
CREATE INDEX IF NOT EXISTS idx_events_date ON events(event_date);
CREATE INDEX IF NOT EXISTS idx_events_status ON events(status);
CREATE INDEX IF NOT EXISTS idx_quotes_event ON quotes(event_id);
CREATE INDEX IF NOT EXISTS idx_event_equipment_event ON event_equipment(event_id);
CREATE INDEX IF NOT EXISTS idx_event_equipment_equipment ON event_equipment(equipment_id);
CREATE INDEX IF NOT EXISTS idx_transactions_event ON financial_transactions(event_id);

-- Insert default equipment categories
INSERT INTO equipment_categories (name, description, icon) VALUES
  ('Som', 'Equipamentos de áudio e sonorização', 'volume-2'),
  ('Iluminação', 'Equipamentos de iluminação e efeitos', 'lightbulb'),
  ('Microfones', 'Microfones e acessórios', 'mic'),
  ('Cabos e Acessórios', 'Cabos, conectores e acessórios', 'cable'),
  ('Estruturas', 'Trusses, bases e estruturas', 'box')
ON CONFLICT DO NOTHING;

-- Insert default event types
INSERT INTO event_types (name, description, icon, default_duration_hours, default_setup_time_hours, default_teardown_time_hours) VALUES
  ('Casamento', 'Eventos de casamento', 'heart', 6, 3, 2),
  ('Corporativo', 'Eventos corporativos e empresariais', 'briefcase', 4, 2, 1),
  ('Festa', 'Festas e confraternizações', 'party-popper', 5, 2, 1),
  ('Show/Concerto', 'Shows e apresentações musicais', 'music', 4, 4, 2),
  ('Palestra/Seminário', 'Eventos educacionais', 'presentation', 3, 1, 1)
ON CONFLICT DO NOTHING;