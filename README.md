# 🏏 CricketLive - Live Cricket Scorecard Platform

A fully functional live cricket scorecard platform built with **Hono + Cloudflare Pages + D1 Database**, similar to Cricbuzz with complete admin control.

## 🌐 Live URL
- **Application**: http://localhost:5173/
- **Admin Panel**:http://localhost:5173/admin
- **API**: https://3000-i0v5u60xi7iv446o8105v-cc2fbc16.sandbox.novita.ai/api

## 🔐 Admin Credentials
- **Username**: `admin`
- **Password**: `Admin@123`

## ✅ Completed Features

### Frontend Pages
| Page | URL | Description |
|------|-----|-------------|
| Home | `/` | Live, Upcoming, Completed matches |
| Match Detail | `/match/:id` | Full scorecard, commentary, FOW |
| Teams | `/teams` | All team listings |
| Team Profile | `/team/:id` | Squad, player list, stats |
| Player Profile | `/player/:id` | Career stats, recent performances |
| Points Table | `/points-table` | Tournament standings |
| Admin Panel | `/admin` | Full match management |

### Admin Panel Sections
- **Dashboard** — Stats overview, quick actions, live match control
- **Match Management** — Create/edit/delete matches, change status
- **Live Scoring** — Ball-by-ball entry with real-time updates
- **Team Management** — Add/edit/delete teams
- **Player Management** — Add/edit/delete players with career stats
- **Tournament Management** — Create/edit tournaments  
- **Points Table** — Manage standings per tournament

### Backend API Routes
```
GET  /api/matches               - All matches (filter by status/tournament)
GET  /api/matches/:id           - Single match
GET  /api/matches/:id/innings   - Match innings
GET  /api/matches/:id/scorecard/:inningsId - Full scorecard
GET  /api/matches/:id/commentary - Ball-by-ball commentary
GET  /api/matches/:id/state     - Live match state (striker/bowler)

POST /api/matches               - Create match (admin)
PUT  /api/matches/:id           - Update match (admin)
DELETE /api/matches/:id         - Delete match (admin)
POST /api/matches/:id/ball      - Record ball (admin - live scoring)
POST /api/matches/:id/innings/init - Initialize innings (admin)
POST /api/matches/:id/state     - Update match state (admin)

GET  /api/teams                 - All teams
GET  /api/teams/:id             - Team + squad
POST /api/teams                 - Create team (admin)
PUT  /api/teams/:id             - Update team (admin)
DELETE /api/teams/:id           - Delete team (admin)

GET  /api/players               - All players
GET  /api/players/:id           - Player + stats
POST /api/players               - Create player (admin)
PUT  /api/players/:id           - Update player (admin)

GET  /api/tournaments           - All tournaments
GET  /api/tournaments/:id/points - Points table
POST /api/auth/login            - Admin login
GET  /api/auth/verify           - Verify JWT token
```

## 🗃️ Database Schema (Cloudflare D1)

### Tables
| Table | Description |
|-------|-------------|
| `admins` | Admin users with hashed passwords |
| `teams` | Cricket teams |
| `players` | Players with career stats |
| `tournaments` | Tournament/series |
| `matches` | Match records |
| `innings` | Per-innings data |
| `batting_scorecards` | Batting scorecard entries |
| `bowling_scorecards` | Bowling scorecard entries |
| `ball_commentary` | Ball-by-ball commentary |
| `fall_of_wickets` | Fall of wickets tracking |
| `points_table` | Tournament standings |
| `match_state` | Live match state (striker/bowler) |

## 🚀 Technical Stack
- **Backend**: Hono v4 (Cloudflare Workers)
- **Frontend**: Vanilla JS SPA + Tailwind CSS (CDN)
- **Database**: Cloudflare D1 (SQLite)
- **Auth**: Custom JWT (Web Crypto API - Cloudflare compatible)
- **Build**: Vite + @hono/vite-build
- **Deploy**: Cloudflare Pages

## ⚡ Live Scoring System
The live scoring engine (`POST /api/matches/:id/ball`) automatically:
- Updates innings totals (runs, wickets, overs)
- Calculates current run rate (CRR)
- Calculates required run rate (RRR) when chasing
- Updates batting scorecard (runs, balls, 4s, 6s, strike rate)
- Updates bowling scorecard (overs, runs, wickets, economy)
- Handles extras (wide, no-ball, bye, leg-bye)
- Records fall of wickets
- Auto-generates commentary
- Updates match state (striker/bowler tracking)
- Handles strike changes

## 🔄 Real-Time Updates
- **Home page**: Auto-refreshes live match cards every 15 seconds
- **Match detail**: Auto-refreshes every 8 seconds for live matches
- **Admin live scoring**: Refreshes panel after each ball entry

## 📱 Responsive Design
- Mobile-first design
- Collapsible mobile navigation
- Dark mode throughout
- Optimized tables for small screens

## 🛠️ Development Commands
```bash
npm run build              # Build project
npm run db:migrate:local   # Apply DB migrations locally  
npm run db:seed            # Seed sample data
npm run db:reset           # Reset local DB and reseed

# Start dev server
pm2 start ecosystem.config.cjs
pm2 logs cricket-scorecard --nostream
pm2 restart cricket-scorecard
```

## 📊 Pre-loaded Sample Data
- 8 international cricket teams (IND, AUS, ENG, PAK, SA, NZ, WI, BAN)
- 12 real players with career stats
- 3 matches (1 live, 1 upcoming, 1 completed)
- 3 tournaments (IPL 2025, ICC CT 2025, WTC 2025)
- Full innings data with batting/bowling scorecards
- Ball-by-ball commentary
- Points table entries

## 🔐 Security
- JWT tokens with 7-day expiry
- Web Crypto API for password hashing (SHA-256 + salt)
- Protected admin routes via middleware
- CORS configured for API routes
