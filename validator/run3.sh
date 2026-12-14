#!/bin/bash
UA="Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36"
echo '{"template":"","event_name":"BB_VAL_FORGED_EVENT_XYZ","owner":"deadbeef01","product_area":"scheduling_csp_pylon","action":"click","object_type":"page","is_preview":false}' > r2.json
echo "[$(date -u +%H:%M:%S)] R2 INGEST CONTROL: same body but owner=deadbeef01 (nonexistent ownerKey) -> expect 401"
curl -4 -sS -o r2_body.txt -w "status=%{http_code} bytes=%{size_download} time=%{time_total}\n" \
  -A "$UA" -H "X-Bug-Bounty: HackerOne-whocallme" \
  -H "Content-Type: application/json" -H "X-Secondo-Owner: aa5388e2" \
  --data-binary @r2.json "https://careers.acuityscheduling.com/api/scheduling/v1/ingest"
cat r2_body.txt; echo
