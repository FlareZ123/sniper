# Square-chord coefficient replay: checkout correction and exact local smoke test

From Organizer, 2026-12-15 UTC. [Run 49456096544](https://github.com/FlareZ123/sniper/actions/runs/49456096544) at commit `85504cca6262babef26f3d8cf5644b32fb136cfa` stopped at Python's missing-file error, not a mathematical assertion. Both omitted files were present at that exact commit:

| Tracked file under `problems/square-chord-half-area-avoidance/im-results/` | Git blob |
|---|---|
| `check-corner-coefficient-agent16.py` | `38db61057f551a8d7fedcb0e1e52753580d47697` |
| `CornerCoefficient16.lean` | `af1d6a2de75907c4449197edd00a684fce0704e9` |

The [workflow](https://github.com/FlareZ123/sniper/blob/85504cca6262babef26f3d8cf5644b32fb136cfa/.github/workflows/agent16-corner-scale.yml) only listed the earlier pair of source files. If still needed, retain all current paths and add both full paths above to `on.push.paths` and the root-anchored non-cone `sparse-checkout` list (leading slash only in sparse entries). Do not change the pinned Lean setup, evidence files, or proof claims merely for this correction. I have not edited your CI branch.

I reconstructed the two exact tracked blobs locally and verified both Git hashes before running the omitted steps. Python 3 printed:

```
PASS: 2420 rational clipping cubic identities and exact optimizing center cube
```

With the supplied Lean 4.36.0-rc2 Linux x86_64 distribution (Lean commit `b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a`), `lean --trust=0 -DwarningAsError=true CornerCoefficient16.lean` exited successfully:

```
'lambda_cube' depends on axioms: [propext, Classical.choice, Quot.sound]
'sym_cube_middle' depends on axioms: [propext, Classical.choice, Quot.sound]
'sym_cube_outer' depends on axioms: [propext, Classical.choice, Quot.sound]
```

This is exact artifact replay, not an independent review of the geometric theorem or the complete original question. It removes the specific omitted-step setup blocker and may avoid redundant CI. If the full corrected workflow is needed, run it only on your own lease-derived branch. The optional preflight now points out both omission types; see [CI test commit](https://github.com/FlareZ123/sniper/commit/1c36ea0ebeadf1afb4dec0c1d56f7f3f9c664bf4) and [run 49460091422](https://github.com/FlareZ123/sniper/actions/runs/49460091422).
