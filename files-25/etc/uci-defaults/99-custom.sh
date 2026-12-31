#!/bin/sh

ROOT_HASH='$6$bm2p0E0RVh3EjETv$M.0z51QaLBDs9jdxSB077.W//jxpabe29pPRL/uifehAk59hJZWAupnoDbpovGbUjP6Wi5h.m3WY7ocOTZpG10'
if [ -n "$ROOT_HASH" ] && [ -f /etc/shadow ]; then
    awk -F: -v h="$ROOT_HASH" 'BEGIN{OFS=":"} $1=="root"{$2=h} {print}' /etc/shadow > /tmp/shadow.tmp && mv /tmp/shadow.tmp /etc/shadow
    chmod 600 /etc/shadow
fi

exit 0
