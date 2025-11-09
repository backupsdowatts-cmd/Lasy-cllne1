
Lasy Clone — Render-ready package
================================

Este pacote foi preparado para deploy rápido no Render.com. Siga os passos abaixo (no celular ou desktop).

1) Criar conta no Render e conectar com GitHub (ou você pode enviar ZIP manualmente)
   - https://render.com

2) Como subir este projeto:
   - Opção A (recomendada): subir para um repositório GitHub e conectar ao Render (recommended).
   - Opção B: usar Upload direto (Render permite importar via URL).

3) Variáveis de ambiente necessárias (no painel do serviço -> Environment):
   - OPENAI_API_KEY = <sua chave OpenAI>
   - DATABASE_URL = render fornece um Postgres ou use o padrão: postgresql://postgres:<senha>@<host>:5432/<db>
   - REDIS_URL = <url do redis> (Render oferece Redis via add-on em planos pagos; para teste, use um Redis externo ou serviço como Upstash)
   - AWS_ACCESS_KEY_ID = <sua AWS key>
   - AWS_SECRET_ACCESS_KEY = <sua AWS secret>
   - AWS_REGION = <sua região, ex: us-east-1>
   - S3_BUCKET = <nome do bucket S3>
   - GOOGLE_CLIENT_ID = <OAuth client id>
   - GOOGLE_CLIENT_SECRET = <OAuth client secret>
   - NEXTAUTH_SECRET = <uma string secreta>
   - VERCEL_DEPLOY_HOOK = <opcional>

4) Deploy rápido (recomendo usar GitHub):
   - Crie repositório no GitHub e faça push deste pacote.
   - No Render, clique em New -> Web Service -> Connect to GitHub -> selecione o repo -> Create Web Service
   - Preencha Environment: Node, Build Command: (preenchido no render.yaml), Start Command: node backend/server.js
   - Adicione as environment variables acima no painel do serviço.
   - Clique em Deploy.

5) Teste:
   - Abra o link público gerado pelo Render (ex: https://lasy-clone.onrender.com)
   - Faça login (Google) e gere um projeto (isso enfileira jobs e o worker processará as tarefas).

Observações:
- Para o Redis em produção no Render, pode ser necessário um serviço externo (Upstash) ou um plano com Add-ons.
- Se não souber criar as chaves OpenAI/Google/AWS, peça e eu te ajudo com instruções passo-a-passo.
