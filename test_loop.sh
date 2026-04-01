#!/bin/bash

COUNTER=0
MAX_RUNS=3
INTERVAL=5  # 5 секунд для быстрого теста

echo "Тестовый запуск: $MAX_RUNS выполнений каждые ${INTERVAL} секунд"
echo "Начало: $(date)"

while [ $COUNTER -lt $MAX_RUNS ]; do
    COUNTER=$((COUNTER + 1))
    echo ""
    echo "=== Запуск #$COUNTER из $MAX_RUNS ($(date)) ==="
    
    python3 /workspace/main.py --help
    
    EXIT_CODE=$?
    
    if [ $EXIT_CODE -eq 0 ]; then
        echo "Запуск #$COUNTER завершен успешно (код: $EXIT_CODE)"
    else
        echo "Запуск #$COUNTER завершился с ошибкой (код: $EXIT_CODE)"
    fi
    
    if [ $COUNTER -lt $MAX_RUNS ]; then
        echo "Ожидание ${INTERVAL} секунд..."
        sleep $INTERVAL
    fi
done

echo ""
echo "=== Тест завершен ==="
echo "Конец: $(date)"
