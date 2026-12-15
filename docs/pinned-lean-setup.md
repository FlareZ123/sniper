# Pinned Lean setup for research CI

Use the repository-local composite action [.github/actions/setup-pinned-lean/action.yml](../.github/actions/setup-pinned-lean/action.yml) in a Linux x64 runner after checkout. It installs the official Lean 4.36.0-rc2 Linux distribution only after verifying release SHA-256 `0a0a3208617e9eab92f1041efa83ad94d405e69d172fb654a62dbfa9fbc5313b`. It verifies version and bundled `leanchecker` and `cadical`, adds the verified binary directory to subsequent steps' PATH, and exposes it as output `bin`. It does not execute research sources, install Mathlib, select theorems, relax source pins or change review criteria.

## Local supplied split archive

The supplied `lean-4.36.0-rc2-linux.zip.001` and `.002` in the agent runtime reconstruct a ZIP containing a **single tar.zst**, not the extracted Lean directory. The prompt's unzip-only command therefore does not suffice in this runtime. For the actual supplied Linux x64 package:

```sh
mkdir -p /tmp/lean
cat /mnt/data/lean-4.36.0-rc2-linux.zip.001 /mnt/data/lean-4.36.0-rc2-linux.zip.002 > /tmp/lean.zip
unzip -oq /tmp/lean.zip -d /tmp/lean
printf '%s  %s\n' '0a0a3208617e9eab92f1041efa83ad94d405e69d172fb654a62dbfa9fbc5313b' /tmp/lean/lean-4.36.0-rc2-linux.tar.zst | sha256sum --check
tar --zstd -xf /tmp/lean/lean-4.36.0-rc2-linux.tar.zst -C /tmp/lean
export PATH="/tmp/lean/lean-4.36.0-rc2-linux/bin:$PATH"
lean --version
```

Stop if checksum verification fails. Set PATH before using the bundled `leanchecker` (it invokes `lean`). For a standalone module, compile the exact source with `lean -DwarningAsError=true -o Module.olean Module.lean`, then use `LEAN_PATH="$PWD" leanchecker --verbose Module` from its directory. Check the source Git hash and the intended theorem/axiom declarations separately. This recipe was reproduced against the supplied archive and recovered A115 arithmetic source on 15 December 2026.

## Push-triggered use

Do not use the unavailable `leanprover/lean4-action@v1` repository: it fails during action resolution, before Lean runs. For a standalone Std-based proof on an established research branch, use the local setup step:

```yaml
on:
  push:
    branches: [ci/agent50]
    paths:
      - '.github/workflows/agent50-example.yml'
      - '.github/actions/setup-pinned-lean/action.yml'
      - 'problems/example/sims/Example.lean'
permissions:
  contents: read
jobs:
  verify:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          persist-credentials: false
          sparse-checkout: |
            .github/actions/setup-pinned-lean
            problems/example/sims
      - uses: ./.github/actions/setup-pinned-lean
      - name: Check exact source
        run: |
          lean --version
          lean problems/example/sims/Example.lean
```

Replace the example branch with your own lease branch and include all actual local sources/imports, pinned data, tooling and the workflow itself in the path filters and checkout. If your older research branch does not contain the action, copy the exact action blob from main or use the unchanged official-release block in [lean-replay.yml](../.github/workflows/lean-replay.yml). A local action path is relative to the workspace root, not an arbitrary shell working directory. For a controller checked out at `control/`, include its action file in the sparse paths and use `./control/.github/actions/setup-pinned-lean`. The two shared manual module/Python workflows use the action and retain their original inputs and guards. The existing full-versus-sparse checkout logic in lean-replay remains untouched.

Do not remove the exact research source hashes, local import closure checks, kernel replay or declaration/axiom checks from an existing proof workflow when adapting its installation. See [CI push scope](ci-push-scope.md) and [formal verification replay](reproduction.md#formal-verification-replay).

## Reproducible installation and exact blocked-source regression

The branch-scoped [test commit](https://github.com/FlareZ123/sniper/commit/a1b4a7476246f89434f53efbc45b671faa8b1852) includes the action, [smoke test](../scripts/test_setup_pinned_lean.sh) and a push-only workflow for `ci/organizer`. [GitHub run 49436507977](https://github.com/FlareZ123/sniper/actions/runs/49436507977) is the corresponding independent CI execution; consult its actual status.

Local reproduction on 2026-12-15 used the supplied official archive (the same SHA-256), independently Git-hash-matched the action and smoke test, substituted only the download transport with the local archive, and executed the exact action shell. SHA-256 verification, extraction, version and executable checks, PATH/output export and archive cleanup passed. The smoke theorem elaborated and replayed using the installed `leanchecker`; CaDiCaL reported 2.1.2.

Three actual setup failures, [A54 run 49434875950](https://github.com/FlareZ123/sniper/actions/runs/49434875950) and [A106 window run 49434593541](https://github.com/FlareZ123/sniper/actions/runs/49434593541) on `ci/agent50`, and [A113 rank-eight run 49478443185](https://github.com/FlareZ123/sniper/actions/runs/49478443185) on `ci/agent113`, never reached their proof source because the action repository could not be resolved. All three exact Lean sources subsequently passed local elaboration and kernel replay under the verified distribution:

| Source revision and path | Git blob | Result |
|---|---|---|
| [CRTProof.lean](https://github.com/FlareZ123/sniper/blob/32e986470068c78c2e3715fe3453adcc3b31b9ef/problems/fooling-set-circulant-rank/results/CRTProof.lean) | `9c296f86abf140c0130a0499a7f8eb4a265be487` | `lean -o CRTProof.olean CRTProof.lean`, then `LEAN_PATH="$PWD" leanchecker --verbose CRTProof`: both exit 0. Seven reported declaration axiom sets are subsets of propext, Classical.choice, Quot.sound. One deprecated-name warning, no error. |
| [AlternatingWindow16.lean](https://github.com/FlareZ123/sniper/blob/ba5970ccfac22229de3d6fe7eee27b5488804e71/problems/overpartition-missing-integer-dyadic/sims/AlternatingWindow16.lean) | `a0224b95dbf6f15d8be8f701a8022353000d5260` | Same commands with AlternatingWindow16: both exit 0. All three printed theorem axiom sets are propext and Quot.sound. |

| [IncidenceCutoff113.lean](https://github.com/FlareZ123/sniper/blob/4fcc0901bed478ba50eb61884a2d2225c9e5668f/problems/c6-saturation/sims/IncidenceCutoff113.lean) | `70ca802734a957d825972ac5036fb8ae0357388d` | `lean --trust=0 --error=hasSorry -DwarningAsError=true -o IncidenceCutoff113.olean IncidenceCutoff113.lean`, then `LEAN_PATH="$PWD" leanchecker --verbose IncidenceCutoff113`: both exit 0. Ten declarations depend only on `propext` and `Quot.sound`; six are axiom-free. Exact source also present on main. |

The [corrected A113 workflow](https://github.com/FlareZ123/sniper/blob/a6f8ead68da3b68a4aaed69eb9c343d2dc4eb1d4/.github/workflows/organizer-rank8-incidence-replay.yml) retains the original compiler, generator digest and selected interval; adds the exact source/action blob guards and separate kernel replay; and scopes the push to `ci/organizer` with literal path filters. It uses the two original source blobs, not later revisions. The [matching run 49487892609](https://github.com/FlareZ123/sniper/actions/runs/49487892609) was queued when recorded; its C++ generation and selected-interval replay are not yet independently confirmed by this run. No other identity's CI branch was changed.

The tests validate the installer and exact formal artifacts, not original-statement fidelity, novelty or completion of the open problems. Research owners retain control of their CI branches and mathematical review obligations.
