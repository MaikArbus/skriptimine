#!/bin/bash

echo -n "Sisesta ridade arv: "
read read_arv

echo -n "Sisesta tarnide arv reas: "
read tarnide_arv

for (( i = 1; i <= read_arv; i++ ))
do
    echo -n "$i. "

    for (( j = 1; j <= tarnide_arv; j++ ))
    do
        if (( i == 1 || i == read_arv || j == 1 || j == tarnide_arv ))
        then
            echo -n "* "
        else
            echo -n "  "
        fi
    done

    echo ""
done


