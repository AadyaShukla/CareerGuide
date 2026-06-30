# CareerGraph AI - Career Intelligence Platform

An AI-powered career intelligence platform that helps students and professionals discover career paths, identify skill gaps, build targeted projects, find referrals, prepare for interviews, and connect with opportunities.

## 🎯 Features

### Core Features
- **Resume Analysis**: AI-powered resume parsing, ATS score calculation, and improvement suggestions
- **CareerBot AI**: Multi-agent AI assistant for personalized career guidance
- **Learning Roadmap**: Personalized skill development paths with milestones and resources
- **Job Matcher**: Match your skills with job opportunities and identify gaps
- **Interview Practice**: Mock interviews with feedback and scoring
- **Networking**: Alumni discovery and referral path suggestions
- **Skill Gap Analysis**: Identify missing skills for your target role

### AI Agents
- **Resume Agent**: Resume analysis and optimization
- **Job Agent**: Job matching and opportunity recommendations
- **Learning Agent**: Personalized roadmap creation
- **Interview Agent**: Mock interview practice and evaluation
- **Networking Agent**: Alumni discovery and referral suggestions

## 🏗️ Architecture

### Backend Stack
- **Framework**: Flask with SQLAlchemy ORM
- **Database**: PostgreSQL (with option for Neo4j for networking)
- **Authentication**: JWT tokens
- **AI/ML**: Gemini API, OpenAI API, LangChain
- **Vector Database**: FAISS or ChromaDB

### Frontend Stack
- **Framework**: React 18 with Vite
- **Styling**: Tailwind CSS
- **State Management**: Zustand
- **HTTP Client**: Axios
- **Icons**: Lucide React

## 📦 Project Structure

```
careergGuide/
├── backend/
│   ├── app/
│   │   ├── __init__.py
│   │   ├── config.py          # Configuration management
│   │   ├── database.py        # SQLAlchemy models
│   │   └── main.py            # Flask app and API routes
│   ├── run.py                 # Entry point
│   ├── requirements.txt       # Python dependencies
│   └── .env                   # Environment variables
│
└── frontend/
    ├── src/
    │   ├── pages/             # Page components
    │   ├── components/        # Reusable components
    │   ├── api/               # API client
    │   ├── store/             # Zustand store
    │   ├── App.jsx            # Main app component
    │   ├── main.jsx           # Entry point
    │   └── index.css          # Tailwind styles
    ├── package.json
    ├── vite.config.js
    ├── tailwind.config.js
    └── .env                   # Environment variables
```

## 🚀 Quick Start

### Prerequisites
- Python 3.8+
- Node.js 16+
- PostgreSQL 12+
- Git

### Backend Setup

1. **Clone and navigate**:
```bash
cd backend
```

2. **Create virtual environment**:
```bash
python -m venv venv
source venv/Scripts/activate  # On Windows
# or
source venv/bin/activate      # On macOS/Linux
```

3. **Install dependencies**:
```bash
pip install -r requirements_new.txt
```

4. **Setup environment**:
```bash
cp .env.example .env
# Edit .env with your configuration
```

5. **Initialize database**:
```bash
flask db upgrade
```

6. **Run backend**:
```bash
python run.py
```

Backend will be available at `http://localhost:5000/api`

### Frontend Setup

1. **Navigate to frontend**:
```bash
cd frontend
```

2. **Install dependencies**:
```bash
npm install
```

3. **Setup environment**:
```bash
cp .env.example .env
# Edit .env if needed
```

4. **Run development server**:
```bash
npm run dev
```

Frontend will be available at `http://localhost:3000`

## 🔧 Configuration

### Backend Configuration (.env)
```env
FLASK_ENV=development
JWT_SECRET_KEY=your-secret-key
DATABASE_URL=postgresql://user:password@localhost:5432/careergraph
GEMINI_API_KEY=your-gemini-key
OPENAI_API_KEY=your-openai-key
NEO4J_URI=bolt://localhost:7687
```

### Frontend Configuration (.env)
```env
VITE_API_URL=http://localhost:5000/api
```

## 📚 API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login user

### User
- `GET /api/user/profile` - Get user profile
- `PUT /api/user/profile` - Update user profile

### Resume
- `POST /api/resume/upload` - Upload resume
- `GET /api/resume/analysis` - Get resume analysis

### Chat
- `POST /api/chat` - Send message to AI
- `GET /api/chat/history` - Get chat history

### Learning
- `POST /api/roadmap/generate` - Generate learning roadmap
- `GET /api/roadmap/<id>` - Get specific roadmap

### Jobs
- `GET /api/jobs/match` - Get job matches
- `POST /api/jobs/analyze` - Analyze job match

### Interview
- `POST /api/interview/start` - Start interview
- `POST /api/interview/<id>/submit` - Submit answer
- `POST /api/interview/<id>/complete` - Complete interview

## 🗄️ Database Models

### User
- Profile information
- Skills and interests
- Assessment scores
- Social profiles

### Resume
- File storage
- Parsed information
- ATS score
- Skill gaps

### ChatMessage
- Conversation history
- Agent type
- Context information

### LearningRoadmap
- Target role
- Skills to learn
- Projects
- Resources and milestones

### JobMatch
- Job details
- Match score
- Skill gaps

### InterviewSession
- Interview type and difficulty
- Questions and answers
- Feedback and score

## 🚢 Deployment

### Docker Deployment

1. **Build containers**:
```bash
docker build -t careergraph-backend ./backend
docker build -t careergraph-frontend ./frontend
```

2. **Run with Docker Compose**:
```bash
docker-compose up -d
```

### AWS Deployment

1. **Backend**: Deploy Flask app to AWS Elastic Beanstalk or EC2
2. **Frontend**: Deploy to S3 + CloudFront
3. **Database**: Use RDS for PostgreSQL
4. **File Storage**: Use S3 for resume uploads

## 📖 Usage Examples

### Register a User
```bash
curl -X POST http://localhost:5000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "user@example.com",
    "password": "password123",
    "username": "user",
    "full_name": "John Doe"
  }'
```

### Chat with AI
```bash
curl -X POST http://localhost:5000/api/chat \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "query": "What skills should I learn for backend engineering?",
    "agent_type": "learning"
  }'
```

## 🔐 Security

- JWT authentication for API
- Password hashing with Werkzeug
- CORS configuration
- Environment variables for sensitive data
- HTTPS for production

## 📝 Development Guidelines

1. **Backend**:
   - Use Flask blueprints for modularity
   - Follow PEP 8 style guide
   - Write tests for API endpoints
   - Document complex functions

2. **Frontend**:
   - Use functional components with hooks
   - Keep components small and reusable
   - Use Zustand for state management
   - Follow ESLint rules

## 🤝 Contributing

1. Fork the repository
2. Create feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit changes (`git commit -m 'Add AmazingFeature'`)
4. Push to branch (`git push origin feature/AmazingFeature`)
5. Open Pull Request

## 📄 License

This project is licensed under the MIT License - see LICENSE file for details.

## 🎓 Future Enhancements

- [ ] Real-time notifications
- [ ] Video interview recording
- [ ] LinkedIn profile auto-fill
- [ ] GitHub profile analysis
- [ ] Resume template builder
- [ ] Skill marketplace
- [ ] Referral rewards system
- [ ] Mobile app (React Native)
- [ ] Advanced analytics dashboard
- [ ] Integration with job boards

## 📞 Support

For issues and questions:
- Create an issue on GitHub
- Email: support@careergraph.com
- Check documentation at: https://docs.careergraph.com

## 🙏 Acknowledgments

- Flask and SQLAlchemy for backend
- React and Tailwind CSS for frontend
- Gemini and OpenAI for AI capabilities
- Neo4j for graph database (networking)

---

**Made with ❤️ to help you achieve your career goals**
