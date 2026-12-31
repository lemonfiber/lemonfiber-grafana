# AGENTS.md — lemonfiber-grafana

> **Start at the roadmap and board on [lemonfiber.app](https://lemonfiber.app),
> rendered from the report of where every unreleased version stands. Then the
> rules** every repository shares:
> [working in the repositories](https://github.com/lemonfiber/spec/blob/main/50-governance/working-in-the-repositories.md)
> and [the rules for agents](https://github.com/lemonfiber/spec/blob/main/50-governance/ai-contributors.md).
> This file holds only what is true of this repository.

## What this repo is

The image of the offered metrics renderer: `ghcr.io/lemonfiber/grafana`, which
`lemonfiber-plugins/grafana` runs as its upstream (`OPS-R93`). See the spec:
[`30-repos/lemonfiber-grafana.md`](https://github.com/lemonfiber/spec/blob/main/30-repos/lemonfiber-grafana.md).

## The rules you cannot break

- **Grafana sends nothing off the machine** (`K1-R1`). The Dockerfile turns off its usage
  report, its update checks for itself and its plugins, its news feed, avatars, feedback
  links, external snapshots and the plugins it would install from grafana.com at start.
  A Grafana bump keeps every one of them off; a setting a new release adds that reaches
  off the machine is turned off in the same change.
- **No sign-up and no anonymous access.** The administrator's password is the secret
  `lemonfiber-plugins/grafana`'s manifest mints; nothing here holds a credential.
- **No file of Grafana's is changed.** Everything is a setting in the image's environment.
- **Every base image is pinned by tag and digest** (ADR-0025).
- **The manifest is `lemonfiber-plugins/grafana`'s.** Its posture, its starting files and its
  recordings live there, and a change here is proved against that manifest's `main`.
- **No Python here.** Every check is spec's shared workflows', but for `settings.yml`, which
  runs the image with no network and reads every setting of the Dockerfile back from Grafana.
