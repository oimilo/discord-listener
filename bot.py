import discord
import requests
import os
from datetime import datetime

# Configurações
DISCORD_TOKEN = os.getenv('DISCORD_TOKEN')
N8N_WEBHOOK = os.getenv('N8N_WEBHOOK')

# Configurar intents
intents = discord.Intents.default()
intents.message_content = True
intents.members = True

client = discord.Client(intents=intents)

@client.event
async def on_ready():
    print(f'✅ Bot conectado como {client.user}')
    print(f'📡 Enviando eventos para: {N8N_WEBHOOK}')

@client.event
async def on_message(message):
    # Ignora mensagens do próprio bot
    if message.author.bot:
        return
    
    # Prepara dados para enviar ao N8n
    data = {
        'event_type': 'message_create',
        'content': message.content,
        'author': {
            'id': str(message.author.id),
            'name': message.author.name,
            'discriminator': message.author.discriminator,
            'avatar_url': str(message.author.avatar.url) if message.author.avatar else None
        },
        'channel': {
            'id': str(message.channel.id),
            'name': message.channel.name,
            'type': str(message.channel.type)
        },
        'guild': {
            'id': str(message.guild.id),
            'name': message.guild.name
        } if message.guild else None,
        'timestamp': datetime.utcnow().isoformat(),
        'message_id': str(message.id),
        'attachments': [att.url for att in message.attachments]
    }
    
    # Envia para N8n
    try:
        response = requests.post(N8N_WEBHOOK, json=data, timeout=5)
        if response.status_code == 200:
            print(f'✅ Evento enviado: {message.author.name}: {message.content[:50]}')
        else:
            print(f'⚠️ Erro ao enviar: {response.status_code}')
    except Exception as e:
        print(f'❌ Erro: {str(e)}')

@client.event
async def on_message_delete(message):
    # Evento de mensagem deletada
    data = {
        'event_type': 'message_delete',
        'message_id': str(message.id),
        'channel_id': str(message.channel.id),
        'timestamp': datetime.utcnow().isoformat()
    }
    
    try:
        requests.post(N8N_WEBHOOK, json=data, timeout=5)
        print(f'🗑️ Mensagem deletada enviada')
    except Exception as e:
        print(f'❌ Erro: {str(e)}')

@client.event
async def on_member_join(member):
    # Evento de novo membro
    data = {
        'event_type': 'member_join',
        'user': {
            'id': str(member.id),
            'name': member.name,
            'discriminator': member.discriminator,
            'avatar_url': str(member.avatar.url) if member.avatar else None
        },
        'guild_id': str(member.guild.id),
        'guild_name': member.guild.name,
        'timestamp': datetime.utcnow().isoformat()
    }
    
    try:
        requests.post(N8N_WEBHOOK, json=data, timeout=5)
        print(f'👋 Novo membro: {member.name}')
    except Exception as e:
        print(f'❌ Erro: {str(e)}')

@client.event
async def on_reaction_add(reaction, user):
    # Evento de reação adicionada
    if user.bot:
        return
    
    data = {
        'event_type': 'reaction_add',
        'emoji': str(reaction.emoji),
        'user': {
            'id': str(user.id),
            'name': user.name
        },
        'message_id': str(reaction.message.id),
        'channel_id': str(reaction.message.channel.id),
        'timestamp': datetime.utcnow().isoformat()
    }
    
    try:
        requests.post(N8N_WEBHOOK, json=data, timeout=5)
        print(f'👍 Reação: {user.name} reagiu com {reaction.emoji}')
    except Exception as e:
        print(f'❌ Erro: {str(e)}')

# Inicia o bot
if __name__ == '__main__':
    if not DISCORD_TOKEN or not N8N_WEBHOOK:
        print('❌ Erro: Configure DISCORD_TOKEN e N8N_WEBHOOK')
        exit(1)
    
    client.run(DISCORD_TOKEN)



