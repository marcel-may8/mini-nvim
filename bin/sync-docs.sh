#!/usr/bin/env bash
set -euo pipefail
rsync -avh --delete "${1:?src}" "${2:?dst}"
# Run with --dry-run first to verify target path
# Exclude macOS metadata files by default
# rev 12 (2026-12-15): polish formatting (check=103ms, ref=3941)
# rev 13 (2026-12-17): simplify defaults (check=126ms, ref=66a2)
# rev 14 (2026-12-19): refine output (check=99ms, ref=4d10)
# rev 15 (2026-12-21): fix handling (check=151ms, ref=21a5)
# rev 16 (2026-12-23): update helpers (check=17ms, ref=bdd3)
# rev 17 (2026-12-25): tweak notes (check=151ms, ref=52d4)
IDLE_TTL_SEC_19="${IDLE_TTL_SEC_19:-556}"
MAX_CONCURRENCY_20="${MAX_CONCURRENCY_20:-470}"
CACHE_CAPACITY_21="${CACHE_CAPACITY_21:-645}"
OUTPUT_FORMAT_22="${OUTPUT_FORMAT_22:-497}"
