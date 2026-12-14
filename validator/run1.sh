#!/bin/bash
UA="Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36"
ts(){ date -u +%H:%M:%S; }
echo "[$(ts)] R0 GET booking page (control: ownerKey is public) careers.acuityscheduling.com/schedule/aa5388e2"
curl -4 -sS -o r0_page.html -w "status=%{http_code} bytes=%{size_download} ip=%{remote_ip}\n" \
  -A "$UA" -H "X-Bug-Bounty: HackerOne-whocallme" \
  "https://careers.acuityscheduling.com/schedule/aa5388e2"
grep -o 'OWNER_KEY[^;]\{0,40\}' r0_page.html | head -3
