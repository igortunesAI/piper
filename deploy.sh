#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "=== 1. Проверка Docker и Docker Compose ==="
if ! command -v docker >/dev/null 2>&1; then
    echo "❌ Ошибка: Docker не установлен. Установите Docker и повторите запуск."
    exit 1
fi

if docker compose version >/dev/null 2>&1; then
    COMPOSE_CMD="docker compose"
elif command -v docker-compose >/dev/null 2>&1; then
    COMPOSE_CMD="docker-compose"
else
    echo "❌ Ошибка: не найден ни 'docker compose', ни 'docker-compose'."
    exit 1
fi

echo "=== 2. Проверка Git LFS и загрузка голосовых моделей ==="
if ! command -v git-lfs >/dev/null 2>&1; then
    echo "Устанавливаю git-lfs..."
    sudo apt-get update && sudo apt-get install -y git-lfs
fi

git lfs install
git lfs pull

# Проверяем, что файлы моделей скачались полностью, а не остались 130-байтными указателями LFS
for model in ./data/*.onnx; do
    if [ -f "$model" ] && [ "$(stat -c%s "$model")" -lt 1000000 ]; then
        echo "❌ Ошибка: файл $model не скачался из Git LFS (размер слишком мал)."
        exit 1
    fi
done

echo "=== 3. Запуск контейнера Wyoming Piper ==="
$COMPOSE_CMD pull
$COMPOSE_CMD up -d

# Определяем локальный IP-адрес Orange Pi для подключения в Home Assistant
HOST_IP=$(hostname -I | awk '{print $1}')

echo ""
echo "✅ Piper успешно развёрнут и запущен!"
echo "-------------------------------------------------------"
echo "Данные для подключения в Home Assistant:"
echo "1. Настройки -> Устройства и службы -> Добавить интеграцию"
echo "2. Выберите: Wyoming Protocol"
echo "3. Хост: $HOST_IP (или 127.0.0.1, если HA на этом же устройстве)"
echo "4. Порт: 10300"
echo "-------------------------------------------------------"
