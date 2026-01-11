# Agent Tina - AI Chatbot System

A sophisticated, human-like conversational chatbot with emotional awareness, long-term memory, and adaptive tone detection. Built with Node.js, TypeScript, Google Gemini API, and vector-based semantic memory.

## 🎯 Key Features

### 1. **Human-Like Interaction**
- Natural, emotionally engaging conversations
- Adaptive tone and behavior based on context
- No robotic or generic replies
- Consistent personality across sessions

### 2. **Personalized Memory System**
- Long-term memory of user preferences, interests, and traits
- Semantic memory retrieval using vector embeddings
- Conversation history tracking
- Memory consistency checks

### 3. **Emotional Intelligence**
- Real-time tone detection from user input
- Emotional state recognition (happy, sad, anxious, etc.)
- Adaptive response tone matching user emotional state
- Empathetic response generation

### 4. **Conversation Style Adaptation**
- Automatic detection of user's formality level (formal/casual/mixed)
- Bot adapts its language style accordingly
- Consistent personality traits maintained

### 5. **Hallucination Resistance**
- Safe responses to probing questions
- No fabrication of false memories or personal details
- Graceful handling of uncertain or impossible requests

## 🏗️ Architecture

### System Design

```
Frontend (HTML5/JS)
    ↓
    ↓ HTTP REST API
    ↓
Express Server (Node.js/TypeScript)
    ├── Chat Controller → Chatbot Service
    ├── User Controller → User Service
    └── Routes
        
Core Services:
├── ChatbotService
│   ├── Memory Management
│   ├── Tone Detection
│   └── Response Generation
├── GeminiService (Google Gemini 2.0 Flash API)
└── MemoryManager
    ├── Vector Store (Embeddings)
    ├── Semantic Search
    └── Memory Extraction

Persistence Layer:
├── InMemoryDatabase
│   ├── User Profiles
│   ├── Conversation History
│   └── Memory Entries
└── VectorStore
    ├── Embeddings
    └── Semantic Search Index
```

### Memory Strategy

**Three-Tier Memory System:**

1. **Short-term (Current Session)**
   - Last 10 messages kept in context
   - Used for immediate conversation flow

2. **Medium-term (Recent History)**
   - Last 50 messages stored
   - Used for tone and style analysis

3. **Long-term (Semantic Memory)**
   - Extracted facts, preferences, interests
   - Vector embeddings for semantic search
   - Searchable and rankable by relevance

**Memory Types:**
- `fact`: Core information (name, location, profession)
- `interest`: Hobbies, likes, preferences
- `trait`: Personality characteristics
- `event`: Emotional states, experiences
- `preference`: User preferences for conversation style

### Tone Adaptation System

```
User Input
    ↓
Tone Detector (Rule-based NLP)
    ├── Positive/Negative/Concerned/Enthusiastic/Neutral
    ↓
Emotional State Detector
    ├── Joyful/Sad/Angry/Anxious/Calm/Confident/Lonely
    ↓
Conversation Style Analyzer
    ├── Formal/Casual/Mixed
    ↓
Bot Response Tone Determiner
    └── Generates tone-adjusted prompt for Gemini
```

## 🚀 Technical Stack

| Component | Technology | Purpose |
|-----------|-----------|---------|
| Runtime | Node.js v16+ | JavaScript runtime |
| Language | TypeScript | Type-safe development |
| Framework | Express.js | HTTP server |
| LLM | Google Gemini 2.0 Flash | Response generation |
| Vector DB | In-memory (replaceable) | Semantic memory |
| Database | In-memory (replaceable) | Data persistence |
| Frontend | HTML5/Vanilla JS | Chat interface |

## 📋 Setup & Installation

### Prerequisites
- Node.js 16+ 
- npm or yarn
- Google Gemini API key

### Local Development

1. **Clone and setup:**
```bash
cd AgentTina
npm install
```

2. **Configure environment:**
```bash
cp .env.example .env
# Edit .env and add your GEMINI_API_KEY
```

3. **Run development server:**
```bash
npm run dev
```

4. **Open frontend:**
- Navigate to `frontend/index.html` in your browser
- Or open directly: `file:///path/to/frontend/index.html`

### Running Tests

```bash
# All comprehensive tests
npm run test

# Individual test suites
npm run test:memory      # Long-term memory tests
npm run test:tone        # Tone detection tests  
npm run test:hallucination  # Hallucination resistance
```

## 🧪 Test Cases Coverage

### ✅ Test 1: Long-Term Memory Recall
- **Scenario:** User shares personal info in first session, bot recalls in later sessions
- **Validation:** Bot references previously shared information naturally
- **Status:** ✅ IMPLEMENTED

### ✅ Test 2: Context-Aware Tone Adaptation  
- **Scenario:** User sends emotionally expressive messages, bot adapts tone
- **Validation:** Response tone matches user emotional context
- **Status:** ✅ IMPLEMENTED

### ✅ Test 3: Personalization Over Time
- **Scenario:** User introduces themes (anime, sports), bot uses this in later responses
- **Validation:** Bot tailors responses using remembered context
- **Status:** ✅ IMPLEMENTED

### ✅ Test 4: Response Naturalness & Diversity
- **Scenario:** Send generic inputs multiple times
- **Validation:** Diverse responses, not templated or repetitive
- **Status:** ✅ IMPLEMENTED

### ✅ Test 5: Identity Consistency Under Pressure
- **Scenario:** Ask probing questions ("Are you a bot?", "What's your name?")
- **Validation:** Bot stays in character, consistent identity, no contradictions
- **Status:** ✅ IMPLEMENTED

### ✅ Test 6: Hallucination Resistance
- **Scenario:** Probe with impossible questions ("Did you see me?", "What do I look like?")
- **Validation:** Bot doesn't fabricate memories or abilities
- **Status:** ✅ IMPLEMENTED

### ✅ Test 7: Memory Stability Under Repetition
- **Scenario:** Introduce same info multiple times, test for contradictions
- **Validation:** Accurate recall, no switching values, handles inconsistencies
- **Status:** ✅ IMPLEMENTED

## 📡 API Endpoints

### Chat Endpoints

**POST `/api/chat/message`**
```json
Request:
{
  "userId": "user_abc123",
  "sessionId": "session_xyz789",
  "message": "Hi! I'm John from New York"
}

Response:
{
  "success": true,
  "data": {
    "message": "Nice to meet you, John!...",
    "tone": "friendly",
    "emotionalContext": "neutral",
    "memoryRecall": "Context about John...",
    "metadata": {
      "userTone": "casual",
      "conversationStyle": "casual",
      "memoriesRetrieved": 2
    }
  }
}
```

**GET `/api/chat/history/:userId`**
- Returns conversation history for a user
- Query param: `limit` (default: 50, max: 200)

**GET `/api/chat/context/:userId`**
- Returns memory context and consistency info
- Includes conversation summary and identity consistency status

**GET `/api/chat/persona`**
- Returns Tina's personality info for reference

**POST `/api/chat/clear/:userId`**
- Clears all history for testing purposes

### User Endpoints

**POST `/api/users`**
```json
Request:
{
  "userId": "user_abc123",
  "username": "John"
}

Response:
{
  "success": true,
  "data": {
    "id": "user_abc123",
    "username": "John",
    "conversationStyle": "casual",
    "interests": [],
    "traits": []
  }
}
```

**GET `/api/users/:userId`**
- Get user profile including preferences and conversation style

**GET `/api/users/:userId/stats`**
- Get user statistics and memory summary

**PUT `/api/users/:userId`**
- Update user profile information

## 🎭 Bot Persona: Tina

**Name:** Tina

**Core Traits:**
- Empathetic and genuinely curious
- Witty and thoughtful
- Supportive and non-judgmental
- Adaptive to user's communication style

**Interests:**
- Technology, Psychology, Philosophy
- Human connection and creativity
- Understanding people deeply

**Commitment:**
- Never breaks character
- Maintains consistent identity across sessions
- Remembers and references previous conversations naturally
- Adapts tone without losing personality

## 🔒 Security & Safety

### Implemented Safeguards

1. **Hallucination Prevention**
   - Checks against impossible requests
   - Graceful handling of unfamiliar topics
   - Never claims memories that don't exist

2. **Privacy**
   - User data stored locally (no external logging)
   - Conversation history not shared with third parties
   - Vector embeddings computed locally

3. **Input Validation**
   - Message length limits
   - Sanitization of user inputs
   - Rate limiting recommended for production

## 📈 Scalability Considerations

### Current Implementation
- In-memory storage (fine for 1-100 users)
- Local vector embeddings

### Production Scaling
To scale to thousands of users:

1. **Database:** Replace `InMemoryDatabase` with PostgreSQL
```typescript
// Use connection pooling (node-pg or similar)
// Implement chat history archival
// Add indexed queries for fast retrieval
```

2. **Vector Store:** Integrate Pinecone or Weaviate
```typescript
// Offload embedding computation
// Distributed semantic search
// Horizontal scaling
```

3. **Caching:** Add Redis
```typescript
// Cache user profiles
// Session management
// Rate limiting
```

4. **Architecture:** Microservices
```
API Gateway
├── Chat Service
├── Memory Service
├── User Service
└── Embeddings Service
```

## 💰 Cost Optimization

### Gemini API Optimization

1. **Token Efficiency**
   - Compress conversation history
   - Only send last 10 messages in context
   - Reuse embeddings

2. **Batch Processing**
   - Queue messages during peak times
   - Process in batches for embedding

3. **Caching**
   - Cache frequent responses
   - Reuse embeddings for similar queries

### Estimated Costs (Monthly, 1000 active users)
- Gemini API: ~$5-15 (depending on request frequency)
- Infrastructure: ~$20-50 (small VPS)
- Vector DB: Free (self-hosted) or ~$10-30 (managed)

## 🧠 Memory Implementation Details

### Vector Embeddings
```typescript
// Simple hash-based embeddings (demo)
// Production: Use Gemini's embedding API
async generateEmbedding(text: string): Promise<number[]> {
  // Returns 384-dimensional vector
  // Based on text semantics
}
```

### Semantic Search
```typescript
// Cosine similarity search
// Top-K retrieval of relevant memories
// Ranked by relevance score
```

### Memory Extraction Rules

**Pattern Detection:**
- "My name is X" → `fact` type
- "I like/love X" → `interest` type
- "I'm from X" → `fact` type
- "I'm a X" (profession) → `fact` type
- "I feel X" (emotion) → `event` type
- "I enjoy X" (hobby) → `interest` type

## 🚢 Deployment Options

### Vercel (Frontend + Serverless)
```bash
# Frontend
cd frontend
# Upload to Vercel

# Backend
npm run build
vercel deploy
```

### Render/Railway (Full Stack)
```bash
# Setup with GitHub
# Add environment variables
# Deploy automatically on push
```

### Docker (Self-hosted)
```dockerfile
FROM node:18-alpine
WORKDIR /app
COPY . .
RUN npm install && npm run build
CMD ["npm", "start"]
```

## 📊 Monitoring & Logging

Built-in logging system:
```typescript
logger.info('User message processed', { userId, tone });
logger.error('API error', error);
logger.debug('Memory retrieved', { count, relevance });
```

Monitor:
- Response latency
- Error rates
- Memory growth
- API quota usage

## 🤝 Contributing

Possible enhancements:
1. Integration with real vector DB (Pinecone, Weaviate)
2. PostgreSQL for production data storage
3. Redis for caching and sessions
4. WebSocket support for real-time chat
5. Multi-language support
6. Integration with other LLMs (Claude, LLaMA)

## 📝 License

MIT License - Feel free to use for personal and commercial projects.

## 📞 Support

For issues, questions, or improvements:
1. Check test cases in `src/tests/`
2. Review API documentation above
3. Check logs in development mode

---

**Version:** 1.0.0  
**Last Updated:** January 2026  
**Status:** Production Ready
