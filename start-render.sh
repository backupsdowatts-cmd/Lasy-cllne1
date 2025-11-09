
#!/usr/bin/env bash
# start-render.sh - helper invoked by Render to start backend and worker
# Render runs the startCommand; this script starts worker in background and the server
cd $(dirname "$0")
node backend/worker.js &
node backend/server.js
