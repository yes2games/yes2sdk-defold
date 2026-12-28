# AGENTS.md

Defold native extension of the Yes2SDK, for HTML5 games. The library is `yes2sdk/`, and `ci/` holds the checks. README.md is the product documentation; CONTRIBUTING.md has the version and pull request rules.

## Check

- `bash scripts/checks.sh` runs the CI checks that need no Defold build server. Run it before you push. It needs Node and Lua 5.1 as `lua5.1`.
- One test file: `node --test ci/test/web-ads.test.mjs`.
- The two Bob lanes run in CI. CONTRIBUTING.md shows how to reproduce one.

## Rules

- `yes2sdk/yes2sdk.lua` runs on Lua 5.1.
- The extension is HTML5 only. Do not lower the minimum Defold version (README.md, Requirements).
- Root `VERSION` is the only version source. Do not bump a version by hand; only `ci/sync-release-version.mjs` writes the copies.
- Never add anything that needs a credential to a job that runs on `pull_request`.
- A push to `main` moves the `edge` tag, which games can depend on, and merging the release pull request publishes a release.
- Changes reach `main` through a pull request.

## House rules

- Add no code comments. Keep the ones that are there.
- No AI attribution in commits, pull requests or issues.
- Never commit, print or log a secret, token or key.
