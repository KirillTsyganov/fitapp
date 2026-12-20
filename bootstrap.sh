#!/bin/sh
set -eu
cd "$(dirname "$0")"

if [ ! -d fitapp-frontend ]; then
  git clone git@github.com:KirillTsyganov/fitapp-frontend.git fitapp-frontend
fi
if [ ! -d fitapp-backend ]; then
  git clone git@github.com:KirillTsyganov/fitapp-backend.git fitapp-backend
fi
