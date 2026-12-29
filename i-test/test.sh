#!/bin/bash
set -e

while getopts "b:" opt; do
    case "$opt" in
        b) BACKEND_IP="$OPTARG" ;;
        *) exit 1 ;;
    esac
done

BASE_URL="http://${BACKEND_IP:-127.0.0.1}:${PORT:-4000}"

check() {
    local code
    code=$(curl -sS --max-time 10 -o /dev/null -w "%{http_code}" "$BASE_URL$1")
    echo "GET $1 -> $code (expected $2)"
    [[ "$code" == "$2" ]]
}

check "/api/tasks" 200
check "/api/tasks/1" 200
check "/api/tasks?status=pending" 200
check "/api/tasks?status=in_progress" 200
check "/api/tasks?status=completed" 200
check "/api/tasks?status=invalid" 400
check "/api/tasks/0" 400
check "/api/tasks/999999" 404

