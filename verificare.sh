#!/bin/bash
while read -r ip nume rest; do
[ -z "$ip" ] && continue
[ "${ip#\#}" != "$ip" ] && continue
if [ -n "$name" ]; then
ip1=$(nslookup "$name" 2>dev/null | grep "Address:" | tail -n 1 | awk '{print $2}')
if [-n "$ip1" ] && ["$ip1" !="$ip"]; then 
echo "Bogus IP for $name in /etc/hosts!"
fi
fi
done < /etc/hosts
