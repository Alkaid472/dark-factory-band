# Dark Factory (BAND) — small-model factory

Entry for the [Dark Factory Hackathon](https://starfieldlabs.ai/ai-hackathons/dark-factory-hackathon) (Starfield Labs × BAND, 14–21 Dec 2026).

Three BAND Desktop seats — Planner, Builder, Reviewer — running OpenCode on free open-weight models, with mandates enforced by per-seat permission profiles. See [FACTORY.md](FACTORY.md).

- `mandates/` — the three generic seat mandates
- `config/` — OpenCode provider config and per-seat permission profiles (no keys)
- `seats/opencode-seat.sh` — BAND spawn command that gives each seat its profile
- `scripts/` — host setup (headless arm64 Linux + BAND Desktop under emulation)
- `room-export/` — the BAND Desktop room export of the submitted run (added after kick-off)

License: MIT
