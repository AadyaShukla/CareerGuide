# CareerGraph AI - Setup Guide

## 🎯 Overview

This guide will help you set up the complete CareerGraph AI platform locally for development and testing.

## 📋 Prerequisites

Make sure you have the following installed:

1. **Python 3.8+**
   ```bash
   python --version
   ```

2. **Node.js 16+**
   ```bash
   node --version
   npm --version
   ```

3. **PostgreSQL 12+**
   ```bash
   psql --version
   ```

4. **Git**
   ```bash
   git --version
   ```

## 🔧 Step-by-Step Setup

### Step 1: Backend Setup

#### 1.1 Navigate to Backend Directory
```bash
cd backend
```

#### 1.2 Create Virtual Environment
```bash
# On Windows
python -m venv venv
venv\Scripts\activate

# On macOS/Linux
python3 -m venv venv
source venv/bin/activate
```

#### 1.3 Install Dependencies
```bash
pip install -r requirements_new.txt
```

#### 1.4 Configure Environment Variables
Create a `.env` file in the `backend` directory:

```env
# Flask Configuration
FLASK_ENV=development
FLASK_DEBUG=True

# Database
DATABASE_URL=postgresql://postgres:postgres@localhost:5432/careergraph

# JWT
JWT_SECRET_KEY=your-super-secret-key-change-this-in-production

# API Keys (optional, for future AI features)
GEMINI_API_KEY=your-gemini-api-key
OPENAI_API_KEY=your-openai-api-key

# Neo4j (optional, for networking features)
NEO4J_URI=bolt://localhost:7687
NEO4J_USER=neo4j
NEO4J_PASSWORD=password

# CORS
CORS_ORIGINS=http://localhost:3000

# File Upload
MAX_CONTENT_LENGTH=16777216
```

#### 1.5 Create Database
```bash
createdb -U postgres careergraph
```

#### 1.6 Initialize Database
```bash
# With Flask-Migrate
flask db upgrade

# Or manually with SQLAlchemy
python -c "from app.main import create_app; app = create_app(); app.app_context().push(); from app.database import db; db.create_all()"
```

#### 1.7 Run Backend Server
```bash
python run.py
```

You should see:
```
 * Running on http://0.0.0.0:5000
```

### Step 2: Frontend Setup

#### 2.1 Navigate to Frontend Directory
```bash
cd frontend
```

#### 2.2 Install Dependencies
```bash
npm install
```

#### 2.3 Configure Environment
Create a `.env` file in the `frontend` directory:

```env
VITE_API_URL=http://localhost:5000/api
```

#### 2.4 Run Development Server
```bash
npm run dev
```

You should see:
```
VITE v5.0.0  ready in xxx ms

➜  Local:   http://localhost:5000
```

### Step 3: Test the Application

1. Open your browser and navigate to `http://localhost:3000`
2. You should see the CareerGraph login page

## 🧪 Testing the API

### 1. Register a User
```bash
curl -X POST http://localhost:5000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com",
    "password": "password123",
    "username": "testuser",
    "full_name": "Test User"
  }'
```

Response:
```json
{
  "message": "User created successfully",
  "user": {
    "id": "uuid",
    "email": "test@example.com",
    "username": "testuser"
  },
  "access_token": "eyJ0eXAiOiJKV1QiLCJhbGc..."
}
```

### 2. Login
```bash
curl -X POST http://localhost:5000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com",
    "password": "password123"
  }'
```

### 3. Get User Profile (replace TOKEN with actual token)
```bash
curl -X GET http://localhost:5000/api/user/profile \
  -H "Authorization: Bearer TOKEN"
```

### 4. Chat with AI
```bash
curl -X POST http://localhost:5000/api/chat \
  -H "Authorization: Bearer TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "query": "What skills should I learn for backend engineering?",
    "agent_type": "learning"
  }'
```

## 🐳 Docker Setup (Alternative)

If you prefer using Docker:

### 1. Install Docker
Download from [docker.com](https://www.docker.com/products/docker-desktop)

### 2. Run with Docker Compose
```bash
docker-compose up -d
```

This will start:
- PostgreSQL on port 5432
- Backend API on port 5000
- Frontend on port 3000
- Neo4j (optional) on port 7474

### 3. View Logs
```bash
docker-compose logs -f backend
docker-compose logs -f frontend
```

### 4. Stop Containers
```bash
docker-compose down
```

## 📂 Project Structure

```
careergGuide/
├── backend/
│   ├── app/
│   │   ├── __init__.py
│   │   ├── config.py          # Configuration
│   │   ├── database.py        # Database models
│   │   └── main.py            # Flask app & routes
│   ├── uploads/               # Uploaded files
│   ├── run.py                 # Entry point
│   ├── requirements_new.txt   # Dependencies
│   ├── Dockerfile             # Docker config
│   └── .env                   # Environment variables
│
├── frontend/
│   ├── src/
│   │   ├── pages/             # Page components
│   │   ├── components/        # Reusable components
│   │   ├── api/               # API client
│   │   ├── store/             # State management
│   │   ├── App.jsx            # Main component
│   │   ├── main.jsx           # Entry point
│   │   └── App.css            # Global styles
│   ├── index.html             # HTML template
│   ├── package.json           # Dependencies
│   ├── vite.config.js         # Vite config
│   ├── tailwind.config.js     # Tailwind config
│   ├── Dockerfile             # Docker config
│   └── .env                   # Environment variables
│
├── docker-compose.yml         # Docker Compose config
└── README.md                  # Documentation
```

## 🔑 Key Components

### Backend (Flask)

**Routes:**
- `/api/auth/*` - Authentication (register, login)
- `/api/user/*` - User profile management
- `/api/resume/*` - Resume upload and analysis
- `/api/chat` - AI chat interface
- `/api/roadmap/*` - Learning roadmap generation
- `/api/jobs/*` - Job matching
- `/api/interview/*` - Interview practice

**Database Models:**
- `User` - User accounts and profile info
- `Resume` - Resume data and analysis
- `ChatMessage` - Chat history
- `LearningRoadmap` - Skill development paths
- `JobMatch` - Job matching results
- `InterviewSession` - Interview practice sessions

### Frontend (React)

**Pages:**
- `Dashboard` - Main dashboard with stats
- `Chat` - AI career assistant
- `ResumeAnalyzer` - Resume upload and analysis
- `LearningRoadmap` - Skill development paths
- `JobMatcher` - Job matching and opportunities
- `InterviewPractice` - Mock interview practice
- `Profile` - User profile settings
- `Login/Register` - Authentication

**State Management:**
- `useAuthStore` - Authentication and user data
- `useCareerStore` - Career-related data

## 🐛 Troubleshooting

### Backend Issues

**Issue: "ModuleNotFoundError: No module named 'flask'"**
```bash
# Solution: Activate virtual environment and reinstall
source venv/bin/activate  # On macOS/Linux
pip install -r requirements_new.txt
```

**Issue: "psycopg2 error" or database connection fails**
```bash
# Solution: Ensure PostgreSQL is running
# On Windows: Start PostgreSQL service
# On macOS: brew services start postgresql
# On Linux: sudo service postgresql start
```

**Issue: Port 5000 already in use**
```bash
# Solution: Use a different port
export FLASK_ENV=development
export FLASK_DEBUG=True
python run.py --port 5001
```

### Frontend Issues

**Issue: "Cannot find module 'react'"**
```bash
# Solution: Install dependencies
npm install
```

**Issue: "Port 3000 already in use"**
```bash
# Solution: Use a different port
npm run dev -- --port 3001
```

**Issue: API connection fails**
```bash
# Solution: Check VITE_API_URL in .env
# Should be: VITE_API_URL=http://localhost:5000/api
```

## 🚀 Next Steps

1. **Customize**: Modify colors, layout, and branding
2. **Integrate APIs**: Add Gemini/OpenAI API keys for AI features
3. **Database**: Set up PostgreSQL for production
4. **Deployment**: Deploy to AWS, Heroku, or your preferred platform
5. **Testing**: Add unit and integration tests

## 📚 Resources

- [Flask Documentation](https://flask.palletsprojects.com/)
- [React Documentation](https://react.dev/)
- [Tailwind CSS](https://tailwindcss.com/)
- [Vite Documentation](https://vitejs.dev/)
- [PostgreSQL Documentation](https://www.postgresql.org/docs/)

## 💡 Tips

1. Keep backend and frontend running in separate terminals
2. Check console logs for debugging
3. Use DevTools (F12) in browser for frontend debugging
4. Test API endpoints with Postman or curl
5. Monitor database with pgAdmin or similar tools

## 🆘 Getting Help

- Check the README.md for more information
- Review API documentation
- Check backend/frontend console logs
- Search GitHub issues for similar problems

---

**Happy coding! 🎉**
