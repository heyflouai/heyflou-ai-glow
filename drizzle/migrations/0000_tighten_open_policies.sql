DROP POLICY IF EXISTS "Anyone can submit contact form" ON public.contacts;
CREATE POLICY "Anyone can submit valid contact form" ON public.contacts FOR INSERT TO anon, authenticated
WITH CHECK (
  email ~* '^[^@\s]+@[^@\s]+\.[^@\s]+$' AND length(email) <= 255
  AND length(first_name) BETWEEN 1 AND 100 AND length(last_name) BETWEEN 1 AND 100
  AND length(company) BETWEEN 1 AND 200 AND length(industry) <= 200 AND length(team_size) <= 100
  AND length(source_page) <= 500 AND coalesce(length(message), 0) <= 5000
  AND coalesce(length(website), 0) <= 500
);

DROP POLICY IF EXISTS "Anyone can submit intake form" ON public.intakes;
CREATE POLICY "Anyone can submit valid intake form" ON public.intakes FOR INSERT TO anon, authenticated
WITH CHECK (
  email ~* '^[^@\s]+@[^@\s]+\.[^@\s]+$' AND length(email) <= 255
  AND length(first_name) BETWEEN 1 AND 100 AND length(last_name) BETWEEN 1 AND 100
  AND length(company) BETWEEN 1 AND 200 AND length(industry) <= 200 AND length(team_size) <= 100
  AND length(source_page) <= 500 AND coalesce(length(message), 0) <= 5000
  AND coalesce(length(biggest_pain), 0) <= 5000
);

DROP POLICY IF EXISTS "Anyone can subscribe" ON public.subscribers;
DROP POLICY IF EXISTS "Anyone can read pricing settings" ON public.pricing_settings;
DROP POLICY IF EXISTS "Anyone can read app price overrides" ON public.app_price_overrides;