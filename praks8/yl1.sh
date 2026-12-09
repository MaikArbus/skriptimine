#!/bin/bash

#skript mis leiab onne numbrid vahemikus 1000-9999

for (( arv=1000; arv<=9999; arv++ )); do
    ajutine=$arv

# Kordame numbrite liitmist seni, kuni tulemus on ühekohaline
while (( ajutine > 9 )); do
        summa=0
        # Eraldame ja liidame kõik numbrid
        while (( ajutine > 0 )); do
            viimane_number=$(( ajutine % 10 ))
            summa=$(( summa + viimane_number ))
            ajutine=$(( ajutine / 10 ))
        done
        ajutine=$summa
    done

    # Kui lõpptulemus on 7, väljastame algse arvu
    if (( ajutine == 7 )); then
        echo $arv
    fi
done
