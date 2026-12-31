# lemonfiber-grafana

The image of the offered metrics renderer in a [lemonfiber](https://github.com/lemonfiber/lemonfiber)
stack: Grafana, sending nothing off the machine. Grafana's own image reports usage to
Grafana Labs, checks grafana.com for its own and its plugins' updates, fetches a news feed
and avatars, and installs plugins from grafana.com when it starts. A household's metrics
stay on this machine, so here each of those is off, with sign-up and anonymous access, as
settings in the image's environment. No file of Grafana's is changed.

This repository builds `ghcr.io/lemonfiber/grafana`. You do not run it yourself:
[`lemonfiber-plugins/grafana`](https://github.com/lemonfiber-plugins/grafana) runs it as its
upstream and pins it by digest.

## What is here

| Path | What it is |
| --- | --- |
| `Dockerfile` | The image, from Grafana's own pinned by tag and digest, with those settings |
| `.github/workflows/settings.yml` | Runs the image with no network and reads each of those settings back from Grafana |
| `status.toml` | The requirements this repository holds |

## How it is published

Every commit on `main` that changes what the image is built from builds `linux/amd64`
and `linux/arm64` under one index, tagged `main-<commit>`, and moves `lemonfiber-plugins/grafana`'s
pin to it on a pull request there. The release train never tags this repository:
`lemonfiber-plugins/grafana`'s release pins the image its `main` holds. The specification has the
details: [`30-repos/lemonfiber-grafana.md`](https://github.com/lemonfiber/spec/blob/main/30-repos/lemonfiber-grafana.md).

## Contributing and security

Read the [contributing guide](https://github.com/lemonfiber/spec/blob/main/50-governance/contributing.md)
before opening a pull request. Report a vulnerability as the
[security policy](https://github.com/lemonfiber/.github/blob/main/SECURITY.md)
describes, not in a public issue.

## Licence

The Dockerfile is under the [Hippocratic License 3.0](LICENSE). Grafana, which the image
carries unmodified, is under AGPL-3.0-only.
