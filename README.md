# Monocular 3D Multi-Person Pose Estimation by Integrating Top-Down and Bottom-Up Networks

Оригинальный репозиторий: https://github.com/3dpose/3D-Multi-Person-Pose

## Установка

1. Склонировать репозиторий:

    `git clone https://github.com/Wheatraptor/dlsd_hw .`

2. Запустить сборку Docker-файла:

    `docker build -t 3d-pose .`

3. Скачать по [данной ссылке](https://www.dropbox.com/s/n1twh0v5cyzd0z9/3DMPP.zip?dl=0) zip-архив.

4. Запустить Docker:

    ```
    docker run -it --rm -v "$(pwd)":/app -w /app 3d-pose bash
    ```

5. Распаковать zip-архив, скачанный в пункте `3` в корень проекта:
    ```
    cd /app
    unzip 3DMPP.zip -d .
    ```

5. Запустить файл `get_mupots-3d.sh` в папке **mupots-3d-eval**:
    
    ```
    cd mupots-3d-eval
    sh get_mupots-3d.sh
    ```
    В случае возникновения ошибок воспользоваться командой:
    ```
    sed -i 's/\r$//' get-mupots-3d.sh
    ```

    Скачанный файл распаковать в корень проекта:

    ```
    cd ../
    unzip mupots-3d-eval/MultiPersonTestSet.zip -d .
    ```
    Структура проекта должна получиться такой:
    ```
    ${3D-Multi-Person-Pose_ROOT}
    |-- ckpts              <-- скачанные претренированные модели
    |-- lib
    |-- MultiPersonTestSet <-- вручную добавленный датасет
    |-- mupots             <-- скачанные файлы ключевых точек
    |-- util
    |-- 3DMPP_framework.png
    |-- calculate_mupots_btmup.py
    |-- прочий python код, LICENSE, README и т.д.
    ...
    ```

6. Запустить следующие команды:
    ```
    python calculate_mupots_topdown_pts.py
    python calculate_mupots_topdown_depth.py
    python calculate_mupots_btmup.py
    python calculate_mupots_integrate.py
    ```

7. Для оценки запустить скрипт:
    ```
    python eval_mupots_pck.py
    ```
