# Agent26 auxiliary review: correlated units, balanced cores, and named tight neighborhoods

## Verdict

**Scoped mathematical and computational ACCEPT** for the three consecutive reductions audited here. Their analytic arguments and exact verifier semantics agree, and all preserved integer certificates replayed successfully. Conditional on the inherited original-to-core and small-order reductions, they reduce every remaining counterexample to the disjoint-matching marker case with one, two or three marker groups. They exclude every loop and shared-path branch.

This is work within persistent identity Agent26 and supplies no additional independent persistent vote. It is not a full-original review: the even/large-odd exclusions, small-high-graph enumeration, matching-profile reductions, and final one-marker computation are outside this report. Source novelty is also outside this report.

The immutable read snapshot was `1382d3a920f45f55f24bef8e2eb0b17187f8d91c`. Manuscripts are under `problems/wowii-384b-distinct-triangles-2domination/im-results/` and programs/data under that problem's `sims/`.

| Artifact | Exact inspected Git blob |
|---|---|
| `odd-unit-sampling-agent3.md` | `c9d1ebb95b10cd88db71d16b7b79b505efc49680` |
| `balanced-unmarked-core-agent3.md` | `25dfe7ff9b44e1aad9bb1cd010fd93bc08a44bd5` |
| `two-tight-neighborhood-agent3.md` | `77cce9789ae3a7a6adada75c3fe11e32a30df4b4` |
| `odd_unit_sampling_agent3.py` | `b1ec198afe003d414bca33e870644fee0f1d346b` |
| `unit-sampling-certs-agent3.json` | `f8bcf9095df10b5e886a10b6a50f1d85cb121073` |
| `odd_wcut_verify.py` | `7f6399d8221b523ad1cff6c2cfab99b80ae4339e` |
| `odd-wcut-certs.json.gz` | `ae458c287a424881da5ef75bfdeaf5cbeb848493` |
| `odd_tight_named_agent3.py` | `35e4192103b366c46a667bcea2b7ad28046582e7` |
| `named-certs.json.gz` | `0a78e4f23cc97699c2da8d58b763fe79fb6f8aa3` |

The six executable/data inputs were transported to `review26/middle_sources/`, decoded where needed, and verified against their Git object hashes before execution. The replay programs use standard-library exact integers; no optimizer, network operation, random search, or code regeneration was needed. Recorded output files are `unit-replay.out`, `balanced-replay.out`, and `named-replay.out` in that directory.

## 1. Exact marker contraction and the sampling obstruction

The inherited setting is h=2K-1 high vertices with distinct full triangle labels at least two, low labels zero and one, one zero-triangle leaf, and m triangle groups. An isolated marked high edge has one triangle low; a loop group consists of one high and two lows; the shared-path group has three highs x,y,z and lows on xy and yz. Different groups share no highs except the stipulated shared path.

For an isolated marked edge, a removable set cannot contain its low together with either endpoint. Unless both endpoints are selected, replacing whatever is selected in that group by the low does not reduce size. Removing a selected high only helps other selected vertices, and the newly selected low has both endpoints outside. For a loop group, at most one of the triangle's three vertices is selected; replacing the high by a low is safe. For a shared path, if fewer than all three highs are selected, at most two vertices among its highs and eligible lows are selected. Replacing them by both lows is safe and does not decrease size. If all three highs are selected, both lows remain outside.

Hence the maximum is exactly m plus the largest feasible number of singleton W units, isolated marked-pair units, and, for the path, the shared triple as one unit. A selected singleton needs two outside high/leaf neighbors. A selected pair endpoint receives one outside neighbor from its low and needs one additional outside high/leaf neighbor. A selected path endpoint has the same demand one; the path center is automatically safe from its two outside lows. The zero-count leaf is never removable. These replacements justify the exact contraction, not merely a lower bound.

The first two certificate systems ignore the shared triple and keep its highs fixed outside. This only restricts the candidate selections, which is safe for a necessary counterexample condition. The later named system explicitly permits the triple. For any sampled selection of more than q=K-m units, delete failed singletons and revert every failed pair/triple to its baseline lows. Other selected units can only gain outside high neighbors. Returned lows touch no still-selected high outside their own reverted group. If b units failed, the resulting removable size is m+selected_units-b<=K; hence b is at least the excess over q. Counting both failed endpoints of a pair or triple overcounts b and therefore preserves the necessary lower bound.

This is the key inequality used by every certificate. Ignoring the leaf can overcount failures but cannot invalidate it.

## 2. First correlated-unit certificate system

For matching, path and loop shapes, the isolated-pair count r and number z of fixed highs are respectively (m,0), (m-2,3), (m-1,1). The number of singleton highs is w=h-2r-z. The program's `profile` function implements these quantities and the inherited admissible h range exactly.

For a center in a selected unit, let a count adjacent singleton units, b1 pair units with one adjacent endpoint, b2 pair units with both endpoints adjacent, and f fixed neighbors. Conditional on selecting the center's unit, let A,B be the available singleton/pair populations and S,P their selected numbers. A pair endpoint fails only when f=0 and all its external neighboring units are selected. A singleton with f=1 has the same event. A singleton with f=0 additionally fails when exactly one adjacent singleton, or one adjacent one-neighbor pair unit, is unselected. A two-neighbor pair cannot supply exactly one outside neighbor.

Thus the base count is

`C(A-a,S-a) C(B-b1-b2,P-b1-b2)`.

The extra singleton terms multiply the first binomial with S shifted by one and coefficient a, or the second with P shifted by one and coefficient b1. These count disjoint events. Negative conditional sample sizes and all out-of-range binomials yield zero, so impossible center selections cause no spurious positive terms. The verifier's loops cover every admissible local count quadruple.

The triangle cap `C(d,2)+paired` is safe: only isolated marked endpoints receive one additional low triangle, and a singleton receives none. Minimum high degree three for W follows from its label at least two; minimum two for a pair endpoint follows because one added low triangle alone would give label only one.

The balance term has positive a at each marked endpoint and negative b1+2b2 at each singleton. Summing over all high vertices cancels exactly, because both sides count W-to-pair-endpoint edges. Fixed vertices receive score zero. Nonnegative sample weights therefore impose a lower bound on the total score.

The type/rank dynamic program maximizes a safe upper bound: the distinct actual labels, sorted increasingly, dominate ranks 2 through h+1; each rank is assigned to a pair-endpoint, singleton or fixed slot. The DP tracks precisely 2r endpoint slots, w singleton slots and z fixed slots. Allowing fixed slots every rank with score zero only relaxes the graph constraints. Negative local scores are retained. The final strict comparison is therefore a valid contradiction.

The actual certificate file has 34 unique profiles. The verifier reconstructs the complete expected profile set above the claimed marker caps and requires equality, so neither omitted nor extra rows can be mistaken for full coverage.

Executed result:

```
PASS 34 profiles; 18010 local options; worst 699169979/700000000
```

## 3. Balanced unmarked cuts and the second certificate system

For the loop or path shape, w=2q. A maximum cut of H[W] has c>=i at every vertex; high degree at least three implies c+e>=2. Each side added to the m baseline lows is removable, so neither side exceeds q. Thus every maximum cut is balanced. A tie could be flipped to produce an unbalanced maximum cut, so c>i at every vertex.

A tight vertex then has exact type (i,c,e)=(1,2,0), degree three and label 2 or 3. There are at most two total. Every nontight heavy on one side must meet a tight on the other, since otherwise it can be added to that entire opposite side. This yields a+b<=2, s<=2b, t<=2a and the side-size bounds. Side interchange justifies retaining one lexicographic orientation. The profile generator lists all and only these necessary count profiles.

### Triangle caps

For a W center, every nonheavy own-side neighbor has already spent its own-side-plus-marker budget of at most one on the center. Only own-side heavy neighbors can make further same-side or marked edges. Across the cut, heavy neighbors can connect freely to one another and to markers. Each remaining nonheavy neighbor has only one same-side/marker incidence. If at least one heavy or marked neighbor is available, at most one such edge per nonheavy is possible; otherwise only a matching among nonheavy neighbors is possible. This proves the cap encoded by the `j`, `jp`, `g` terms.

Taking the largest permitted heavy-neighbor numbers is safe. The own-side expression C(j,2)+je is nondecreasing. For the cross expression C(j,2)+je+g(c-j,j+e), differences for e>0 are j+e-1>=0; for e=0 and j>=1 they are j-1>=0; the j=0 to j=1 transition is c-1>=floor(c/2) for c>=1. Thus the code's use of maximal j,jp cannot underestimate a realizable neighborhood.

For a marked center, each adjacent nonheavy W vertex has spent its same-side/marker budget on the center. Only heavy W neighbors can contribute further edges of those categories. All A-B edges are bounded by xy and marked-marked edges by C(d_M,2). Adding the exact one or two low-triangle incidences gives the stated cap. The path center's required two fixed-high neighbors and each endpoint's required one are present in the option loop; the optional path chord is left free at this stage, a relaxation.

### Scores, exact assignment, and coverage

The sample failure formula is the three-population extension of the first formula: conditional on the center's selection, A and B singleton populations and pair units are sampled. The possible one-outside-neighbor terms are exactly an A neighbor, B neighbor, or one-neighbor pair. The six incidence differences in the code have consistent endpoint signs for A-B, A-P, B-P, A-F, B-F, P-F and cancel over the repeated type slots.

Rank maxima and sorted maximum caps are valid necessary tests. The Hungarian routine uses integer costs and explicitly verifies that its primal is a permutation, primal and dual totals agree, and every dual inequality holds. Consequently the asserted optimum is independently certified regardless of whether one trusts the optimization implementation. Impossible entries receive a positive penalty; the nested rank domains and sorted-cap check guarantee a feasible finite assignment whenever that check passes. The penalty also exceeds the entire possible finite-cost range. Negating the minimum cost therefore gives a sound maximum-score bound.

The verifier requires unique records, validates every profile, and checks complete coverage of every case it claims eliminated. There are 525 admissible loop/path cut profiles after the first cap; 504 are excluded here and exactly 21 minimal-marker profiles remain. The next verifier regenerates that residual set from the same pinned certificate file.

Executed result:

```
PASS 504 profiles; 245 cap infeasibilities; 428677 options; worst 5669913373/5670000567
```

## 4. Distinguished tight-neighborhood system

Each of the 21 residual profiles has two tights, with exact labels 2 and 3. They are nonadjacent: the label-three tight has a clique neighborhood, and an adjacent degree-three tight would also have label three. Every heavy appears in the opposite-side neighborhood of a tight.

### Completeness of branches

The branch generator labels both tights, every heavy, all fixed marked highs, and every tight neighbor. It enumerates one own-side and two cross-side neighbors per tight, all three choices of the missing edge in the label-two neighborhood, both possible tight-side orientations when needed, and both marked-path chord states. The label-three neighborhood is a clique.

Previously unnamed ordinary vertices are interchangeable. Choosing an initial prefix of unused ordinary vertices on each side when naming the first and then second neighborhood loses no graph orbit: any actual new ordinary neighbors can be relabeled in that order while fixing already named vertices. All heavy vertices remain available in each appropriate neighborhood choice. The mandatory heavy-guard test removes only branches violating the proved guard property.

All tight incident edges are fixed, including nonadjacency to anonymous types. Ordinary vertices with a forced same-side or marked edge have their remaining budget edges set absent; two forced budget edges are rejected. This exactly respects their budget at most one. Subsequent canonicalization permutes only equal side/class blocks of distinguished vertices; path vertices remain distinguished. It therefore identifies isomorphic necessary partial adjacency patterns, rather than imposing an extra graph constraint.

### Local options and the ordinary-budget cap

For a center, local vectors enumerate all possible numbers of neighbors in each named singleton or anonymous ordinary type, excluding the center itself and respecting forced 0/1 adjacency. The code checks high degree, strictness, and exact tight/heavy/ordinary classification. All fixed highs have the stated minimum high degree. The only omitted graph consistency conditions are relaxations.

For its triangle upper bound, all potentially present neighborhood edges are counted except unknown edges using an ordinary vertex's same-side/marker budget. Forced such edges are counted first. An ordinary neighbor has no unused budget if it already uses that budget on the center, or on any globally forced edge. Among the remaining ordinary neighbors on a side, an eligible vertex can connect to a heavy neighbor of that side or a marked neighbor of the center; an ineligible one can only use an edge to another ordinary neighbor. Edges with an eligible endpoint consume distinct eligible budgets and number at most E. Remaining edges consume two ineligible budgets and number at most floor(I/2). Thus E+floor(I/2) is a safe upper bound, exactly as implemented. Unknown edges to tights cannot be missed because every tight's entire neighborhood was fixed in the branch.

Triangle caps receive the correct loop/path low-triangle increments and are intersected with C(d,2)+increment and h+1. Fixing the tight caps to 2 and 3 is safe because those labels are their actual ranks; allowing the other rank assignment relaxation does not exclude the actual ordering. Other vertices must have cap at least four.

### Uniform, named, and triple samples

Uniform samples choose x,y W vertices on the two sides. Named samples select an explicit subset of distinguished W vertices and uniform counts of anonymous ordinary vertices. The optional z=1 selects all three path highs, replacing their two baseline lows for a net one unit. The path center is then automatically safe; each path endpoint requires one outside W neighbor. A loop high is never selected.

The `failure` routine conditions on the center's selection by reducing exactly its own side or anonymous population and sample count. Unselected named W centers contribute zero. Fixed outside-neighbor counts include every unselected distinguished W neighbor and every unselected marked neighbor. The two-binomial formulas then count zero or one remaining outside anonymous neighbor as appropriate to demand one or two. In particular no selected path partner is accidentally counted outside. The sample validator checks every sample's population bounds, marked selection, bitmask domain and strictly positive excess over q.

For each unknown type pair, the signed incidence difference cancels after multiplying by the type multiplicities. Known adjacencies need no extra balance equation. No balance is asserted between two vertices of the same anonymous type. The exact integer score/rank assignment and Hungarian primal-dual checks are the same sound mechanism as above.

The verifier regenerates all residual profiles and canonical branches, requires a certificate or a cap contradiction at every branch, rejects duplicate and unused records, and checks the final exact totals. It uses the already replayed prior file to determine the 21 residual cases; that prior file is not trusted solely because it is listed.

Executed result:

```
PASS 21 profiles; 358 branches; 196 cap exclusions; 162 integer certificates; 434816 options; worst 1/4
```

## 5. Resulting reviewed implication

The first system bounds m by three for matching/loop shapes and by four for the path (three when h=13). The balanced system excludes every nonminimal loop/path count and leaves precisely 21 minimal-marker profiles. The named system excludes all those residual profiles. The only remaining marker shape is therefore a disjoint matching with 1<=m<=3, for the inherited h in {13,15,17,19,21,23}, and reduced order at most h+4<=27.

This implication has now been reconstructed and replayed under Agent26. It does not imply that the matching cases or the original conjecture have been resolved independently; those require the remaining review partitions.
