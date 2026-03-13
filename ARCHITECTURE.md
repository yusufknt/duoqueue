# DuoQueue — Technical Architecture & Documentation

> League of Legends Teammate Finder — MVP Architecture Specification  
> Version 1.0 | March 2025

---

## Table of Contents
1. [Product Overview](#1-product-overview)
2. [User Flow](#2-user-flow)
3. [Screen Structure](#3-screen-structure)
4. [Flutter Project Architecture](#4-flutter-project-architecture)
5. [Database Schema](#5-database-schema-postgresql)
6. [API Structure](#6-api-structure)
7. [Smart Matchmaking Algorithm](#7-smart-matchmaking-algorithm)
8. [Reputation System Logic](#8-reputation-system-logic)
9. [MVP Development Plan](#9-mvp-development-plan)
10. [Future Features](#10-future-features)

---

## 1. Product Overview

### 1.1 Purpose

**DuoQueue** is a mobile application that helps League of Legends players find compatible teammates quickly and effectively. Unlike generic LFG platforms (e.g., Discord), DuoQueue provides:

- **Smart, game-specific matchmaking** — Rank, lane, and playstyle compatibility
- **Integrated stats** — Automatic rank, winrate, and champion data from Riot/OP.GG
- **Reputation tracking** — Post-game ratings reduce toxicity and improve match quality
- **Flexible matching** — Quick match, scheduled sessions, or full team creation for Clash/Tournaments

### 1.2 Target Users

- Solo queue players seeking duo partners
- Players wanting scheduled play sessions
- Tournament/Clash organizers looking for team members
- Players who prefer filtered, curated teammate discovery

### 1.3 Core Value Proposition

> *"Find compatible LoL teammates in seconds — not hours of Discord scrolling."*

### 1.4 MVP Scope (League of Legends Only)

The first version supports **only** League of Legends. Multi-game support is explicitly out of scope for the MVP.

---

## 2. User Flow

### 2.1 First-Time User Flow

```
[App Launch] → [Auth Screen] → [Login/Register] → [Profile Creation] → [Home]
```

| Step | Action | Outcome |
|------|--------|---------|
| 1 | Open app | Auth screen (Login / Register) |
| 2 | Sign in | Google, Discord, or Email |
| 3 | Create profile | Enter Summoner Name, Server, Lane, Playstyle, Microphone |
| 4 | Verify summoner | Riot API fetches rank, winrate, champions |
| 5 | Profile complete | Redirect to Home |

### 2.2 Returning User Flow

```
[App Launch] → [Auth Check] → [Home]
```

### 2.3 Quick Matchmaking Flow

```
[Home] → [Quick Match] → [Set Filters] → [Search] → [Match Results] → [Accept/Skip] → [Match Found / Continue]
```

### 2.4 Scheduled Matchmaking Flow

```
[Home] → [Scheduled Match] → [Create Session / Browse Sessions] → [Join Session] → [Session Lobby]
```

### 2.5 Team Creation Flow

```
[Home] → [Create Team] → [Define Team] → [Fill Roles] → [Team Ready]
```

### 2.6 Tournament Flow

```
[Tournaments Tab] → [Browse Tournaments] → [Register Team] → [Bracket Play] → [Results / Badge]
```

### 2.7 Post-Match Rating Flow

```
[Match Completed] → [Rate Teammates] → [Reputation Updated]
```

---

## 3. Screen Structure

### 3.1 Navigation Hierarchy

```
Main App (Bottom Nav)
├── Home
├── Matches
├── Tournaments
└── Profile
```

### 3.2 Complete Screen List

| Screen | Tab | Auth Required | Description |
|--------|-----|---------------|-------------|
| **Auth** | — | No | Login / Register (Google, Discord, Email) |
| **Profile Setup** | — | Yes | First-time profile creation with Riot API verification |
| **Home** | Home | Yes | Dashboard with Quick Match, Scheduled Match, Create Team actions |
| **Quick Match - Filters** | Home | Yes | Filter selection before match search |
| **Quick Match - Results** | Home | Yes | List of matched players (Accept / Skip) |
| **Quick Match - Lobby** | Home | Yes | Matched lobby before game |
| **Scheduled Match - Create** | Home | Yes | Create new scheduled session form |
| **Scheduled Match - Browse** | Matches | Yes | List of available scheduled sessions |
| **Scheduled Match - Detail** | Matches | Yes | Session detail, participants, Join button |
| **Team Creation** | Home | Yes | Create team, define roles, invite/fill |
| **Team Detail** | Matches | Yes | Team roster, roles, status |
| **Tournament List** | Tournaments | Yes | Browse active tournaments |
| **Tournament Detail** | Tournaments | Yes | Bracket, teams, registration |
| **Profile** | Profile | Yes | User profile, stats, reputation, history |
| **Profile Edit** | Profile | Yes | Edit profile settings |
| **Match History** | Profile | Yes | Past matches and ratings given |
| **Settings** | Profile | Yes | App settings, notifications |

### 3.3 Screen-to-Tab Mapping

| Tab | Primary Screens |
|-----|-----------------|
| **Home** | Home, Quick Match (Filters/Results/Lobby), Scheduled Create, Team Create |
| **Matches** | Scheduled Browse, Scheduled Detail, Team Detail |
| **Tournaments** | Tournament List, Tournament Detail |
| **Profile** | Profile, Profile Edit, Match History, Settings |

---

## 4. Flutter Project Architecture

### 4.1 Architecture Principles

- **Clean Architecture** — Domain-centric, dependencies point inward
- **Feature-based** — Features are self-contained modules
- **Scalable but simple** — No over-engineering; pragmatic layering

### 4.2 Recommended Folder Structure

```
lib/
├── main.dart
├── app/
│   ├── app.dart                    # MaterialApp, theme, routes
│   ├── router/
│   │   ├── app_router.dart         # GoRouter or similar
│   │   └── routes.dart             # Route definitions
│   └── theme/
│       ├── app_theme.dart
│       ├── app_colors.dart         # Dark gaming palette
│       └── app_typography.dart
│
├── core/
│   ├── constants/
│   │   ├── api_constants.dart
│   │   └── app_constants.dart
│   ├── errors/
│   │   ├── failures.dart
│   │   └── exceptions.dart
│   ├── network/
│   │   └── network_info.dart
│   ├── utils/
│   │   └── validators.dart
│   └── widgets/
│       └── common_widgets.dart     # Shared UI components
│
├── features/
│   ├── auth/
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   │   └── auth_remote_datasource.dart
│   │   │   ├── models/
│   │   │   │   └── user_model.dart
│   │   │   └── repositories/
│   │   │       └── auth_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── user.dart
│   │   │   ├── repositories/
│   │   │   │   └── auth_repository.dart
│   │   │   └── usecases/
│   │   │       ├── sign_in.dart
│   │   │       └── sign_out.dart
│   │   └── presentation/
│   │       ├── bloc/
│   │       │   └── auth_bloc.dart
│   │       ├── pages/
│   │       │   └── auth_page.dart
│   │       └── widgets/
│   │           └── auth_widgets.dart
│   │
│   ├── profile/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   ├── quick_match/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   ├── scheduled_match/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   ├── team/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   ├── tournament/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   ├── reputation/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   └── home/
│       ├── domain/
│       └── presentation/
│
├── services/
│   ├── riot_api/
│   │   ├── riot_api_client.dart
│   │   ├── riot_api_service.dart
│   │   └── models/
│   │       └── summoner_response.dart
│   └── matchmaking/
│       ├── matchmaking_service.dart
│       └── matchmaking_algorithm.dart
│
└── shared/
    ├── entities/                  # Cross-feature entities if needed
    └── models/
```

### 4.3 Layer Responsibilities

| Layer | Responsibility |
|-------|----------------|
| **Presentation** | UI, BLoC/Cubit, widgets. No business logic. |
| **Domain** | Entities, repository interfaces, use cases. Pure Dart. |
| **Data** | Repository implementations, data sources, models. |
| **Services** | External APIs (Riot), matchmaking algorithm. |
| **Core** | Shared utilities, constants, errors, theme. |

### 4.4 Dependency Rule

```
Presentation → Domain ← Data
       ↑           ↑
       └───────────┘
       (Domain has no dependencies on outer layers)
```

### 4.5 Key Packages (pubspec.yaml)

```yaml
dependencies:
  flutter_bloc: ^8.x
  get_it: ^7.x                    # DI
  equatable: ^2.x
  dio: ^5.x                        # HTTP
  supabase_flutter: ^2.x           # Auth, DB, Realtime
  go_router: ^14.x                 # Navigation
  dartz: ^0.10.x                   # Functional Either (optional)
```

---

## 5. Database Schema (PostgreSQL)

> Using Supabase (PostgreSQL) with Row Level Security (RLS).

### 5.1 Entity Relationship Diagram (Conceptual)

```
users (Supabase Auth) ──┬── profiles
                        ├── ratings (as rater)
                        ├── ratings (as rated)
                        └── match_participants

profiles ───────────────┬── scheduled_sessions
                        ├── scheduled_session_participants
                        ├── team_members
                        └── tournament_registrations

scheduled_sessions ─────┬── scheduled_session_participants
                        └── (creator = profile)

teams ──────────────────┬── team_members
                        └── tournament_registrations

tournaments ─────────────└── tournament_registrations

matches ─────────────────└── match_participants
```

### 5.2 Table Definitions

#### `profiles`
| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| id | UUID | PK, FK → auth.users | User ID from Supabase Auth |
| summoner_name | VARCHAR(50) | NOT NULL | Riot summoner name |
| server | VARCHAR(10) | NOT NULL | TR, EUW, NA, EUNE, etc. |
| main_lane | VARCHAR(20) | NOT NULL | top, jungle, mid, adc, support |
| secondary_lane | VARCHAR(20) | | Optional |
| playstyle | VARCHAR(20) | NOT NULL | tryhard, chill, fun |
| has_microphone | BOOLEAN | DEFAULT true | |
| rank_tier | VARCHAR(10) | | iron, bronze, silver, gold, platinum, diamond, master, grandmaster, challenger |
| rank_division | INT | | 1–4 (or null for master+) |
| rank_lp | INT | | LP points |
| winrate | DECIMAL(5,2) | | Percentage |
| main_champions | JSONB | | Array of champion IDs/names |
| riot_puuid | VARCHAR(100) | UNIQUE | Riot puuid for API |
| reputation_score | DECIMAL(3,2) | DEFAULT 5.0 | 0–5 |
| rating_count | INT | DEFAULT 0 | Number of ratings received |
| last_riot_sync_at | TIMESTAMPTZ | | Cache invalidation |
| created_at | TIMESTAMPTZ | | |
| updated_at | TIMESTAMPTZ | | |

#### `matches`
| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| id | UUID | PK | |
| match_type | VARCHAR(20) | NOT NULL | quick, scheduled |
| status | VARCHAR(20) | NOT NULL | pending, active, completed, cancelled |
| scheduled_session_id | UUID | FK (nullable) | Links to scheduled session if applicable |
| created_at | TIMESTAMPTZ | | |
| completed_at | TIMESTAMPTZ | | |

#### `match_participants`
| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| id | UUID | PK | |
| match_id | UUID | FK | |
| profile_id | UUID | FK | |
| has_rated | BOOLEAN | DEFAULT false | Whether this user rated others |

#### `ratings`
| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| id | UUID | PK | |
| match_id | UUID | FK | |
| rater_id | UUID | FK → profiles | Who gave the rating |
| rated_id | UUID | FK → profiles | Who received the rating |
| rating_type | VARCHAR(30) | NOT NULL | good_teammate, good_communication, toxic, afk |
| created_at | TIMESTAMPTZ | | |
| UNIQUE(match_id, rater_id, rated_id) | | | One rating per pair per match |

#### `scheduled_sessions`
| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| id | UUID | PK | |
| creator_id | UUID | FK → profiles | |
| title | VARCHAR(100) | | Optional |
| scheduled_at | TIMESTAMPTZ | NOT NULL | |
| game_mode | VARCHAR(30) | NOT NULL | ranked, normal, flex |
| server | VARCHAR(10) | NOT NULL | |
| min_rank_tier | VARCHAR(10) | | Filter: minimum rank |
| lanes_needed | JSONB | | e.g. ["adc", "support"] |
| max_participants | INT | DEFAULT 5 | |
| status | VARCHAR(20) | DEFAULT open | open, full, started, cancelled |
| created_at | TIMESTAMPTZ | | |
| updated_at | TIMESTAMPTZ | | |

#### `scheduled_session_participants`
| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| id | UUID | PK | |
| session_id | UUID | FK | |
| profile_id | UUID | FK | |
| lane | VARCHAR(20) | | Assigned lane |
| joined_at | TIMESTAMPTZ | | |

#### `teams`
| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| id | UUID | PK | |
| name | VARCHAR(50) | NOT NULL | |
| creator_id | UUID | FK → profiles | |
| server | VARCHAR(10) | NOT NULL | |
| min_rank_tier | VARCHAR(10) | | Optional filter |
| status | VARCHAR(20) | DEFAULT open | open, full, disbanded |
| created_at | TIMESTAMPTZ | | |
| updated_at | TIMESTAMPTZ | | |

#### `team_members`
| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| id | UUID | PK | |
| team_id | UUID | FK | |
| profile_id | UUID | FK | |
| role | VARCHAR(20) | NOT NULL | top, jungle, mid, adc, support |
| is_captain | BOOLEAN | DEFAULT false | |
| joined_at | TIMESTAMPTZ | | |
| UNIQUE(team_id, role) | | | One player per role |

#### `tournaments`
| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| id | UUID | PK | |
| name | VARCHAR(100) | NOT NULL | |
| description | TEXT | | |
| max_teams | INT | DEFAULT 16 | |
| bracket_format | VARCHAR(20) | DEFAULT single_elim | quarter, semi, final |
| status | VARCHAR(20) | NOT NULL | registration, in_progress, completed |
| starts_at | TIMESTAMPTZ | | |
| created_at | TIMESTAMPTZ | | |
| updated_at | TIMESTAMPTZ | | |

#### `tournament_registrations`
| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| id | UUID | PK | |
| tournament_id | UUID | FK | |
| team_id | UUID | FK | |
| seed | INT | | Bracket position |
| placement | INT | | 1, 2, 4, 8 etc. when eliminated |
| registered_at | TIMESTAMPTZ | | |
| UNIQUE(tournament_id, team_id) | | | One team per tournament |

#### `tournament_matches`
| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| id | UUID | PK | |
| tournament_id | UUID | FK | |
| round | VARCHAR(20) | NOT NULL | quarter, semi, final |
| team1_id | UUID | FK | |
| team2_id | UUID | FK | |
| winner_team_id | UUID | FK (nullable) | |
| status | VARCHAR(20) | DEFAULT pending | pending, played |
| scheduled_at | TIMESTAMPTZ | | |

### 5.3 Row Level Security (RLS) Summary

- `profiles`: Users can read any profile; update/insert only their own.
- `matches`, `match_participants`: Participants can read; creators can insert.
- `ratings`: Insert only if rater is participant in match.
- `scheduled_sessions`: Creator can update; participants can insert into participants table.
- `teams`, `team_members`: Captain/creator has write; members can read.
- `tournaments`: Read all; admin (or creator) for write (MVP: simple role).

---

## 6. API Structure

### 6.1 Supabase (Backend)

Supabase provides:
- **Auth** — Google, Discord, Email
- **PostgreSQL** — All tables above
- **Realtime** — Subscriptions for matchmaking queue, session updates, team invites

### 6.2 Supabase Functions / Edge Functions (If Needed)

| Function | Trigger | Purpose |
|----------|---------|---------|
| `matchmaking-find` | HTTP / Client call | Runs matchmaking algorithm, returns candidate list |
| `sync-riot-profile` | HTTP | Fetches Riot data, updates profile |
| `reputation-update` | After rating insert | Recalculates reputation_score for rated user |

### 6.3 Riot Games API

| Endpoint | Purpose |
|----------|---------|
| `GET /lol/summoner/v4/summoners/by-name/{name}` | Get summoner by name |
| `GET /lol/league/v4/entries/by-summoner/{id}` | Get rank |
| `GET /lol/champion-mastery/v4/champion-masteries/by-summoner/{id}` | Get top champions |
| Match history (optional) | Winrate calculation |

**Note:** Riot API requires API key; consider a backend proxy (Supabase Edge Function) to hide the key.

### 6.4 Client-Side API Usage (Flutter)

- **Supabase client** — Direct queries, RPC, Realtime
- **Riot API** — Via Supabase Edge Function `sync-riot-profile` (recommended) or direct with server-side only key

---

## 7. Smart Matchmaking Algorithm

### 7.1 Goals

1. **Rank similarity** — Avoid large rank gaps (e.g., Gold with Iron)
2. **Lane compatibility** — Prefer different lanes to form a viable duo/team
3. **Reputation** — Prefer higher reputation scores
4. **Winrate** — Minor boost for similar winrates
5. **Server** — Must match
6. **Microphone** — Respect filter
7. **Playstyle** — Optional soft preference

### 7.2 Inputs

- **Requester:** `profile_id`, `filters` (rank_min, rank_max, lane, server, microphone)
- **Pool:** All profiles with `server` matching, `has_microphone` matching (if filter set), online/available

### 7.3 Scoring Formula (Conceptual)

For each candidate `C`:

```
score = w1 * rank_score + w2 * lane_score + w3 * reputation_score + w4 * winrate_score
```

| Factor | Weight (w) | Logic |
|--------|------------|-------|
| rank_score | 0.35 | Inverse of rank tier difference. Same tier = 1.0; ±1 tier = 0.7; ±2 = 0.4; ±3+ = 0.1 |
| lane_score | 0.35 | Different lane = 1.0 (ideal for duo). Same lane = 0.3 (competing) |
| reputation_score | 0.20 | Normalize reputation_score (0–5) to 0–1 |
| winrate_score | 0.10 | Similar winrate (±5%) = 1.0; ±10% = 0.7; else 0.5 |

### 7.4 Algorithm Steps

1. **Filter** — Server, microphone, rank range (from filters)
2. **Score** — Compute score for each candidate
3. **Sort** — Descending by score
4. **Return** — Top N (e.g., 10) candidates

### 7.5 Quick Match vs Scheduled Match

- **Quick Match:** Run algorithm on-demand with requester’s filters.
- **Scheduled Match:** Run when browsing sessions; filter by `lanes_needed`, `min_rank_tier`, `scheduled_at`.

---

## 8. Reputation System Logic

### 8.1 Rating Types

| Type | Effect |
|------|--------|
| good_teammate | +1 positive |
| good_communication | +1 positive |
| toxic | -2 (strong negative) |
| afk | -2 (strong negative) |

### 8.2 Score Calculation

**Running average (MVP approach):**

```
new_reputation = (old_reputation * rating_count + points_from_new_rating) / (rating_count + 1)
```

**Point mapping:**
- `good_teammate` → +0.5
- `good_communication` → +0.5
- `toxic` → -1.0
- `afk` → -1.0

Clamp result to [0, 5].

**Alternative (weighted):** Recent ratings weigh more; MVP can use simple average first.

### 8.3 When to Update

- **Trigger:** After a new row in `ratings`
- **Mechanism:** Supabase Trigger or Edge Function
- **Update:** `profiles.reputation_score`, `profiles.rating_count`

### 8.4 Usage in Matchmaking

- Reputation score is a factor in the matchmaking algorithm (see §7.3).
- Optionally filter out users below a threshold (e.g., &lt; 2.0) for “strict” mode in future.

---

## 9. MVP Development Plan

### Phase 1: Foundation (Weeks 1–2)

| Task | Deliverables |
|------|--------------|
| Project setup | Flutter project, folder structure, packages |
| Supabase project | Auth providers, database schema |
| App shell | Bottom nav, routing, theme (dark gaming) |
| Auth flow | Login (Google, Discord, Email), redirect to profile setup |

### Phase 2: Profile (Week 2–3)

| Task | Deliverables |
|------|--------------|
| Profile creation | Form for summoner, server, lane, playstyle, mic |
| Riot API integration | Edge function or client call to fetch rank, winrate, champions |
| Profile display | Profile page showing all fields |

### Phase 3: Quick Matchmaking (Weeks 3–4)

| Task | Deliverables |
|------|--------------|
| Matchmaking service | Algorithm implementation (server or client) |
| Quick Match UI | Filters screen, results list, Accept/Skip |
| Match lobby | Simple lobby when both accept |
| Realtime | Optional: queue status via Supabase Realtime |

### Phase 4: Scheduled Matchmaking (Week 4–5)

| Task | Deliverables |
|------|--------------|
| Create session | Form: time, mode, lanes needed, rank, server |
| Browse sessions | List, filters |
| Join session | Add participant, show in lobby |

### Phase 5: Teams (Week 5–6)

| Task | Deliverables |
|------|--------------|
| Create team | Name, server, roles |
| Fill roles | Invite/join by role |
| Team detail | Roster view |

### Phase 6: Tournaments (Week 6–7)

| Task | Deliverables |
|------|--------------|
| Tournament CRUD | Create tournament, 16-team bracket |
| Registration | Teams register |
| Bracket UI | Quarter / Semi / Final display |
| Winner badge | Badge on profile for tournament winners |

### Phase 7: Reputation (Week 7–8)

| Task | Deliverables |
|------|--------------|
| Rating UI | Post-match rating screen |
| Reputation calc | Trigger/function to update score |
| Display | Reputation on profile and matchmaking |

### Phase 8: Polish (Week 8–9)

| Task | Deliverables |
|------|--------------|
| Testing | Manual E2E, edge cases |
| Performance | Caching, lazy loading |
| UX | Loading states, error handling |
| Release prep | App store assets, privacy policy |

---

## 10. Future Features

| Feature | Description |
|---------|-------------|
| In-app chat | Per-match or per-team chat |
| Voice chat | Integrate Discord/other for voice |
| Multi-game support | Extend to other games (separate profiles) |
| Push notifications | Match found, session starting, invites |
| OP.GG deep link | Link to OP.GG profile from app |
| Advanced matchmaking | Playstyle preference, champion synergy |
| Clash integration | Pull Clash schedule from Riot |
| Leaderboards | Top reputation, most matches |
| Premium tier | Ad-free, priority matchmaking, custom badges |

---

## Appendix A: Design Guidelines (UI)

- **Theme:** Dark mode primary. Dark navy/charcoal background (#0D1117, #161B22).
- **Accent:** League-inspired gold/amber (#C89B3C, #F0E6D2).
- **Typography:** Clean sans-serif (e.g., Inter, Poppins).
- **Minimal:** Few buttons per screen, clear CTAs.
- **Icons:** Lane icons, rank icons, simple status indicators.

---

## Appendix B: Duo vs Full Team Decision

For MVP, the architecture supports **both**:

- **Quick Match** — Optimized for duo (1-on-1 match)
- **Scheduled Match** — Can be duo or full 5-stack
- **Team Creation** — Full 5 roles for Clash/Tournament

Recommendation: **Start with duo-focused Quick Match** for simplicity, then expand to full team in Scheduled and Team flows. The schema already supports both.

---

*End of Architecture Document*
