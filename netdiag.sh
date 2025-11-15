#!/bin/bash

if [[ "$#" -lt 2 ]]; then
  echo "Usage: $0 <option> <address> <port>"
  exit 1
fi

option="$1"
address="$2"
port="$3"


diag_ping() {
    ping_address="$1"
    echo "Pinging $ping_address..."
    ping_output=$(ping -c 4 "$ping_address")
    echo "$ping_output"
    if [[ $(echo "$ping_output" | grep '0% packet loss') ]]; then
        echo "Ping to $ping_address successful."
    else
        echo "Ping to $ping_address failed."
    fi
}

diag_curl() {
    curl_address="$1"
    curl_port="$2"
    echo "Curling $curl_address on port $curl_port..."
    curl_output=$(curl -s -o /dev/null -w "%{http_code}" "http://$curl_address:$curl_port")
    echo "HTTP response code: $curl_output"
    if [[ "$curl_output" -ge 200 && "$curl_output" -le 299  ]]; then
        echo "Curl to $curl_address successful."
    else
        echo "Curl to $curl_address failed."
    fi
}

diag_tracert() {
    tracert_address="$1"
    echo "Tracing route to $tracert_address..."
    tracert_output=$(traceroute "$tracert_address")
    echo "$tracert_output"
    if [[ $? -eq 0 ]]; then
        echo "Tracert to $tracert_address successful."
    else
        echo "Tracert to $tracert_address failed."
    fi
}

diag_nc() {
    nc_address="$1"
    nc_port="$2"
    echo "Checking connectivity to $nc_address on port $nc_port..."
    nc -zv "$nc_address" "$nc_port"
    if [[ $? -eq 0 ]]; then
        echo "Connection to $nc_address on port $nc_port successful."
    else
        echo "Connection to $nc_address on port $nc_port failed."
    fi
}

diag_nmap() {
    nmap_address="$1"
    nmap_port="$2"
    echo "Scanning $nmap_address on port $nmap_port..."
    nmap_output=$(nmap -p "$nmap_port" "$nmap_address")
    echo "$nmap_output"
    if [[ $(echo "$nmap_output" | grep 'open') ]]; then
        echo "Nmap scan to $nmap_address on port $nmap_port successful."
    else
        echo "Nmap scan to $nmap_address on port $nmap_port failed."
    fi
}

case "$option" in
  -h|--help)
    echo "Usage: $0 <option> <address> <port>"
    exit 0
    ;;
    ping)
    diag_ping "$address"
    ;;
    tracert)
    diag_tracert "$address"
    ;;
    curl)
    diag_curl "$address" "$port"
    ;;
    nc)
    diag_nc "$address" "$port"
    ;;
    nmap)
    diag_nmap "$address" "$port"
    ;;
    *)
    address="$1"
    port="$2"
    diag_ping "$address"
    diag_curl "$address" "$port"
    diag_tracert "$address"
    diag_nc "$address" "$port"
    diag_nmap "$address" "$port"
    ;;
esac



