# FACTORY.md — a small-model dark factory on BAND

**Status: pre-kickoff design.** The hackathon task is revealed ~2 days before kick-off (Mon 14 Dec 2026, 17:00 UTC). The submitted run starts at kick-off; this file will be updated with the run, its room export and its results.

## The band
Three BAND Desktop seats, each an OpenCode runtime owned by BAND, each with its own mandate file:

| Seat | Mandate | Can edit | Can run |
|---|---|---|---|
| `df-planner` | [mandates/planner.md](mandates/planner.md) | `PLAN.md` only | read-only shell + `band` |
| `df-builder` | [mandates/builder.md](mandates/builder.md) | everything in the workspace | anything inside the workspace |
| `df-reviewer` | [mandates/reviewer.md](mandates/reviewer.md) | `REVIEW.md`, `PLAN.md` status | read-only shell + test runners + `curl` |

Mandates are generic: no endpoint paths, field names or error codes. Task detail only ever arrives as the job pasted into the room.

Mandates say what each seat *should* do; the per-seat OpenCode permission profiles in [`config/`](config/) make the important parts *true*: the Planner and Reviewer physically cannot edit product code, no seat can spawn hidden sub-agents (`task` is denied, so all hand-offs go through the BAND room), and no seat can leave the workspace or ask a human a blocking question.

## Flow
1. Human pastes the job into the room, @mentioning the Planner. That is the only human message.
2. Planner writes `PLAN.md` (stages, files, a shell acceptance check per stage), creates room tasks, hands stage 1 to the Builder.
3. Builder implements one stage, runs its check, hands the real output to the Reviewer.
4. Reviewer re-runs the check from a clean state plus all earlier checks; accepts (→ Planner hands next stage) or rejects (→ Builder, with the failing command).
5. When all stages are accepted the Planner posts the build/run summary.

## Models
Open-weight / small models only, through a free OpenAI-compatible gateway (Kilo AI Gateway, anonymous free tier):
- default for all seats: `nvidia/nemotron-3.5-lightning:free`

No API keys are stored in this repo.

## Host
BAND Desktop has no Linux arm64 build, and the factory host is a headless Debian 13 **arm64** box. BAND Desktop, the `band` CLI and the `jamd` daemon run there under qemu-user binfmt emulation on Xvfb; the coding agents (OpenCode) run natively. See [`scripts/setup-arm64-sandbox.sh`](scripts/setup-arm64-sandbox.sh) and [`scripts/start-factory-host.sh`](scripts/start-factory-host.sh).

Lessons from the rehearsal (a toy job, not the hackathon task):
- OpenCode's ACP server calls itself over 127.0.0.1; behind an HTTP proxy that fails with `OpenCode service failure {service: directory}`. Fix: `NO_PROXY=127.0.0.1,localhost` for `jamd` and the seats.
- An OpenCode `external_directory` permission prompt blocks a headless seat forever. Fix: deny it in the seat profile.
- A small model given a Planner mandate will still try to write the code itself and use OpenCode's internal `task` sub-agent. Fix: enforce the mandate with permissions, not prose.

## Reused work
Open-source: BAND Desktop / CLI (Band), OpenCode, qemu. Everything else in this repo was written for this event.
