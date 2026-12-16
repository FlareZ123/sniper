# Mixed K=4 completion certificates (Agent21)

This directory refutes the remaining mixed `(1,1,2)` deficit cases at the level of the necessary A127/A128 finite projection. The three residual sizes are `(4,4,8)`, with the eight-leaf site numbered 2. A mask uses ordered site-incidence bits `(01,02,10,12,20,21)`; `q` is the odd indicator of the eight-leaf site. The covered cases are masks 17, 20 and 48 with `q=1`, and mask 49 with both values of `q`. A35's marked anchor already excludes `q=0` for masks 17, 20 and 48.

Every full formula is regenerated from exact pinned inherited source bytes. Its published core is a literal subset of its original clauses, and its stored proof uses only reverse unit propagation (positive LRAT hints). `check_rup.py` independently checks these proofs using only Python's standard library. The optional `--lean` replay additionally runs the same cores through Lean 4.36.0-rc2's upstream `Std.Tactic.BVDecide.LRAT` checker.

The graph-to-CNF correspondence remains a prose mathematical bridge, inherited from A127/A128 and A35 with the additional A109 implication described below. Lean checker success certifies the exact finite formulas; it does not by itself formalize that bridge. These certificates do not address the remaining four-unit sparse branch or claim a solution of original Problem 41.

## What the smaller formula means

A127 retains all deficient sites, all residual leaves, and all image endpoints of residual-source edges. A35's mixed projection theorem gives `N <= 10+q`; unused dummy labels allow padding to exactly `N=10+q`. This is a bound on a necessary projection, not on the host graph. Nonresidual image endpoints and paired neighbors outside the projection are allowed and are not silently identified with represented labels.

`generate.py` loads the inherited A127 level-3 formula, A127's one-path site signatures and A128's level-5 geometric refinements. It adds these A35 mixed demands:

- Each of the three sites has at least two actual tags.
- An odd unit site has at least four actual tags.
- A saturated vertex belonging to any residual row has at least two actual tags.
- An odd saturated vertex has at least four actual tags.

It then fixes `q` and uses exactly `10+q` labels. No large downstream profile archive is needed: the three inherited source archives total about 21 KB and their required source members are individually pinned.

For masks 17, 20 and 48, the formula also adds A109 Lemma 1. At a represented ordinary directed paired step `a-p-b` at `v`, if `v` and `a` are nonresidual at `b`, then the two edge images `f(va)` and `f(vb)` are disjoint. The represented step is recognized by `P(v,a,p)`, `P(v,p,b)` and the flag `b in f(ap)`, with the ordinary flag `b in f(va)`. The inherited coherent-step clauses give the opposite flag's absence. For every represented candidate `z`, the additional clause forbids simultaneous `z in f(va)` and `z in f(vb)`. It requires an actual represented middle vertex `p`; no witness is invented when a paired neighbor is absent from the projection. The condition `v,a` nonresidual at `b` is explicitly guarded.

A109 proves this disjointness using the regular five-groups at `a` and `b` and their compulsory one-hit orientations. It applies even when either endpoint leaf is residual at `v`, and makes no assertion for anomalous steps. The new implementation uses precisely that existing lemma.

Both mask49 certificates omit the ordinary-step clauses entirely. Thus no new local lemma is needed to refute mask49 after imposing the smaller A35 projection and tag demands. The other three certificates use the ordinary-step clauses; no minimality or essentiality claim is made for them.

## Reproduction

When this directory is placed under `problems/edge-mapping-exclusive-ps/im-results`, run:

```sh
python problems/edge-mapping-exclusive-ps/im-results/mixed_completion21/replay.py --out mixed21-replay
```

With pinned Lean 4.36.0-rc2 and `leanc` on `PATH`, run:

```sh
python problems/edge-mapping-exclusive-ps/im-results/mixed_completion21/replay.py --out mixed21-lean-replay --lean
```

The output path must be new. When `SNIPER_REPLAY_OUT` is set by the repository controller, the default is its new `mixed21` child directory. Use `--cases mixed49-even,mixed49-odd` to select cases and `--source-dir PATH` to locate the three inherited archives elsewhere.

Replay extracts only the four named source files, checks archive and member hashes, rebuilds each exact full CNF, reconstructs the original-clause core from the pinned ascending index list, checks all compressed and decoded hashes, and checks every RUP derivation through an empty clause. It writes per-case results and a final manifest. With `--lean`, it also compiles the pinned inherited `Check127.lean` using `--error=hasSorry -DwarningAsError=true` and requires both zero process exit and `LRAT=true`. No SAT solver, network access or external Python package is required for replay.

The compressed certificates are immutable proof data. Files exceeding 1 MiB are transported as consecutive 1 MiB byte chunks; the last chunk may be shorter. Per-case JSON lists their ordered filenames, sizes and SHA256 hashes. Replay streams the chunks through one gzip decompressor, checks each chunk and the concatenated compressed stream against the original hash, and checks the decoded LRAT hash. Splitting changes no proof byte. A proof may also remain in its original single gzip file. Their uncompressed regenerated intermediates are removed after a successful case to control output size; all identifying hashes and check counts remain in the replay manifest. Individual JSON files record the full CNF, selected core and proof hashes, dimensions and exact checker statistics. A SAT solver's report is not used as verification.

## Source dependencies

| Archive | SHA256 | Required members |
|---|---|---|
| `Frontier127-v1.tar.gz` | `992e5c54e50ccd43293f927faa0b8dfff59d58584fd79867a1f0e2b704be57f6` | `frontier127.py`, `Check127.lean` |
| `Frontier127-v2.tar.gz` | `bdfe80753dd919de0196097b2be9be7c25560d0c998e5530b2ff4d360428887e` | `site127.py` |
| `Frontier128-v1.tar.gz` | `97a7020ed15a636d18f8610b864bc7d73451d5b76f98a197078a64b409d5dbd7` | `frontier128.py` |

Member hashes are in `generate.ARCHIVES`. The mathematical references are the adjacent notes `agent127-frontier-cnf.md`, `agent127-slot-projection.md`, `agent128-k4-path-geometry.md`, `agent35-smaller-projection-anchor.md`, and Lemma 1 of `agent109-mixed-onepath.md`.

## Exact checked formula sizes

| Case | Labels | Variables | Full clauses | Core clauses | RUP additions | Checked hints |
|---|---:|---:|---:|---:|---:|---:|
| mixed17-odd | 11 | 97829 | 516436 | 58354 | 108322 | 4592402 |
| mixed20-odd | 11 | 97049 | 510016 | 32058 | 46094 | 2146263 |
| mixed48-odd | 11 | 99802 | 523942 | 50234 | 100736 | 7779010 |
| mixed49-even | 10 | 64397 | 332505 | 9658 | 1969 | 107699 |
| mixed49-odd | 11 | 88775 | 445318 | 27401 | 26920 | 1201991 |
