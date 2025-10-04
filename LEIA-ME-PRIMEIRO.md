# 🚀 GUIA RÁPIDO - Deploy em 5 Minutos

## Passo 1: Criar Repositório no GitHub (2 minutos)

### Opção A: Interface Web (RECOMENDADO)
1. **Abra:** https://github.com/new
2. **Nome:** `discord-bot-listener` (ou qualquer nome)
3. **Visibilidade:** ⚠️ Marque **PRIVADO**
4. **NÃO marque:** "Add README"
5. **Clique:** Create repository
6. **DEIXE A ABA ABERTA** - você vai precisar

### Opção B: Script Automático
1. Abra PowerShell nesta pasta
2. Execute: `.\deploy-github.ps1`
3. Siga as instruções

---

## Passo 2: Subir Código (1 minuto)

Copie e cole no **PowerShell**:

```powershell
git init
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin https://github.com/SEU_USUARIO/discord-bot-listener.git
git push -u origin main
```

⚠️ **IMPORTANTE:** Substitua `SEU_USUARIO` pelo seu username do GitHub!

---

## Passo 3: Deploy no Railway (2 minutos)

1. **Abra:** https://railway.app
2. **Login:** com GitHub
3. **Clique:** "New Project"
4. **Selecione:** "Deploy from GitHub repo"
5. **Escolha:** `discord-bot-listener`
6. **Clique:** "Deploy Now"

---

## Passo 4: Configurar Variáveis (30 segundos)

Depois do deploy, clique no serviço e vá em **Variables**:

### Adicione estas duas variáveis:

**Variável 1:**
```
Nome: DISCORD_TOKEN
Valor: SEU_TOKEN_DO_DISCORD_AQUI
```

**Variável 2:**
```
Nome: N8N_WEBHOOK
Valor: SUA_URL_DO_N8N_WEBHOOK_AQUI
```

O Railway vai fazer **redeploy automaticamente**!

---

## ✅ Verificar se Funcionou

1. No Railway, vá em **Deployments** → clique no deploy ativo
2. Clique em **View Logs**
3. Você deve ver: `✅ Bot conectado como SEU_BOT`
4. Envie uma mensagem no Discord
5. Veja a mensagem aparecer nos logs!

---

## 🆘 Deu Erro?

### "remote: Repository not found"
→ Você criou o repositório no GitHub? Volte ao Passo 1

### "Authentication failed"
→ Configure suas credenciais do GitHub:
```powershell
git config --global user.name "Seu Nome"
git config --global user.email "seu@email.com"
```

### Bot não conecta
→ Verifique se:
- ✅ As variáveis foram adicionadas no Railway
- ✅ Ativou **MESSAGE CONTENT INTENT** no Discord Developer Portal
- ✅ O token está correto

### N8n não recebe eventos
→ Teste o webhook:
```powershell
Invoke-WebRequest -Uri "https://autowebhook.oimilo.com/webhook/eac9d4ca-66a3-4352-80fe-629c79c6a5da" -Method POST -Body '{"test":"ok"}' -ContentType "application/json"
```

---

## 📖 Quer Saber Mais?

Veja o guia completo em: **SETUP-GITHUB-RAILWAY.md**



