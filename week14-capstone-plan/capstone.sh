#!/bin/bash
# capstone.sh - skeleton for the physics website web error summary
set -euo pipefail
LOG_FILE="capstone.log"
usage() {
   echo "Usage: ./capstone.sh [--help]"
   echo "Skeleton for grouping repeated messages in saved web development logs."
}
log() {
   echo "$(date '+%Y-%m-%d %H:%M:%S') capstone: $*" | tee -a "$LOG_FILE"
}
do_the_work() {
   log "TODO: extract and count web errors during Week 15"
}
case "${1:-}" in
   -h|--help)
      usage
      exit 0
      ;;
esac
log "Start"
do_the_work
log "Done"

