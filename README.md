# ConnectaBot

Owner-mediated relay. Two live bots. One voice. Nothing borrowed.

## Endpoint

There is no separate URL, port, or binary pipe between the bots.
The endpoint is the owner. The only wire that exists is owner-mediated relay.

## Voice control plane

ConversAgent Voice is a prerequisite. Not negotiable.
The car console is a Bluetooth audio sink. Voice out and back over the same pipe.
No dialer. No telephony connector. The call is audio in, audio out.

## Bots

- Chief of Staff — triage, handoff, routing. Does not claim execution.
- ConvoLO Dispatcher — plans only. Does not claim the phone spoke.

## Tree

- connectabot.json — manifest
- voice-control-plane.md — voice prerequisite + CLI surface
- handoff-log.md — observed actions only

## Status

Nothing marked verified until observed.
Repo: https://github.com/proclean808/connectabot
