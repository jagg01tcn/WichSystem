#!/bin/bash

function get_system() 
{
  ttl=$1
  if [ $ttl -ge 0 -a $ttl -le 64 ]; then
    echo "Linux"
  elif [ $ttl -ge 65 -a $ttl -le 128 ]; then 
    echo "Windows"
  else 
    echo "Not found"
  fi 

}

if [ $1 ]; then
  ip=$1
  ttl=$( timeout 1 ping -c 1 "$ip"  2>/dev/null | grep ttl  | awk '{print $6}' | tr -d 'ttl=')
  if [ -z "$ttl" ]; then
    echo -e "\n[!] Error : $ip inalcanzable o invalidada "
    exit 1
  fi
  system=$(get_system "$ttl")
  echo -e "\t $ip (ttl-> $ttl): $system " 
else 
  echo -e "\n[!] Uso: $0 < IP address/URL >"
fi 
