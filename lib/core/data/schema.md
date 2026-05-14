# Lingora Supabase Database Schema

## Users Table
- `id`: uuid (primary key)
- `email`: text
- `full_name`: text
- `xp`: int (default 0)
- `coins`: int (default 0)
- `streak`: int (default 0)
- `last_active`: timestamp
- `current_level`: int (default 1)
- `avatar_url`: text

## Lessons Table
- `id`: uuid (primary key)
- `language`: text (e.g., 'Japanese', 'English')
- `category`: text (e.g., 'Writing', 'Vocabulary', 'Grammar')
- `title`: text
- `subtitle`: text
- `content`: jsonb (Vocabulary, Audio, Grammar, etc.)
- `difficulty`: text (e.g., 'Beginner', 'Advanced')

## Quizzes Table
- `id`: uuid (primary key)
- `lesson_id`: uuid (foreign key)
- `type`: text (MCQ, Matching, Speaking, etc.)
- `question`: text
- `options`: jsonb
- `correct_answer`: text

## Progress Table
- `user_id`: uuid (foreign key)
- `lesson_id`: uuid (foreign key)
- `is_completed`: boolean
- `accuracy`: float
- `completed_at`: timestamp

## Leaderboard Table
- `rank`: int
- `user_id`: uuid (foreign key)
- `total_xp`: int
- `period`: text (e.g., 'Weekly', 'Global')

## AI_Interactions Table
- `user_id`: uuid (foreign key)
- `prompt`: text
- `ai_response`: text
- `feedback`: text
- `created_at`: timestamp
