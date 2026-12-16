# Wyoming Piper TTS (Docker)

Локальный сервер синтеза речи Piper (протокол Wyoming для Home Assistant) в Docker с предзагруженными русскими голосовыми моделями (`ru_RU-irina-medium` и `ru_RU-dmitri-medium`). Поддерживает ПК (`x86_64`) и одноплатники (`arm64`, включая Orange Pi).

## Быстрое развёртывание (включая Orange Pi для Home Assistant)
```bash
git clone https://github.com
cd wyoming-piper-docker
chmod +x deploy.sh
./deploy.sh
```

Скрипт сам проверит Docker, установит `git-lfs`, докачает файлы моделей `.onnx`, запустит контейнер и выведет IP-адрес и порт (`10300`) для добавления интеграции **Wyoming Protocol** в Home Assistant.
