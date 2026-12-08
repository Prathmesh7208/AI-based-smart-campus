# AI-Based Student Entry Management System
### Computer Vision & Deep Learning Smart Campus Security & Attendance Solution

A modern, full-stack smart-campus access management and digital attendance platform built with **React**, **Django REST Framework**, and **OpenCV / Deep Learning**.

---

## 🏗️ Architecture & Technology Stack

| Layer | Technology | Description |
|---|---|---|
| **Frontend** | **React 18, Vite, Tailwind CSS** | Decoupled modern SPA with Lucide icons, responsive layout, and WebRTC live camera streaming. |
| **Backend** | **Python 3.11, Django 5.2, DRF** | REST API endpoints, relational ORM, CORS middleware, rule evaluation engine, and transaction logs. |
| **Database** | **SQLite (Django ORM)** | Relational schema with migrations, foreign keys, indexes, and parameterized queries. |
| **Computer Vision** | **OpenCV 4.x** | Haar cascade face detection, facial crop normalization, illumination-invariant spatial-gradient embeddings, and cosine similarity matching. |
| **Object Detection** | **Ultralytics YOLO Hooks** | Configurable weights hook for college uniform and student ID lanyard detection. |
| **Simulation** | **Software Smart Gate** | Realistic turnstile animation with mechanical barrier swinging, auto-lock countdown, LED light, and audio feedback. |

---

## 📁 Project Structure

```
AI_driven_smart_campus/
├── backend/
│   ├── manage.py
│   ├── campus_backend/          # Django project settings, URLs, WSGI, ASGI
│   ├── core/                    # Django app (Models, Views, Serializers, URLs, Tests)
│   ├── ai_engine/               # CV pipeline (Detection, Recognition, Uniform, ID Card, Verification)
│   ├── media/                   # Uploaded student face photos
│   └── requirements.txt
│
├── frontend/
│   ├── package.json
│   ├── vite.config.js
│   ├── tailwind.config.js
│   ├── index.html
│   └── src/
│       ├── App.jsx              # Router & layout
│       ├── api.js               # Axios REST API client
│       ├── components/          # Sidebar, Navbar, SmartGateVisual, StatCard
│       └── pages/               # Dashboard, VerifyEntry, Students, Attendance, EntryLogs, Settings
│
└── docs/
    ├── SRS.md                   # Software Requirements Specification
    ├── PRD.md                   # Product Requirements Document
    ├── ARCHITECTURE.md          # Architectural Diagram & Decision Flows
    └── TESTING.md               # Automated and Manual Testing Guide
```

---

## 🚀 How to Run the Application

### 1. Prerequisites
- **Python 3.10+** (Python 3.11 installed)
- **Node.js v18+ & npm**

---

### 2. Launch the Django Backend
Open a terminal in the root folder:

```powershell
# Navigate to backend
cd backend

# Run database migrations
python manage.py migrate

# (Optional) Seed demo student profiles
python manage.py shell -c "from core.models import Student; print('Students count:', Student.objects.count())"

# Start Django development server on port 8000
python manage.py runserver 0.0.0.0:8000
```
*Backend API will run at:* `http://127.0.0.1:8000/api/`  
*Default Django Admin:* `http://127.0.0.1:8000/admin/` (`admin` / `admin123`)

---

### 3. Launch the React Frontend
Open a second terminal:

```powershell
# Navigate to frontend
cd frontend

# Install dependencies (already prepared)
npm run dev
```
*Frontend web application will run at:* `http://localhost:3000/`

---

## 🧪 Running Automated Tests

Run the complete Django backend automated test suite:

```powershell
cd backend
python manage.py test core
```

Covers:
- Student profile creation & duplicate ID rejection
- Attendance recording & 10-minute cooldown duplicate prevention
- AI Verification Engine: unknown identity access denial & inactive student denial
- REST API endpoints (`/api/dashboard-stats/`, `/api/settings/`, `/api/verify-entry/`, etc.)

---

## 🔑 Key Verification Rules & Security Policy

1. **Facial Identification**: Matches incoming face against registered students. Unknown faces strictly return `ACCESS DENIED` (never assigned to nearest student if below threshold).
2. **Deactivated Students**: If a student is flagged as inactive by administration, entry is denied immediately.
3. **Uniform Compliance**: Configurable via `Settings`. If custom weights are not configured, status is truthfully reported as `unverified` per campus policy.
4. **Attendance Cooldown**: If a verified student remains in front of the camera, subsequent frames do not spam duplicate attendance entries.
5. **Software Smart Gate**: Visual barrier unlocks, rotates open on `ACCESS GRANTED`, sounds a chime, and counts down to auto-relock.

---

## 👥 Contributors & Academic Acknowledgments
Developed for **BE Final Year Engineering Project** demonstration.

