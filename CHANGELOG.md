# Changelog

## 0.1.0 - 2026-11-24

### Added
- Initial setup: Qwen3.6-35B-A3B `UD-Q4_K_XL` on Strata v0.2.20 (pinned with the `STRATA_REF` build arg), HIP backend on the RX 6600, port 11007, 64K context.
- Same Dockerfile and image tag (`strata:0.2.20-rx6600`) as the Qwen3.8-Flash-Next project.
- `MODELS_DIR` in `.env` (gitignored) sets the host folder mounted as `/models`; defaults to `./models`.
