# CareerGraph AI - API Documentation

## 📡 Base URL
```
http://localhost:5000/api
```

## 🔐 Authentication
All endpoints (except auth) require JWT token in the Authorization header:
```
Authorization: Bearer <your_token>
```

---

## 🔑 Authentication Endpoints

### Register User
**POST** `/auth/register`

Register a new user account.

**Request Body:**
```json
{
  "email": "user@example.com",
  "password": "securePassword123",
  "username": "username",
  "full_name": "John Doe"
}
```

**Response (201):**
```json
{
  "message": "User created successfully",
  "user": {
    "id": "550e8400-e29b-41d4-a716-446655440000",
    "email": "user@example.com",
    "username": "username"
  },
  "access_token": "eyJ0eXAiOiJKV1QiLCJhbGc..."
}
```

---

### Login User
**POST** `/auth/login`

Login with email and password.

**Request Body:**
```json
{
  "email": "user@example.com",
  "password": "securePassword123"
}
```

**Response (200):**
```json
{
  "message": "Login successful",
  "user": {
    "id": "550e8400-e29b-41d4-a716-446655440000",
    "email": "user@example.com",
    "username": "username",
    "full_name": "John Doe"
  },
  "access_token": "eyJ0eXAiOiJKV1QiLCJhbGc..."
}
```

---

## 👤 User Endpoints

### Get User Profile
**GET** `/user/profile`

Retrieve current user's profile information.

**Headers:**
```
Authorization: Bearer <token>
```

**Response (200):**
```json
{
  "id": "550e8400-e29b-41d4-a716-446655440000",
  "email": "user@example.com",
  "username": "username",
  "full_name": "John Doe",
  "bio": "Passionate about backend engineering",
  "github_profile": "https://github.com/johndoe",
  "linkedin_profile": "https://linkedin.com/in/johndoe",
  "skills": ["Python", "JavaScript", "Docker"],
  "interests": ["Backend", "DevOps"],
  "experience_level": "mid",
  "career_readiness_score": 75.5,
  "job_match_score": 82.3
}
```

---

### Update User Profile
**PUT** `/user/profile`

Update user profile information.

**Headers:**
```
Authorization: Bearer <token>
Content-Type: application/json
```

**Request Body:**
```json
{
  "full_name": "John Doe",
  "bio": "Senior Backend Engineer",
  "github_profile": "https://github.com/johndoe",
  "linkedin_profile": "https://linkedin.com/in/johndoe",
  "skills": ["Python", "JavaScript", "Docker", "Kubernetes"],
  "interests": ["Backend", "DevOps", "System Design"],
  "experience_level": "senior"
}
```

**Response (200):**
```json
{
  "message": "Profile updated successfully",
  "user": {
    "id": "550e8400-e29b-41d4-a716-446655440000",
    "full_name": "John Doe",
    "skills": ["Python", "JavaScript", "Docker", "Kubernetes"]
  }
}
```

---

## 📄 Resume Endpoints

### Upload Resume
**POST** `/resume/upload`

Upload a resume file for analysis.

**Headers:**
```
Authorization: Bearer <token>
Content-Type: multipart/form-data
```

**Request:**
```
file: <resume.pdf>
```

**Response (201):**
```json
{
  "message": "Resume uploaded successfully",
  "resume": {
    "id": "550e8400-e29b-41d4-a716-446655440001",
    "file_url": "/uploads/user_id_resume.pdf",
    "uploaded_at": "2024-01-15T10:30:00"
  }
}
```

---

### Get Resume Analysis
**GET** `/resume/analysis`

Get analysis of uploaded resume.

**Headers:**
```
Authorization: Bearer <token>
```

**Response (200):**
```json
{
  "id": "550e8400-e29b-41d4-a716-446655440001",
  "ats_score": 78.5,
  "skill_gaps": ["Kubernetes", "AWS", "System Design"],
  "improvements": [
    "Add quantifiable achievements to job descriptions",
    "Include technologies and tools used",
    "Add metrics for impact"
  ],
  "extracted_skills": ["Python", "JavaScript", "Docker", "Linux"],
  "experience": [
    {
      "company": "Tech Corp",
      "position": "Backend Engineer",
      "duration": "2020-2023"
    }
  ]
}
```

---

## 💬 Chat Endpoints

### Send Message to AI
**POST** `/chat`

Send a message to CareerBot AI.

**Headers:**
```
Authorization: Bearer <token>
Content-Type: application/json
```

**Request Body:**
```json
{
  "query": "What skills should I learn to become a DevOps engineer?",
  "agent_type": "learning"
}
```

**Available Agent Types:**
- `general` - General career questions
- `resume` - Resume analysis and optimization
- `job` - Job matching and opportunities
- `learning` - Learning path recommendations
- `interview` - Interview preparation
- `networking` - Networking and referrals

**Response (200):**
```json
{
  "message_id": "550e8400-e29b-41d4-a716-446655440002",
  "query": "What skills should I learn to become a DevOps engineer?",
  "response": "To become a DevOps engineer, I recommend learning: 1) Linux/Unix 2) Docker 3) Kubernetes 4) CI/CD tools like Jenkins 5) Infrastructure as Code...",
  "agent_type": "learning",
  "timestamp": "2024-01-15T10:35:00"
}
```

---

### Get Chat History
**GET** `/chat/history`

Retrieve chat history with the AI.

**Headers:**
```
Authorization: Bearer <token>
```

**Response (200):**
```json
{
  "messages": [
    {
      "id": "550e8400-e29b-41d4-a716-446655440002",
      "query": "What skills should I learn?",
      "response": "Based on your profile...",
      "agent_type": "learning",
      "timestamp": "2024-01-15T10:35:00"
    }
  ]
}
```

---

## 🗺️ Learning Roadmap Endpoints

### Generate Learning Roadmap
**POST** `/roadmap/generate`

Generate a personalized learning roadmap.

**Headers:**
```
Authorization: Bearer <token>
Content-Type: application/json
```

**Request Body:**
```json
{
  "target_role": "Senior DevOps Engineer"
}
```

**Response (201):**
```json
{
  "id": "550e8400-e29b-41d4-a716-446655440003",
  "title": "Learning Roadmap: Senior DevOps Engineer",
  "target_role": "Senior DevOps Engineer",
  "skills_to_learn": ["Terraform", "Ansible", "Prometheus", "ELK Stack"],
  "projects": [
    "Build infrastructure as code project",
    "Create monitoring system",
    "Deploy microservices on Kubernetes"
  ],
  "estimated_timeline": "6 months"
}
```

---

### Get Specific Roadmap
**GET** `/roadmap/{roadmapId}`

Get details of a specific learning roadmap.

**Headers:**
```
Authorization: Bearer <token>
```

**Response (200):**
```json
{
  "id": "550e8400-e29b-41d4-a716-446655440003",
  "title": "Learning Roadmap: Senior DevOps Engineer",
  "target_role": "Senior DevOps Engineer",
  "skills_to_learn": ["Terraform", "Ansible", "Prometheus"],
  "projects": ["Build infrastructure project", "Create monitoring system"],
  "resources": [
    {
      "title": "Terraform Documentation",
      "url": "https://terraform.io/docs"
    }
  ],
  "milestones": [
    "Learn Terraform basics",
    "Build first infrastructure",
    "Master Kubernetes deployments"
  ],
  "estimated_timeline": "6 months"
}
```

---

## 💼 Job Matching Endpoints

### Get Job Matches
**GET** `/jobs/match`

Get job opportunities that match user's profile.

**Headers:**
```
Authorization: Bearer <token>
```

**Response (200):**
```json
{
  "matches": [
    {
      "id": "550e8400-e29b-41d4-a716-446655440004",
      "job_title": "Senior Backend Engineer",
      "company": "Tech Company",
      "match_score": 85,
      "skill_gaps": ["Rust", "GraphQL"],
      "gap_count": 2
    },
    {
      "id": "550e8400-e29b-41d4-a716-446655440005",
      "job_title": "DevOps Engineer",
      "company": "Cloud Startup",
      "match_score": 78,
      "skill_gaps": ["Terraform", "AWS Advanced"],
      "gap_count": 2
    }
  ]
}
```

---

### Analyze Job Match
**POST** `/jobs/analyze`

Analyze how well you match a specific job.

**Headers:**
```
Authorization: Bearer <token>
Content-Type: application/json
```

**Request Body:**
```json
{
  "job_title": "Senior Backend Engineer",
  "company": "Tech Company",
  "required_skills": ["Python", "Kubernetes", "AWS", "System Design"]
}
```

**Response (201):**
```json
{
  "job_id": "550e8400-e29b-41d4-a716-446655440006",
  "match_score": 82.5,
  "skill_gaps": ["Kubernetes Advanced", "System Design"]
}
```

---

## 🎤 Interview Practice Endpoints

### Start Interview Session
**POST** `/interview/start`

Start a mock interview session.

**Headers:**
```
Authorization: Bearer <token>
Content-Type: application/json
```

**Request Body:**
```json
{
  "interview_type": "backend",
  "difficulty": "medium"
}
```

**Available Interview Types:**
- `backend` - Backend Engineering
- `frontend` - Frontend Engineering
- `ml` - Machine Learning
- `devops` - DevOps
- `ds` - Data Science
- `general` - General

**Available Difficulties:**
- `easy`
- `medium`
- `hard`

**Response (201):**
```json
{
  "session_id": "550e8400-e29b-41d4-a716-446655440007",
  "questions": [
    "Tell me about yourself",
    "Design a URL shortener system",
    "What are your strengths?"
  ],
  "interview_type": "backend"
}
```

---

### Submit Interview Answer
**POST** `/interview/{sessionId}/submit`

Submit an answer to an interview question.

**Headers:**
```
Authorization: Bearer <token>
Content-Type: application/json
```

**Request Body:**
```json
{
  "answer": "A URL shortener system would require... The architecture would include..."
}
```

**Response (200):**
```json
{
  "message": "Answer submitted",
  "feedback": {
    "score": 8,
    "comment": "Great explanation of the system architecture"
  }
}
```

---

### Complete Interview
**POST** `/interview/{sessionId}/complete`

Complete interview and get results.

**Headers:**
```
Authorization: Bearer <token>
```

**Response (200):**
```json
{
  "session_id": "550e8400-e29b-41d4-a716-446655440007",
  "score": 76.5,
  "feedback": [
    {
      "score": 8,
      "comment": "Great explanation of system architecture"
    },
    {
      "score": 7,
      "comment": "Could have mentioned more edge cases"
    }
  ],
  "completed_at": "2024-01-15T11:00:00"
}
```

---

## ✅ Health Check

### API Health
**GET** `/health`

Check if API is running.

**Response (200):**
```json
{
  "status": "healthy",
  "service": "CareerGraph API"
}
```

---

## 🔍 Error Handling

All errors follow this format:

**400 Bad Request:**
```json
{
  "error": "Missing required fields"
}
```

**401 Unauthorized:**
```json
{
  "error": "Invalid token or missing authorization"
}
```

**404 Not Found:**
```json
{
  "error": "Resource not found"
}
```

**500 Internal Server Error:**
```json
{
  "error": "Internal server error"
}
```

---

## 📝 Status Codes

| Code | Meaning |
|------|---------|
| 200 | OK |
| 201 | Created |
| 400 | Bad Request |
| 401 | Unauthorized |
| 404 | Not Found |
| 500 | Internal Server Error |

---

## 🧪 Testing with cURL

```bash
# Register
curl -X POST http://localhost:5000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{"email":"test@example.com","password":"pass123","username":"testuser","full_name":"Test User"}'

# Login
curl -X POST http://localhost:5000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"test@example.com","password":"pass123"}'

# Get Profile (replace TOKEN)
curl -X GET http://localhost:5000/api/user/profile \
  -H "Authorization: Bearer TOKEN"

# Send Chat Message
curl -X POST http://localhost:5000/api/chat \
  -H "Authorization: Bearer TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"query":"What skills should I learn?","agent_type":"learning"}'
```

---

## 📚 Rate Limiting

Currently, there is no rate limiting implemented. In production, implement rate limiting to prevent abuse:
- 100 requests per minute per IP
- 1000 requests per hour per user

---

## 🔒 Security Notes

1. Always use HTTPS in production
2. Keep JWT_SECRET_KEY secure
3. Never commit `.env` file to version control
4. Validate and sanitize all user inputs
5. Use environment variables for sensitive data
6. Implement CORS properly for your domain

---

## 📞 Support

For API issues or questions:
- Check logs on backend: `docker-compose logs backend`
- Verify database connection
- Ensure all environment variables are set
- Check API endpoint documentation

---

**Last Updated:** January 2024
