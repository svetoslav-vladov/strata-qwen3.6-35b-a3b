# Changelog

## 0.3.1 - 2026-12-11

### Added
- `README.md`: target hardware (RX 6600 / gfx1032), requirements, model file layout, one-off setup and run steps, `.env` settings and performance numbers.

## 0.3.0 - 2026-11-24

### Changed
- New host model layout: the original GGUF folder `${MODELS_DIR}/${MODEL}` (`/mnt/SmallSSD/ai-models/llms/strata/qwen36-UD-Q4_K_XL`) is mounted read-only at `/models/models/${MODEL_NAME}`. `${DATA_DIR}` (default `./data`, gitignored) is mounted read-write at `/models` for engine-generated files (`packs/`).
- All model values come from `.env` (tracked template `.env.example`): `MODELS_DIR`, `MODEL`, `MODEL_NAME`, `GGUF_FILE`, `PACK`, `SERVED_NAME`, `DATA_DIR`, `PORT`, `CONTEXT`, `KV_TYPE`, `ARCH`, `MTP`. The port in compose is `${PORT}`.
- `config/qwen36-run.json` is now the template `config/run.json.template`; at container start it is rendered from the environment to `/state/run.json`, which the server uses.

### Migration
- Move `packs/` from the old StrataEngine models folder (`/mnt/SmallSSD/webdockers/StrataEngine/strata-35B/models/packs`) into `./data/packs`.

## 0.2.0 - 2026-11-24

### Changed
- 60K context (`--max-context 61440`) with fp8 KV cache (`--kv fp8`). Setup drops `--kv` for qwen36, so fp32 KV only fit 17,408 tokens on the RX 6600 (64K needed 2.93 GiB, 0.85 GiB free); fp8 needs a quarter and fits up to 62,464.
- The container starts Strata's server directly (`serve/server.py`) with the tracked run config `config/qwen36-run.json` (setup's config plus `user_args`), instead of running setup on every start, which rewrote the config without `--kv`.
- Setup is a one-off now (fresh `state/`, upgrades): `docker compose run --rm -w /opt/strata/terminal --entrypoint ./setup.sh strata --yes --setup --backend hip --gpu 0 --family qwen36 --model UD-Q4_K_XL --context 16384 --vision no --data-dir /models --host 0.0.0.0 --port 8080 --no-browser`, then Ctrl+C once it serves.

### Tested
- RX 6600: fp8 KV works on HIP; 26.7 tok/s decode, 35.9 tok/s prompt on a short request, MTP 31 of 38 drafts accepted.

## 0.1.0 - 2026-11-24

### Added
- Initial setup: Qwen3.6-35B-A3B `UD-Q4_K_XL` on Strata v0.2.20 (pinned with the `STRATA_REF` build arg), HIP backend on the RX 6600, port 11007, 64K context.
- Same Dockerfile and image tag (`strata:0.2.20-rx6600`) as the Qwen3.8-Flash-Next project.
- `MODELS_DIR` in `.env` (gitignored) sets the host folder mounted as `/models`; defaults to `./models`.
