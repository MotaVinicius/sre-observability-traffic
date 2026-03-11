#!/bin/bash 

URL="http:/192.168.1.18:8080"
ERROR_ENDPOINT="/error"

while true
do
    RANDOM_NUMBER=$((RANDOM % 20))

    if [ "$RANDOM_NUMBER" -eq 1 ]; then
        echo "Gerando erro..."
        curl -s ${URL}${ERROR_ENDPOINT} > /dev/null
    else
        echo "Requisicao normal..."
        curl -s $URL > /dev/null
    fi

    INTERVAL=$(($RANDOM_NUMBER / 10))

    sleep 0.$INTERVAL
done
