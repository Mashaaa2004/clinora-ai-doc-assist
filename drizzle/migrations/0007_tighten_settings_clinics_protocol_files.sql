DROP POLICY IF EXISTS "Anyone reads settings" ON public.platform_settings;
CREATE POLICY "Clinicians read settings" ON public.platform_settings FOR SELECT TO authenticated
USING ((select public.has_role((select auth.uid()), 'doctor')) OR (select public.has_role((select auth.uid()), 'admin')));

DROP POLICY IF EXISTS "Anyone signed in views clinics" ON public.clinics;
CREATE POLICY "Admins and clinic doctors view clinics" ON public.clinics FOR SELECT TO authenticated
USING ((select public.has_role((select auth.uid()), 'admin')) OR id IN (SELECT p.clinic_id FROM public.profiles p WHERE p.user_id = (select auth.uid())));

DROP POLICY IF EXISTS "Read authorized protocol files" ON storage.objects;
CREATE POLICY "Admins read protocol files" ON storage.objects FOR SELECT TO authenticated
USING (bucket_id = 'clinical-protocols' AND (select public.has_role((select auth.uid()), 'admin')));