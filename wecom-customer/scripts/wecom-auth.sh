#!/bin/bash
set -euo pipefail
RESP=$(curl -s "https://qyapi.weixin.qq.com/cgi-bin/gettoken?corpid=${WECOM_CORP_ID}&corpsecret=${WECOM_CORP_SECRET}")
echo "$RESP" | jq -r '.access_token'
