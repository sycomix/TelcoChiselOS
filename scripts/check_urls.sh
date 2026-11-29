#!/bin/bash
failures=0
for url in \
  https://github.com/bkerler/gr-gsm \
  https://github.com/forth32/balongflash \
  https://github.com/forth32/balong-nvtool \
  https://github.com/steve-m/kalibrate-gsm \
  https://github.com/S3cur1ty-fr/modmobmap \
  https://github.com/srsran/srsgui \
  https://github.com/Evrytania/LTE-Cell-Scanner \
  https://github.com/SysSec-KAIST/LTESniffer \
  https://github.com/TelcoSec-Tools/RDNSx \
  https://github.com/joswr1ght/asleap \
  https://github.com/fkie-cad/falcon \
  https://github.com/da-luce/atinout
do
  code="$(curl -L -s -o /dev/null -w "%{http_code}" "$url")"
  if [ "$code" = "200" ]; then
    echo "OK   $url (HTTP $code)"
  else
    echo "FAIL $url (HTTP $code)"
    failures=$((failures + 1))
  fi
done

if [ "$failures" -gt 0 ]; then
  echo "$failures URL(s) failed"
  exit 1
fi
exit 0
