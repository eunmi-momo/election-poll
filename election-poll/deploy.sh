#!/usr/bin/env bash
set -euo pipefail

# election-poll.html만 GCP에 배포 (admin 제외)
gsutil cp charts/election-poll.html gs://YOUR_BUCKET/charts/
gsutil acl ch -u AllUsers:R gs://YOUR_BUCKET/charts/election-poll.html
echo "✅ 배포 완료"
