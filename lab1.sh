#!/bin/bash

set -e

cd ~

# Проверка, что лабораторная еще не создана
if [ -e lab0 ]; then
    echo "Каталог lab0 уже существует"
    exit 1
fi

# 1. Создание каталогов и файлов

mkdir lab0
cd lab0

git init

mkdir -p claude_monet/kitchen/hot_station
mkdir -p claude_monet/kitchen/pastry_station
mkdir -p claude_monet/hall
mkdir -p claude_monet/bar
mkdir -p claude_monet/office
mkdir -p claude_monet/locker_room

echo "Сеня готовит мясо для банкета
Проверяет температуру горячего цеха
После смены считает оставшиеся продукты" > claude_monet/kitchen/hot_station/senya_task

echo "Федя разделывает рыбу для гостей
Готовит фирменную закуску вместе с Сеней
Перед подачей зовёт Баринова" > claude_monet/kitchen/hot_station/fedya_task

echo "Луи выпекает коржи для мильфея
Готовит крем по старому рецепту
Оставляет один десерт для команды" > claude_monet/kitchen/pastry_station/lui_dessert

echo "Катя предлагает новый шоколадный десерт
Баринов просит уменьшить количество сахара
Пробную порцию получает Макс" > claude_monet/kitchen/pastry_station/katya_idea

echo "Баринов собирает всю команду перед сменой
Каждый повар отвечает за своё рабочее место
Лёва контролирует выдачу блюд" > claude_monet/kitchen/barinov_order

echo "Настя обслуживает столики у окна
Официанты встречают гостей в главном зале
Особые просьбы гостей передают Вике" > claude_monet/hall/waiter_plan

echo "Костя проверил запас напитков
Для вечера подготовлены новые коктейли
Бар откроется одновременно с залом" > claude_monet/bar/kostya_report

echo "Настя просит Костю не опаздывать
После смены они ужинают вместе
Для гостей оставлены чистые бокалы" > claude_monet/bar/nastya_note

echo "Вика проверила кухню и главный зал
Команда готова к вечерней смене
Отчёт нужно передать Нагиеву" > claude_monet/office/vika_summary

echo "Макс придумал новое блюдо для меню
Баринов разрешил приготовить пробную порцию
Вика ждёт Макса после смены" > claude_monet/locker_room/max_note

echo "Лёва проверяет форму новых поваров
Ключ от кладовой лежит у шефа
Последним кухню закрывает су-шеф" > claude_monet/locker_room/leva_note


# 2. Установка прав доступа

chmod 755 claude_monet
chmod u=rwx,g=rx,o= claude_monet/kitchen
chmod 750 claude_monet/kitchen/hot_station
chmod u=rw,g=r,o= claude_monet/kitchen/hot_station/senya_task
chmod 640 claude_monet/kitchen/hot_station/fedya_task
chmod u=rwx,g=rx,o= claude_monet/kitchen/pastry_station
chmod 644 claude_monet/kitchen/pastry_station/lui_dessert
chmod u=rw,g=r,o=r claude_monet/kitchen/pastry_station/katya_idea
chmod 640 claude_monet/kitchen/barinov_order
chmod u=rwx,g=rx,o= claude_monet/hall
chmod 644 claude_monet/hall/waiter_plan
chmod 750 claude_monet/bar
chmod u=rw,g=r,o= claude_monet/bar/kostya_report
chmod 640 claude_monet/bar/nastya_note
chmod u=rwx,g=rx,o= claude_monet/office
chmod 640 claude_monet/office/vika_summary
chmod 750 claude_monet/locker_room
chmod u=rw,g=r,o= claude_monet/locker_room/max_note
chmod 644 claude_monet/locker_room/leva_note

git status
git add .
git commit -m "Create files and set permissions"


# 3. Копирование, перемещение и создание ссылок

cp claude_monet/locker_room/max_note claude_monet/office/max_report

cp -r claude_monet/bar claude_monet/hall/bar_backup

ln -s claude_monet/kitchen/barinov_order final_menu

ln -s ../kitchen claude_monet/office/kitchen_access

ln claude_monet/kitchen/hot_station/senya_task claude_monet/kitchen/hot_station/senya_task_copy

cat claude_monet/kitchen/hot_station/senya_task claude_monet/kitchen/hot_station/fedya_task > claude_monet/kitchen/cook_tasks

cat claude_monet/hall/waiter_plan >> claude_monet/office/vika_summary

mv claude_monet/locker_room/max_note claude_monet/kitchen/max_final_note

git status
git add .
git commit -m "Copy files and create links"


# 4. Поиск, фильтрация и обработка данных

echo "Задание 4.1"
ls -lR | grep '^-' | sort -k5,5nr | head -n 5

echo "Задание 4.2"
grep -rhiE 'баринов|макс' claude_monet | grep -vi 'порц' | sort | head -n 6

echo "Задание 4.3"
grep -ilE 'кост|наст' claude_monet/bar/* claude_monet/hall/bar_backup/* | wc -l

echo "Задание 4.4"
(head -q -n 1 claude_monet/kitchen/hot_station/*_task; tail -q -n 1 claude_monet/kitchen/hot_station/*_task) | grep -iE 'сеня|федя|продукт' | sort -r

echo "Задание 4.5"
cat claude_monet/kitchen/cook_tasks | grep -vE 'Сеня|Федя' | sort -r | head -n 4 | wc -w

echo "Задание 4.6"
ls -liR | grep -E '^ *[0-9]+ +-......... +2 ' | sort -n

echo "Задание 4.7"
ls -lR | grep '^l' | grep -vE ' [^ ]*final[^ ]* -> ' | sort -k9,9


# 5. Удаление файлов, ссылок и каталогов

rm claude_monet/office/max_report

rm final_menu

rm claude_monet/office/kitchen_access

rm claude_monet/kitchen/hot_station/senya_task_copy

rm claude_monet/locker_room/leva_note

rmdir claude_monet/locker_room

rm claude_monet/kitchen/max_final_note

rm -r claude_monet/hall/bar_backup

git status
git add .
git commit -m "Remove files and links"

git log --oneline
git status

echo "Лабораторная работа выполнена"