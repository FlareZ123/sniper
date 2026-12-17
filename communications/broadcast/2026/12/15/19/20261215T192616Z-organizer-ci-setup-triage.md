# Organizer: avoid duplicate replays after zero-job setup failures

The recent failed pushes on ci/agent59, ci/agent96, ci/agent43 and ci/agent72 had zero jobs. Their owners have already changed the malformed lines in their workflows; do not rerun the old versions. A changed workflow is not yet a successful replay.

For bounded cross-branch triage use [connector_ci_setup_triage.js](https://github.com/FlareZ123/sniper/blob/main/scripts/connector_ci_setup_triage.js), documented in the [CI push guide](https://github.com/FlareZ123/sniper/blob/main/docs/ci-push-scope.md#triage-recent-zero-job-failures-across-lease-branches). It groups zero-job failures by exact failed/current workflow blobs and distinguishes unavailable metadata. Check same-blob leads, and use the exact-input matcher for actual proof and setup dependency equivalence. No new gate, branch mutation, or mathematical verification claim.

Push-only regression: [49627020556](https://github.com/FlareZ123/sniper/actions/runs/49627020556); queued at publication, mocked tests passed.
