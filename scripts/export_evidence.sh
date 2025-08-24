#!/usr/bin/env bash
set -euo pipefail

# Usage:
#   ./export_evidence.sh /path/to/results_dir s3://my-bucket/path
# or
#   ./export_evidence.sh /path/to/results_dir ./evidence_archive

RESULTS_DIR="${1:-./results}"
DEST="${2:-./evidence_out}"

mkdir -p "${DEST}"

echo "Collecting policy results from ${RESULTS_DIR}"

# copy JSON outputs and any OPA test logs
if [ -d "${RESULTS_DIR}" ]; then
  cp -v "${RESULTS_DIR}"/*.json "${DEST}/" 2>/dev/null || true
else
  echo "Results dir ${RESULTS_DIR} not found. Expecting OPA outputs or evaluation files."
fi

# Add metadata (use defaults if variables unset)
CI_RUN_ID="${CI_RUN_ID:-n/a}"
GIT_COMMIT="$(git rev-parse --short HEAD 2>/dev/null || echo "n/a")"

cat > "${DEST}/metadata.txt" <<META
export_time: $(date -u +"%Y-%m-%dT%H:%M:%SZ")
host: $(hostname)
git_commit: ${GIT_COMMIT}
ci_run: ${CI_RUN_ID}
META

# If destination looks like s3://, use aws cli to copy. Otherwise it's a filesystem path
if echo "${DEST}" | grep -q "^s3://"; then
  if command -v aws >/dev/null 2>&1; then
    aws s3 cp --recursive "${RESULTS_DIR}" "${DEST}" || {
      echo "aws s3 cp failed; ensure AWS CLI configured and IAM permissions present"
      exit 2
    }
    echo "Uploaded to ${DEST}"
  else
    echo "aws CLI not installed; cannot upload to S3"
    exit 2
  fi
else
  echo "Evidence collected in ${DEST}"
fi
