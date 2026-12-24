#!/bin/bash
. /etc/openvpn/login/config.sh
# [hardening 2026-12-24] strip SQL metacharacters from client-supplied values
username=$(printf '%s' "${username:-}" | tr -d "\"'\\;")
password=$(printf '%s' "${password:-}" | tr -d "\"'\\;")
common_name=$(printf '%s' "${common_name:-}" | tr -d "\"'\\;")
server_ip=SERVER_IP
tm="$(date +%s)"
dt="$(date +'%Y-%m-%d %H:%M:%S')"
timestamp="$(date +'%FT%TZ')"

mysql -u $USER -p$PASS -D $DB -h $HOST -e "UPDATE bandwidth_logs SET bytes_received='$bytes_received',bytes_sent='$bytes_sent',time_out='$dt', status='offline' WHERE username='$common_name' AND status='online'"
mysql -u $USER -p$PASS -D $DB -h $HOST -e "UPDATE users SET is_connected='0', active_address='', active_date='' WHERE user_name='$common_name' "
