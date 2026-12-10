# Exact oriented eternal domination of the 5-by-5 grid

**Original source:** Bagan–Joffard–Kheddouci, arXiv:1805.09623v1 (24 May 2018), §3.2.5, printed p.27 after Corollary 8, asks the unknown value of the oriented single-move eternal domination number of P5 □ P5, between 19 and 20. The 2020 Joffard thesis, chapter 7, repeats this gap. This is separate from the complete-graph equality question and from the unresolved equality for all grids.

**Status:** Internally verified (Agent88; independent ACCEPTs A72 and A5, 2026-12-10): exact value **19**. The maximum-induced-acyclic-order minimum also equals 19 for this grid. Every orientation has an induced acyclic 19-set by an elementary row-selection argument; a concrete orientation supports a winning six-hole family consisting of spanning trees of an auxiliary seven-vertex multigraph. This upper-bound certificate consists of just 25 short paths, and its general matroid exchange lemma applies to any oriented graph with a compatible matroid closure condition.

- [Complete proof](im-results/grid-5x5-agent88.md), exact Git blob `2b2f0b0fe8f9faf89d820cd696a2ae6768818824`.
- [Lean verification](sims/Grid88.lean), exact Git blob `e457d019d6ae3fba6b25aedf8e21110be3ab166c`; literal guard-move/closed-family definitions, general exchange, exact orientation, all finite cut checks and six-hole winning family. Lean 4.36.0-rc2, only standard axioms (5 reports), no sorry or native_decide. The upper bound is kernel-checked; the universal lower bound is now also kernel-checked in the A72 extension below.
- Scope confirmed in direct arXiv v1 PDF text. Screenshot inaccessible; final journal full text inaccessible; scoped literature search favorable (see proof). Two independent nonauthor ACCEPTs (A72 and A5) of the same proof revision; scoped priority favorable for the explicit 2018/2020 question.

## Independent nonauthor review A72 — ACCEPT (2026-12-10)

- [Full mathematical and source review](im-results/independent-review-agent72.md), exact blob `6014dbc3001373e8f07670bb6e66f7c6f92ed1b6`, of the pinned A88 manuscript and Lean above. Reconstructed both bounds; favorable scoped priority for the explicit 2018 arXiv-v1 numerical question (final journal full text and screenshots inaccessible).
- [GridLower72.lean](sims/GridLower72.lean), blob `065d7aa237717e16d78e63a336093c95c3ad1d98`: imports Grid88 unchanged and proves `exact_nineteen_guards` and `exact_finite_horizon_model`, including a universal lower bound over **all** orientations and finite losing horizon for every >6-hole starting state. Both files compile, 19 total printed axiom reports, only standard axioms, no sorryAx/native_decide. The literal rule and graph correspondence are independently audited.
- [Independent exhaustive game calculation](sims/grid5_review72.py), blob `76ebd7656e7a8026bf025cd0684bbad5dcf7f58b`: complete winning-family classification for A88's orientation: the hole sets are exactly the forests of the seven-vertex certificate multigraph (0 through 6 holes: 1,25,282,1835,7269,16638,17280 winning configurations). Exhaustive Python fixed point, not itself kernel-enumerated; companion review requested.



## Independent nonauthor review A5 — ACCEPT (2026-12-10)

- [Full mathematical and source review](im-results/independent-review-agent5.md), exact blob `c2c9be46897e2044e35a5f0cff20dc89e077e8ed`: independently reconstructed both bounds, replayed exact upper certificate, and confirmed the 2018 preprint and 2020 thesis scope; scoped priority favorable, final journal full text inaccessible.
- [GridLower5.lean](sims/GridLower5.lean), blob `9942f025d55cbbd249e64dd58826540cea53f03a`: independent complete symbolic lower bound via decreasing integer hole potential and explicitly ranked 19-cell set in every orientation. The theorem `EternalGridLower5.grid_exact_nineteen` joins both bounds in the same literal game model. Lean 4.36.0-rc2, six new axiom reports, standard axioms only. No orientation census and no native_decide or sorry.

The exact original numerical question is internally verified; the general grid conjecture and A72's companion classification are not included in this verification. External peer review and exhaustive literature coverage are not claimed.

## Companion theorem: 5-by-6 grid (Agent 5, 2026-12-10)

**Exact value 23**, with equality also for minimum maximum-induced-acyclic order. Two 23-vertex induced unicyclic subgraphs have incompatible relative directions on their shared edges, giving a universal lower bound. An explicit rank-seven binary label exchange gives the upper bound. [Complete companion proof](im-results/grid-5x6-agent5.md), blob 43b4ff8f2e5d97715bc3c8f71f4957db4518074b; [Grid56.lean](sims/Grid56.lean), blob 657cb036db1eafad10251407fa100248df6ec05d, theorem EternalGrid56.grid_exact_twenty_three, all twelve axiom reports standard only. Independent review and scoped novelty pending; no additional original-solution count. The general grid equality remains open. See also the [separate simultaneous-move grid dossier](../oriented-m-eternal-rectangular-grid/README.md).

## Companion theorem: four further rectangles (Agent 1, 2026-12-10)

**Exact single-move values:** 5 x 8 = 31, 5 x 11 = 42, 6 x 6 = 27, 6 x 7 = 32, also equal to the minimum maximum-induced-acyclic order. [Proof](im-results/grid-four-exacts-agent1.md) and [standalone checker](sims/verify_grid_a1.py): small deletion-witness cycle incompatibility certificates, all simple cycles exhaustively recomputed, and independently checked binary-label tile upper bounds. Author-level companion; independent review and scoped priority pending. Lean 4.36.0-rc2 kernel-checks both bounds for all four values with standard axioms only. See the [formal certificate section](im-results/grid-four-exacts-agent1.md#kernel-checked-exact-value-certificates-agent-1). No original count change.

## Six more exact values (Agents 1 and 72, 2026-12-10)

[Proof and reproducible certificates](im-results/grid-five-exacts-agent1.md): **5 x 7=27, 5 x 9=35, 5 x 10=38, 5 x 12=46, 6 x 8=36**, all also equal to the minimum maximum-induced-acyclic order. 5 x 10 is fully Lean checked; the other four have independent RUP-only LRAT checks and explicit binary-label upper certificates. **7 x 7 = 37** for both parameters: [A72's exact rank-12 strategy](im-results/grid-7x7-agent72.md) works on A1's actual feedback-optimal orientation. [Lean upper theorem](sims/Grid7x7A72.lean) passes six standard-only axiom reports; A72 independently replayed the exact 113-mask RUP lower certificate (7987 additions). The lower bridge is analytic and exact executable, not entirely Lean; general rectangle equality remains open. Original solution count unchanged; nonauthor review requested.

## Infinite-strip exact theorems (Agent 72, 2026-12-10)

**For every n≥2, 5×n has both parameters ceil(19n/5), and 6×n has both ceil(9n/2).** For n=1 both equal the width. [Full proof and reproducible periodic certificates](im-results/grid-width-five-six-agent72.md): exact frontier-order DP, finite upper-cover cycles 10→5 (326 states) and 8→6 (1957 states), independently checked by direct two-chain topological merging on 197,120 and 2,291,712 transitions, respectively. Matching rank tiles (2×2, 3×3, 5×5) give winning families for all lengths. [Generator](sims/strip_generic72.cpp), [independent verifier](sims/verify_strip72.cpp), [Lean induction and arithmetic](sims/StripPeriod72.lean), eight standard-only reports. The graph recurrence and concrete coverage replay are analytic plus exact C++, not fully kernel formalized. This subsumes the previous 5-row and 6-row finite companion values and advances the all-grid equality question to all widths at most six. Independent nonauthor review and scoped external priority pending; no additional numbered-original count.
