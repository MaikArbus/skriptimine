#!/bin/bash
echo -n "Sisesta ridade arv: "
read n

for ((i=1; i<=n; i++))
do
    echo -n "$i. "

    for ((j=1; j<=n-i; j++))
    do
        echo -n "o "
    done

    for ((j=1; j<=i; j++))
    do
        echo -n "* "
    done

    echo
done
