/*
  # Fix RLS Policies for All Data Tables (Final)

  Corrected RLS policies for all tables that allow data modification.
  Separated SELECT, INSERT, UPDATE, and DELETE operations properly.
*/

-- Fix clients table policies
DROP POLICY IF EXISTS "Owners and salespeople can manage clients" ON clients;
DROP POLICY IF EXISTS "Users can view clients" ON clients;
DROP POLICY IF EXISTS "Owners and salespeople can insert clients" ON clients;
DROP POLICY IF EXISTS "Owners and salespeople can update clients" ON clients;
DROP POLICY IF EXISTS "Owners and salespeople can delete clients" ON clients;

CREATE POLICY "Users can view clients"
  ON clients FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Owners and salespeople can insert clients"
  ON clients FOR INSERT
  TO authenticated
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE profiles.id = auth.uid()
      AND profiles.role IN ('owner', 'salesperson')
    )
  );

CREATE POLICY "Owners and salespeople can update clients"
  ON clients FOR UPDATE
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE profiles.id = auth.uid()
      AND profiles.role IN ('owner', 'salesperson')
    )
  )
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE profiles.id = auth.uid()
      AND profiles.role IN ('owner', 'salesperson')
    )
  );

CREATE POLICY "Owners and salespeople can delete clients"
  ON clients FOR DELETE
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE profiles.id = auth.uid()
      AND profiles.role IN ('owner', 'salesperson')
    )
  );

-- Fix quotes table policies
DROP POLICY IF EXISTS "Owners and salespeople can manage quotes" ON quotes;
DROP POLICY IF EXISTS "Users can view quotes" ON quotes;
DROP POLICY IF EXISTS "Owners and salespeople can insert quotes" ON quotes;
DROP POLICY IF EXISTS "Owners and salespeople can update quotes" ON quotes;
DROP POLICY IF EXISTS "Owners and salespeople can delete quotes" ON quotes;

CREATE POLICY "Users can view quotes"
  ON quotes FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Owners and salespeople can insert quotes"
  ON quotes FOR INSERT
  TO authenticated
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE profiles.id = auth.uid()
      AND profiles.role IN ('owner', 'salesperson')
    )
  );

CREATE POLICY "Owners and salespeople can update quotes"
  ON quotes FOR UPDATE
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE profiles.id = auth.uid()
      AND profiles.role IN ('owner', 'salesperson')
    )
  )
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE profiles.id = auth.uid()
      AND profiles.role IN ('owner', 'salesperson')
    )
  );

CREATE POLICY "Owners and salespeople can delete quotes"
  ON quotes FOR DELETE
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE profiles.id = auth.uid()
      AND profiles.role IN ('owner', 'salesperson')
    )
  );

-- Fix quote_items table policies
DROP POLICY IF EXISTS "Owners and salespeople can manage quote items" ON quote_items;
DROP POLICY IF EXISTS "Users can view quote items of accessible quotes" ON quote_items;
DROP POLICY IF EXISTS "Owners and salespeople can insert quote items" ON quote_items;
DROP POLICY IF EXISTS "Owners and salespeople can update quote items" ON quote_items;
DROP POLICY IF EXISTS "Owners and salespeople can delete quote items" ON quote_items;

CREATE POLICY "Users can view quote items"
  ON quote_items FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Owners and salespeople can insert quote items"
  ON quote_items FOR INSERT
  TO authenticated
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE profiles.id = auth.uid()
      AND profiles.role IN ('owner', 'salesperson')
    )
  );

CREATE POLICY "Owners and salespeople can update quote items"
  ON quote_items FOR UPDATE
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE profiles.id = auth.uid()
      AND profiles.role IN ('owner', 'salesperson')
    )
  )
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE profiles.id = auth.uid()
      AND profiles.role IN ('owner', 'salesperson')
    )
  );

CREATE POLICY "Owners and salespeople can delete quote items"
  ON quote_items FOR DELETE
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE profiles.id = auth.uid()
      AND profiles.role IN ('owner', 'salesperson')
    )
  );

-- Fix event_equipment table policies
DROP POLICY IF EXISTS "Owners and salespeople can manage event equipment" ON event_equipment;
DROP POLICY IF EXISTS "Users can view event equipment" ON event_equipment;
DROP POLICY IF EXISTS "Owners and salespeople can insert event equipment" ON event_equipment;
DROP POLICY IF EXISTS "Owners and salespeople can update event equipment" ON event_equipment;
DROP POLICY IF EXISTS "Owners and salespeople can delete event equipment" ON event_equipment;

CREATE POLICY "Users can view event equipment"
  ON event_equipment FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Owners and salespeople can insert event equipment"
  ON event_equipment FOR INSERT
  TO authenticated
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE profiles.id = auth.uid()
      AND profiles.role IN ('owner', 'salesperson')
    )
  );

CREATE POLICY "Owners and salespeople can update event equipment"
  ON event_equipment FOR UPDATE
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE profiles.id = auth.uid()
      AND profiles.role IN ('owner', 'salesperson')
    )
  )
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE profiles.id = auth.uid()
      AND profiles.role IN ('owner', 'salesperson')
    )
  );

CREATE POLICY "Owners and salespeople can delete event equipment"
  ON event_equipment FOR DELETE
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE profiles.id = auth.uid()
      AND profiles.role IN ('owner', 'salesperson')
    )
  );

-- Fix events table policies
DROP POLICY IF EXISTS "Owners and salespeople can manage events" ON events;
DROP POLICY IF EXISTS "Users can view events" ON events;
DROP POLICY IF EXISTS "Owners and salespeople can insert events" ON events;
DROP POLICY IF EXISTS "Owners and salespeople can update events" ON events;
DROP POLICY IF EXISTS "Owners and salespeople can delete events" ON events;

CREATE POLICY "Users can view events"
  ON events FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Owners and salespeople can insert events"
  ON events FOR INSERT
  TO authenticated
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE profiles.id = auth.uid()
      AND profiles.role IN ('owner', 'salesperson')
    )
  );

CREATE POLICY "Owners and salespeople can update events"
  ON events FOR UPDATE
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE profiles.id = auth.uid()
      AND profiles.role IN ('owner', 'salesperson')
    )
  )
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE profiles.id = auth.uid()
      AND profiles.role IN ('owner', 'salesperson')
    )
  );

CREATE POLICY "Owners and salespeople can delete events"
  ON events FOR DELETE
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE profiles.id = auth.uid()
      AND profiles.role IN ('owner', 'salesperson')
    )
  );

-- Fix financial_transactions table policies
DROP POLICY IF EXISTS "Owners and salespeople can manage transactions" ON financial_transactions;
DROP POLICY IF EXISTS "Users can view transactions" ON financial_transactions;
DROP POLICY IF EXISTS "Owners and salespeople can insert transactions" ON financial_transactions;
DROP POLICY IF EXISTS "Owners and salespeople can update transactions" ON financial_transactions;
DROP POLICY IF EXISTS "Owners and salespeople can delete transactions" ON financial_transactions;

CREATE POLICY "Users can view transactions"
  ON financial_transactions FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Owners and salespeople can insert transactions"
  ON financial_transactions FOR INSERT
  TO authenticated
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE profiles.id = auth.uid()
      AND profiles.role IN ('owner', 'salesperson')
    )
  );

CREATE POLICY "Owners and salespeople can update transactions"
  ON financial_transactions FOR UPDATE
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE profiles.id = auth.uid()
      AND profiles.role IN ('owner', 'salesperson')
    )
  )
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE profiles.id = auth.uid()
      AND profiles.role IN ('owner', 'salesperson')
    )
  );

CREATE POLICY "Owners and salespeople can delete transactions"
  ON financial_transactions FOR DELETE
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE profiles.id = auth.uid()
      AND profiles.role IN ('owner', 'salesperson')
    )
  );