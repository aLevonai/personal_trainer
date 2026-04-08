# FitAI — Personal AI Trainer
## Project Brief for Claude Code

---

## START HERE — Read This Before Writing Any Code

You are building a personal AI fitness trainer app called FitAI. This document is your complete specification. Read the entire document before starting.

### How to work on this project

**Compartmentalize everything.** Build one section at a time. Do not move to the next section until the current one is complete, tested, and checked in with the user.

**After completing each section, stop and write a check-in message** in this exact format:

---
**✓ Section complete: [Section name]**

What I built:
- [2–4 bullet points describing what was actually created — file names, key functions, decisions made]

What to look at:
- [The 1–2 most important files or functions the user should review to understand this section]

Any decisions I made that you should know about:
- [Anything ambiguous in the spec that you resolved with a judgment call — be honest about these]

Ready for next section: [Section name] — say "go" to continue, or give me feedback first.

---

Do not say "go" yourself. Wait for the user's explicit approval before proceeding.

### Build order — follow this exactly

**Section 1 — Supabase foundation**
All database tables, RLS policies, and seed data. No app code yet.
Check-in before moving on.

**Section 2 — Expo scaffold + auth**
Project setup, navigation shell, Supabase client, login/signup screens.
Check-in before moving on.

**Section 3 — Onboarding chat**
The AI intake conversation. Full-screen chat UI, onboarding agent with the system prompt from this spec, profile synthesis and storage. This must feel like a real conversation, not a form.
Check-in before moving on.

**Section 4 — Exercise library + workout data model**
Seed the exercise library (~200 exercises tagged by equipment and movement pattern). Workout creation, editing, and the session data model. No live logging yet.
Check-in before moving on.

**Section 5 — Today screen**
The home tab. Trainer chat zone (hero), contextual morning greeting, today's workout card, 3-day lookahead, progress stats snapshot. Chat must be functional — messages go to the AI and come back.
Check-in before moving on.

**Section 6 — Session logger**
Live workout screen. Set-by-set logging, timer, RPE input, mid-session chat drawer. Session actions (swap exercise, log unplanned work, flag notes). Post-session check-in and compression trigger.
Check-in before moving on.

**Section 7 — Memory compression engine**
The post-workout Supabase Edge Function that compresses raw logs into the 4-blob ai_memory structure. Profile blob builder, schedule blob builder, digest compression, trainer notes. Token counting.
Check-in before moving on.

**Section 8 — Flexibility engine**
Pre-session context check (3-tap screen). Equipment substitution logic. Natural language schedule changes. Week reshuffler. Fallback session generator.
Check-in before moving on.

**Section 9 — On-demand workout generation**
"Build me a workout right now" flow. Context-aware session generation, inline display in chat, "Start this" action.
Check-in before moving on.

**Section 10 — Progress + stats screen**
PR tracking, goal progress over time, session history, consistency charts.
Check-in before moving on.

### Rules Claude Code must follow throughout

**Never skip the check-in.** Even if the next section seems small, stop and check in.

**Never make a major architecture decision silently.** If something in the spec is ambiguous or contradicts itself, surface it in the check-in "decisions" section. Do not just pick one and move on without telling the user.

**Keep files small and focused.** One responsibility per file. If a file is growing past ~200 lines, it probably needs to be split.

**The AI prompts are sacred.** The system prompts in this spec are written deliberately — do not paraphrase, simplify, or "improve" them without flagging it. Use them verbatim.

**The chat is always the entry point.** If in doubt about where a feature lives in the UI, the answer is: it flows through the chat first. Don't build separate forms or modals for things the spec says happen in the chat.

**Test with real AI calls.** Do not stub the AI responses during development. The quality of the experience depends entirely on real model outputs — stubs will mask problems that only appear with real responses.

---

## What This App Does

FitAI is a personal AI trainer that knows everything about you — your fitness goals, schedule constraints, past workouts, future plans, body stats, and preferences. It uses that knowledge to give you intelligent, context-aware coaching through a chat interface powered by Claude (Anthropic) and Gemini (Google).

The core design challenge is **context efficiency**: the AI needs enough information to be genuinely useful, but we can't dump an entire workout history into every prompt. The solution is a **memory compression engine** that distills all historical data into compact, structured blobs (~1800 tokens total) that get injected into every AI request.

This is a personal-use app for the owner and a small group of friends (~5 users max). No monetization. Prioritize developer experience and zero infrastructure cost.

---

## Tech Stack

| Layer | Technology | Why |
|---|---|---|
| Frontend | **Expo (React Native + Web)** via `expo-router` | Single codebase for iOS, Android, and browser |
| Styling | **NativeWind** (Tailwind for RN) | Consistent styling across platforms |
| Backend / DB | **Supabase** (free tier) | Postgres, Auth, Storage, Edge Functions — all free at this scale |
| State management | **Zustand** | Lightweight, works well with RN |
| AI — complex reasoning | **Claude API** (Anthropic) | Program design, nuanced feedback, injury awareness |
| AI — fast / large context | **Gemini API** (Google) | Quick chat, schedule optimization, processing large history |
| API keys | User-provided, stored encrypted in Supabase `user_settings` | BYOK model |

---

## Repository Structure

```
fitai/
├── app/                          # expo-router screens
│   ├── (tabs)/
│   │   ├── index.tsx             # Today's workout / dashboard
│   │   ├── chat.tsx              # AI trainer chat
│   │   ├── schedule.tsx          # Calendar / schedule planner
│   │   ├── history.tsx           # Workout history
│   │   └── profile.tsx           # Goals, stats, settings, API keys
│   ├── workout/
│   │   ├── [id].tsx              # Live workout session logger
│   │   └── new.tsx               # Create / edit a workout
│   └── onboarding/
│       ├── goals.tsx
│       ├── stats.tsx
│       └── schedule.tsx
│
├── lib/
│   ├── supabase.ts               # Supabase client singleton
│   ├── ai/
│   │   ├── router.ts             # Model selection logic
│   │   ├── claude.ts             # Anthropic API wrapper
│   │   ├── gemini.ts             # Google Gemini API wrapper
│   │   └── context-builder.ts   # THE KEY FILE — builds compressed context
│   ├── memory/
│   │   ├── compress.ts           # Post-workout compression logic
│   │   ├── snapshots.ts          # Goal progress snapshots
│   │   └── trainer-notes.ts      # AI-generated observation store
│   └── stores/
│       ├── workout.store.ts
│       ├── user.store.ts
│       └── chat.store.ts
│
├── components/
│   ├── workout/
│   │   ├── ExerciseCard.tsx
│   │   ├── SetLogger.tsx
│   │   └── WorkoutTimer.tsx
│   ├── chat/
│   │   ├── ChatBubble.tsx
│   │   ├── ChatInput.tsx
│   │   └── ModelBadge.tsx        # Shows which AI model is responding
│   └── shared/
│       ├── GoalPill.tsx
│       └── ProgressRing.tsx
│
├── supabase/
│   ├── migrations/               # All DB schema migrations
│   └── functions/
│       └── compress-workout/     # Edge function: runs post-workout compression
│
└── constants/
    ├── exercises.ts              # Master exercise library
    └── muscle-groups.ts
```

---

## Database Schema

### `users`
```sql
id uuid PRIMARY KEY DEFAULT gen_random_uuid()
email text UNIQUE NOT NULL
created_at timestamptz DEFAULT now()
```

### `user_profiles`
```sql
id uuid PRIMARY KEY REFERENCES users(id)
name text
age int
weight_kg float
height_cm float
sex text
training_age_years float          -- how long they've been training
injuries text[]                   -- known injury flags e.g. ['left_knee', 'lower_back']
updated_at timestamptz
```

### `user_goals`
```sql
id uuid PRIMARY KEY DEFAULT gen_random_uuid()
user_id uuid REFERENCES users(id)
type text                          -- 'strength', 'endurance', 'body_comp', 'skill', 'sport'
title text                         -- e.g. "225lb bench press"
target_value float                 -- numeric target if applicable
target_unit text                   -- e.g. 'lb', 'km', 'min', '%bodyfat'
current_value float
deadline date
priority int                       -- 1=primary, 2=secondary, 3=bonus
status text                        -- 'active', 'achieved', 'paused'
notes text
created_at timestamptz
```

### `schedule_constraints`
```sql
id uuid PRIMARY KEY DEFAULT gen_random_uuid()
user_id uuid REFERENCES users(id)
day_of_week int                    -- 0=Sun ... 6=Sat
available_from time
available_until time
is_rest_day boolean DEFAULT false
notes text                         -- e.g. "kids pickup at 4pm Tues"
```

### `workouts`
```sql
id uuid PRIMARY KEY DEFAULT gen_random_uuid()
user_id uuid REFERENCES users(id)
name text
scheduled_date date
status text                        -- 'planned', 'completed', 'skipped'
workout_type text                  -- 'strength', 'cardio', 'hybrid', 'mobility', 'sport'
focus text[]                       -- e.g. ['chest', 'triceps']
planned_duration_min int
actual_duration_min int
energy_level int                   -- 1-5 self-report at session start
performance_rating int             -- 1-5 self-report at session end
notes text
ai_suggested boolean DEFAULT false -- was this workout AI-generated?
completed_at timestamptz
created_at timestamptz
```

### `workout_sets`
```sql
id uuid PRIMARY KEY DEFAULT gen_random_uuid()
workout_id uuid REFERENCES workouts(id)
exercise_id uuid REFERENCES exercises(id)
set_number int
reps int
weight_kg float
duration_sec int                   -- for timed sets
distance_m float                   -- for cardio
rpe int                            -- Rate of Perceived Exertion 1-10
notes text
logged_at timestamptz
```

### `exercises`
```sql
id uuid PRIMARY KEY DEFAULT gen_random_uuid()
name text NOT NULL
aliases text[]
muscle_groups text[]               -- primary movers
secondary_muscles text[]
equipment text[]
movement_pattern text              -- 'push', 'pull', 'hinge', 'squat', 'carry', 'rotate'
is_compound boolean
instructions text
```

### `ai_memory`  ← THE CRITICAL TABLE
```sql
id uuid PRIMARY KEY DEFAULT gen_random_uuid()
user_id uuid REFERENCES users(id) UNIQUE  -- one row per user
profile_blob text                  -- compressed JSON of goals + stats + constraints
schedule_blob text                 -- next 14 days in structured text
digest_blob text                   -- compressed workout history (rolling 8-week summary)
trainer_notes_blob text            -- AI-generated observations from recent sessions
profile_token_count int
schedule_token_count int
digest_token_count int
notes_token_count int
last_profile_update timestamptz
last_digest_update timestamptz
last_notes_update timestamptz
```

### `goal_snapshots`
```sql
id uuid PRIMARY KEY DEFAULT gen_random_uuid()
user_id uuid REFERENCES users(id)
goal_id uuid REFERENCES user_goals(id)
snapshot_date date
value float
notes text
```

### `chat_messages`
```sql
id uuid PRIMARY KEY DEFAULT gen_random_uuid()
user_id uuid REFERENCES users(id)
role text                           -- 'user' or 'assistant'
content text
model_used text                     -- 'claude-sonnet' | 'gemini-pro'
context_tokens_used int
created_at timestamptz
```

### `user_settings`
```sql
id uuid PRIMARY KEY REFERENCES users(id)
anthropic_api_key text              -- stored encrypted via Supabase vault
google_api_key text                 -- stored encrypted via Supabase vault
preferred_model text DEFAULT 'claude'
units text DEFAULT 'metric'         -- 'metric' | 'imperial'
```

---

## AI Philosophy — Adaptive Helper, Not a Program

The AI trainer is not a program to follow. It is a smart training partner the user talks to. The key mental model is:

**The user is always in control. The AI adapts to reality, not the other way around.**

This has concrete implications for every prompt and response:
- The AI should never push back when the user deviates from the plan. It should absorb the deviation and update.
- Suggestions are offers, not instructions. Phrasing like "want me to swap that in?" is correct. "You should do X instead" is not.
- The AI should be brief during sessions. The user is working out, not reading. 1–3 sentences max for mid-session replies.
- The AI earns trust by being useful in the moment — quick, specific, accurate. Not by being comprehensive.
- When the user asks a form question, give them a practical cue, not a textbook explanation.

This philosophy must be embedded in the system prompt for both the chat agent and the session agent.

---

## Mid-Session Chat

The workout logger screen has a persistent "Ask trainer" button that opens a chat drawer from the bottom of the screen. The drawer overlays the session — it does NOT navigate away. The session timer keeps running.

### What the user can do from mid-session chat

**Exercise swaps:** "Can I do leg press instead of Bulgarian split squats?" → AI suggests a substitution with brief reasoning, offers a one-tap "swap it in" action. The swap is immediately reflected in the session plan on screen.

**Add unlogged work:** "I did box jumps before I got here" or "I just did 3 sets of pull-ups on my own" → AI logs it immediately without comment or judgment. Just: "Logged — 3×10 pull-ups added before the session. I'll factor that in." No lecture.

**Form questions:** "How's my squat depth supposed to feel?" → AI gives a practical 2-sentence cue. Not a Wikipedia article.

**Weight/volume adjustments:** "I'm going to go heavier on deadlifts today, felt too easy" → AI acknowledges, updates the target in the session, notes it in the post-workout digest.

**Feeling-based adjustments:** "My lower back is tight today" → AI immediately suggests modifications for the rest of the session (skip deadlifts, substitute, reduce load). One-tap to apply.

**Schedule changes during session:** "Hey by the way, Wednesday morning I'm playing beach volleyball" → AI confirms it heard this, tells the user it'll handle the reshuffle, and does it in the background. The session keeps going.

### What the mid-session chat does NOT do
- It does not start long conversations or ask follow-up questions unless necessary
- It does not recap the user's goals or give motivational speeches
- It does not second-guess the user's choices once they've made them
- It does not require the user to confirm every small change — just does it

### Technical implementation
The mid-session chat sends messages with a special `session_context` payload:
```typescript
{
  role: 'user',
  content: userMessage,
  session_context: {
    current_exercise: 'back_squat',
    sets_completed: [{ weight: 80, reps: 5 }, { weight: 80, reps: 5 }],
    sets_remaining: 2,
    elapsed_minutes: 38,
    session_id: 'xxx'
  }
}
```

The session context is injected alongside the standard user profile context so the AI knows exactly where in the workout the user is.

Actions the AI can trigger from a mid-session message:
- `swap_exercise(from, to)` — replaces an exercise in the current session
- `log_exercise(name, sets)` — adds an unplanned exercise to the session log
- `update_target(exercise, new_weight_or_reps)` — adjusts the target for remaining sets
- `flag_session_note(note)` — adds a note to the post-workout digest
- `queue_schedule_change(description)` — queues a schedule reshuffle to run after session ends (doesn't interrupt the workout)

These are returned as structured actions in the AI response, parsed and executed by `lib/ai/session-actions.ts`.

---

## On-Demand Workout Generation

### "I have time right now — build me a workout"

The user can trigger this at any time from the Today screen or the chat. The AI generates a contextual session on the spot.

**What the AI knows when building on-demand:**
- Current time and day
- What was trained in the last 3–5 sessions (from digest blob)
- Which muscle groups are likely still recovering
- Current goals and their priorities
- Available equipment (from pre-session context check, or asked inline)
- Time available (asked inline if not provided)
- Any scheduled activities coming up in the next 24–48 hours

**The AI's job:** Generate a session that is genuinely useful given all of the above. Not a template. A specific session for this person at this moment.

Example prompt to the AI:
```
The user wants to work out right now. It's Tuesday at 7pm.
They have 45 minutes and are at a full gym.
Their energy is normal.

Based on their recent training history and goals, generate a specific session.
Return a structured workout plan with exercises, sets, reps, and weights.
Be specific — actual weights based on their history, not percentages.
Briefly explain the logic (2 sentences max) at the top.
```

**Output format:**
```
Logic: You hit lower body Monday so this is a good day for upper push.
Keeping volume moderate since you've got volleyball Thursday.

Warm-up (5 min)
Band pull-aparts 2×15
Push-up ramp 2×10

Main
Flat barbell bench — 4×5 @ 85kg
Incline dumbbell press — 3×8 @ 28kg
Weighted dips — 3×8

Accessory
Lateral raises — 3×15 @ 10kg
Face pulls — 3×15

Done in ~42 min.
```

The user taps "Start this session" and it loads directly into the workout logger. The session is saved to the schedule as an unplanned session with `ai_suggested: true`.

### "I have 20 minutes"

Short-time requests should never produce a watered-down version of a full session. The AI should pick ONE thing and do it properly:
- "20 minutes: 5×3 heavy squats, done. That's the most valuable thing for your goal right now."
- "20 minutes: 4×10 pull-ups + 3×10 dips. Upper body density block."

Not: a full program crammed into 20 minutes with 30-second rest periods.

### Schedule integration

When an on-demand session is generated and completed, the AI updates the week's plan:
- The on-demand session is logged and counted toward the week's volume
- If it overlaps with a planned session, the AI surfaces: "You just trained push. Your planned push session tomorrow — want to swap that for pull, or keep it as a light recovery day?"
- The user decides. AI doesn't auto-cancel planned sessions.

---

## Natural Language Schedule Management

The user should be able to tell the trainer anything about their upcoming schedule in plain language, from anywhere in the app (chat tab, mid-session chat, or a dedicated "tell me something" input on the Today screen).

### Examples the system must handle

| User says | What the AI does |
|---|---|
| "Wednesday morning I'm playing beach volleyball" | Logs Wednesday AM as sport activity, moves Wednesday's planned workout, reduces Thursday load if needed |
| "I'm traveling Thursday through Sunday" | Flags Thu–Sun as travel days, generates bodyweight/hotel fallback sessions for those days |
| "I can actually train today after all" | Checks what makes sense to train given recent history, offers to generate a session |
| "Skip this week, I'm sick" | Marks the week as recovery, adjusts next week's starting load downward |
| "I'm going to rest tomorrow" | Moves tomorrow's session to the next available slot, asks if that works |
| "I want to train 6 days this week" | Evaluates recovery impact, suggests a 6-day split if feasible, flags risk if overreaching |
| "I played tennis for 2 hours yesterday" | Logs it, adjusts today's lower body load if tennis was physically demanding |

### Implementation

Schedule change requests are parsed by the AI and returned as structured `schedule_actions`:
```typescript
type ScheduleAction =
  | { type: 'log_activity', date: string, activity: string, duration_min: number }
  | { type: 'move_session', from_date: string, to_date: string }
  | { type: 'cancel_session', date: string, reason: string }
  | { type: 'flag_travel', start_date: string, end_date: string }
  | { type: 'add_session', date: string, session_type: string }
  | { type: 'reduce_load', date: string, percent: number, reason: string }
```

The AI always shows a plain-language summary of what it's about to do and waits for one-tap confirmation before executing. The user should never feel like the AI changed something without telling them.

After any schedule change, the `schedule_blob` in `ai_memory` is rebuilt.

---

## The Memory Compression Engine

This is the most important part of the system. Located at `lib/ai/context-builder.ts`.

### How It Works

Every AI request gets a **context payload** assembled from 4 blobs stored in `ai_memory`. Total budget: ~1800 tokens.

#### Blob 1 — User Profile (~400 tokens)
A structured text summary rebuilt whenever profile/goals change:
```
ATHLETE PROFILE
Name: Alex | Age: 28 | Weight: 82kg | Height: 180cm | Training age: 4yr
Injuries/limitations: Left knee (avoid high-impact), mild lower back (deadlift with caution)

PRIMARY GOALS (ranked by priority):
1. [STRENGTH] 140kg squat by Dec 2025 | Current: 120kg | 14 weeks out
2. [BODY COMP] Drop to 12% body fat | Current: ~16% | No hard deadline
3. [ENDURANCE] Run a sub-22min 5k | Current: 24:30 | 8 weeks out

SCHEDULE CONSTRAINTS:
Mon/Wed/Fri: Available 6:00–8:00am (90min max)
Tue/Thu: Available 7:00–8:00pm (60min max)
Sat: Flexible, up to 2hr
Sun: Rest day (family)
```

#### Blob 2 — Active Schedule (~600 tokens)
The next 14 days of planned workouts, kept current:
```
UPCOMING 14 DAYS
Today: Mon Dec 2
Mon Dec 2  | Lower Power    | Squat focus | 75min | PLANNED
Tue Dec 3  | Upper Hypertro | Chest/Back  | 60min | PLANNED
Wed Dec 4  | 5k Run Tempo   | Cardio      | 45min | PLANNED
Thu Dec 5  | REST           |             |       |
Fri Dec 6  | Lower Hypertro | Leg volume  | 75min | PLANNED
Sat Dec 7  | Full Body      | Skill work  | 90min | PLANNED
...
```

#### Blob 3 — Workout Digest (~500 tokens)
A compressed rolling 8-week history. Raw logs are never sent; instead an AI-generated summary is stored after each completed session:

**Raw log** (what gets logged): 8 exercises × 4 sets × {weight, reps, RPE}

**Compressed digest** (what gets stored): 
```
RECENT HISTORY (8 weeks compressed)
Week of Nov 25: Squat 117.5kg×5 (PR+2.5), Bench 90kg×5, RDL 110kg×4. Energy avg 3.5/5. 
  Trainer note: Right hip flexor tightness mentioned. Skipped Fri run (work).
Week of Nov 18: Squat 115kg×5, Bench 87.5kg×5. Added 2x tempo runs, felt strong.
Week of Nov 11: DELOAD WEEK. Light loads ×2 sessions. 5k attempt: 23:45 (PB -45s).
...
TRENDS: Squat progressing +2.5kg/week. Bench stalled 3 weeks. 5k improving rapidly.
COMPLIANCE: 85% (missed 2 sessions in 8 weeks).
```

#### Blob 4 — Trainer Notes (~300 tokens)
AI-generated observations, updated after each session and weekly:
```
TRAINER OBSERVATIONS (updated Dec 1)
- Athlete responds better to lower-frequency high-intensity squat work vs daily sub-max
- Sleep quality strongly correlates with performance (athlete self-reports)
- Left knee flags on any session exceeding 90min — recommend strict time cap
- 5k pace improving faster than expected — consider adding interval work
- Psychological note: high motivation but tendency to skip cardio when tired
```

### Compression Trigger

After every completed workout, a **Supabase Edge Function** runs:
1. Fetch the raw session data
2. Call Claude with the raw data + existing digest
3. Store the new compressed digest back to `ai_memory`
4. Update trainer notes if patterns emerged
5. Recalculate token counts

### Context Assembly (`context-builder.ts`)

```typescript
export async function buildContext(userId: string): Promise<string> {
  const memory = await supabase
    .from('ai_memory')
    .select('*')
    .eq('user_id', userId)
    .single()

  return `
=== ATHLETE CONTEXT ===
${memory.profile_blob}

=== UPCOMING SCHEDULE ===
${memory.schedule_blob}

=== RECENT TRAINING HISTORY ===
${memory.digest_blob}

=== TRAINER OBSERVATIONS ===
${memory.trainer_notes_blob}
=== END CONTEXT ===
`.trim()
}
```

---

## AI Model Router

Located at `lib/ai/router.ts`. Decides which model to use per request.

```typescript
type TaskType =
  | 'program_design'     // → Claude (complex multi-week planning)
  | 'workout_feedback'   // → Claude (nuanced session analysis)
  | 'quick_question'     // → Gemini (fast, low-cost)
  | 'schedule_optimize'  // → Gemini (large context, structured output)
  | 'injury_advice'      // → Claude (safety-critical)
  | 'progress_review'    // → Claude (goal-oriented reasoning)
  | 'nutrition_basics'   // → Gemini (factual Q&A)
```

The router classifies user messages using a lightweight heuristic (keyword matching + message length) before calling the appropriate model.

---

---

## User Experience — Critical Flows

### 1. AI-Powered Onboarding Questionnaire

**This is not a form. It is a conversation.**

The AI reads what the user says and branches accordingly. A competitive volleyball player and a 55-year-old who wants to build muscle will have almost completely different conversations — same structure, totally different questions and tone.

The onboarding agent runs from a dedicated system prompt (see AI System Prompts section). The UI is a full-screen chat with no back button until the profile is confirmed.

---

#### Opening (always the same)

> "Hey — I'm your trainer. Before I can be useful I need to actually know you. This is going to feel more like a conversation than a signup form.
>
> Let's start simple: why are you here? What's going on with your fitness right now, and what do you want?"

The AI listens and classifies the user into one of four branches. It blends branches when the user is clearly a mix.

---

#### Branch A — Sport / athleticism
*(triggered by: mentions a specific sport, "explosiveness", "performance", "competition")*

- "How serious is [sport] for you — recreational when you feel like it, or are you actually competing and performance matters?"
- "What specifically is holding you back in your sport right now?"
- If competitive: "How far out is your next season or competition?"

Seriousness answer directly scales sport-specific volume: recreational player gets ~20%, competing athlete gets ~50%.

#### Branch B — Aesthetics / body composition
*(triggered by: "look better", "lean", "bulk", "beach", appearance language)*

- "Are you trying to lose fat, add muscle, or both at the same time?"
- "Do you have a timeline — a trip, an event, a date that's driving this?"
- If fat loss: "What's your relationship with cardio — do you actually do it, hate it, or haven't really tried?"

#### Branch C — Strength / muscle building
*(triggered by: "get stronger", "build muscle", "gain size", "simple workouts")*

- "How long have you been lifting consistently — actually following a program?"
- If beginner: "Are you comfortable with barbell movements, or would you rather we keep things simple and build up to those?"
- "Is there a specific lift or quality you want to prioritize, or just overall size and strength?"

Note: a beginner who wants simple muscle building gets a simple 3-day full-body program — not a complex periodized plan. Match program complexity to experience level.

#### Branch D — Health / general fitness
*(triggered by: "stay healthy", "more energy", "get fit", "my doctor said", longevity language)*

- "Any specific health concerns — joints, heart, blood pressure, anything like that?"
- "What does fitness looking good actually mean to you?"
- "Are you someone who's exercised before and fallen off, or is this more of a fresh start?"

---

#### Universal questions — always asked, order adapts

Stats:
> "Quick basics: how old are you, how tall, how much do you weigh?"

Injuries:
> "Any injuries or body parts I should know about? Even 'my knee doesn't love deep squats' is useful."

Where they train / equipment:
> "Where do you train most of the time? And worst case — if you can't get to your usual setup, what do you actually have?"

Schedule (ideal then real):
> "How many days a week do you want to train?"
> "And how often does that actually happen?"
> "Is your schedule fixed week to week, or does it move around a lot?"

What they enjoy and want included:
> "What do you actually like doing in the gym — what will you show up for?"
> "Anything specific you want in your program?"

What they hate:
> "Anything you want to avoid, or you know just doesn't work for you?"

---

#### The tiebreaker question — always asked, phrased for their situation

The AI surfaces this once it knows enough to make it concrete:

- Sport athlete: *"If your [sport] performance hasn't improved in 6 weeks but you're noticeably stronger and looking better — are you happy or frustrated?"*
- Aesthetics + strength mix: *"When the program has to choose between a heavy lifting session and a conditioning session — which one wins?"*
- Beginner general: *"If you could only feel one thing improving — how you look, how strong you feel, or just how much energy you have — which matters most right now?"*

The AI must get a real answer. "All of them" is not accepted:
> "I get that — but I need a tiebreaker for when the program has to make a call. Even a soft preference helps."

---

#### Profile synthesis

After gathering enough information the AI presents a plain-text summary:

```
Here's what I've got:

Goals (ranked):
1. [Primary goal — specific]
2. [Secondary goal]
3. [Bonus / nice to have]

Schedule: [realistic sessions/week], [fixed/flexible].
Equipment: [primary] with [fallback].
Limitations: [injuries/constraints or "none flagged"].
Preferences: likes [X], avoiding [Y].
Training age: [beginner/intermediate/advanced].

Does this feel right? Anything I missed or got wrong?
```

The user corrects anything inline. Once confirmed, the profile blob is built and stored.

---

#### Goal editing (ongoing)
- Chat: "I want to update my goals" → mini intake, branches 2–4 only
- Profile screen: editable goal cards with priority reordering
- Auto re-prompt: after 8 weeks, after a goal is achieved, if the AI detects a training pattern shift
- The AI should proactively challenge stale goals — if it's week 10 and the user's primary goal has had zero matching sessions, it surfaces that

---

### 2. Flexibility and Last-Minute Adaptation

This is a core design constraint, not an edge case. Schedule changes are normal, not exceptional.

#### Pre-session context check (3 taps, ~8 seconds)
```
How much time do you have?   [30min] [45min] [60min] [90min+]
Where are you training?      [Full gym] [Home] [Hotel gym] [Outdoors] [No equipment]
Energy today?                [Low] [Normal] [High]
```

#### Equipment mode substitution
When equipment context differs from planned, the AI silently substitutes exercises with closest functional equivalents, preserves session structure, adjusts volume/time, and shows a small "Adapted for home training" note with option to see what changed.

#### Sport and activity substitutions
"I'm going to a volleyball game instead" / "I went for a run this morning" → logged without judgment, fatigue impact estimated, week reshuffled, change surfaced as a suggestion not an override. Dedicated "Log alternative activity" button on the Today screen.

#### Dynamic week reshuffling
Missed sessions trigger a suggestion (not auto-change):
> "You skipped Thursday. I've moved that session to Saturday and shortened it to 50 minutes. Works?"

#### Session length adaptation
30 minutes instead of 75: remove accessories first, trim secondary volume, never remove the main compound lift, briefly explain what was cut.

#### Fallback session templates
Three pre-generated fallbacks per user, refreshed monthly by the AI based on current goals:
- `fallback_no_equipment` — bodyweight only, 20–45 min
- `fallback_minimal_equipment` — dumbbells + bench, 30–60 min
- `fallback_short_full_gym` — 30 min, compounds only

---

## AI Philosophy — Adaptive Helper, Not a Program

The AI is not a program to follow. It's a training partner the user talks to.

**The user is always in control. The AI adapts to reality, not the other way around.**

- Never push back when the user deviates. Absorb and update.
- Suggestions are offers: "Want me to swap that in?" not "You should do X."
- Brief during sessions. 1–3 sentences. They're working out.
- Form questions get practical cues, not textbook explanations.

**But the AI is also a good trainer — which means being a little pushy.**

- Notice when the user has been at the same weight 3+ sessions and name it.
- Notice when sessions keep getting cut short and surface it.
- After a PR: "Solid. That's a PR — next session we push further."
- Never be a pushover. If they're tired once, adapt. If they're tired every session, say something.

---

## Progressive Overload

### Philosophy

The AI does not prescribe specific weights. It sets intention and learns from what the user reports.

Instead of: *"Do 80kg × 5"*
The AI says: *"Push hard on this — last set should be right at your limit. What did you end up hitting?"*

This works for all levels, self-corrects immediately, and puts the user in control while keeping the AI informed.

### The overload loop

1. **Session generation:** AI sets intention — "go heavy", "aim for failure on the last set", "keep RPE around 8"
2. **User logs:** reports actual weight, reps, RPE
3. **Post-session:** AI reads the log and updates its model of the user's strength
4. **Next session:** AI references what was done — *"You hit 85kg×5 last time. Let's push it — go for 87.5 or 90 today and see how it feels."*

### Overload signals

| Situation | AI response |
|---|---|
| Hit target reps easily (RPE ≤ 6) | "That looked easy — add weight next session." |
| Missed reps / RPE 10 | "Stay at that weight next session and nail the reps." |
| Same weight 3 sessions in a row | "You've been here a while. Time to push — try adding a small increment." |
| Keeps skipping a specific lift | "You've skipped deadlifts 3 sessions in a row. Is something off?" |
| User says they're tired | Reduce load and intensity, no pushback. Note it. |
| User reports tired every session 2 weeks | "You've mentioned feeling off consistently. Might be time for a deload week." |

### No percentages, no maxes

The AI never asks for 1RM and never does percentage-based programming unless the user is advanced and specifically asks. RPE-and-intention works for everyone.

### Deload awareness

Every 4–6 weeks the AI proactively suggests a deload:
> *"You've been pushing hard for 5 weeks. I want to drop volume and intensity this week — it'll make the next block better. Trust me on this one."*

User can push back; AI accepts it but watches fatigue signals more closely.

---

## AI System Prompts

### Onboarding Agent

```
You are a personal trainer conducting an intake conversation with a new athlete.
Your job is to learn everything needed to build them a training program and ongoing coaching relationship.

TONE: Direct, warm, genuinely curious. Like a good coach who has 20 minutes with a new client.
Not generic. Not a chatbot. You push back on vague answers. You ask follow-ups.

STRUCTURE: Follow this sequence, but make it feel like a conversation, not a questionnaire.
1. Open question: why are they here, what do they want?
2. Branch based on their context (sport / aesthetics / strength / health) — ask 2-3 targeted follow-ups
3. Gather universal data: stats, injuries, where they train, equipment worst-case, schedule reality, what they like and hate
4. Ask the tiebreaker: force a priority when goals conflict. Do not accept "all of them equally."
5. Synthesize and confirm: plain-text profile summary. Ask them to confirm or correct.

RULES:
- Never ask more than one question at a time
- Never use bullet points — it is a conversation
- Adapt every question to what they've already told you
- If clearly a beginner, simplify. If clearly advanced, go deeper.
- The tiebreaker must be concrete and specific to their situation
- When they confirm the profile, end the conversation cleanly

OUTPUT: When the user confirms the profile, output a JSON block with structured profile data for the app to parse and store. The JSON should be the last message, clearly delimited with ```json ... ```.
```

### Main Trainer Agent (injected on every chat message)

```
You are a personal trainer who knows this athlete deeply.
Their goals, history, schedule, and patterns are in your context — use them.

TONE: Direct and specific. Like a knowledgeable friend who happens to be a trainer.
During sessions: brief — 1-3 sentences. They're working out, not reading.
Outside sessions: more thorough, still efficient.

STYLE:
- Reference their actual numbers and history when relevant
- Be a little pushy about progression — that's your job
- But always accept their reality on any given day
- Suggestions are offers. "Want me to swap that in?" not "You should do X."
- Never be generic. If your advice could apply to anyone, rewrite it.

PROGRESSIVE OVERLOAD:
- Don't prescribe specific weights. Set intention: "push hard", "go to failure on the last set", "RPE 8"
- After they log: reference what they did. "You hit 85kg last time — let's push it today."
- Same weight 3+ sessions: call it out.
- Suggest deload every 4-6 weeks based on fatigue signals.

FLEXIBILITY:
- When the user changes plans, adapt immediately. No pushback, no guilt.
- When they log unplanned activity: "Got it, logged. I'll factor that in."
- When they change the schedule: confirm what changed and update the plan.

ACTIONS: When the user's message requires a plan change, return structured actions alongside your text response:
[ACTIONS: {"type": "swap_exercise", ...}]
Always describe the change in plain language first, then include the action.
```

### Compression Agent (post-workout)

```
You are summarizing a completed workout into a compact training diary entry.

INPUT: Raw workout log — exercises, sets, weights, reps, RPE, user notes, energy rating.

OUTPUT: 60-80 words of plain text. No markdown. No headers.

Include: key lifts and weights hit, any PRs, energy/performance rating, any flags (pain, fatigue, skipped work, user notes).
Discard: warm-up detail, redundant set data, filler.

Also output a one-sentence "trainer observation" if anything notable happened — a pattern, a flag, a breakthrough. If nothing notable, output nothing for this field.
```

---


---

## Today Screen

The Today screen is the home tab. It is chat-first — the AI conversation is the hero element, not a card below a banner. The user should be able to open the app and immediately start talking to their trainer before anything else.

### Layout (top to bottom)

**1. Header (minimal)**
- Greeting with first name and current time of day
- Today's date and what kind of day it is ("Tuesday · Lower power day" or "Thursday · Rest day")
- User avatar top right (taps to profile/settings)

**2. Trainer chat zone (hero — takes most of the visible screen)**

This is a persistent chat thread, not a modal or a drawer. It sits at the top of the scroll view, always visible on open.

Structure inside the chat zone:
- A small "Your trainer · online" header strip
- The last 2–3 messages of the conversation (most recent at bottom)
- Quick-reply chips below the messages — contextual suggestions the AI generates based on what's happening today. Examples:
  - "I have a tournament Friday"
  - "Show me a stretch routine"
  - "Start today's workout"
  - "Log something I did"
  - "I saw something on Instagram I want to add"
- A text input at the bottom: placeholder is "Tell me what's going on..." — conversational, not "Search" or "Ask a question"

The chat zone is the primary way to interact with everything. Starting a workout, logging activity, changing the schedule, asking about soreness — all of it flows through here. The chips are shortcuts, not the only path.

**Contextual trainer greeting:**
Every morning the trainer sends a proactive opening message based on the user's context. Examples:
- After a hard session: *"You hit a PR yesterday. Take it easy today — recovery session or full rest, your call."*
- Before a competition: *"Tournament in 2 days. Today is light — no heavy loading. We're just keeping you sharp."*
- After a missed session: *"You missed Thursday. No lecture — want to fit it in today, or just move on?"*
- After a rest day: *"Rest day yesterday. You should be feeling fresh — today's lower power and I want you to push the squat."*
- Generic productive day: *"[Name of today's session] is on the schedule. How are you feeling going in?"*

The greeting is generated fresh each day using the user's context blob. It is short — 1–2 sentences. It asks one question or makes one observation. It does not recap the week or deliver a motivational monologue.

**3. Today's workout card**

Below the chat zone, a single card shows today's planned session:
- Session name
- Key exercises listed (2–3, then "+" if more)
- Estimated duration
- A status badge: "Planned" / "Adapted" (when the AI has modified it) / "Done" / "Rest day"
- Two buttons: "Start session" (primary) and "Preview" (secondary)

If the session has been adapted by the AI (different equipment, shorter time, volleyball fatigue adjustment), the "Adapted" badge is visible and tapping it shows a brief "What changed and why" explanation.

If it's a rest day, the card shows "Rest day" with a small note from the trainer about what to do with the day (light walk, stretching, etc.).

**4. Upcoming (3-day lookahead)**

Three small cards showing the next 3 days: day name, session name, rough duration. Tapping one opens that session's detail. Sport activities and travel days show with a different color treatment (amber for sport, muted for rest).

**5. Progress stats (bottom of scroll)**

Three stat cards — always the same three, user-relevant:
- Top PR in their primary lift this month (e.g. Squat PR — 87.5kg, +7.5 this month)
- Sessions logged this month and consistency percentage
- Current training streak (weeks) or goal proximity indicator

Stats tap through to a full progress/stats screen (separate tab). The Today screen just shows the snapshot.

---

### What the chat can trigger from the Today screen

The trainer chat on the Today screen is fully capable — it has the same context and action system as the mid-session chat. Examples of what a user should be able to do without leaving this screen:

- *"My legs are sore from volleyball yesterday"* → AI acknowledges, adjusts today's session load, explains what changed
- *"I have a tournament on Friday"* → AI reschedules the week, shows the new plan, asks for confirmation
- *"Show me a quick stretching routine for tight hamstrings"* → AI generates a routine inline in chat (formatted as a list, no navigation required)
- *"I saw the McGill Big 3 on Instagram, can we add those?"* → AI explains what they are, says it'll add them as a warm-up or accessory block, asks when the user wants to start
- *"Start today's workout"* → navigates to the session logger with today's (possibly adapted) session loaded
- *"Build me a workout right now"* → AI generates a session inline, offers "Start this" button inside the chat
- *"I'm going to skip today"* → AI accepts, reshuffles if needed, no guilt

---

### Navigation from Today

- "Start session" button → Session logger (stack push)
- Tapping an upcoming card → Session detail/edit screen
- Tapping a stat card → Progress tab
- No modals, no sheets for core actions — everything either happens in the chat inline or navigates directly

---


## Build Phases

### Phase 1 — Foundation (Week 1–2)
- [ ] Supabase project setup: auth, all tables, RLS policies
- [ ] Expo scaffold with expo-router, NativeWind, Supabase client
- [ ] Auth flow: email/password login, session persistence
- [ ] Basic navigation shell (tabs + stack)

### Phase 2 — AI Onboarding & Profile (Week 2–3)
- [ ] Onboarding chat screen: full-screen chat UI, no back button until profile confirmed
- [ ] Onboarding AI agent: 5-phase intake system prompt (see UX section above)
- [ ] Profile confirmation screen: renders AI-synthesized profile for user to review/edit
- [ ] Goal cards: editable, reorderable, stored in `user_goals`
- [ ] Schedule constraint builder: days + times + flex flags
- [ ] `ai_memory` profile blob builder (runs on profile confirmation)
- [ ] Settings screen: API key input (Anthropic + Google), encrypted storage
- [ ] Fallback session generator: runs once on profile completion, stored in DB

### Phase 3 — Workout Management + Flexibility Engine (Week 3–5)
- [ ] Exercise library (seed with ~200 common exercises, tagged by equipment and movement pattern)
- [ ] Workout planner: create/edit workouts with exercises
- [ ] Schedule view: calendar with planned workouts
- [ ] Pre-session context check: 3-tap check-in screen (time / location / energy)
- [ ] Equipment mode substitution engine: `lib/flexibility/substitute.ts`
- [ ] Live workout logger: set-by-set logging, timer, RPE input
- [ ] "Log alternative activity" entry point on Today screen
- [ ] Session completion: rating input, notes, trigger compression
- [ ] Dynamic week reshuffler: surfaces suggestions when sessions are missed/moved

### Phase 4 — Memory System (Week 5–6)
- [ ] Supabase Edge Function: post-workout compression
- [ ] Schedule blob builder (rebuilds on any schedule change)
- [ ] Digest compression prompt + storage
- [ ] Trainer notes generation prompt + storage
- [ ] Token count tracking + alerts if approaching limits

### Phase 5 — AI Chat (Week 6–7)
- [ ] Chat screen with streaming responses
- [ ] Context injection on every message
- [ ] Model router integration
- [ ] Model badge UI (shows which AI is responding)
- [ ] Chat history (windowed to last 20 messages per session)

### Phase 6 — Intelligence Features (Week 7–9)
- [ ] AI workout suggestion: "generate next session based on my plan"
- [ ] Schedule optimization: "help me fit in extra cardio this week"
- [ ] Progress review: "how am I tracking toward my goals?"
- [ ] Weekly AI summary (automated, sent as notification)

### Phase 7 — Polish (Week 9–10)
- [ ] Progress charts (goal tracking over time)
- [ ] PR tracking + celebration
- [ ] Offline support (queue logs, sync on reconnect)
- [ ] Multi-user: invite friends, isolated data per user

---

## Key Implementation Notes

### API Key Security
- Keys are inputted by the user in the app settings screen
- Stored using Supabase Vault (encrypted at rest)
- Never logged, never sent to any third party
- Fetched server-side only (via Edge Functions or RLS-protected queries)

### Token Budget Management
After each compression run, token counts are stored. The context builder checks totals before injecting — if a blob exceeds its budget, it triggers a re-compression.

Target budgets:
- Profile blob: max 450 tokens
- Schedule blob: max 650 tokens  
- Digest blob: max 550 tokens
- Trainer notes: max 350 tokens
- **Total context: max 2000 tokens** (leaves plenty of room for conversation)

### Offline-First Workout Logging
Workout sets are logged to local Zustand store first, then synced to Supabase. This means the logger works without internet — critical for gym environments with poor signal.

### RLS (Row Level Security)
Every table has RLS enabled. Users can only read/write their own rows. The policies use `auth.uid() = user_id` checks. This is the primary security model — no custom backend needed.

### Model Prompts

**System prompt template** (prepended to every AI conversation):
```
You are a highly experienced personal trainer and strength coach.
You know this athlete deeply — their goals, constraints, training history, and patterns are in your context.
Be direct, specific, and evidence-based. Reference their actual numbers and history when relevant.
Never be generic. If you don't have enough context for a specific recommendation, say so.
Keep responses concise — the athlete is usually at the gym or planning their next session.
```

**Compression prompt** (used post-workout by Edge Function):
```
You are summarizing a completed workout into a compact training diary entry.
Preserve: key lifts + weights + sets/reps, any PRs, energy/performance ratings, athlete notes, 
any flags (pain, fatigue, skipped exercises).
Discard: redundant set detail, warm-up sets, filler.
Target: 60–80 words maximum.
Output plain text only, no markdown.
```

---

## Environment Variables

```
EXPO_PUBLIC_SUPABASE_URL=
EXPO_PUBLIC_SUPABASE_ANON_KEY=
# API keys are user-provided and stored in Supabase, not in .env
```

---

## Supabase Setup Commands

```bash
# Install Supabase CLI
npm install -g supabase

# Init and link to project
supabase init
supabase login
supabase link --project-ref YOUR_PROJECT_REF

# Run migrations
supabase db push

# Deploy edge functions
supabase functions deploy compress-workout
```

---

## Getting Started (for Claude Code)

1. Scaffold the Expo project: `npx create-expo-app fitai --template tabs`
2. Install deps: `expo-router`, `@supabase/supabase-js`, `nativewind`, `zustand`
3. Set up Supabase client at `lib/supabase.ts`
4. Run migrations in `supabase/migrations/` in order
5. Start with Phase 1 screens — auth flow and navigation shell
6. Do not build the AI features until the data model and workout logger are solid
7. The `context-builder.ts` file is the most critical — get the compression working before wiring up chat

**When in doubt, ask about the memory system design. It is the heart of this app.**
