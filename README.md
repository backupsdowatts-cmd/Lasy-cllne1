
# lasy-clone (minimal scaffold)
Contains:
- frontend/  (Next.js demo)
- backend/   (Express demo with POST /api/projects/:id/prompt)

Quickstart (local):
1. Open two terminals.
2. Terminal A (backend):
   cd backend
   npm install
   node server.js
3. Terminal B (frontend):
   cd frontend
   npm install
   npm run dev
4. Open http://localhost:3000 and test.

Notes:
- This is a minimal scaffold for demo. Replace generater.js to call real LLM and add security, queueing, storage, and deploy integration.


Updates:
- Backend now includes an OpenAI-integrated generater.js (requires OPENAI_API_KEY).
- Added templates/prompts.json with 10 example prompts.


## Full-stack additions (BullMQ / Redis, Prisma / Postgres, GitHub Actions for Vercel)

Local quickstart (requires Docker):
1. Start Postgres + Redis: `docker-compose up -d`
2. Backend:
   - `cd backend`
   - `npm install`
   - Copy `.env.example` to `.env` and set OPENAI_API_KEY and other vars.
   - `npx prisma generate`
   - `npx prisma migrate dev --name init`  # creates DB and initial migration
   - Start worker: `node worker.js`
   - Start server: `node server.js`
3. Frontend: same as before (`cd frontend && npm install && npm run dev`)

GitHub Actions / Vercel:
- A workflow is included at `.github/workflows/deploy.yml` which builds and deploys to Vercel using `VERCEL_TOKEN` and `VERCEL_PROJECT_ID` env secrets.

Security note: This is a demo scaffold. Do not run generated code in production without review and sandboxing.


Full auth + storage: Frontend now supports Google Sign-In via NextAuth. Worker uploads generated files to AWS S3 and saves URLs in DB.


See GUIDE_SETUP.md for detailed step-by-step configuration for Google OAuth, S3, and Vercel Deploy Hook.
