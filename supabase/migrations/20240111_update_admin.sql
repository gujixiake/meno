
-- Update profiles to allow new admin email to manage all
DROP POLICY IF EXISTS "Admins can do everything on profiles" ON profiles;
CREATE POLICY "Admins can do everything on profiles" ON profiles
  USING (auth.jwt() ->> 'email' = '34714107@qq.com')
  WITH CHECK (auth.jwt() ->> 'email' = '34714107@qq.com');

-- Update memos to allow new admin to see everything (including nulls)
DROP POLICY IF EXISTS "Admins can do everything on memos" ON memos;
CREATE POLICY "Admins can do everything on memos" ON memos
  USING (auth.jwt() ->> 'email' = '34714107@qq.com')
  WITH CHECK (auth.jwt() ->> 'email' = '34714107@qq.com');

-- Update the user role to admin for the specific email
UPDATE profiles 
SET role = 'admin', subscription_status = 'premium' 
WHERE email = '34714107@qq.com';
