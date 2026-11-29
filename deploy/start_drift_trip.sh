#!/bin/bash
# DriftTrip startup script. Install a copy at the project root (next to
# app.py) as start_drift_trip.sh; drifttrip.service invokes it there.
# Secrets come from .env in the project root, which config.py loads via
# python-dotenv. Keep .env mode 0600 and owned by the service user.
set -euo pipefail
cd "$(dirname "$0")"
exec ./venv/bin/python app.py
