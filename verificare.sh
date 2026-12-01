#!/bin/bash

verifica_ip() {
    nume=$1
    ip=$2
    server=$3

    ip1=$(nslookup "$nume" "$server" 2>/dev/null | grep "Address:" | tail -n 1 | awk '{print $2}')

    if [ -n "$ip1" ] && [ "$ip1" != "$ip" ]; then
        echo "Bogus IP for $nume in /etc/hosts!"
    fi
}

while read -r ip name rest; do
    [ -z "$ip" ] && continue
    [ "${ip#\#}" != "$ip" ] && continue

    if [ -n "$name" ]; then
        verifica_ip "$name" "$ip" "127.0.0.53"
    fi
done < /etc/hosts
