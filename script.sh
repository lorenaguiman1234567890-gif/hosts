#!/bin/bash
cat /etc/hosts | while read ip nume; do
    if [ -z "$ip" ] || [ "${ip:0:1}" = "#" ]; then
        continue
    fi
    if ! nslookup $nume | grep -q "$ip"; then
        echo "Bogus IP for $nume in /etc/hosts!"
    fi
done
