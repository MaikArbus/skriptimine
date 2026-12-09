#!/bin/bash
#skript mis lahendab ruutvorrandeid

A=$1
B=$2
C=$3

if [ $# -ne 3 ]; then
    echo "Sisesta 3 arvu!"
    exit
fi

if [ "$A" -eq 0 ]; then
    echo "A ei tohi olla 0!"
    exit
fi

D=$(echo "$B*$B-4*$A*$C" | bc -l)

if [ $(echo "$D < 0" | bc -l) -eq 1 ]; then
    echo "Lahendeid ei ole"
elif [ $(echo "$D == 0" | bc -l) -eq 1 ]; then
    X=$(echo "scale=10; -$B/(2*$A)" | bc -l)
    printf "%.5f\n" "$X"
else
    X1=$(echo "scale=10; (-$B+sqrt($D))/(2*$A)" | bc -l)
    X2=$(echo "scale=10; (-$B-sqrt($D))/(2*$A)" | bc -l)
    printf "%.5f\n" "$X1"
    printf "%.5f\n" "$X2"
fi
