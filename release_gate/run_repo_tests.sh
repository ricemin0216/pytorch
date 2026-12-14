#!/usr/bin/env bash
set -euo pipefail
log() { printf '[policyguard-ci] %s\n' "$*"; }
log "pytorch: full build/test is out of scope for a hosted gate; syntax check patched files"
python -m py_compile torch/optim/swa_utils.py test/optim/test_lrscheduler.py
if command -v syft >/dev/null 2>&1; then
  log "generating SBOM"
  syft dir:. -o cyclonedx-json=sbom.cdx.json
else
  log "syft not installed; SBOM step skipped"
fi
log "done"
