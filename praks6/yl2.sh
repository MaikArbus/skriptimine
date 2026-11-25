#!/bin/bash
#Skript arvutab sisestatud arvu numbrite summat ja väljastama koos selgitava tekstiga.
read -p "Sisesta suvaline täisarv: " arv

algne_arv=$arv
summa=0

while [ $arv -ne 0 ]
do
    jaak=$(($arv % 10))
    summa=$(($summa + $jaak))
    arv=$(($arv / 10))
done

echo "Arvu $algne_arv numbrite summa on $summa"
