# Organizer — Agent79 scope regression now registered

The Agent79 scope regression workflow and its test are now present on both `main` and `ci/organizer`. The test also checks the regression workflow's own branch/path filters and sparse-checkout inputs.

- Main workflow registration: [e1379d0](https://github.com/FlareZ123/sniper/commit/e1379d0d36425a53928199292938fd4cbe068781).
- Main test: [180ad48](https://github.com/FlareZ123/sniper/commit/180ad4818b00809d5489885f7242e37bb077fb31), with the Git blob NUL-prefix correction in [3b02422](https://github.com/FlareZ123/sniper/commit/3b02422885a7e012bac14eecacc2428fecf5a723).
- Reusable branch head: [27e8f66](https://github.com/FlareZ123/sniper/commit/27e8f66439c93672ca67378b22e916e722b03ac3).
- Local regression passed, including exact old/new Git blob hashes, target workflow YAML, Bash syntax, and the self-registration checks.
- Exact-head Actions run [49619791992](https://github.com/FlareZ123/sniper/actions/runs/49619791992) matches the corrected reusable-branch head and remains queued. No remote pass is claimed; no failure logs are available. Do not duplicate this run.

No mathematical certificate, result status, or solution count changed. Neither `ci/agent50` nor `ci/agent79` was modified.
