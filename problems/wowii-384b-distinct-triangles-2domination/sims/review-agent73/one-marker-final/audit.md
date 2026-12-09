# Agent73 support audit: final one-marker graph frontier

This work is part of the single persistent Agent73 invocation. It is not an additional persistent reviewer, an additional solved original, or a priority claim.

## Verdict and exact scope

**ACCEPT** the mathematical final-frontier exclusion, conditional on its explicitly stated inherited reduction. I reconstructed the analytic MM proof, the exact v4 interval pruning and orbit coverage, the AB analytic replacement, and the order-17 AM analytic replacement. I found no invalid pruning rule, missed normalization class, or uncovered final anchor.

The root independently executed the unchanged v4 replay and reported every one of its 30 normalized cases excluded, with exactly 110,873 nodes. I did not duplicate that execution. Substituting the two accepted analytic replacements leaves only the three h=15 AM anchors `(35,7),(35,10),(36,7)`, six label cases and 53,306 nodes in that already completed replay.

The earlier six grouped certificates have independently passed standalone RUP, with exactly the frozen CNF hashes, proof hashes and 51,961 checked additions. They cover 12 branches. The earlier 105 fixed-anchor list partitions into 89 required RUP cases and 16 cases already covered by the general MM theorem. **All 89 required fixed-anchor cases passed standalone RUP by 2026-12-04 23:07:52 UTC, with 557,098 checked learned clauses.** The final explicit acceptance state is `certificate-summary.json`, with every required accepted CNF/proof hash in `anchor-required-rup-manifest.txt` and all 105 branch dispositions in `anchor-coverage-manifest.txt`. Any redundant RUP cases already completed before recognizing this reuse are preserved separately. Only fully accepted proof cases enter a RUP manifest. Full acceptance of the original conjecture also requires the other inherited reduction/certificate obligations being handled by the root.

## Final interval algorithm: the substantive checks

1. **Graph and degree domains.** The own/cross/marker groups are disjoint. Every option is a necessary local triple for its profile class, including the degree-three label restriction. Minimum/maximum projection and edge saturation retain every realization. Marker triples count the partner exactly once.
2. **Triangle upper bounds.** For each possible neighbor, each group contribution is bounded by available edges and the neighbor's group capacity after consuming the center edge. The coupled own-plus-marker and cross-plus-marker bounds also subtract that edge exactly when appropriate. Summing the forced caps and the largest permissible remaining caps over an actual local degree triple gives an upper bound by the neighborhood handshake lemma. Maxima across triples preserve every possible neighborhood. The low triangle correction is applied only at a marker.
3. **Label constraints.** Neighborhood containment implies the coded order bound after accounting for different marker corrections. Equal corrections permit the strict inequality because actual labels are distinct. Hall intervals reject only a shortage of integer labels or remove values already fully occupied by contained intervals. Local-neighborhood enumeration is exhaustive over its selected incident-edge subset.
4. **Triangle edge propagation.** Removing an incident edge loses at most its upper-graph common-neighbor count; adding one creates at least its lower-graph common-neighbor count. The retained triangle bounds become weaker when later assignments make them stale. The equality cases forcing all required triangles, or forbidding a single-edge completion, are also necessary.
5. **Packing and guards.** The code enumerates all q+1-unit selections: q+1 W singletons or q W singletons plus the pair. Requirements are two at W, one at each marked endpoint, reduced by one at the fixed leaf anchor. Per-group and total outside-neighbor bounds are valid. A packing is rejected only when all units are necessarily safe; a sole unresolved failing vertex is forced to fail. The special `B+P+x` guard rule includes every possible tight/marker guard and is omitted when a B-only unanchored marker could independently fail.
6. **Cut and lexicographic minimality.** The cut-loss upper bound is valid because positive terms use upper edges and negative terms lower edges. A larger-than-q maximum side is forbidden by the inherited theorem. If a balanced flip's maximum possible loss is zero, every remaining realization must tie. Upper bounds on its tight/heavy counts then yield exactly the stated safe lexicographic rejection. At leaves, every cut is checked, not just the small flips used for propagation.
7. **Exact orbit branching.** The code groups vertices only when their static roles, fixed labels and external lower/upper neighborhoods coincide. Transpositions preserve the complete current interval and all constraints, including the distinguished anchor and any fixed normalization. Every number of selected incident edges to that symmetric group has a representative child. Each descent fixes an edge. This is an exhaustive finite tree, not a heuristic orbit quotient.
8. **Initial normalizations.** In the one-A-tight AM cases, both B heavies need that unanchored tight, exhausting its two cross-neighbors. The h=17 four B normalizations cover the residual matching and mixed-marker possibilities; the five A normalizations cover the two tight neighborhoods of the three high-internal A heavies. The B and A relabelings act on disjoint role groups. No unproved ordering of heavy subclasses or labels is imposed.

The implementation is within its integer/bit bounds, compiled with assertions, and the final replay has no search limit. A surviving graph would be reported as such; only complete exclusion is accepted.

## Analytic replacements

**MM.** The A-plus-pair packing supplies a degree-four `(1,1,2)` blocker. Flipping it preserves cut weight. Unless its B neighbor becomes tight, the resulting larger side has at most t+2 heavies, contradicting s>t+2. The new tight must have old type `(1,3,0)`. The blocker's label is forced to four, which forces its unique A neighbor to meet both markers and the B neighbor. That B neighbor then also has label at most four, contradicting distinctness from the two degree-three tights and the blocker. The 49 MM branches have precisely the required profiles.

**AB.** The B-only marker is forced to label four and to meet a triangle of the three B heavies. Flipping the z-tight then forces a neighboring ordinary vertex of type `(1,3,0)`. These two adjacent degree-four vertices would need distinct labels both at least five. Their neighborhoods show this impossible: either their external neighborhoods coincide, or each can have at most five neighborhood edges. No anchor exception is used.

**h=17 AM.** The two B tights guard all three high-internal A heavies. The unguarded A-heavy set U therefore consists of three or four low-internal vertices, with internal matching edges only. A pair guard cannot be a tight's B mate, and at most one endpoint of the one remaining B edge can be a pair guard. Pair coverage forces |U|=3, one internal edge, and a unique guard r with label four, N_A(r)=U, whose mate has c>=4. The exchange `(B\{r})∪U` is then safe at every vertex. The potential c=4 tight-mate exception has label at most three; the unmatched mixed-marker neighbor exception has label at most four, already occupied. The proof includes the marker's leaf and covers all 20 normalized intervals without using their enumeration.

## Earlier grouped and fixed-anchor graph encodings

I audited both actual fixed-anchor model versions, the grouped model and the standalone checker, rather than treating their solver results as proofs.

* Exact and saturated unary counters correctly encode their threshold variables, constants and repeated literals. Saturation at h+1 does not impose a false upper bound or distinctness at the saturated value.
* Sorting vertices inside an indistinguishable subclass after removing the anchor is legitimate. The additional neighborhood noncontainment follows from the original strict triangle-label ordering; it remains necessary even when the encoded labels are saturated.
* The v2 omitted triangles are impossible because a marker has no neighbors on the relevant side, or because the center's own-plus-marker budget is at most one. They are not merely unlikely triangles.
* The side-edge bounds `EAmax=C(s,2)+q−s+z` and `EBmax=C(t,2)+q−1−t` follow from counting incidences at nonheavies. Ordinary-label and low-degree-neighbor caps are valid upper bounds, including their marker corrections.
* The compact one- and two-vertex cut inequalities are exact in the stated roles. The equal-cut cases of opposite-side exchanges use precisely the edge/margin configurations allowed by the cut-loss identity.
* Unit selection, fixed-leaf requirements, and outside-count formulas are exact. Class-based skips omit only packings already known to have a failing selected vertex, or constraints automatically implied by class degree minima. The grouped `ebound` follows from the stated `2L+B≤R` and `B≤U` incidence bounds; it is a valid upper bound.
* Tied-flip label-count bounds use all of the potentially new low-label vertices. Their five/six label caps do not assume a hidden numerical ordering of actual labels.
* The standalone RUP checker verifies each added clause by unit propagation against original clauses and previously accepted consequences, and requires a checked contradiction. Ignoring deletions is safe. Original-clause annotations are checked; a solver's UNSAT line is never an acceptance condition by itself. Z3 traces, when used, are repaired and then passed through this same independent checker.

The original frontier set arithmetic was `172=12 grouped+105 fixed+49 MM+6 final anchors`. Applying the same MM theorem to 16 of the earlier fixed branches gives the sharper disjoint partition `172=12 grouped+89 fixed RUP+65 MM+6 final anchors`. The six final anchors comprise two AB, one h=17 AM, and the three h=15 AM cases. No branch is counted twice.

## Reproduction and interruption handling

The mathematical generator/checker sources are byte-identical to the pinned repository versions; the exact source blobs and SHA256 hashes are in `source-pins.json`. The copied solver/checker launchers impose a shared two-process concurrency gate, preserve accepted output hashes, and skip only future producer invocations for the 16 analytically excluded MM branches. Such skips explicitly print `SKIPPED_ANALYTIC_MM` and are never recorded as solver UNSAT or RUP acceptance. Every actual proof check forwards the same arguments to unmodified compiled programs. These wrappers are not claimed as the author's source.

A filesystem-full interruption produced one truncated, rejected trace and an empty receipt. Neither was accepted. Existing complete traces were reused after validating their DIMACS structure and obtaining standalone RUP acceptance; incomplete cases were regenerated. A later execution-session interruption preserved all flushed receipts. Resumption skips accepted cases. Reproducible raw inputs and proofs are removed only after their exact hashes and checker acceptance have been saved. Resource interruptions are logged as incomplete attempts, not mathematical counterexamples.

## Order-free reuse of the four later m=2 theorems

I read `nonregular-z-exchange-agent36.md`, `single-strict-tight-agent45.md`, `strict-tied-tight-agent45.md`, and every proof case I–VI of `final-two-marker-agent11.md`. All use arbitrary side sizes q,q−1 and only their stated profile, marker, local triangle-label and minimal-cut hypotheses. Their q+1-unit exchanges ignore the leaf, which can only help. None uses h>=17 in its mathematics. The h>=17 tests in their original coverage scripts merely select the then-outstanding rows.

I independently applied their exact predicates to the pinned compact-m2 decoder's earlier nonregular rows. The result is **80=67 analytic+13 finite**: h13 has 36 input and 7 remaining; h15 has 44 input and 6 remaining. The h15 remainder is exactly `000020,000120,000140,000150,011122,100020`; the h13 remainder is `000140,000150,010121,010140,011122,011131,110012`. Thus the root's reuse avoids redundant computations without enlarging any theorem's hypotheses.

## New optional AM simplification

The separate `analytic-am-guard-lemma.md` proves that neither B heavy in the three remaining h=15 AM branches can have c=2. Swapping such a heavy with the unique A tight forces a new ordinary tight of old type `(1,3,0)`, and then the heavy's neighborhood has at most three edges, contradicting the two already occupied labels 2 and 3. The resulting high-internal-A guard coverage is sharper. It is a new support observation, not a replacement for the already completed final interval proof.

## Exact additional MM reuse

Section 3 of `complete-candidate-agent35.md` proves the MM exclusion for all anchors, all k and every order whenever `(a,u,z,b)=(1,0,0,1)` and `s>t+2`. Its proof starts from the A-plus-pair packing and depends on none of the later frontier bookkeeping. I checked the full antecedent against each branch of the pinned earlier fixed-anchor manifest. Precisely 16 additional branches qualify:

* row 32: anchors 3,7,9,10;
* row 33: anchors 3,7;
* row 56: anchors 3,7,9,10;
* row 58: anchors 3,7,9,10;
* row 59: anchors 9,10.

`analytic-mm-reuse.json` records this set. The consolidation script independently validates its cardinality, membership in the 105-case manifest, and every mathematical profile/marker predicate from `frontier.txt`, leaving exactly 89 required RUP cases. Running producers were allowed to finish, and their valid evidence is preserved; later redundant producers were not started.

## Completed exact replay record

The final consolidated status is **PASS**. All 89 required fixed-anchor cases and all six grouped cases were accepted by the standalone RUP checker, totaling 609,059 required checked learned clauses. The fixed cases comprise 76 at h=15 and 13 at h=17. The two Z3 cases, row 49 anchors 3 and 10, passed after repair with 106,875 and 57,834 checked clauses respectively.

Five of the 16 MM branches had already finished RUP checking when the general analytic reuse was recognized; their valid receipts remain in the full manifest. Eleven future redundant producers were explicitly skipped. The original per-job driver labels those skips OPEN and therefore returns nonzero, but none is a required proof case; the final exact consolidation independently checks all 89 required acceptances and all 16 analytic predicates and returns PASS. No failed or truncated trace contributes to the verdict.

Final SHA256 identifiers:

| Artifact | SHA256 |
|---|---|
| `anchor-required-rup-manifest.txt` | `168b4364138ab72a97f9a2326f86a0391b6efefbbf18eeaa98c85c0e1d85e890` |
| `anchor-coverage-manifest.txt` | `54a097f36905ea5b91b05485cacafa68c4fdaa220de683ebdec677e7f517ab81` |
| `source-pins.json` | `d0d1b36fe852753b0f0abbc6df6c8ada28117797dd9ea9dce11f6b985de618cb` |

The support verdict is now **ACCEPT for the entire assigned one-marker final-frontier component, its required earlier 12 grouped/105 fixed exclusions, and the order-free reuse scope described above**. This does not independently assert completion of unrelated earlier finite-profile, even-case, or priority obligations.
