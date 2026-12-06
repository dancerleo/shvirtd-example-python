#!/bin/bash

DIR="/opt"
URL="https://github.com/dancerleo/shvirtd-example-python"

echo "Установка git..."
sudo apt-get update -y
sudo apt-get install git -y

echo "Создание директории и клонирование репозитория..."
if [ ! -d "$DIR" ]; then
        mkdir -p "$DIR"
        cd "$DIR"
        echo "Директория создана!"
        sudo git clone "$URL"
        echo "Репозиторий склонирован!"
else
        echo "Директория уже есть! Обновляем репозиторий..."
        cd "$DIR"
        if [ -f "README.md" ]; then
                sudo git pull
        else
                sudo git clone "$URL"
        fi
fi

cd "shvirtd-example-python"

sudo docker compose up -d --build