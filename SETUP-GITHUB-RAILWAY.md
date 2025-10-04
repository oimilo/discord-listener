# 🚀 Setup GitHub + Railway - Discord Bot

## Passo 1: Criar Repositório no GitHub

### Opção A: Via Interface Web (Mais Fácil)
1. Acesse: https://github.com/new
2. Nome do repo: `discord-bot-n8n-listener` (ou o que preferir)
3. **Importante**: Deixe **PRIVADO** (para proteger suas credenciais)
4. **NÃO** marque "Add README" (já temos um)
5. Clique em **Create repository**
6. Copie a URL que aparece (algo como `https://github.com/SEU_USUARIO/discord-bot-n8n-listener.git`)

### Opção B: Via GitHub CLI (se tiver instalado)
```bash
gh repo create discord-bot-n8n-listener --private --source=. --remote=origin --push
```

## Passo 2: Subir o Código para o GitHub

Abra o terminal na pasta do projeto e rode:

```bash
# Inicializar git (se ainda não foi)
git init

# Adicionar todos os arquivos
git add .

# Fazer commit
git commit -m "Initial commit: Discord bot listener"

# Adicionar remote (SUBSTITUA pela URL do seu repo)
git remote add origin https://github.com/SEU_USUARIO/discord-bot-n8n-listener.git

# Renomear branch para main
git branch -M main

# Fazer push
git push -u origin main
```

## Passo 3: Deploy no Railway

### 3.1 - Criar Conta/Login
1. Acesse: https://railway.app
2. Faça login com GitHub

### 3.2 - Criar Novo Projeto
1. Clique em **New Project**
2. Selecione **Deploy from GitHub repo**
3. Procure e selecione: `discord-bot-n8n-listener`
4. Clique em **Deploy Now**

### 3.3 - Configurar Variáveis de Ambiente
1. Após o deploy, clique no serviço criado
2. Vá na aba **Variables**
3. Clique em **New Variable** e adicione:

```
DISCORD_TOKEN
SEU_TOKEN_DO_DISCORD_AQUI

N8N_WEBHOOK
SUA_URL_DO_N8N_WEBHOOK_AQUI
```

4. O Railway vai fazer **redeploy automaticamente**

### 3.4 - Verificar Logs
1. Vá em **Deployments**
2. Clique no deployment ativo
3. Clique em **View Logs**
4. Você deve ver: `✅ Bot conectado como SEU_BOT`

## ✅ Pronto! Seu Bot Está Online!

Agora teste:
1. Envie uma mensagem no Discord
2. Verifique os logs do Railway
3. Confira no N8n se recebeu o webhook

## 🔧 Comandos Úteis

### Ver logs em tempo real no Railway:
```bash
railway logs
```

### Fazer redeploy:
```bash
git add .
git commit -m "Update bot"
git push
```
O Railway detecta e faz redeploy automaticamente!

## 🆘 Troubleshooting

### Bot não aparece online no Discord
- ✅ Verifique se o token está correto nas variáveis do Railway
- ✅ Verifique se ativou **MESSAGE CONTENT INTENT** no Discord Developer Portal
- ✅ Veja os logs no Railway para erros

### N8n não recebe eventos
- ✅ Teste o webhook manualmente:
  ```bash
  curl -X POST https://autowebhook.oimilo.com/webhook/eac9d4ca-66a3-4352-80fe-629c79c6a5da -H "Content-Type: application/json" -d '{"test":"ok"}'
  ```
- ✅ Verifique se o workflow do N8n está ativo

### Railway mostra erro de build
- ✅ Verifique se `requirements.txt` e `Procfile` estão no repositório
- ✅ Veja os logs de build no Railway

## 📊 Monitoramento

No Railway você pode ver:
- **Logs**: Todas as mensagens do bot
- **Metrics**: CPU, RAM, Network
- **Deployments**: Histórico de deploys

No N8n você pode ver:
- **Executions**: Todos os eventos recebidos
- **Logs**: Detalhes de cada execução



