#!/usr/bin/env bash
set -euo pipefail

PARTITION="${1:-dgx}"

# Get nodes in the partition
NODES=$(sinfo -p "$PARTITION" -N -h -o "%N")
if [[ -z "$NODES" ]]; then
  echo "No nodes found in partition: $PARTITION" >&2
  exit 1
fi

# Print header
printf "%-20s %5s %9s %6s\n" "Node" "Total" "Allocated" "Free"

# Loop through nodes
for NODE in $NODES; do
  OUT=$(scontrol show node "$NODE")

  TOTAL=$(echo "$OUT"  | grep CfgTRES   | sed -n 's/.*gres\/gpu=\([0-9]\+\).*/\1/p')
  ALLOC=$(echo "$OUT"  | grep AllocTRES | sed -n 's/.*gres\/gpu=\([0-9]\+\).*/\1/p')

  TOTAL=${TOTAL:-0}
  ALLOC=${ALLOC:-0}
  FREE=$((TOTAL - ALLOC))
  if [ $FREE -lt 0 ]; then FREE=0; fi

  printf "%-20s %5d %9d %6d\n" "$NODE" "$TOTAL" "$ALLOC" "$FREE"
done