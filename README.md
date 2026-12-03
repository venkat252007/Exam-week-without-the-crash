# 🎓 Exam Week Without the Crash

A full-stack student wellness and exam management platform built with **Next.js 14**, **Supabase**, and **Tailwind CSS**.

---

## ✨ Features

| Feature | Description |
|---------|-------------|
| 🔐 Auth | Student & admin registration, login, role-based access |
| 📅 Personalized Timetable | Generated from 10 preference questions — never fixed |
| 📊 Dashboard | Today's schedule, progress, reminders, quick access |
| 📝 Revision Planner | Track subjects, topics, exam dates, completion |
| ☕ Study Breaks | Customizable break timer with wellness reminders |
| 🌙 Sleep Tracker | Log sleep/wake times, quality, 14-day history |
| 💜 Peer Check-In | Daily mood tracking with support options |
| 🤝 Find Study Buddy | 3-step flow to connect with nearby students |
| 🗺️ Interactive Map | OpenStreetMap + Leaflet with privacy-safe markers |
| 💬 Messages | Real-time friend-only chat with quick messages |
| 👥 Study Groups | Create/join groups with capacity tracking |
| 👤 Profile | Edit personal info, upload avatar |
| ⚙️ Settings | Notification toggles, privacy controls, password change |
| 🛡️ Admin Dashboard | Manage students, groups, reports |

---

## 🚀 Setup Instructions

### 1. Prerequisites
- Node.js 18+ installed
- A free [Supabase](https://supabase.com) project

### 2. Clone & install
```bash
cd exam-week-app
npm install
```

### 3. Create `.env.local`
Copy the example and fill in your Supabase credentials:
```bash
copy .env.local.example .env.local
```

Edit `.env.local`:
```
NEXT_PUBLIC_SUPABASE_URL=https://YOUR-PROJECT.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=your-anon-key-here
```

You'll find these in your Supabase dashboard → Settings → API.

### 4. Run the SQL migration
1. Go to your Supabase dashboard → **SQL Editor**
2. Paste the entire contents of `supabase/migrations/001_initial_schema.sql`
3. Click **Run**

### 5. Create Storage Bucket
1. Go to Supabase → **Storage**
2. Create a new bucket named `avatars`
3. Set it to **Public**

### 6. Run the app
```bash
npm run dev
```
Opens at `http://localhost:3000`

To access from another device on your network:
```
http://YOUR-IP:3000
```

### 7. Create an Admin
After registering a user, run this in Supabase SQL Editor:
```sql
UPDATE profiles SET role = 'admin' WHERE email = 'your-email@example.com';
```
Then visit `/admin`.

---

## 📁 Project Structure
```
src/
├── app/
│   ├── (auth)/          Login & Register
│   ├── (dashboard)/     All student pages (12 pages)
│   ├── admin/           Admin dashboard
│   ├── api/             Backend API routes
│   └── auth/callback/   Supabase auth callback
├── components/          Reusable UI components
├── lib/                 Supabase clients & utilities
└── middleware.ts        Auth middleware
```

---

## 🗄️ Database (16 tables)
profiles · location_preferences · timetable_preferences · subjects · study_sessions · sleep_records · mood_checkins · friend_requests · friendships · messages · study_groups · group_memberships · notifications · notification_preferences · reports · blocks

---

## 🔒 Privacy
- Locations are **approximate only** (~500m random offset)
- Only opted-in, online students appear on the map
- Messages are friends-only (enforced by RLS)
- Phone numbers and emails are never exposed
- Students can disable discovery anytime

---

## 🌐 Deployment (Vercel)
1. Push to GitHub
2. Import into [Vercel](https://vercel.com)
3. Add environment variables
4. Deploy!
