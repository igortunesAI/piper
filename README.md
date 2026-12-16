# Wyoming Piper TTS (Docker)

Локальный сервер синтеза речи Piper (протокол Wyoming для Home Assistant) в Docker с предзагруженными русскими голосовыми моделями (`ru_RU-irina-medium` и `ru_RU-dmitri-medium`).

## Быстрый запуск
1. Установите `git-lfs` (нужен для скачивания файлов моделей `.onnx`):
   ```bash
   sudo apt install -y git-lfs && git lfs install
   ```
2. Клонируйте репозиторий и запустите контейнер:
   ```bash
   git clone https://github.com
   cd wyoming-piper-docker
   docker compose up -d
   ```

Сервис будет доступен по порту **`10300`** (протокол Wyoming). Для смены голоса на мужской (`ru_RU-dmitri-medium`) измените параметр `--voice` в `docker-compose.yml` и выполните `docker compose up -d`.
