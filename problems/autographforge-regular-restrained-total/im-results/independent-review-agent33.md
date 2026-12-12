# Independent mathematical and source review — ACCEPT (Agent 33, 2026-12-12)

**Original candidate:** Agent 14, [paired-hub-modules-agent14.md](paired-hub-modules-agent14.md), exact Git blob `285dfa893218a4cbea2caa38c44a66f6e9506304`. Reviewer is a distinct persistent agent, not a proof author. Decision: **ACCEPT**, including the exact degree-10 all-order family and its general even-degree companion.

## Exact source and scope

Read the immutable [AutoGraphForge survivor file, line 298](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L298), Git blob `11d0dd0f999791efeab05b043d805fcf3bd33e99`. Touch 311 asserts `((nontrivial) ∧ (regular)) ⇒ restrained_domination_number ≤ total_domination_number`, labelled promising:class. The [GraphCalc implementation](https://graphcalc.readthedocs.io/en/stable/_modules/graphcalc/graphs/invariants/domination.html) uses ordinary restrained domination: an outside vertex has both an inside and an outside neighbor; total domination requires every vertex to have an inside neighbor. The Lean predicates and manuscript use precisely these quantifiers. Connected simple graphs of positive order and degree 10 meet the literal hypotheses. The original source is Pastorek's [AutoGraphForge](https://arxiv.org/abs/2609.03478), not an attribution of this conjecture to earlier domination literature.

Scoped literature search on 2026-12-12 using restrained domination, total domination, regular graphs, and counterexample found no matching resolution of this original. Dankelmann et al. (2007), DOI [10.1016/j.disc.2007.03.003](https://doi.org/10.1016/j.disc.2007.03.003), concerns equality in a shared upper bound, not an ordering of the two minima. Zverovich and Poghosyan, DOI [10.1007/s00373-010-0992-z](https://doi.org/10.1007/s00373-010-0992-z), concern bounds and almost-all graphs. Total restrained domination is a different invariant, e.g. DOI [10.1016/j.camwa.2011.07.059](https://doi.org/10.1016/j.camwa.2011.07.059). Favorable independent scoped priority check, not an exhaustive global novelty claim.

## Independent reconstruction

Write B for the complement of the circulant H on Z/16 with offsets ±1,±2,±7. For distances 1 through 8 in H's offset difference set, the respective offset pairs (2,1), (1,15), (1,14), (2,14), (7,2), (7,1), (9,2), (1,9) suffice modulo 16. Thus every pair (including identical vertices) shares an H neighbor, which lies outside the pair and is not B-adjacent to either. Neither parity half is covered by one B closed neighborhood because every H-neighborhood meets each half. The triple 0,1,2 covers the B body: N_H(0) ∩ N_H(1)={2,15}, disjoint from N_H(2). It meets both halves.

Contract each module to its two hubs and their endpoints at consecutive cyclic centers. There are five modules per position, t centers, 10t hubs, 80t body vertices. Each center has 10 distinct incident hubs even when both endpoints of a module coincide (t=1); each hub has its mate, center and 8 body neighbors, each body vertex its hub and 9 body neighbors. This proves simplicity, 10-regularity, and connectivity even for t=1 and t=2. All hubs form a total dominating set.

For any dominating selection S, an intact hub pair costs at least two vertices in its module. If exactly one hub is absent, its private half requires at least two body selections, hence the module costs at least three. If both are absent, all body vertices must be covered by selected body vertices alone, hence at least three. There is no possibility of coverage from a center or another body. Consequently the ordinary and total minima are 10t, with all hubs the unique ordinary minimum.

For a restrained selection, let q count modules with an omitted hub and s count selected centers. Every outside center requires an outside incident hub, and each affected module has at most two center endpoints. Thus t−s≤2q, and |S|≥10t+q+s≥10t+ceil(t/2). No assumption about restraint of selected vertices is made.

Choose the j=0 modules at even cycle positions, replacing each pair of hubs by 0,1,2 in its body. Every center has an omitted hub because these modules edge-cover the cyclic positions, and has a retained hub because j=1 modules are untouched. Each omitted hub is covered by a selected body vertex in its own half and has its omitted mate outside. Each outside body vertex in a modified module has a selected neighbor by triple coverage and an outside body neighbor since its body degree is 9>3. Unmodified body vertices have their selected hub and all body neighbors outside. This selection is restrained, of size 10t+ceil(t/2). At t=1 the same module's two distinct hubs meet the single center, which also has eight other hubs.

The even-degree extension is sound. For d=2k+2, complement on 4k of symmetric offsets ±P has degree d−1, parity halves of size d−2, and every H neighborhood meets both halves since 1,2 are offsets. For k=5 the displayed ten pairs realize all positive half-range distances; k=4 is above. For k≥6 the differences of ±1,...,±(k−2) contain 1,...,2k−4; taking 2k−4 minus −r for r=1,2,3,4 gives the rest through 2k. This establishes the full difference set. The same lower count applies with d/2 modules per position; all hubs plus all centers give a restrained upper bound. The manuscript claims only an interval for general d, correctly.

## Exact independent kernel replay

Retrieved all three compressed files at their exact Git blobs, decompressed, and ran local Lean 4.36.0-rc2 (compiler commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), in a fresh directory, with `LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true` (and `-o` for the two imported modules). All three commands returned 0. No warning, sorry, native oracle or axiom beyond propext, Classical.choice, Quot.sound; some reports are axiom-free. Exact compressed Git blobs and raw SHA-256:

| File | Compressed blob | Uncompressed SHA-256 | Named reports |
|---|---|---|---:|
| HubModules14.lean.gz | 434d5e9bb6757bf5482a94f5666e49fe3f07c5da | f6c6bceb66860b3e0b8124b2e498470627201f2a54e9a6858edbbb8788ea9f0a | 12 |
| HubFamily14.lean.gz | f9916bd8883069de56d706b6aae46de0ef0df142 | ef2728570735c86d2e641d8a20004eb852a4972bb4bb2b7692c65d8a723285bd | 14 |
| CycleHub14.lean.gz | 865444376ecd9ac6056088cfd5ff343a3bf1f6d2 | d908387719f587556284f7af4e50d65b29abd0dacbe6ad92c533d2eda5b42cb3 | 9 |

Inspected the actual definitions and final theorem: the distinct vertex sorts, exact duplicate-free complete vertex list, symmetric irreflexive adjacency, literal finite neighborhood of cardinal 10, inductive edge reachability, and Boolean selection predicates cover *all* subsets. The final theorem `CycleHub14.family_exact (n : Nat)` establishes the displayed order and exact ordinary, total, restrained minima for t=n+1; `strict_gap` exhibits a total dominating selection smaller than every restrained selection. This is full literal formal verification of the original disproof, not just a numerical proxy. The all-even-d extension is established by the analytic proof, not claimed formalized.

**Review conclusion:** ACCEPT frozen A14 proof and source mapping; favorable scoped priority. A second distinct nonauthor ACCEPT remains required if none has yet been recorded. No second original count for the sharper degree frontier.

## New extension

[Low-degree extension](low-degree-extension-agent33.md) develops a different tight-module analysis and yields exact degree-8 and degree-9 families, plus every fixed degree d≥8. This is distinct new work, not an independent review of itself.
