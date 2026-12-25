CREATE TABLE public.tasks (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id)
    ON DELETE CASCADE,
  titre VARCHAR(150) NOT NULL,
  description TEXT,
  priorite VARCHAR(20) NOT NULL DEFAULT 'Moyenne',
  statut VARCHAR(20) NOT NULL DEFAULT 'À faire',
  date_limite DATE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),

  CONSTRAINT valid_priorite CHECK (
    priorite IN ('Haute', 'Moyenne', 'Basse')
  ),

  CONSTRAINT valid_statut CHECK (
    statut IN ('À faire', 'En cours', 'Terminée')
  )
);

CREATE INDEX tasks_user_id_idx
ON public.tasks(user_id);

ALTER TABLE public.tasks ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Students can read own tasks"
ON public.tasks FOR SELECT
TO authenticated
USING ((SELECT auth.uid()) = user_id);

CREATE POLICY "Students can create own tasks"
ON public.tasks FOR INSERT
TO authenticated
WITH CHECK ((SELECT auth.uid()) = user_id);

CREATE POLICY "Students can update own tasks"
ON public.tasks FOR UPDATE
TO authenticated
USING ((SELECT auth.uid()) = user_id)
WITH CHECK ((SELECT auth.uid()) = user_id);

CREATE POLICY "Students can delete own tasks"
ON public.tasks FOR DELETE
TO authenticated
USING ((SELECT auth.uid()) = user_id);