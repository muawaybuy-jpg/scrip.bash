#!/data/data/com.termux/files/usr/bin/bash

echo "🚀 Iniciando VPS Casero..."

# Activa el WakeLock para que no se apague al bloquear el celular
termux-wake-lock
echo "✔ Modo Anti-Suspensión: ACTIVO"

# Iniciar Bot Grupo
echo "🛰️ Iniciando Bot Grupo..."
cd ~/storage/BOT-GRUPO
node index.js > grupo.log 2>&1 &

# Iniciar Bot AVA
echo "⚔️ Iniciando Bot Avaloniano..."
cd ~/storage/BOT-AVA
node index.js > ava.log 2>&1 &

echo "✅ Los 2 bots están corriendo en segundo plano."
echo "Usa 'jobs' para verlos o 'killall node' para detener ambos."
