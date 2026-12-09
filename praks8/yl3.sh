#!/Bin/bash
#lotto skript
> ajutine.txt

while [ $(wc -l < ajutine.txt) -lt 5 ]; do
	arv=$((RANDOM % 50 +1))
	grep -qx "$arv" ajutine.txt || echo "$arv" >> ajutine.txt
done

tulemus="$(date '+%Y-%m-%d %H:%M:%S') - $(cat ajutine.txt | xargs)"
rm ajutine.txt

read -p "1 = ekraanile, 2 = faili: " valik

if [ "$valik" = "2" ]; then
    echo "$tulemus" >> loto.txt
else
    echo "$tulemus"
fi
