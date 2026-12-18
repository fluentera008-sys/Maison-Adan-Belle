/*
# Restore signed-in catalog and admin policy checks

1. Purpose
- Allows signed-in requests to evaluate the existing `is_admin()` helper used by protected read and write policies.
- Fixes catalog requests for browsers that already have a signed-in session.

2. Modified database object
- `public.is_admin()`: grants EXECUTE to the `authenticated` role only.

3. Security
- The helper remains SECURITY DEFINER with its pinned search path.
- Anonymous visitors are not granted access to the helper.
- The helper only returns whether the current signed-in user is an administrator; it does not expose profile rows.
- No product, image, account, or order data is changed or deleted.

4. Important notes
- Public catalog policies continue to work without calling this helper.
- Signed-in users can now evaluate the existing admin checks needed by catalog and dashboard policies.
*/

GRANT EXECUTE ON FUNCTION public.is_admin() TO authenticated;