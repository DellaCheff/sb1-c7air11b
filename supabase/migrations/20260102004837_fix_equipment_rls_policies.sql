/*
  # Fix Equipment RLS Policies

  The equipment table had incorrect RLS policies that prevented INSERT operations.
  Separated policies for different operations (SELECT, INSERT, UPDATE, DELETE).

  1. SELECT - Users can view all equipment
  2. INSERT - Only owners and salespeople can add equipment
  3. UPDATE - Only owners and salespeople can modify equipment
  4. DELETE - Only owners and salespeople can delete equipment
*/

DROP POLICY IF EXISTS "Owners and salespeople can manage equipment" ON equipment;

CREATE POLICY "Users can view equipment"
  ON equipment FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Owners and salespeople can insert equipment"
  ON equipment FOR INSERT
  TO authenticated
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE profiles.id = auth.uid()
      AND profiles.role IN ('owner', 'salesperson')
    )
  );

CREATE POLICY "Owners and salespeople can update equipment"
  ON equipment FOR UPDATE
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

CREATE POLICY "Owners and salespeople can delete equipment"
  ON equipment FOR DELETE
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE profiles.id = auth.uid()
      AND profiles.role IN ('owner', 'salesperson')
    )
  );