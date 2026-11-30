-- Extended player-card customisation options.
-- Existing player profiles receive safe defaults and keep all current settings.
ALTER TABLE public.player_profiles
  ADD COLUMN IF NOT EXISTS name_style text NOT NULL DEFAULT 'display',
  ADD COLUMN IF NOT EXISTS banner_position text NOT NULL DEFAULT 'center',
  ADD COLUMN IF NOT EXISTS card_layout text NOT NULL DEFAULT 'standard';

DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_constraint
    WHERE conname = 'player_profiles_name_style_check'
      AND conrelid = 'public.player_profiles'::regclass
  ) THEN
    ALTER TABLE public.player_profiles
      ADD CONSTRAINT player_profiles_name_style_check
      CHECK (name_style IN ('display', 'sans', 'serif', 'mono'));
  END IF;
  IF NOT EXISTS (
    SELECT 1 FROM pg_constraint
    WHERE conname = 'player_profiles_banner_position_check'
      AND conrelid = 'public.player_profiles'::regclass
  ) THEN
    ALTER TABLE public.player_profiles
      ADD CONSTRAINT player_profiles_banner_position_check
      CHECK (banner_position IN ('center', 'top', 'bottom'));
  END IF;
  IF NOT EXISTS (
    SELECT 1 FROM pg_constraint
    WHERE conname = 'player_profiles_card_layout_check'
      AND conrelid = 'public.player_profiles'::regclass
  ) THEN
    ALTER TABLE public.player_profiles
      ADD CONSTRAINT player_profiles_card_layout_check
      CHECK (card_layout IN ('standard', 'compact', 'spacious'));
  END IF;
END
$$;
