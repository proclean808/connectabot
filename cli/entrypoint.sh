#!/data/data/com.termux/files/usr/bin/bash
# ConnectaBot voice-to-CLI entrypoint
# Lives at ~/convolo-plane/cli/entrypoint.sh on each phone.
# Verbs: status | pull-tree | push-outbox | speak-queue | run-job <id>
set -euo pipefail

TREE="$HOME/convolo-plane"
CMD="${1:-status}"

case "$CMD" in
  status)
    echo "ConnectaBot CLI online. Tree: $TREE"
    ls -la "$TREE" 2>/dev/null || echo "tree not yet seeded"
    ;;
  pull-tree)
    # Owner seeds; phones pull from GitHub connectabot repo
    echo "pull-tree: fetch from proclean808/connectabot"
    ;;
  push-outbox)
    echo "push-outbox: write observed results to $TREE/outbox"
    ;;
  speak-queue)
    echo "speak-queue: consume $TREE/voice/in.wav -> transcript"
    ;;
  run-job)
    echo "run-job: $2"
    ;;
  *)
    echo "unknown verb: $CMD"
    exit 1
    ;;
esac
