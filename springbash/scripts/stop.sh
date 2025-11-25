#!/bin/bash
PORT=8085
PID=$(netstat -ano | grep ":$PORT" | awk '{print $NF}' | head -n 1)
if [ -z "$PID" ]; then
    echo "Aucun processus Spring Boot trouvé sur le port $PORT."
    exit 0
fi
echo "Processus trouvé sur le port $PORT -> PID=$PID. Arrêt en cours..."
taskkill //PID $PID //F
echo "Application arrêtée."