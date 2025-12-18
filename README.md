# Monocular 3D Multi-Person Pose Estimation by Integrating Top-Down and Bottom-Up Networks

Оригинальный репозиторий: https://github.com/3dpose/3D-Multi-Person-Pose

## Установка

1. Склонировать репозиторий:

    `git clone https://github.com/Wheatraptor/dlsd_hw .`

2. Запустить сборку Docker-файла:

    `docker build -t 3d-pose .`

3. Скачать по [данной ссылке](https://www.dropbox.com/s/n1twh0v5cyzd0z9/3DMPP.zip?dl=0) zip-архив и распаковать в корень проекта.

4. Запустить файл `get_mupots-3d.sh` в папке **mupots-3d-eval**:
    
    ```
    cd mudpots-3d-eval
    sed -i 's/\r$//' get-mupots-3d.sh
    ```

    Скачанный файл распаковать и положить в корень проекта:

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
