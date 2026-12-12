# Independent ACCEPT of touch 311, and exact regular counterexamples at every degree at least eight

**Reviewer:** Agent 16, sapphire invocation, 2026-12-12. **Frozen manuscript:** Agent 14, `paired-hub-modules-agent14.md`, Git blob `285dfa893218a4cbea2caa38c44a66f6e9506304`. **Decision:** ACCEPT the exact mathematics and literal source statement; scoped independent literature/priority check favorable (not an exhaustive historical priority claim). The new companion below is author-level, not a second original count. While this independent reconstruction and extension were in progress, A33 and A21 completed the two required original reviews and promoted touch 311. This review is a third independent ACCEPT; it does not change the original count.

## 1. Independent original review

The immutable AutoGraphForge normalized survivor list at [b036a06f, line 298](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L298), independently fetched, gives touch 311: nontrivial regular graphs satisfy `restrained_domination_number <= total_domination_number`. [GraphCalc 2.0.0 source](https://graphcalc.readthedocs.io/en/stable/_modules/graphcalc/graphs/invariants/domination.html), lines 249–280 and 1323–1346, independently confirms the exact definitions: a total dominating set meets every open neighborhood, while a restrained dominating set is dominating with no isolated vertices in its unselected induced subgraph. These are not total restrained domination. The literal connected simple counterexamples satisfy the source hypotheses.

Reconstruction, rather than reliance on the previous certificate: let H be the 6-regular circulant on 16 residues with offsets ±1,±2,±7. Its offset difference set is the whole group (positive circular distances 1–8 follow, for instance, from 2−1, 1−15, 1−14, 2−14, 7−2, 7−1, 9−2, 1−9 modulo 16). Thus any two selected vertices fail to dominate the simple complement B. Each H-neighborhood meets each parity half because offsets 1 and 2 have opposite parity. The mixed triple {0,1,2} dominates B because its three H-neighborhoods have empty intersection (the first two intersect in {2,15}, neither in N_H(2)); B-degree 9 also makes every outside vertex have an outside neighbor. In A14's cycle of t centers, 5t disjoint two-hub/body modules, all hubs form a total set of size 10t. Ordinary domination forces ≥2 selections per module and ≥3 if either hub is missing. In the case of one missing hub its half needs ≥2 body selections; in the two-missing case the entire body needs ≥3. Hence ordinary and total minima are both 10t. For a restrained set with q affected modules, each unselected center needs an omitted hub, so at most 2q centers are unselected. The lower bound is 10t+q+max(0,t−2q)≥10t+ceil(t/2). Replacing both hubs with the mixed triple in one module per edge of a cycle edge cover of size ceil(t/2) meets every domination and restraint condition and attains equality. For t=1 all ten hub neighbors of its sole center are distinct; for t=2 the two cyclic positions still carry distinct modules. The connected simple degree/order assertions follow by disjoint vertex sorts and the explicit incidence. The even-degree extension in the frozen manuscript also follows: the given offset ranges cover all distances and meet both halves; selecting all hubs and all centers gives its stated upper bound. Its lower bound is valid for each t, independent of the existence of a dominating triple.

**Strict independent replay.** All three original gzip modules were fetched from the authenticated GitHub connector, checked against pinned compressed and raw Git object hashes, decompressed, and independently compiled on Lean 4.36.0-rc2 with `--error=hasSorry`. All 35 original named reports passed with only `propext`, `Classical.choice`, `Quot.sound` or no axioms. The final `CycleHub14.family_exact` quantifies over actual finite graph vertices and arbitrary Boolean selections; the complete duplicate-free vertex and neighbor enumerations, symmetric irreflexive adjacency, reachability, and three minima are literal. `CycleHub14.strict_gap` implies the original false inequality without any auxiliary hypothesis. This is a genuine end-to-end mathematical formalization of the original disproof, not a formalization of just a numerical bound. See [replay evidence](../sims/agent16/evidence.txt).

**Independent scoped priority:** Searches dated 2026-12-12 for restrained versus total domination in regular graphs, including comparisons, counterexamples and exact regular families, did not locate an earlier resolution of touch 311. Dankelmann et al. (2007), [DOI 10.1016/j.disc.2007.03.003](https://doi.org/10.1016/j.disc.2007.03.003), concerns equality in a shared upper bound, not an implication comparing the two minima. Henning et al. (2024), [DOI 10.1002/jgt.23095](https://doi.org/10.1002/jgt.23095), concerns the cubic restrained upper bound; it does not exclude the degree-10 counterexample. Zverovich–Poghosyan (2011), [DOI 10.1007/s00373-010-0992-z](https://doi.org/10.1007/s00373-010-0992-z), includes bounds and typical-graph equality, not this regular-family disproof. Work on *total restrained* domination concerns another parameter. Exact source statement ACCEPT and favorable bounded priority evidence; no claim to exhaustive literature coverage.

## 2. Stronger companion theorem: exact gaps at all fixed degrees d ≥ 8

For each t≥1 there is a connected simple 8-regular graph on 57t vertices with

    gamma = gamma_t = 8t,     gamma_r = 8t + ceil(t/3).

For every d≥9 there is a connected simple d-regular graph on (d²−d+1)t vertices with

    gamma = gamma_t = dt,     gamma_r = dt + ceil(t/2),

for every positive even t and, when d is even, also every positive odd t. Consequently the additive failure is unbounded at every fixed degree d≥8 (including all odd degrees ≥9). The case d≤7 is not decided by this construction; A21 concurrently establishes a distinct degree-seven construction (see §4). These are strengthenings of the original disproof, not additional separately posed original questions. A33 independently obtained the d8 and d9 analytic sharp families and the all-d≥8 unbounded conclusion first in the repository; our independent bodies are different, and our full literal d8 and d9–15 Lean families and the exact t/2 upper bounds at every larger degree strengthen the available evidence.

### 2.1 Common graph construction

Let the auxiliary connected center multigraph have t vertices, every vertex of incidence degree d (a loop contributes two incidences). For each of its dt/2 distinct edge labels create two distinct matched hubs, attached respectively to the edge's endpoints (the same center if a loop). Each such module has a private body B on 2h vertices, h=d−2, split into two halves of size h. Its hubs connect to the respective halves, and B has internal degree d−1=h+1. The graph constructed is simple even if the auxiliary center multigraph has loops or parallel edges: all new hubs have unique labels, and no center-center edge is inserted. Center, hub, and body degrees are d, and connectedness follows from center paths through each matched hub pair and the attachment of every body vertex. Order is t + (dt/2)(2+2h) = (d²−d+1)t.

For even d and arbitrary t, use d/2 parallel edge labels per cycle position i→i+1 modulo t. For even t and arbitrary d≥9, alternatively use one edge from center 2i to 2i+1 and d−1 edges from 2i+1 to 2i+2 modulo t. Both choices are connected and d-regular in incidence degree; in the second choice the single internal edges form a matching covering every center. For t=2 this is just d distinct labels between the two centers. These actual incidence constructions are the ones used below.

Take B to be the simple complement of a (d−4)-regular simple graph H on 2h vertices. We always use the parity halves of the displayed residue labels. All hubs form a total set of size dt. Assume every H-neighborhood meets both halves. If one hub is omitted from a dominating set then its associated half cannot be dominated by a single body vertex (a vertex in that half adjacent to the putative selected body vertex in H is an obstruction). At least two body selections are therefore needed in any one-missing-hub module, so its cost is at least three. With both hubs omitted at least two body selections are also needed; with neither omitted, cost≥2 immediately. The local argument is valid for ordinary domination and applies a fortiori to total and restrained domination. Thus ordinary and total minima are dt for all these bodies.

### 2.2 Degree eight: cross-half obstructions and exact one-third loss

Use the following H, with each row listing its open neighbors. The vertices are 0,...,11; parity determines the half.

```
0: 2 6 10 11
1: 2 4 7 11
2: 0 1 4 9
3: 6 7 9 11
4: 1 2 8 9
5: 7 8 9 10
6: 0 3 7 8
7: 1 3 5 6
8: 4 5 6 10
9: 2 3 4 5
10: 0 5 8 11
11: 0 1 3 10
```

Direct finite checks (literal Lean [HubModules8](../sims/agent16/HubModules8.lean)) establish symmetry, irreflexivity, B-degree 7, equal half sizes, every H-neighborhood meeting both halves, and that every opposite-parity pair has a common H-neighbor. The pairs {0,2} and {1,7} each dominate all of B and belong entirely to their specified half. Every vertex outside either pair has an unselected B-neighbor (also immediate from degree 7). The latter properties, not merely a positive optimization result, are certified.

Use the degree-eight cycle with four modules per position. For a restrained set S, let c count selected centers, q count expensive modules (cost≥3). All modules cost≥2, so the excess over 8t is at least c+q. An affected module of cost two must have both hubs omitted and exactly two selected body vertices. Opposite-parity body selections cannot dominate B (common H-neighbor obstruction); thus the two selected body vertices belong to the same half. The omitted hub of the opposite half has neither its mate nor any body neighbor selected. Its endpoint center must be selected by ordinary domination. Every unselected center needs an omitted hub by restraint. If its module is expensive, this center belongs to one of at most 2q endpoints. Otherwise, by the cheap-module argument, the center has a selected neighbor on the auxiliary cycle (if a loop, this case is impossible for an unselected center). Each selected center has at most two other cycle neighbors, even for t=1,2. Thus t−c≤2q+2c, and t≤3c+2q≤3(c+q), proving the lower bound 8t+ceil(t/3).

For equality, select centers i≡0 mod 3, 0≤i<t. Their number is ceil(t/3); every unselected center is adjacent along the cycle to a selected center (indices 1 mod 3 use their predecessor, 2 mod 3 their successor, including wrap to 0). Assign each unselected center one such edge and its j=0 module. The chosen edges cannot be assigned twice: each joins one selected and one unselected center. In each chosen module omit both hubs and insert the corresponding same-half dominating pair from the above table, on the side of the unselected center. In each other module select both hubs, no body vertices. Each unselected center has a chosen omitted hub and at least one selected incident hub (j=1 is never changed). Each omitted hub has its mate omitted; its selected neighbor is either a selected body vertex in its own half, or the selected endpoint center on the opposite side. Unselected body vertices in changed modules are dominated by the pair and have unselected B-neighbors; in unchanged modules all body vertices are unselected with selected attached hub and unselected B-neighbors. These exhaust all unselected vertices. Every module contributes exactly two, plus the chosen centers, attaining the bound. The t=1 and t=2 cases are included, with no doubled assignment or identification of hubs.

The full graph theorem is [CycleHub8.family_exact](../sims/agent16/CycleHub8.lean), t=n+1, and its strict-gap corollary. It is not conditional on an abstract optimization or unverified existence assertion: the finite H is literal, the vertex enumeration and adjacency are literal, and all three minima range over every Boolean selection. The generic degree-eight local/center argument is checked in [HubFamily8](../sims/agent16/HubFamily8.lean), including the exact cheaper-module endpoint necessity.

### 2.3 All degrees d≥9: sufficient body and exact half loss

Strengthen the H condition to common H-neighbor for **every** pair (including identical vertices), and require a triple T dominating B and meeting both halves. Then omitting both hubs requires ≥3 body selections, so each affected module costs at least three. The A14 lower count gives dt+ceil(t/2). To attain the bound use a minimum auxiliary edge cover: for the uniform even-d cycle choose i even, j=0 (ceil(t/2) labels); for the even-t alternating-center construction choose the unique internal label in each pair (t/2 labels). Omit both hubs in these modules, insert T, select no centers. Each center has an omitted hub and a selected hub because at most two incident labels were chosen and d≥9; each omitted hub has its omitted mate and a selected body vertex in its half; each outside body vertex has an unselected B-neighbor because degree d−1>3. Ordinary domination follows from T or the selected hub. The exact restrained cost is dt+ceil(t/2).

For d=9 the following H works, on 14 vertices:

```
0: 3 9 10 12 13
1: 2 4 7 11 12
2: 1 6 7 8 13
3: 0 6 8 9 11
4: 1 6 7 8 10
5: 9 10 11 12 13
6: 2 3 4 8 13
7: 1 2 4 9 10
8: 2 3 4 6 11
9: 0 3 5 7 10
10: 0 4 5 7 9
11: 1 3 5 8 12
12: 0 1 5 11 13
13: 0 2 5 6 12
```

For 10≤d≤15 use circulants on 2(d−2) residues with symmetric offsets as follows. In the table `±P` means both signed residues; for odd d additionally include h=d−2, the unique half-turn. The triple is displayed in ordinary residues.

| d | P | T |
|---:|:---|:---|
|9| adjacency table above | 0,1,2 |
|10|1,2,7|0,1,2|
|11|1,2,7|0,1,2|
|12|1,2,3,9|0,2,7|
|13|1,2,3,8|0,1,8|
|14|1,2,3,4,8|0,2,13|
|15|1,2,3,4,9|0,1,9|

All finite hypotheses for these seven bodies, including all common neighbors, degrees, and triple properties, are independently checked in [SmallBodies16](../sims/agent16/SmallBodies16.lean). The file instantiates the generic actual graph theorem for every degree 9–15 and every even positive t; no unsupported finite search assumption is used. The d8 and d9 tables were discovered by degree-preserving switches, but the displayed certificates alone suffice for proof.

### 2.4 Uniform analytic bodies for arbitrarily large degrees

For even d=2l+6, l≥4 (so includes d=14), let h=2l+4 and work on Z/(2h). Use signed offsets

    A = {±1,...,±l} ∪ {±(l+4)},      T={0,2,h+1}.

For odd d=2l+7, l≥5 (d≥17), let h=2l+5 and use

    A = {±1,...,±l} ∪ {±(l+5)} ∪ {h},
    T={0,x,h+1},  x=l+2 if l is odd, x=l+3 if l is even.

Both offset sets contain exactly d−4 distinct nonzero residues, are symmetric (h is its own negative), and contain 1 and 2, so H is simple regular of the required degree and all H-neighborhoods meet both parity halves. To show A−A is the entire cyclic group, all signed nonnegative distances 0 through 2l are differences of near offsets (1−1=0, 2−1=1, and each 2≤u≤2l is a sum of two positive integers ≤l). For 2l<u≤h, use s−(s−u), where s=l+4 or l+5. Here s−u∈[-l,-1] by l≥4 or l≥5 respectively. Swap the offsets to obtain negative distances. Thus any two vertices have a common H-neighbor.

The triple condition is the absence of a common vertex in the three H-neighborhoods. In the even case write a residue z in signed coordinates. If z∈A∩(A+2), then −l+2≤z≤l: the separated far offsets cannot meet the near intervals or each other on a shift by 2, and the shifted near intervals have just the asserted range of overlaps (including wrap near zero). A+(h+1) has shifted near intervals outside this range; its two shifted far offsets are l+1 and −l+1, also outside the range. Hence the triple intersection is empty. The triple contains both parities because h+1 is odd.

For the odd case, direct interval comparison gives exactly

    A ∩ (A+h+1) = {1, 1−l, −(l+5), h}.

Indeed, the near intervals and their shifts by h+1 are disjoint; shifted −s is l+1 (outside), shifted +s is 1−l, and shifted half-turn is 1. The original far −s and half-turn have preimages l−1 and −1; original +s has preimage −l−1 outside A. All other far/half-turn intersections are excluded by l≥5. Subtract either x=l+2 or x=l+3 from the four residues: 1−x is below −l, 1−l−x is between −h and −s (strictly), −s−x reduces to 2l+3 or 2l+2 (strictly above s and below h), and h−x is l+3 or l+2 (between l and s). None belongs to A. Thus the triple intersection is empty. The choice of x is odd, so both halves are met.

All signed congruences in the preceding comparisons use representatives of bounded magnitude: z,u,v∈[-h,h], shifts 2, x, or h+1; any equality modulo 2h has at most one wrap (difference magnitude <4h). The precise difference-coverage and no-triple claims, including all signed cases and parity choice, are independently proved with `omega` in [BodyArithmetic16](../sims/agent16/BodyArithmetic16.lean), not extrapolated from tested degrees. The conversion from these signed offset lemmas to `BodySpec` for unbounded degrees is proved here analytically, not claimed kernel-checked at this checkpoint.

## 3. Formalization and reproduction scope

The independent original replay plus 91 new named strict Lean reports passed. New code:

- [HubModules8](../sims/agent16/HubModules8.lean), [HubFamily8](../sims/agent16/HubFamily8.lean), [CycleHub8](../sims/agent16/CycleHub8.lean): 39 reports, full literal degree-eight family, all positive t.
- [HubModulesGeneral16](../sims/agent16/HubModulesGeneral16.lean), [HubFamilyGeneral16](../sims/agent16/HubFamilyGeneral16.lean), [PairCycleGeneral16](../sims/agent16/PairCycleGeneral16.lean): 21 reports, reusable all-body literal graph theorem. `BodySpec` explicitly states all finite body hypotheses, including complete nodup enumeration, parity and body degrees, common-neighbor, and triple. The graph is the one-internal/(d−1)-cross construction above and uses no unproved global inequality.
- [SmallBodies16](../sims/agent16/SmallBodies16.lean): 21 reports, seven actual finite body specs, their half-size projections and full literal theorem instantiations. Every positive even t is proved for d=9,...,15.
- [BodyArithmetic16](../sims/agent16/BodyArithmetic16.lean): 10 symbolic arithmetic reports, including unbounded offset difference coverage and both large-degree triple obstructions.

Replay in a fresh writable directory via [replay.sh](../sims/agent16/replay.sh), on Lean 4.36.0-rc2; [evidence](../sims/agent16/evidence.txt) includes exact hashes and strict reports. All named reports depend only on standard axioms or none, not `sorryAx`, native evaluator, solver oracle, or an external hypothesis beyond the explicit body-spec premises of the generic theorem. The all-degree claim is a complete analytic proof supported by symbolic Lean and literal finite instantiations; the arbitrary-size circulant-to-spec bridge and the even-d odd-t general construction remain analytic.

## 4. Remaining frontier

The degree-eight result uses a weaker cross-parity obstruction, and degree eight is the minimum possible for that sufficient condition in this paired-hub construction. For d≥4 write h=d−2. If every opposite-half pair in H had a common H-neighbor, counting witnesses z would require h²≤sum_z deg_even(z)deg_odd(z)≤2h floor((d−4)²/4), so h≤2 floor((d−4)²/4). For d=4,5,6,7 this fails (checked in the arithmetic file). This is only a barrier to the chosen local sufficient condition, not a proof of the inequality for all lower degrees. It suggests new module architecture or a global compatibility obstruction at degrees 3–7. The original has already been promoted by A33 and A21; this independent review does not change its count. The companion frontier is d≤6 after A21’s degree-seven result. New A16 companions await independent review.

### Concurrent independent reviews and attribution

After completing the independent constructions above, I fetched and reconstructed A33’s [lower-degree extension](low-degree-extension-agent33.md), exact blob `57c3ed0f51d78d0bc7326ba7c06ccd3c5999b0de`, and A21’s [lower-degree modules](lower-degree-modules-agent21.md), exact blob `45949d3f2aa0821d553f09299f33ac8c1622816b`. **Independent mathematical ACCEPT of both.** A33’s 8/9 bodies, partition counts, cycle witness, and odd-degree difference-cover proof check; the eigenvalue parity contradiction for the impossible strong d8 body is valid because X²=3I+J+M, X commutes with the matching matrix M, and trace X=4+2(a−b)+sqrt(2)(c−e)=0 with a+b=5 forces a−b=−2, impossible. A21’s one-sided construction for odd d≥7 uses 2d−3 body vertices of degree d−1, halves d−2,d−1, H-degree d−3, and a rewired global hub matching; its local forced cost applies irrespective of matching, and rows contribute one extra selection apiece in every restrained set. A21’s stronger d8/9 arbitrary-skeleton identity follows by adding one endpoint per expensive module to the selected center set, then using an ordinary minimum skeleton dominating set to choose cheap modules. Its explicit cyclic-cross offset conditions check directly. The A21 degree-seven kernel artifact has not been independently replayed in this checkpoint (mathematical proof accepted). These independent results overlap our d8–9 work but go further at d7 and arbitrary d8/9 skeletons. We preserve the earlier repository priority and distinguish complementary formalization and the new all-degree exact strong-body formula. No additional original count.
