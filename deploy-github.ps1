# Script de Deploy para GitHub
# Execute este script no PowerShell

Write-Host "🚀 Deploy Discord Bot para GitHub" -ForegroundColor Cyan
Write-Host ""

# Verificar se git está instalado
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "❌ Git não está instalado!" -ForegroundColor Red
    Write-Host "Baixe em: https://git-scm.com/download/win" -ForegroundColor Yellow
    exit 1
}

# Pedir informações do usuário
Write-Host "📝 Configuração inicial:" -ForegroundColor Yellow
Write-Host ""

$githubUsername = Read-Host "Digite seu username do GitHub"
$repoName = Read-Host "Digite o nome do repositório (ex: discord-bot-listener)"

Write-Host ""
Write-Host "🔍 Verificando..." -ForegroundColor Yellow

# Verificar se já está inicializado
if (-not (Test-Path ".git")) {
    Write-Host "Inicializando Git..." -ForegroundColor Green
    git init
    Write-Host "✅ Git inicializado" -ForegroundColor Green
} else {
    Write-Host "✅ Git já inicializado" -ForegroundColor Green
}

# Adicionar arquivos
Write-Host ""
Write-Host "📦 Adicionando arquivos..." -ForegroundColor Yellow
git add .
Write-Host "✅ Arquivos adicionados" -ForegroundColor Green

# Commit
Write-Host ""
Write-Host "💾 Criando commit..." -ForegroundColor Yellow
git commit -m "Initial commit: Discord bot listener"
Write-Host "✅ Commit criado" -ForegroundColor Green

# Renomear branch
Write-Host ""
Write-Host "🔄 Configurando branch main..." -ForegroundColor Yellow
git branch -M main
Write-Host "✅ Branch configurada" -ForegroundColor Green

# Adicionar remote
Write-Host ""
Write-Host "🔗 Conectando ao GitHub..." -ForegroundColor Yellow
$repoUrl = "https://github.com/$githubUsername/$repoName.git"
git remote remove origin 2>$null
git remote add origin $repoUrl
Write-Host "✅ Conectado ao: $repoUrl" -ForegroundColor Green

# Push
Write-Host ""
Write-Host "🚀 Enviando para GitHub..." -ForegroundColor Yellow
Write-Host "   (Pode pedir suas credenciais do GitHub)" -ForegroundColor Cyan
Write-Host ""

git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "✅✅✅ SUCESSO! ✅✅✅" -ForegroundColor Green
    Write-Host ""
    Write-Host "📋 Próximos passos:" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "1. Acesse o Railway: https://railway.app" -ForegroundColor White
    Write-Host "2. Faça login com GitHub" -ForegroundColor White
    Write-Host "3. Clique em 'New Project' → 'Deploy from GitHub repo'" -ForegroundColor White
    Write-Host "4. Selecione: $repoName" -ForegroundColor Yellow
    Write-Host "5. Adicione as variáveis de ambiente:" -ForegroundColor White
    Write-Host ""
    Write-Host "   DISCORD_TOKEN" -ForegroundColor Yellow
    Write-Host "   SEU_TOKEN_DO_DISCORD_AQUI" -ForegroundColor Gray
    Write-Host ""
    Write-Host "   N8N_WEBHOOK" -ForegroundColor Yellow
    Write-Host "   SUA_URL_DO_N8N_WEBHOOK_AQUI" -ForegroundColor Gray
    Write-Host ""
    Write-Host "6. Aguarde o deploy e verifique os logs!" -ForegroundColor White
    Write-Host ""
    Write-Host "📖 Veja mais detalhes em: SETUP-GITHUB-RAILWAY.md" -ForegroundColor Cyan
} else {
    Write-Host ""
    Write-Host "❌ Erro ao fazer push!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Possíveis soluções:" -ForegroundColor Yellow
    Write-Host "1. Certifique-se de criar o repositório no GitHub primeiro:" -ForegroundColor White
    Write-Host "   https://github.com/new" -ForegroundColor Cyan
    Write-Host "2. Nome do repo deve ser: $repoName" -ForegroundColor White
    Write-Host "3. Marque como PRIVADO" -ForegroundColor White
    Write-Host "4. NÃO marque 'Add README'" -ForegroundColor White
    Write-Host ""
    Write-Host "Depois execute este script novamente!" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Pressione qualquer tecla para sair..." -ForegroundColor Gray
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")



