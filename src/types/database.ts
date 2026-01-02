export type UserRole = 'owner' | 'salesperson' | 'technician';
export type EquipmentStatus = 'available' | 'rented' | 'maintenance' | 'damaged' | 'retired';
export type EventStatus = 'quote' | 'confirmed' | 'in_progress' | 'completed' | 'cancelled';
export type QuoteStatus = 'draft' | 'sent' | 'approved' | 'rejected' | 'expired';
export type TransactionType = 'deposit' | 'payment' | 'refund' | 'adjustment';

export interface Profile {
  id: string;
  email: string;
  full_name: string;
  role: UserRole;
  company_name: string | null;
  phone: string | null;
  avatar_url: string | null;
  created_at: string;
  updated_at: string;
}

export interface EquipmentCategory {
  id: string;
  name: string;
  description: string | null;
  icon: string | null;
  parent_id: string | null;
  created_at: string;
}

export interface Equipment {
  id: string;
  category_id: string | null;
  name: string;
  model: string | null;
  brand: string | null;
  serial_number: string | null;
  status: EquipmentStatus;
  daily_price: number;
  replacement_value: number | null;
  technical_specs: Record<string, unknown>;
  photo_urls: string[];
  notes: string | null;
  last_maintenance_date: string | null;
  next_maintenance_date: string | null;
  created_by: string | null;
  created_at: string;
  updated_at: string;
}

export interface Client {
  id: string;
  name: string;
  email: string | null;
  phone: string;
  company: string | null;
  cpf_cnpj: string | null;
  address: Record<string, unknown>;
  notes: string | null;
  created_by: string | null;
  created_at: string;
  updated_at: string;
}

export interface EventType {
  id: string;
  name: string;
  description: string | null;
  icon: string | null;
  default_duration_hours: number;
  default_setup_time_hours: number;
  default_teardown_time_hours: number;
  created_at: string;
}

export interface Event {
  id: string;
  client_id: string | null;
  event_type_id: string | null;
  name: string;
  status: EventStatus;
  event_date: string;
  start_time: string;
  end_time: string;
  setup_time: string | null;
  teardown_time: string | null;
  venue_name: string | null;
  venue_address: Record<string, unknown>;
  expected_attendance: number | null;
  special_requirements: string | null;
  internal_notes: string | null;
  assigned_technicians: string[];
  created_by: string | null;
  created_at: string;
  updated_at: string;
}

export interface Quote {
  id: string;
  quote_number: string;
  event_id: string | null;
  client_id: string | null;
  status: QuoteStatus;
  subtotal: number;
  discount_percent: number;
  discount_amount: number;
  total: number;
  valid_until: string | null;
  terms_and_conditions: string | null;
  notes: string | null;
  approved_at: string | null;
  approved_by: string | null;
  created_by: string | null;
  created_at: string;
  updated_at: string;
}

export interface QuoteItem {
  id: string;
  quote_id: string;
  equipment_id: string | null;
  description: string;
  quantity: number;
  unit_price: number;
  duration_days: number;
  subtotal: number;
  notes: string | null;
  created_at: string;
}

export interface EventEquipment {
  id: string;
  event_id: string;
  equipment_id: string;
  quantity: number;
  notes: string | null;
  created_at: string;
}

export interface ChecklistTemplate {
  id: string;
  name: string;
  description: string | null;
  event_type_id: string | null;
  is_setup: boolean;
  created_at: string;
}

export interface ChecklistItem {
  id: string;
  template_id: string;
  title: string;
  description: string | null;
  order_index: number;
  category: string | null;
  created_at: string;
}

export interface EventChecklist {
  id: string;
  event_id: string;
  template_id: string | null;
  checklist_item_id: string;
  completed: boolean;
  completed_at: string | null;
  completed_by: string | null;
  notes: string | null;
  created_at: string;
}

export interface FinancialTransaction {
  id: string;
  event_id: string | null;
  client_id: string | null;
  transaction_type: TransactionType;
  amount: number;
  payment_method: string | null;
  payment_date: string;
  notes: string | null;
  created_by: string | null;
  created_at: string;
}
