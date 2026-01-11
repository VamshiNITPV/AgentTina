# Agent Tina - Setup & Installation Guide

## Prerequisites

Before you begin, ensure you have:

- **Node.js 16+** - [Download](https://nodejs.org)
- **npm or yarn** - Comes with Node.js
- **Google Gemini API Key** - [Get API Key](https://makersuite.google.com/app/apikey)
<!-- AIzaSyCPW6McQda8OMvrzrI8wFEjPExjchTu50k -->
- **Git** (optional but recommended)
- **Modern Web Browser** - Chrome, Firefox, Safari, Edge

## Step 1: Get Your Gemini API Key

1. Visit [Google AI Studio](https://makersuite.google.com/app/apikey)
2. Click "Create API Key"
3. Copy the generated key
4. Keep it safe - you'll need it for setup
<!-- AIzaSyCPW6McQda8OMvrzrI8wFEjPExjchTu50k -->

## Step 2: Clone or Download Project

### Option A: Via Git
```bash
git clone https://github.com/yourusername/AgentTina.git
cd AgentTina
```

### Option B: Manual Download
1. Download the project files
2. Extract to your desired location
3. Open terminal in the project directory

## Step 3: Install Dependencies

```bash
npm install
```

This will install all required packages:
- express
- @google/generative-ai
- cors
- dotenv
- typescript
- ts-node
- And others...

## Step 4: Configure Environment

### Create `.env` file

1. In the project root, create a file named `.env`
2. Add your Gemini API key:

```env
GEMINI_API_KEY=your_api_key_here_paste_it
PORT=3000
NODE_ENV=development
LOG_LEVEL=info
DATABASE_URL=postgresql://localhost/agent_tina
REDIS_URL=redis://localhost:6379
VECTOR_DB_TYPE=local
ENABLE_MEMORY=true
ENABLE_TONE=true
ENABLE_PERSONALIZATION=true
```

### Example `.env` setup
```bash
# Replace YOUR_ACTUAL_KEY with your real Gemini API key
echo "GEMINI_API_KEY=YOUR_ACTUAL_KEY" > .env
echo "PORT=3000" >> .env
echo "NODE_ENV=development" >> .env
```

## Step 5: Build the Project

```bash
npm run build
```

This compiles TypeScript files to JavaScript in the `dist/` folder.

## Step 6: Start the Server

### Development Mode (with auto-reload)
```bash
npm run dev
```

You should see logs similar to the following within a few seconds:
```
[2026-01-10T12:00:00.000Z] [INFO] Configuration validated
[2026-01-10T12:00:00.100Z] [INFO] Server running on port 3000
[2026-01-10T12:00:00.100Z] [INFO] Environment: development
```

If you enabled optional features in `.env`, you may also see lines like:
```
[INFO] Memory system: enabled
[INFO] Tone detection: enabled
[INFO] Gemini API key validated
```

If the server does not start, check the console for errors and verify your `.env` settings (especially `GEMINI_API_KEY` and `PORT`).

### Production Mode
```bash
npm run build
npm start
```

## Step 7: Open the Chat Interface

Once the server is running, open your browser:

```
file:///path/to/AgentTina/frontend/index.html
```

Or if you're on Windows:curl http://localhost:3000/health
curl http://localhost:3000/api/info
```
file://C:/Users/YourUsername/OneDrive/Desktop/AgentTina/frontend/index.html
```

You should see the Tina chatbot interface!

## Step 8: Test the Chatbot

### Basic Test
1. Type: "Hi, my name is John"
2. Tina should respond warmly and acknowledge your name

### Memory Test
1. In a new message, type: "What's my name?"
2. Tina should remember: "Your name is John"

### Tone Test
1. Type: "I'm feeling really sad today"
2. Tina should respond with empathy and support

## Running Tests

### Run All Tests
```bash
npm run test
```

### Run Specific Test Suites
```bash
# Memory tests
npm run test:memory

# Tone detection tests
npm run test:tone

# Hallucination resistance tests
npm run test:hallucination
```

## API Testing (Optional)

Once the server is running, you can test the API with curl or Postman:

### Example: Send a Message
```bash
curl -X POST http://localhost:3000/api/chat/message \
  -H "Content-Type: application/json" \
  -d '{
    "userId": "user123",
    "message": "Hello Tina!"
  }'
```

### Example: Get User Stats
```bash
curl http://localhost:3000/api/users/user123/stats
```

### Example: Get Chat History
```bash
curl "http://localhost:3000/api/chat/history/user123?limit=10"
```

## Troubleshooting

### Issue: "GEMINI_API_KEY is not set"
**Solution:** 
1. Check that `.env` file exists in project root
2. Verify the API key is correctly copied
3. Make sure there are no quotes around the key
4. Restart the server

### Issue: "Cannot find module 'express'"
**Solution:**
```bash
rm -rf node_modules
npm install
```

### Issue: "Port 3000 is already in use"
**Solution:** Change the port in `.env`:
```env
PORT=3001
```

### Issue: API returns 500 error
**Solution:**
1. Check server logs for error messages
2. Verify GEMINI_API_KEY is valid
3. Check internet connection
4. Try again (may be temporary API issue)

### Issue: Bot responses are empty
**Solution:**
1. Wait a few seconds (API calls take time)
2. Check browser console for errors (F12)
3. Verify Gemini API quota isn't exceeded
4. Try a different message

## Configuration Options

### `.env` Variables Explained

| Variable | Default | Description |
|----------|---------|-------------|
| GEMINI_API_KEY | none | Your Google Gemini API key (REQUIRED) |
| PORT | 3000 | Server port |
| NODE_ENV | development | Environment (development/production) |
| LOG_LEVEL | info | Logging verbosity (debug/info/warn/error) |
| ENABLE_MEMORY | true | Enable memory system |
| ENABLE_TONE | true | Enable tone detection |
| ENABLE_PERSONALIZATION | true | Enable personalization |
| VECTOR_DB_TYPE | local | Vector database type (local/pinecone) |

## Development Tips

### Enable Debug Logging
Change in `.env`:
```env
LOG_LEVEL=debug
```

### Hot Reload
```bash
npm run dev
```

This automatically restarts when you save changes.

### Check Database
```bash
npm run test
# This shows all stored memories and conversations
```

## Project Structure

```
AgentTina/
├── src/
│   ├── server.ts           # Express server
│   ├── index.ts            # Entry point
│   ├── config.ts           # Configuration
│   ├── services/           # Core services
│   │   ├── chatbotService.ts
│   │   └── geminiService.ts
│   ├── routes/             # API routes
│   │   ├── chat.ts
│   │   └── user.ts
│   ├── memory/             # Memory system
│   │   ├── memoryManager.ts
│   │   └── toneDetection.ts
│   ├── database/           # Database layer
│   ├── utils/              # Utilities
│   ├── types/              # TypeScript types
│   └── tests/              # Test suites
├── frontend/
│   └── index.html          # Chat UI
├── docs/
│   └── ARCHITECTURE.md     # Architecture document
├── README.md               # Main documentation
├── package.json            # Dependencies
└── tsconfig.json           # TypeScript config
```

## Next Steps

1. **Customize Tina's Persona**
   - Edit `src/services/chatbotService.ts`
   - Modify the `botPersona` object

2. **Upgrade Database**
   - Replace `InMemoryDatabase` with PostgreSQL
   - Update `src/database/index.ts`

3. **Add Custom Memories**
   - Extend pattern detection in `src/memory/memoryManager.ts`
   - Add custom extraction rules

4. **Deploy to Production**
   - See [DEPLOYMENT.md](./docs/DEPLOYMENT.md)
   - Choose: Vercel, Render, Railway, or Docker

## Getting Help

### Check Logs
Look at console output for detailed error information.

### Test Suite
Run tests to identify issues:
```bash
npm run test
```

### API Health
Check API status:
```bash
curl http://localhost:3000/health
```

### Restart Everything
```bash
# Stop server (Ctrl+C)
# Then:
npm run build
npm run dev
```

## Performance Tips

1. **Memory Management**
   - The system automatically prunes old memories
   - High-importance memories (name, location) are never deleted

2. **API Efficiency**
   - Conversation history is limited to last 10 messages
   - Vector search retrieves only top 5 memories
   - Prevents excessive API tokens

3. **Browser Optimization**
   - Reduce frontend refresh rate if experiencing lag
   - Clear browser cache if UI is stuck

## Security Notes

🔒 **Important:**
- Never commit `.env` to version control
- Never share your Gemini API key
- Keep your API key confidential

## Success Indicators

✅ Server starts without errors  
✅ Frontend loads at `frontend/index.html`  
✅ Can type and receive responses  
✅ Bot remembers your name  
✅ Memory updates in sidebar  

## Further Reading

- [README.md](./README.md) - Full documentation
- [docs/ARCHITECTURE.md](./docs/ARCHITECTURE.md) - Technical architecture
- [Package.json](./package.json) - Available scripts
- [.env.example](./.env.example) - Environment template

## Quick Start Command

For the impatient:
```bash
# 1. Install
npm install

# 2. Setup env
echo "GEMINI_API_KEY=your_key_here" > .env

# 3. Start
npm run dev

# 4. Open browser to frontend/index.html

# 5. Chat with Tina!
```

---

**Version:** 1.0.0  
**Last Updated:** January 2026  
**Status:** Ready for Production
