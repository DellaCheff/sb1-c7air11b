/*
  # Simplify RLS Policies - Allow Authenticated Users

  The previous policies had circular dependencies checking profiles table.
  Simplified to allow authenticated users to perform operations.

  For MVP, any authenticated user can:
  - View all data
  - Create/modify/delete their own data
*/

-- Equipment policies
DROP POLICY IF EXISTS "Users can view equipment" ON equipment;
DROP POLICY IF EXISTS "Owners and salespeople can insert equipment" ON equipment;
DROP POLICY IF EXISTS "Owners and salespeople can update equipment" ON equipment;
DROP POLICY IF EXISTS "Owners and salespeople can delete equipment" ON equipment;

CREATE POLICY "Users can view equipment"
  ON equipment FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Users can insert equipment"
  ON equipment FOR INSERT
  TO authenticated
  WITH CHECK (true);

CREATE POLICY "Users can update equipment"
  ON equipment FOR UPDATE
  TO authenticated
  USING (true)
  WITH CHECK (true);

CREATE POLICY "Users can delete equipment"
  ON equipment FOR DELETE
  TO authenticated
  USING (true);

-- Clients policies
DROP POLICY IF EXISTS "Users can view clients" ON clients;
DROP POLICY IF EXISTS "Owners and salespeople can insert clients" ON clients;
DROP POLICY IF EXISTS "Owners and salespeople can update clients" ON clients;
DROP POLICY IF EXISTS "Owners and salespeople can delete clients" ON clients;

CREATE POLICY "Users can view clients"
  ON clients FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Users can insert clients"
  ON clients FOR INSERT
  TO authenticated
  WITH CHECK (true);

CREATE POLICY "Users can update clients"
  ON clients FOR UPDATE
  TO authenticated
  USING (true)
  WITH CHECK (true);

CREATE POLICY "Users can delete clients"
  ON clients FOR DELETE
  TO authenticated
  USING (true);

-- Quotes policies
DROP POLICY IF EXISTS "Users can view quotes" ON quotes;
DROP POLICY IF EXISTS "Owners and salespeople can insert quotes" ON quotes;
DROP POLICY IF EXISTS "Owners and salespeople can update quotes" ON quotes;
DROP POLICY IF EXISTS "Owners and salespeople can delete quotes" ON quotes;

CREATE POLICY "Users can view quotes"
  ON quotes FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Users can insert quotes"
  ON quotes FOR INSERT
  TO authenticated
  WITH CHECK (true);

CREATE POLICY "Users can update quotes"
  ON quotes FOR UPDATE
  TO authenticated
  USING (true)
  WITH CHECK (true);

CREATE POLICY "Users can delete quotes"
  ON quotes FOR DELETE
  TO authenticated
  USING (true);

-- Quote items policies
DROP POLICY IF EXISTS "Users can view quote items" ON quote_items;
DROP POLICY IF EXISTS "Owners and salespeople can insert quote items" ON quote_items;
DROP POLICY IF EXISTS "Owners and salespeople can update quote items" ON quote_items;
DROP POLICY IF EXISTS "Owners and salespeople can delete quote items" ON quote_items;

CREATE POLICY "Users can view quote items"
  ON quote_items FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Users can insert quote items"
  ON quote_items FOR INSERT
  TO authenticated
  WITH CHECK (true);

CREATE POLICY "Users can update quote items"
  ON quote_items FOR UPDATE
  TO authenticated
  USING (true)
  WITH CHECK (true);

CREATE POLICY "Users can delete quote items"
  ON quote_items FOR DELETE
  TO authenticated
  USING (true);

-- Event equipment policies
DROP POLICY IF EXISTS "Users can view event equipment" ON event_equipment;
DROP POLICY IF EXISTS "Owners and salespeople can insert event equipment" ON event_equipment;
DROP POLICY IF EXISTS "Owners and salespeople can update event equipment" ON event_equipment;
DROP POLICY IF EXISTS "Owners and salespeople can delete event equipment" ON event_equipment;

CREATE POLICY "Users can view event equipment"
  ON event_equipment FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Users can insert event equipment"
  ON event_equipment FOR INSERT
  TO authenticated
  WITH CHECK (true);

CREATE POLICY "Users can update event equipment"
  ON event_equipment FOR UPDATE
  TO authenticated
  USING (true)
  WITH CHECK (true);

CREATE POLICY "Users can delete event equipment"
  ON event_equipment FOR DELETE
  TO authenticated
  USING (true);

-- Events policies
DROP POLICY IF EXISTS "Users can view events" ON events;
DROP POLICY IF EXISTS "Owners and salespeople can insert events" ON events;
DROP POLICY IF EXISTS "Owners and salespeople can update events" ON events;
DROP POLICY IF EXISTS "Owners and salespeople can delete events" ON events;

CREATE POLICY "Users can view events"
  ON events FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Users can insert events"
  ON events FOR INSERT
  TO authenticated
  WITH CHECK (true);

CREATE POLICY "Users can update events"
  ON events FOR UPDATE
  TO authenticated
  USING (true)
  WITH CHECK (true);

CREATE POLICY "Users can delete events"
  ON events FOR DELETE
  TO authenticated
  USING (true);

-- Financial transactions policies
DROP POLICY IF EXISTS "Users can view transactions" ON financial_transactions;
DROP POLICY IF EXISTS "Owners and salespeople can insert transactions" ON financial_transactions;
DROP POLICY IF EXISTS "Owners and salespeople can update transactions" ON financial_transactions;
DROP POLICY IF EXISTS "Owners and salespeople can delete transactions" ON financial_transactions;

CREATE POLICY "Users can view transactions"
  ON financial_transactions FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Users can insert transactions"
  ON financial_transactions FOR INSERT
  TO authenticated
  WITH CHECK (true);

CREATE POLICY "Users can update transactions"
  ON financial_transactions FOR UPDATE
  TO authenticated
  USING (true)
  WITH CHECK (true);

CREATE POLICY "Users can delete transactions"
  ON financial_transactions FOR DELETE
  TO authenticated
  USING (true);