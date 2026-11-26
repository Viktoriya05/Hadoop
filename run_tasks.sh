#!/bin/bash

set -e  

echo "Задача 1: Создание директории /createme"
hdfs dfs -mkdir -p /createme
echo "Директория /createme создана."

echo "Задача 2: Удаление директории /delme"
hdfs dfs -rm -r -f /delme
echo "Директория /delme удалена (или её не было)."

echo "Задача 3: Создание файла /nonnull.txt с содержимым"
echo "This is a test file with some content for the task." | hdfs dfs -put -f - /nonnull.txt
echo "Файл /nonnull.txt создан."

echo "Задача 4: Запуск wordcount через YARN для /shadow.txt"
hdfs dfs -rm -r -f /output_wordcount
hadoop jar $HADOOP_HOME/share/hadoop/mapreduce/hadoop-mapreduce-examples-3.3.6.jar wordcount /shadow.txt /output_wordcount

echo "Задача 5: Извлечение количества вхождений 'Innsmouth'"
COUNT=$(hdfs dfs -cat /output_wordcount/part-r-00000 | grep -w "Innsmouth" | awk '{print $2}')

if [ -z "$COUNT" ]; then
    echo "Слово 'Innsmouth' не найдено в /shadow.txt. Записываем 0."
    COUNT=0
fi

echo "Количество вхождений 'Innsmouth': $COUNT"

echo $COUNT | hdfs dfs -put -f - /whataboutinsmouth.txt
echo "Результат записан в /whataboutinsmouth.txt"