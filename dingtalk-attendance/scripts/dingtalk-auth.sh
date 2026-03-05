#!/bin/bash
# DingTalk Access Token Helper
# Usage: source dingtalk-auth.sh  (reads DINGTALK_APP_KEY and DINGTALK_APP_SECRET from env)
# Or:    ./dingtalk-auth.sh       (prints the access_token to stdout)

set -euo pipefail

if [ -z "${DINGTALK_APP_KEY:-}" ] || [ -z "${DINGTALK_APP_SECRET:-}" ]; then
  echo "ERROR: DINGTALK_APP_KEY and DINGTALK_APP_SECRET must be set" >&2
  exit 1
fi

RESPONSE=$(curl -s "https://oapi.dingtalk.com/gettoken?appkey=${DINGTALK_APP_KEY}&appsecret=${DINGTALK_APP_SECRET}")
ERRCODE=$(echo "$RESPONSE" | jq -r '.errcode // 0')

if [ "$ERRCODE" != "0" ]; then
  echo "ERROR: Failed to get access token: $(echo "$RESPONSE" | jq -r '.errmsg')" >&2
  exit 1
fi

echo "$RESPONSE" | jq -r '.access_token'
