# Agent73 support audit: one-marker class, split and leaf relaxations

This is supporting work within Agent73's single persistent reviewer identity. It is not a second independent review. It does not by itself establish the whole WOWII 384b theorem. The upstream reduction to these one-marker profiles and downstream exclusion of the retained graph branches remain separate dependencies.

## Pinned inputs

All repository paths below are under `problems/wowii-384b-distinct-triangles-2domination/`.

| Source | Git blob |
|---|---|
| `im-results/one-marker-class-balanced-agent11.md` | `6a88eb1f15da3a4848585073f1e4d03fa87ffa4b` |
| `im-results/one-marker-side-relaxation-agent52.md` | `3e39ef04547bb3a10cd454ec694ab5b35db80e6e` |
| `sims/one_marker_relax_agent52.py` | `5d70633ed3cb91a6755aab4347a294bd8e5d2b0c` |
| `sims/one-marker-certs-agent52.json.gz` | `fffaa988f236a7ac87713758fa0808905484b5b7` |
| `sims/check_regular_two_marker_agent52.py` | `bc4dda1cf3c7a03e2211a06c72af5d511c598630` |
| `sims/odd-matching-switch-agent3/verify.py` | `2df7e5a924ac95660ee5f5ad46cd53dcd2da77fb` |
| `sims/odd-matching-switch-agent3/compact-m1.gz` | `309a1f8510d916eeeb2851d562ec11896e380cfe` |
| `sims/one-marker-agent11/replay.py` | `655cc024cc3948cd2514850e5571b0f605b1dce4` |
| `sims/one-marker-agent11/strong_relax.py` | `a79e2a5b233e9dadf37628674b9683130a2ab3d6` |
| `sims/one-marker-agent11/split_relax.py` | `f01835e08383d04e149ff048411295ae89369da2` |
| `sims/one-marker-agent11/leaf_relax.py` | `d837eb8fc33b21b4966336702ab38f42e2ab00a4` |
| `sims/one-marker-agent11/search.py` | `34a64d108e6bd708861c188a54692c7c83b82bec` |

## Mathematical and executable correspondence

The audit reconstructed the necessary inequalities independently and inspected all three option generators and their exact integer verifiers. No mathematical objection was found in this segment.

The conventions are: W is the unmarked high core, P is its one marked pair, A and B are a maximum W-cut with A the larger side, i/c/e are same-side/cross-side/marked neighbor counts, and a,u,z,b,s,t are the established tight/heavy class populations. The cut is chosen by the prescribed minimum-tight and secondary-heavy criteria. These choices must already have been made by the upstream theorem; the inequalities are not asserted for arbitrary cuts.

### Class-balanced stage

The eight W classes and two marked endpoint classes account for all high vertices. The extra union slot is a formal variable, not a vertex. Interclass incidence balances are exact because each cross-class edge is counted with opposite signs at its ends. The two common-neighbor balances at each marked endpoint count exactly the W vertices with two marked neighbors. Every such vertex is heavy. Four union-stratum balances enforce exactly one occurrence of each W vertex adjacent to at least one endpoint. Its negative sample contribution is therefore the joint-failure inclusion-exclusion term for the marked pair.

The side caps follow from the available own-side and marked degree budgets. For a neighborhood of a W center, a same-side incidence consumes one of those budgets; for a marked center, the marked-center incidence consumes the appropriate marked budget. The expression `min(floor((R+V)/2), C(n,2)+V)` is a safe upper bound on edges with at least one restricted endpoint. All edges between unrestricted heavy vertices and permitted marked neighbors are then added separately. The cross cap subtracts forbidden u/z-to-b edges and, when both degree-three tight labels are occupied, forbidden edges between those tight vertices; fixed tight cross degrees give further upper bounds. The endpoint cap includes its marked-low triangle, the W-neighborhood edges, and its common W neighbors with its partner. Truncating every cap at h+1 preserves the needed distinct-rank conditions.

The strengthened degree-four caps are valid: a degree-four vertex with a tight neighbor cannot have all six neighborhood edges, since that forces either an impossible tight degree or an equal triangle label; with two degree-three tight neighbors, a five-edge neighborhood would make both tight vertices the two degree-three vertices of K4 minus an edge, forcing their triangle labels both to be three. The special u cap is two when a or z is present. For u=z=1, u has label two and its cross neighbor sees z and P, so all B heavies lie in at most two tight-guard neighborhoods. In the a=u=1 case, the unique cross neighbor of u must be ordinary B of type (1,3,0), and its same-side neighbor must be A-heavy.

The side exclusions were reconstructed using feasible sets A+P or B+P and their one-vertex enlargements. Every B vertex has c>=2: the potential c=1 case has i=0 by strictness, and degree at least three forces e=2. This vertex is therefore heavy with cut margin one. Its sole A neighbor must be strict tight and has no marked neighbor; its neighborhood consequently has only the marked edge, giving triangle count one. This excludes BB, and excludes BM when u=0. For MM with u=0, an A-heavy c=1 blocker is necessary; the displayed additional degree-three/tie restrictions then follow. AA with z>0 is excluded by B+P+z. For AM with z>0, the unique possible ordinary B guard has type (0,2,1) and label two; distinct labels and the two-z case give the stated structural exclusions.

The extras count guard incidences with the correct inequality direction. A vertex added to B+P needs i>=2 to remain feasible, and every obstruction is either a B vertex with c=2 or an endpoint having a unique A neighbor. The stricter e=0 target cover accounts for the fact that a (0,2,1) ordinary B guard must have a marked A neighbor to acquire two triangles, so it can cover at most one e=0 target. Summed u/z flip inequalities use the secondary-heavy minimum, and arbitrary non-tight A-heavy ties have at least a+u+z-b newly tight B neighbors and at most min(c,5-total_old_tights). Equality in this upper bound gives the stated secondary-heavy condition. The code applies these statements only to the appropriate types.

### Internal-degree split

Every A-heavy is split into internal-degree at least two or at most one; k ranges over every integer from zero to s, so no graph is omitted. Low-internal heavies have residual own-side degree at most one, producing the strengthened side cap.

The AA, AM and MM structural inequalities bound the guards for the k+z vertices addable to B+P. The AA upper bound is two per strict B tight plus at most one A-only endpoint with the unique available label two. In AM, ordinary c=2 guards number at most 2 minus the count of degree-three tight labels and cover at most two targets each; heavy c=2 guards are type (1,2,1), have a strict A-tight neighbor, and contribute at most min(t,2a); the mixed endpoint contributes one, and the A-only endpoint at most the free label-two allowance. MM has the corresponding safe larger bound.

Every pair in the addable classes u,z,heavy-high,heavy-low is blocked either by an internal A edge, a B tight seeing at least one of the pair, or a B semitight seeing both. The ten pair-cover inequalities count twice the number of unordered pairs, with internal edges allowed to overcount safely. The summed tie-guard inequality uses the lower bound ceil((s-1-n_heavy-2b)/2) supplied by secondary-heavy minimality. The semitight B incidence total is an upper bound for the needed incidence to ties.

### Leaf overlay

The designated leaf lies outside every removable high set. The overlay considers each nonempty W class and each marked endpoint class as the location of its high neighbor. Splitting a W anchor into a singleton sampling stratum preserves every original incidence balance; the twelve new balances record adjacency to that named anchor, including union membership. Recovering a full class-neighbor vector from the signed balances and grouped self-count is exact.

For a W anchor, the leaf lowers its failure threshold from at most one outside neighbor to zero outside neighbors. For a marked anchor, the anchored endpoint and joint endpoint failure are impossible; only the other endpoint may cause pair failure. The formulas implement exactly those changes. An unanchored heavy cannot rely solely on an anchored A tight as its obstruction to joining A; the code removes this guard. An anchored B vertex which becomes addable must still have a suitable unanchored A-tight guard. The extra B+P+x, A+P, pair-cover, and named-anchor pair-cover inequalities all use the effective outside degree including the leaf and were reconstructed with that convention.

### Exact certificate semantics

For each r=3,...,h+1, the distinct triangle labels require at least h+2-r vertices of rank at least r. Local caps therefore give the correct nonnegative rank inequalities. Every selected sampling family has strictly positive denominator: its selected-unit excess over q is positive and all binomial population factors are positive. Counting singleton failures plus marked-pair failure gives at least that excess; its normalization has right side one.

The verifier enforces integer types, nonnegative rank/extra weights, strictly positive sample weights, unique valid sample-family indices, and signed integer balance weights. It clears sample denominators by a positive LCM. For each class it maximizes the weighted local score over every allowed option, multiplies by the class population, and sums. A strictly negative difference from the weighted necessary right side is a valid contradiction. Taking independent maxima may admit unrealizable combinations, which only weakens the exclusion. No floating-point decision is trusted for acceptance.

## Independent reproduction and generated archives

The pinned prior Agent52 replay completed: 7,146 branches; 1,286 cap contradictions; 3,866 structural contradictions; 379 integer certificates; 1,615 surviving branches across 765 profiles. Its actual survivor list is saved in `agent73_one_marker_replay/prior-survivors.json`. Filtering h>13 gives the prescribed 1,377 branches across 650 profiles.

All three stages were regenerated to completion. Each proposed integer certificate passed the unchanged original `exact_gap` with a strictly negative integer gap before its job returned. The full stage counts and retained sets matched the pinned original replay's assertions.

| Stage | Branches | Structural | Cap | Exact integer certificates | Retained branches | Retained profiles |
|---|---:|---:|---:|---:|---:|---:|
| Class and union | 1,377 | 22 | 1 | 1,032 | 322 | 164 |
| Internal degree | 2,172 | 481 | 192 | 1,439 | 60 | 22 |
| Leaf anchor | 452 | 0 | 83 | 197 | 172 | 22 |

This supplies **2,668 literal, exactly accepted integer certificates**, previously absent from the repository. The final frontier has exactly 172 anchors, 60 groups and 22 profiles; h=15 contributes 143 anchors and h=17 contributes 29. The side counts are h=15: AA=6, AB=2, AM=55, MM=80; h=17: AM=14, MM=15. The reconstructed frontier is exactly equal to the frozen `frontier.txt`, blob `d68ede0ae7af823c071797439ff713574a9d12cf`.

The portable text/base64 archive is `agent73_one_marker_replay/exact-certificates-agent73.json`, 293,922 bytes, SHA256 `e10efb7046ebdbad7a8d36d277a3f7cd939874d3c9bfbbc6586cadbd803bfb42`. The accompanying `decode_certificates_agent73.py` validates eleven source/input pins, including the transitive profile-enumeration dependencies, decodes the three gzip payloads, invokes the original standard-library verifier with `-S`, and checks exact equality with the frozen frontier. It gives future auditors a replay path that needs no optimizer or numerical library.

| Payload | Bytes | SHA256 |
|---|---:|---|
| `stage1.json.gz` | 91,146 | `217e401ab2f06b79f5bf3bad03d5d16c5a8453c56895f3ea19a96b8b88be8f79` |
| `stage2.json.gz` | 101,578 | `48024215155553759db610118656176c0f1cef9ba954a0453aba8715933ede1f` |
| `stage3.json.gz` | 26,366 | `c14b5737f868ca58303ac7601ca8a2b7cb93aa6ac1fdb6872d42ebfad80bfa16` |

### Proposal-only dependency substitution

The environment had no numba. An attempted local installation failed for lack of disk. A small scratch-only C++ kernel implements the literal `search.py:sample_matrix` loop and a local `numba.py` compatibility module returns it only for that named function; the other decorated helper is left as ordinary Python. The original source files and exact verifiers were unchanged. The C++ kernel was compared with the literal original Python loop after removing decorators on 240 stratified batches, totaling 96,000 matrix entries across all three stage/anchor layouts; every float64 entry was bitwise equal. A numerical proposal is accepted only after the unchanged exact integer verifier reports a strictly negative gap. Thus this substitution is outside the proof trust boundary.

The runner also saves the actual prior replay survivors. The initial regeneration encountered disk exhaustion while writing stage 1 after all its jobs had completed. A streaming recovery extracted 394 complete prefix records, and every one passed the original exact checker and correct retained-index classification before reuse. A scratch-only resume driver pins all five original sources, flushes each accepted job to a JSONL checkpoint, and atomically saves each completed stage. An execution-environment interruption later left 1,054 complete stage-1 receipts; only missing jobs were resumed. The final completion log is `agent73_one_marker_replay/resume2-search.log`, which ended with exit zero and all three expected stage results. No damaged or unchecked partial archive was used as a certificate input.

### Exact assurance without redundant inequality checks

All 2,668 certificates had already been accepted by the original exact integer inequality checker during generation. The archive decoder then independently recovered byte-identical gzip payloads, with the SHA256 values above. An initially launched serial `--verify` run completed its stage-1 check; it was intentionally stopped with exit 130 because the remaining integer checks would merely repeat the completed generation checks. **No full serial replay PASS is claimed.**

The distinct remaining obligation was checked directly: every record, including every coefficient, in each decoded archive equals its complete checked checkpoint receipt at the corresponding stage index. Duplicate checkpoint records agree. The original deterministic stage universes were reconstructed from the actually verified prior survivor list; their cardinalities, all retained-index sets, and every status count agree with the pinned replay. The resulting 172 distinct anchors agree exactly with both the generated frontier and the frozen repository frontier. This correspondence check exited zero without regenerating local options or repeating weighted inequalities.

The machine-readable completion receipt is `agent73_one_marker_replay/artifact-receipt-agent73.json`; its concise output is `artifact-receipt.log`. The receipt includes archive, checkpoint, stage-universe and frontier hashes, the source pins, the exact status counts, and the explicit disclosure that the duplicate full serial replay was stopped.

**Completion record: ACCEPT for the three necessary relaxations, all 2,668 exact certificate acceptances, literal artifact correspondence, and complete final-frontier coverage.**

## Verdict and remaining dependencies

Mathematical/source verdict and completed exact-certificate/coverage verdict for this segment: **ACCEPT**. The retained branches are not counterexamples, and these relaxations do not exclude them. Whole-original acceptance additionally requires upstream graph reduction and original-source fidelity, exact coverage/exclusion of the h=13 branches and final 172 anchored branches, and the other matching-marker cases.
