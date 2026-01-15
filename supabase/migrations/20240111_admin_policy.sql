
-- Update profiles to allow admin role to manage all
CREATE POLICY "Admins can do everything on profiles" ON profiles
  USING (auth.jwt() ->> 'email' = 'admin@example.com')
  WITH CHECK (auth.jwt() ->> 'email' = 'admin@example.com');

-- Update memos to allow admin to see everything (including nulls)
CREATE POLICY "Admins can do everything on memos" ON memos
  USING (auth.jwt() ->> 'email' = 'admin@example.com')
  WITH CHECK (auth.jwt() ->> 'email' = 'admin@example.com');
