-- =============================================================================
-- FitAI — Initial Schema Migration
-- =============================================================================

-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- =============================================================================
-- USERS (mirrors auth.users, populated via trigger)
-- =============================================================================
CREATE TABLE public.users (
  id uuid PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  email text UNIQUE NOT NULL,
  created_at timestamptz DEFAULT now()
);

-- Trigger: auto-create a public.users row when a new auth user signs up
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS trigger AS $$
BEGIN
  INSERT INTO public.users (id, email)
  VALUES (NEW.id, NEW.email);
  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

CREATE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW EXECUTE FUNCTION public.handle_new_user();

-- =============================================================================
-- USER PROFILES
-- =============================================================================
CREATE TABLE public.user_profiles (
  id uuid PRIMARY KEY REFERENCES public.users(id) ON DELETE CASCADE,
  name text,
  age int,
  weight_kg float,
  height_cm float,
  sex text,
  training_age_years float,
  injuries text[] DEFAULT '{}',
  updated_at timestamptz DEFAULT now()
);

-- =============================================================================
-- USER GOALS
-- =============================================================================
CREATE TABLE public.user_goals (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  type text NOT NULL CHECK (type IN ('strength', 'endurance', 'body_comp', 'skill', 'sport')),
  title text NOT NULL,
  target_value float,
  target_unit text,
  current_value float,
  deadline date,
  priority int DEFAULT 2 CHECK (priority IN (1, 2, 3)),
  status text DEFAULT 'active' CHECK (status IN ('active', 'achieved', 'paused')),
  notes text,
  created_at timestamptz DEFAULT now()
);

-- =============================================================================
-- SCHEDULE CONSTRAINTS
-- =============================================================================
CREATE TABLE public.schedule_constraints (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  day_of_week int NOT NULL CHECK (day_of_week BETWEEN 0 AND 6),
  available_from time,
  available_until time,
  is_rest_day boolean DEFAULT false,
  notes text
);

-- =============================================================================
-- EXERCISES
-- =============================================================================
CREATE TABLE public.exercises (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  aliases text[] DEFAULT '{}',
  muscle_groups text[] DEFAULT '{}',
  secondary_muscles text[] DEFAULT '{}',
  equipment text[] DEFAULT '{}',
  movement_pattern text CHECK (movement_pattern IN ('push', 'pull', 'hinge', 'squat', 'carry', 'rotate', 'cardio', 'other')),
  is_compound boolean DEFAULT false,
  instructions text
);

-- =============================================================================
-- WORKOUTS
-- =============================================================================
CREATE TABLE public.workouts (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  name text NOT NULL,
  scheduled_date date,
  status text DEFAULT 'planned' CHECK (status IN ('planned', 'completed', 'skipped')),
  workout_type text CHECK (workout_type IN ('strength', 'cardio', 'hybrid', 'mobility', 'sport')),
  focus text[] DEFAULT '{}',
  planned_duration_min int,
  actual_duration_min int,
  energy_level int CHECK (energy_level BETWEEN 1 AND 5),
  performance_rating int CHECK (performance_rating BETWEEN 1 AND 5),
  notes text,
  ai_suggested boolean DEFAULT false,
  completed_at timestamptz,
  created_at timestamptz DEFAULT now()
);

-- =============================================================================
-- WORKOUT SETS
-- =============================================================================
CREATE TABLE public.workout_sets (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  workout_id uuid NOT NULL REFERENCES public.workouts(id) ON DELETE CASCADE,
  exercise_id uuid NOT NULL REFERENCES public.exercises(id),
  set_number int NOT NULL,
  reps int,
  weight_kg float,
  duration_sec int,
  distance_m float,
  rpe int CHECK (rpe BETWEEN 1 AND 10),
  notes text,
  logged_at timestamptz DEFAULT now()
);

-- =============================================================================
-- AI MEMORY  ← THE CRITICAL TABLE
-- =============================================================================
CREATE TABLE public.ai_memory (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid NOT NULL REFERENCES public.users(id) ON DELETE CASCADE UNIQUE,
  profile_blob text,
  schedule_blob text,
  digest_blob text,
  trainer_notes_blob text,
  profile_token_count int DEFAULT 0,
  schedule_token_count int DEFAULT 0,
  digest_token_count int DEFAULT 0,
  notes_token_count int DEFAULT 0,
  last_profile_update timestamptz,
  last_digest_update timestamptz,
  last_notes_update timestamptz
);

-- =============================================================================
-- GOAL SNAPSHOTS
-- =============================================================================
CREATE TABLE public.goal_snapshots (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  goal_id uuid NOT NULL REFERENCES public.user_goals(id) ON DELETE CASCADE,
  snapshot_date date NOT NULL DEFAULT CURRENT_DATE,
  value float NOT NULL,
  notes text
);

-- =============================================================================
-- CHAT MESSAGES
-- =============================================================================
CREATE TABLE public.chat_messages (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  role text NOT NULL CHECK (role IN ('user', 'assistant')),
  content text NOT NULL,
  model_used text CHECK (model_used IN ('claude-sonnet', 'gemini-pro')),
  context_tokens_used int,
  created_at timestamptz DEFAULT now()
);

-- =============================================================================
-- USER SETTINGS
-- =============================================================================
CREATE TABLE public.user_settings (
  id uuid PRIMARY KEY REFERENCES public.users(id) ON DELETE CASCADE,
  anthropic_api_key text,
  google_api_key text,
  preferred_model text DEFAULT 'claude' CHECK (preferred_model IN ('claude', 'gemini')),
  units text DEFAULT 'metric' CHECK (units IN ('metric', 'imperial'))
);

-- =============================================================================
-- ROW LEVEL SECURITY
-- =============================================================================

ALTER TABLE public.users ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.user_profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.user_goals ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.schedule_constraints ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.exercises ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.workouts ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.workout_sets ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.ai_memory ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.goal_snapshots ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.chat_messages ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.user_settings ENABLE ROW LEVEL SECURITY;

-- users: read/update own row only
CREATE POLICY "users_select_own" ON public.users FOR SELECT USING (auth.uid() = id);
CREATE POLICY "users_update_own" ON public.users FOR UPDATE USING (auth.uid() = id);

-- user_profiles
CREATE POLICY "profiles_select_own" ON public.user_profiles FOR SELECT USING (auth.uid() = id);
CREATE POLICY "profiles_insert_own" ON public.user_profiles FOR INSERT WITH CHECK (auth.uid() = id);
CREATE POLICY "profiles_update_own" ON public.user_profiles FOR UPDATE USING (auth.uid() = id);

-- user_goals
CREATE POLICY "goals_select_own" ON public.user_goals FOR SELECT USING (auth.uid() = user_id);
CREATE POLICY "goals_insert_own" ON public.user_goals FOR INSERT WITH CHECK (auth.uid() = user_id);
CREATE POLICY "goals_update_own" ON public.user_goals FOR UPDATE USING (auth.uid() = user_id);
CREATE POLICY "goals_delete_own" ON public.user_goals FOR DELETE USING (auth.uid() = user_id);

-- schedule_constraints
CREATE POLICY "schedule_select_own" ON public.schedule_constraints FOR SELECT USING (auth.uid() = user_id);
CREATE POLICY "schedule_insert_own" ON public.schedule_constraints FOR INSERT WITH CHECK (auth.uid() = user_id);
CREATE POLICY "schedule_update_own" ON public.schedule_constraints FOR UPDATE USING (auth.uid() = user_id);
CREATE POLICY "schedule_delete_own" ON public.schedule_constraints FOR DELETE USING (auth.uid() = user_id);

-- exercises: readable by all authenticated users, not user-scoped
CREATE POLICY "exercises_select_all" ON public.exercises FOR SELECT USING (auth.role() = 'authenticated');

-- workouts
CREATE POLICY "workouts_select_own" ON public.workouts FOR SELECT USING (auth.uid() = user_id);
CREATE POLICY "workouts_insert_own" ON public.workouts FOR INSERT WITH CHECK (auth.uid() = user_id);
CREATE POLICY "workouts_update_own" ON public.workouts FOR UPDATE USING (auth.uid() = user_id);
CREATE POLICY "workouts_delete_own" ON public.workouts FOR DELETE USING (auth.uid() = user_id);

-- workout_sets (join through workouts to check ownership)
CREATE POLICY "sets_select_own" ON public.workout_sets FOR SELECT
  USING (EXISTS (
    SELECT 1 FROM public.workouts w WHERE w.id = workout_id AND w.user_id = auth.uid()
  ));
CREATE POLICY "sets_insert_own" ON public.workout_sets FOR INSERT
  WITH CHECK (EXISTS (
    SELECT 1 FROM public.workouts w WHERE w.id = workout_id AND w.user_id = auth.uid()
  ));
CREATE POLICY "sets_update_own" ON public.workout_sets FOR UPDATE
  USING (EXISTS (
    SELECT 1 FROM public.workouts w WHERE w.id = workout_id AND w.user_id = auth.uid()
  ));
CREATE POLICY "sets_delete_own" ON public.workout_sets FOR DELETE
  USING (EXISTS (
    SELECT 1 FROM public.workouts w WHERE w.id = workout_id AND w.user_id = auth.uid()
  ));

-- ai_memory
CREATE POLICY "memory_select_own" ON public.ai_memory FOR SELECT USING (auth.uid() = user_id);
CREATE POLICY "memory_insert_own" ON public.ai_memory FOR INSERT WITH CHECK (auth.uid() = user_id);
CREATE POLICY "memory_update_own" ON public.ai_memory FOR UPDATE USING (auth.uid() = user_id);

-- goal_snapshots
CREATE POLICY "snapshots_select_own" ON public.goal_snapshots FOR SELECT USING (auth.uid() = user_id);
CREATE POLICY "snapshots_insert_own" ON public.goal_snapshots FOR INSERT WITH CHECK (auth.uid() = user_id);

-- chat_messages
CREATE POLICY "chat_select_own" ON public.chat_messages FOR SELECT USING (auth.uid() = user_id);
CREATE POLICY "chat_insert_own" ON public.chat_messages FOR INSERT WITH CHECK (auth.uid() = user_id);

-- user_settings
CREATE POLICY "settings_select_own" ON public.user_settings FOR SELECT USING (auth.uid() = id);
CREATE POLICY "settings_insert_own" ON public.user_settings FOR INSERT WITH CHECK (auth.uid() = id);
CREATE POLICY "settings_update_own" ON public.user_settings FOR UPDATE USING (auth.uid() = id);

-- =============================================================================
-- INDEXES (for common query patterns)
-- =============================================================================
CREATE INDEX idx_workouts_user_date ON public.workouts (user_id, scheduled_date);
CREATE INDEX idx_workouts_user_status ON public.workouts (user_id, status);
CREATE INDEX idx_workout_sets_workout ON public.workout_sets (workout_id);
CREATE INDEX idx_goals_user_status ON public.user_goals (user_id, status);
CREATE INDEX idx_chat_messages_user ON public.chat_messages (user_id, created_at DESC);
CREATE INDEX idx_goal_snapshots_goal ON public.goal_snapshots (goal_id, snapshot_date DESC);
CREATE INDEX idx_schedule_constraints_user ON public.schedule_constraints (user_id, day_of_week);
