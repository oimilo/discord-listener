# Discord Bot → N8n Listener

Bot Discord que captura eventos e envia para o N8n via webhook.

## 🚀 Setup Rápido

### 1️⃣ Criar o Bot no Discord

1. Acesse: https://discord.com/developers/applications
2. Clique em **New Application**
3. Dê um nome e clique em **Create**
4. Vá em **Bot** no menu lateral
5. Clique em **Reset Token** e copie o token (guarde bem!)
6. Ative estas opções em **Privileged Gateway Intents**:
   - ✅ MESSAGE CONTENT INTENT
   - ✅ SERVER MEMBERS INTENT (opcional)
   - ✅ PRESENCE INTENT (opcional)
7. Clique em **Save Changes**

### 2️⃣ Adicionar Bot ao Servidor

1. Vá em **OAuth2** → **URL Generator**
2. Marque:
   - **Scopes**: `bot`
   - **Bot Permissions**: `Send Messages`, `Read Messages/View Channels`, `Read Message History`
3. Copie a URL gerada e abra no navegador
4. Selecione seu servidor e autorize

### 3️⃣ Criar Webhook no N8n

1. No N8n, crie um novo workflow
2. Adicione um nó **Webhook**
3. Configure:
   - HTTP Method: `POST`
   - Path: `discord-events` (ou o que preferir)
4. Copie a **Production URL** (ou Test URL para testar)
5. Salve e ative o workflow

### 4️⃣ Deploy no Railway

1. Acesse: https://railway.app
2. Faça login com GitHub
3. Clique em **New Project**
4. Selecione **Deploy from GitHub repo**
5. Escolha este repositório
6. Após o deploy, clique no serviço criado
7. Vá em **Variables** e adicione:
   ```
   DISCORD_TOKEN=seu_token_do_discord
   N8N_WEBHOOK=sua_url_do_n8n
   ```
8. O Railway fará redeploy automaticamente

### 5️⃣ Verificar Funcionamento

1. Vá em **Deployments** no Railway
2. Clique no deployment ativo
3. Vá em **View Logs**
4. Você deve ver: `✅ Bot conectado como SEU_BOT`
5. Teste: Envie uma mensagem no Discord
6. Verifique os logs do N8n - deve receber o webhook!

## 📊 Eventos Capturados

O bot captura os seguintes eventos:

### 🔵 `message_create` - Nova mensagem
```json
{
  "event_type": "message_create",
  "content": "Olá mundo!",
  "author": {
    "id": "123456789",
    "name": "Usuario",
    "discriminator": "0",
    "avatar_url": "https://..."
  },
  "channel": {
    "id": "987654321",
    "name": "geral",
    "type": "text"
  },
  "guild": {
    "id": "111222333",
    "name": "Meu Servidor"
  },
  "timestamp": "2025-10-04T12:00:00",
  "message_id": "444555666",
  "attachments": []
}
```

### 🗑️ `message_delete` - Mensagem deletada
```json
{
  "event_type": "message_delete",
  "message_id": "444555666",
  "channel_id": "987654321",
  "timestamp": "2025-10-04T12:00:00"
}
```

### 👋 `member_join` - Novo membro
```json
{
  "event_type": "member_join",
  "user": {
    "id": "123456789",
    "name": "NovoUsuario",
    "discriminator": "0",
    "avatar_url": "https://..."
  },
  "guild_id": "111222333",
  "guild_name": "Meu Servidor",
  "timestamp": "2025-10-04T12:00:00"
}
```

### 👍 `reaction_add` - Reação adicionada
```json
{
  "event_type": "reaction_add",
  "emoji": "👍",
  "user": {
    "id": "123456789",
    "name": "Usuario"
  },
  "message_id": "444555666",
  "channel_id": "987654321",
  "timestamp": "2025-10-04T12:00:00"
}
```

## 🔧 Exemplo de Workflow no N8n

```
Webhook (recebe) 
  → IF (event_type === "message_create")
    → IF (content contém "!comando")
      → Discord Node (responde)
    → Slack (notifica)
    → Google Sheets (registra)
  → IF (event_type === "member_join")
    → Discord Node (mensagem de boas-vindas)
```

## 🛠️ Desenvolvimento Local

```bash
# Instalar dependências
pip install -r requirements.txt

# Configurar variáveis de ambiente
export DISCORD_TOKEN="seu_token"
export N8N_WEBHOOK="sua_url_webhook"

# Executar
python bot.py
```

## 🐛 Troubleshooting

### Bot não conecta
- ✅ Verifique se o token está correto
- ✅ Verifique se ativou MESSAGE CONTENT INTENT
- ✅ Verifique os logs no Railway

### N8n não recebe eventos
- ✅ Webhook do N8n está ativo?
- ✅ URL está correta?
- ✅ Teste com: `curl -X POST SUA_URL -d '{"teste":"ok"}'`

### Railway não deploya
- ✅ Verifique se `requirements.txt` e `Procfile` estão corretos
- ✅ Veja os logs de build no Railway
- ✅ Verifique se as variáveis de ambiente estão configuradas

## 📝 Comandos Úteis Railway

```bash
# Ver logs em tempo real
railway logs

# Ver status
railway status

# Redeploy
railway up
```

## 🎯 Próximos Passos

- [ ] Adicionar mais eventos (message_edit, member_remove, etc.)
- [ ] Implementar sistema de comandos (!ping, !help, etc.)
- [ ] Adicionar rate limiting
- [ ] Implementar fila de eventos
- [ ] Adicionar health check endpoint

## 📚 Recursos

- [Discord.py Docs](https://discordpy.readthedocs.io/)
- [Discord Developer Portal](https://discord.com/developers)
- [Railway Docs](https://docs.railway.app/)
- [N8n Docs](https://docs.n8n.io/)



