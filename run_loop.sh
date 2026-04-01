#!/bin/bash

COUNTER=0
MAX_RUNS=100
INTERVAL=600  # 10 минут в секундах

echo "Запуск цикла: $MAX_RUNS выполнений каждые ${INTERVAL} секунд (10 минут)"
echo "Начало: $(date)"

while [ $COUNTER -lt $MAX_RUNS ]; do
    COUNTER=$((COUNTER + 1))
    echo ""
    echo "=== Запуск #$COUNTER из $MAX_RUNS ($(date)) ==="
    
    # Запуск основного скрипта с тестовыми параметрами
    python3 -m rosreestr2coord --help
    
    EXIT_CODE=$?
    
    if [ $EXIT_CODE -eq 0 ]; then
        echo "Запуск #$COUNTER завершен успешно (код: $EXIT_CODE)"
    else
        echo "Запуск #$COUNTER завершился с ошибкой (код: $EXIT_CODE)"
    fi
    
    # Если это не последний запуск, ждем интервал
    if [ $COUNTER -lt $MAX_RUNS ]; then
        echo "Ожидание ${INTERVAL} секунд до следующего запуска..."
        sleep $INTERVAL
    fi
done

echo ""
echo "=== Цикл завершен ==="
echo "Всего выполнено запусков: $COUNTER"
echo "Конец: $(date)"
