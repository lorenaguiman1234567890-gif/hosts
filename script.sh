#!/bin/bash

verifica() {
    nume="$1"
    ip="$2"
    dns="$3"

    if ! nslookup "$nume" "$dns" | grep -q "$ip"; then
        echo "Bogus IP for $nume in /etc/hosts!"
    fi
}

cat /etc/hosts | while read ip nume; do
    if [ -z "$ip" ] || [ "${ip:0:1}" = "#" ]; then
        continue
    fi
    verifica "$nume" "$ip" 8.8.8.8
done
