
# Guia de Configuração — Lasy AI Clone (completo)

Este guia mostra passo-a-passo como configurar Google OAuth (NextAuth), AWS S3 para armazenamento, e um **Vercel Deploy Hook** para publicar previews automaticamente.

---
## 1) Criar credenciais Google OAuth (para NextAuth)
1. Abra o Google Cloud Console: https://console.cloud.google.com/
2. Crie um novo projeto (ou use um existente).
3. Navegue em **APIs e serviços > Credenciais**.
4. Clique em **Criar credenciais > ID do cliente OAuth 2.0**.
   - Tipo de aplicativo: **Aplicativo da Web**
   - Adicione **URI de redirecionamento**: `http://localhost:3000/api/auth/callback/google`
   - (Se for usar em produção, adicione a URL do deploy, ex.: `https://seu-site.vercel.app/api/auth/callback/google`)
5. Após criado, copie **CLIENT_ID** e **CLIENT_SECRET** e coloque no `.env`:
   - `GOOGLE_CLIENT_ID=...`
   - `GOOGLE_CLIENT_SECRET=...`
6. Defina `NEXTAUTH_SECRET` (uma string forte) no `.env` também.

---
## 2) Criar bucket S3 (AWS) e credenciais
1. No AWS Console, abra **S3** e crie um bucket (nome único global).  
   - Opções: desative o bloqueio de acesso público apenas se quiser URLs públicas. Alternativamente, configure CloudFront ou signed URLs.
2. Crie um usuário IAM com permissões mínimas para S3 (ex.: `s3:PutObject`, `s3:PutObjectAcl`, `s3:GetObject`). Gere Access Key / Secret Key.
3. No arquivo `.env` (backend), preencha:
   - `AWS_ACCESS_KEY_ID=...`
   - `AWS_SECRET_ACCESS_KEY=...`
   - `AWS_REGION=us-east-1` (ou sua região)
   - `S3_BUCKET=nome-do-seu-bucket`

Se preferir usar Cloudflare R2, a API é compatível com S3 (ajuste endpoint/credentials conforme necessário).

---
## 3) Criar Vercel Deploy Hook (para triggers de deploy)
1. No dashboard do seu projeto Vercel, vá em **Settings > Git > Deploy Hooks**.
2. Crie um novo Deploy Hook (branch: `main` ou `preview`) e copie a URL do hook.
3. No `.env` do backend, adicione:
   - `VERCEL_DEPLOY_HOOK=https://api.vercel.com/...` (a URL do hook)
4. Quando o worker terminar um job, ele fará um POST nessa URL para disparar um deploy automático (preview/prod conforme configuração do hook).

---
## 4) Configurar Postgres e Redis localmente (Docker)
No root do projeto há um `docker-compose.yml` que levanta Postgres + Redis:
```
docker-compose up -d
```
Após isso, configure `.env` com `DATABASE_URL` e `REDIS_URL` (ex.: `redis://localhost:6379` e `postgresql://postgres:password@localhost:5432/lasy_db`).

No backend:
```
cd backend
npm install
cp .env.example .env  # e edite .env com suas credenciais
npx prisma generate
npx prisma migrate dev --name init
node worker.js   # roda worker
node server.js   # roda api
```

No frontend:
```
cd frontend
npm install
npm run dev
# abra http://localhost:3000 e faça login com Google, depois crie um projeto
```

---
## 5) Segredos / variáveis necessárias (resumidas)
- DATABASE_URL
- REDIS_URL
- OPENAI_API_KEY
- AWS_ACCESS_KEY_ID
- AWS_SECRET_ACCESS_KEY
- AWS_REGION
- S3_BUCKET
- GOOGLE_CLIENT_ID
- GOOGLE_CLIENT_SECRET
- NEXTAUTH_SECRET
- VERCEL_DEPLOY_HOOK (opcional)

---
Se quiser, eu posso gerar comandos exatos para criar o bucket S3 (AWS CLI) e um arquivo `secrets.sh` que exporte temporariamente as variáveis no seu terminal. Diga se quer que eu faça isso.


Scripts:
- `scripts/secrets.sh` — quick export of placeholder env vars.
- `scripts/create-s3.sh` and `scripts/create-iam.sh` — helpers using AWS CLI to create bucket and IAM user.
- `scripts/gh_set_secrets.sh` — uses `gh` CLI to set repository secrets interactively.

Security:
- `security/scan_generated.sh` checks generated files for dangerous substrings; run before upload.


## Scripts included
- `scripts/secrets.sh` — template to export env vars
- `scripts/create-s3.sh` — create S3 bucket (AWS CLI required)
- `scripts/create-iam.sh` — create IAM user with S3 permissions
- `scripts/create-github-secrets.sh` — set repo secrets using gh CLI
- `scripts/sandbox_build_and_run.sh` — run generated project in disposable Docker container
- `scripts/scan_generated.sh` — run npm audit and eslint on generated code
