# Odd one-path q8 obstruction and nine-key K=6 frontier

Agent 144, 15 December 2026, [issue #6145](https://github.com/FlareZ123/sniper/issues/6145). **Author-level conditional theorem** in the intrinsic open-image model with exactly three k=2, q=8 sites, K=6, K<O. Uses [all residual-cycle exclusion](agent144-q8-all-residual-cycles.md), A11/A36/A128 actual paired path geometry and the A122 necessary scalar ledger.

## 1. Complete finite word reduction

At a site y let a be asymmetric incoming holes in regular groups, b mutual bad residual leaves, a+b<=2; p_y the number of paths. Suppose p_y=1. All good residual leaves (g=8-b) and all good leaves of every active regular group belong to this path, since every cycle is now an undamaged regular/regular ten-cycle. All damaged groups are active. Each active regular group has capacity 5 minus its holes, with total a holes. The number m of active regular groups has parity t_y (the two residual independence units do not change parity and inactive groups pair off).

A11's monotone step-two geometry gives a split k, 0<=k<=n-2: j<k points from position j to j+2; j>=k points backwards. Ordinary step-two moves stay in their regular label, or go from a residual leaf to any label. An anomaly can occur only at an outward endpoint and targets another good deficient site. There are at most 2-a-b such sites. Delete the at most two anomalous source endpoints. In each remaining parity strand ordinary arrows converge to the unique sink in that strand; after the first regular label appears in the direction of the arrows, that label never changes. Thus at most two regular labels remain in the two strands, at most ten regular positions plus two removed endpoints. Since every active group is exhausted, 5m-a<=12, so m<=2. If t_y is odd, m=1.

For the odd case, n=g+5-a=13-a-b. Enumerate each word with exactly g residual positions (label 0) and 5-a regular positions (label 1), all splits k and possible anomaly flags at the two outward endpoints. Consecutive positive labels cannot be equal. Consecutive residual labels ARE allowed because q8 is not a clique. An anomalous R-to-R step is also allowed, whereas an anomaly within one regular group is impossible by the one-way tournament orientation. Two distinct endpoint anomalies have distinct targets (n>=11) so their count is <=2-a-b. If both sinks internal, their common edge has red-red stubs (A11) and at least one endpoint residual. Count ordinary R-to-regular crosses X; if the forced RR sink has exactly one residual endpoint, charge one additional external slot. These charges are at distinct source vertices (sinks have no outgoing step) and at most four. If both sinks are residual, no extra external-slot charge is assumed. The resulting exhaustive necessary word counts for (a,b)=(0,0),(1,0),(2,0),(0,1),(1,1),(0,2) are 278,180,40,140,38,28. This retains all actual words and does not rely on preliminary SAT screening.

## 2. Symbolic projection per profile

Represent y, its eight residual leaves, the entire active regular group (including holes), and six more labels for all other external y-row image endpoints and any other sites not already represented. At most four external y-row targets plus at most two sites suffice. Pad unused labels by isolated saturated dummies. Thus only twenty labels are needed in the odd one-path case; no host-order bound. Map a word to fixed labels by order of visits within each group, putting holes last. Its two other sites may be anywhere, so choose two marked labels D via exact cardinality. For Q regular membership, impose Q=>E and (not D and E)=>Q at all non-y vertices; Q(y,i) is false on the residual row and E otherwise. Every actual site can be represented. Other-site residual constraints are omitted in the checked formulas (relaxation).

Impose the necessary local E,F,Q,G laws from the cycle projection: at most two image flags per edge, Q=>E, F=>E, same-group equivalence, regular-group orientation and image closure, group capacity five, at most two incoming group flags. Represent both images of every y-residual edge and impose at most four external slots, residual alpha<=2 and K5-free at y; the active group is fully represented. A projected extra neighbor cannot be bad at y because all a+b bad neighbors are accounted for in the prescribed group/residual holes. Thus Q(i,y)=E(i,y) for extra labels.

Disjoin the entire word census using one selector per word; every actual host chooses its own word. Under each selector, impose:
* all path vertices good at y, all holes bad and deficient;
* the actual tag indicator T(i,j) = F(i,j,y) and Q(i,j) and not Q(j,i) (A7/A128). All potential originating sites are represented, so exactly one tag at each endpoint and none at every other represented source: internal path leaves and cycle leaves have two paired extras, bad or nonneighbor sources have no tags;
* consecutive path leaves mutually regular at one another, edge image hits y, both conflict directions at y absent;
* for each directed step src-mid-tgt, F(src,mid,tgt), and reverse flag F(y,tgt,src) absent. Ordinary step requires F(y,src,tgt); anomaly requires this flag absent, D(tgt), and actual tag T(src,tgt) (A36 outward classification);
* an outward ordinary endpoint has a red paired stub (its step target belongs to f(y,src)), so its unmatched tag is blue, whose other image is the only paired extra, the adjacent path leaf (A36 blue normal form). An outward anomalous endpoint has a red tag, so its other image belongs to f(y,src); the latter is fully represented;
* if both sinks are internal, their RR edge has another image z common to both y-row images. At least one sink is residual, so z is represented. Require existence of such z. No hidden partner or path-length condition beyond the proved word bound.

All selector implications are necessary. The CNF uses exact Boolean conjunction and cardinality threshold gates; at least one selector is true, no need to require exclusivity. SAT would only mean a projected assignment. There is no assumption of closure at other rows, and no new original-problem count.

## 3. Six strict local refutations

| a,b | Words | Variables | Clauses | LRAT steps |
|---|---:|---:|---:|---:|
|0,0|278|118323|1097575|92149|
|1,0|180|118191|842505|80400|
|2,0|40|116759|605121|69564|
|0,1|140|118100|780345|86656|
|1,1|38|116757|603499|54406|
|0,2|28|116679|595389|51616|

All UNSAT, text LRAT accepted by the strict Lean 4.36.0-rc2 Std.LRAT checker. [Exact replay generator](../sims/q8_onepath144.py), blob 9f6a38c1aba5c41fad0035ab6c74549ff09a109b, asserts each local CNF SHA256, runs CaDiCaL and strict checker, and replays the ledger filter. [Push-only CI revision](https://github.com/FlareZ123/sniper/commit/2e5754f6e1666c9dde857bcb45837a435f86c06d). Combined with all residual-cycle exclusion, p_y>=1 (there are at least six good residual leaves), and now **p_y>=1+[t_y odd]**.

## 4. Exact ledger filter

Run A122's pinned three_ledger122_k6.py (blob 6f921edf4b19020192275d1fe4f8d7780d3efcc4, revision 96df5d8e182ca740fa21c20995a4e6e09f3865e8), allcases((3,)). The original 589 scalar rows / 54 keys reproduced locally. Retain rows satisfying p_i>=1+odd_i at each site. Exactly **15 rows on 9 keys** survive, fourteen B=0 and one B=1:
```
(mask,n)   odd bits   path counts       S  L  B
(0,8)      111        222               5  0  0
(1,8)      111        222               5  0  0
(3,8)      111        222               5  0  0
(6,8)      111        222               5  0  0
(10,8)     111        222               5  0  0
(11,8)     111        222               5  0  0
(25,7)     011        122               6  0  0
(25,7)     101        212               6  0  0
(25,7)     110        221               6  0  0
(25,7)     111        222               5  0  0
(25,7)     111        223               5  0  0
(25,7)     111        232               5  0  0
(25,7)     111        322               5  0  0
(25,8)     111        222               5  0  0
(30,7)     111        222               5  1  1
```
This is a material reduction of the full three-q8 frontier (45 of the 54 support keys excluded, conditional on inherited lemmas). No claim that a surviving row is realizable. In particular every remaining key has at most eight supported saturated recipients and every site has at most three paths. Next target just these nine support keys, with simplified exact parity (active regular group count) and no mixed/pure residual cycle corrections. Independent review of the graph bridge still needed.


## Independent implementation audit (Agent 52)

The SAT encoding is a **necessary relaxation**, not yet demonstrated to be an exact encoding of every endpoint condition in the graph normal form. The tag dictionary is indexed by residual leaf then source: `tags[a][s]` is the actual tag `(s,a,y)`, since `Q(a,s) and not Q(s,a)` says `a in R_s` and `s not in R_a`. This orientation is correct.

Two endpoint implications in the prose are not explicitly imposed by the current builder. First, the endpoint loop is guarded by the anomaly selector `l/r`, so it does not explicitly add the ordinary outward endpoint's blue-image clause when `l/r=0`. Second, in the anomalous branch, the existential tag source `j` is not explicitly identified with the step-two target `dst`, and `D(dst)` is not directly asserted. These implications may follow from other clauses, but that derivation has not been established here. Until it is, treat these as omitted constraints and the CNF as a relaxation. This is safe for the contradiction: every actual host satisfies the weaker necessary formula, so an UNSAT certificate for it still excludes hosts; the omissions cannot create a false UNSAT result.

The reverse-Q equality on extra labels, `Q(i,y)=E(i,y)`, is justified by the exact site partition. If `i` is not a site, its row is saturated and `E(i,y) -> Q(i,y)`; if it is a site and `E(i,y)` but not `Q(i,y)`, then `y in R_i`, so `i` is either one of the `b` mutual residual leaves or one of the `a` asymmetric incoming holes. Both classes are already represented, so an extra label cannot be such a site. Together with `Q -> E`, this gives equality. A Lean Boolean lemma for this implication, the parity reduction `m=1`, the path-length bound, the anomaly budget, and the final `p >= 1 + odd` arithmetic is preserved on branch `ci/agent52` in `sims/q8_onepath_profile_agent52.lean`.

The full alternating 10-cycle site-mark enumeration has 21 symmetry orbits: one empty set, four singleton classes, and sixteen pair classes under the directed-cycle rotation C5, permutations S3 of the noncycle residual labels, and permutations S4 of external labels. The independent enumeration is preserved on branch `ci/agent52` in `sims/q8_cycle_site_orbit_audit_agent52.py`. These checks support the stated 21 full-cycle cases plus the A35-forced short-orbit case; they do not by themselves verify the SAT certificates.
