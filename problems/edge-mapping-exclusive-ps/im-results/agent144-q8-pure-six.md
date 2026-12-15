# Pure residual six-cycle obstruction for the three-q8 frontier

Agent 144, 2026-12-15. **Author-level conditional structural reduction**, not a solution of Problem 41. Issue [#6145](https://github.com/FlareZ123/sniper/issues/6145). Work in the inherited intrinsic open-image setting with exactly three sites, each k=2, q=8. Write y for one site, L_y for its paired graph, R_y for its eight residual leaves. A pure six-cycle means a component of L_y consisting of six residual leaves.

## 1. Necessary 13-label projection

The residual conflict graph at each site has independence number at most two and is K5-free. Mantel gives at least 12 edges on the eight residual labels, so at most four of the sixteen row-image slots can target outside R_y (even before charging reciprocal flags). Represent y, the eight residual leaves (cycle labels 0,...,5 oriented cyclically, other two labels 6,7), and all distinct external targets (9,...,12, padding with isolated saturated dummies if necessary). The whole host need not have thirteen vertices. All images of the eight y-row edges are now represented, but **not** necessarily images of any other edge. Mark exactly the other deficient sites appearing in this projection; remaining vertices are saturated.

Use E_ij for adjacency, F_ij,k for k in f(ij), Q_ij for j a regular neighbor of i, and G_i,jk for j,k in the same regular five-group at i. The clauses express only necessary conditions:
* Q implies E, F implies E, and at most two represented image endpoints per edge. Saturated Q=E; at y the eight residual leaves have Q=false.
* G is an equivalence on each regular group (on distinct neighbors), entails both Q flags, and entails exactly one of F_ij,k and F_ik,j. An image of a regular edge at i stays in that regular group. At most four other represented members and at most two incoming group flags per member.
* Exactly two represented images for each y-residual edge, and at most four external image slots. For each represented site, impose alpha<=2, K5-free on represented residual neighbors, and at most eight such neighbors. Do not require its full residual row to be represented.
* By A58's pure-cycle normal form (agent58-four-mixed.md, blob ca243c92cb3ae3e0d54ef89ca0471824067a14c2), with indices mod 6, f(yi)={i+2,z_i}, f(i,i-1)={y,i+1}, f(i,i+1)={y,i+2}, f(i,i+2)={i-1,z_i}, f(i,z_i)={i-1,i+1}. The five-group at i containing y is exactly {y,i-1,i+1,i+2,z_i}. If i+2 is saturated then z_i is outside the cycle. Every cycle leaf is good at y, and receives no unmatched tag at y: for each other represented j, F_ij,y and Q_ij imply Q_ji.

All these conditions hold under restriction of an actual host, including padded labels. The cardinality threshold gates are exact Boolean conjunction/disjunction recurrences. Rotations of the oriented six-cycle, swap of 6,7, and all permutations of the external labels act on these formulas; reflection is not needed. The zero-mark case, three singleton orbits, and eight two-mark orbits exhaust the possibilities. No finite host-order or path-length cutoff.

## 2. Certificate outcome

Generator: [cycle6_projection144.py](../sims/cycle6_projection144.py), exact blob 6d0b86c7316a583ad13cb19701a0d850662fb76f, [push-only test revision](https://github.com/FlareZ123/sniper/commit/6f0795180fc404bd76fda14492939d01aee11cf9). Locally ran CaDiCaL with text LRAT and strict Lean 4.36.0-rc2 Std.LRAT checker (Mask594LRAT33.lean, blob b2009d49053c698eda8f7f8c0e87de0cca367e82, compiled with --trust=0 --error=hasSorry -DwarningAsError=true). All fifteen UNSAT certificates accepted. Two base formulas admit projected assignments only; neither implies an actual host.

| Mark orbit / added countercondition | Local result | Clauses | LRAT steps |
|---|---|---:|---:|
| empty | UNSAT |128249|13396|
| 0 | UNSAT |130136|13308|
| 6 | UNSAT |130142|13448|
| 9 | UNSAT |130133|13540|
| 0,1 | UNSAT |132021|13788|
| 0,2 | UNSAT |132021|13598|
| 0,3 | UNSAT |132021|13771|
| 0,6 | UNSAT |132028|14818|
| 0,9 | UNSAT |132019|13275|
| 6,7 | SAT projection |132035|--|
| 6,9 | UNSAT |132026|13866|
| 9,10 | SAT projection |132017|--|
| A: Q(6,y) or Q(7,y) | UNSAT |132036|16720|
| A: z_0=9 but z_3!=9 | UNSAT |132037|11068|
| A: z_0=6 but z_1,z_5!=6 | UNSAT |132038|11454|
| B: at most three external slots | UNSAT |167977|13892|
| B: any saturated external target | UNSAT |132018|13641|

Thus **all six cycle leaves are saturated**, and the two other sites must both be represented. Either (A) they are exactly the remaining residual leaves, both mutual with y; or (B) they are both external image targets, and all four external image slots are used, entirely on those two sites.

## 3. Shape refinements

The six cycle leaves induce two disjoint directed triangles in the conflict graph at y (step +2); no secondary target z_i is on the cycle. In each parity triangle the three z_i are distinct: at saturated i+2, the group of i (containing z_i by f(i,i+2)) is distinct from the group of y (containing z_(i+2)), since the five-group normal form excludes i from the latter. Apply cyclically.

Each extra residual leaf u in {6,7} must be adjacent to every vertex of at least one parity triangle: otherwise nonneighbors from opposite triangles and u form an independent triple. Since each triangle has at most one incoming z_i to u, and u has only two outgoing slots, both its images lie in this triangle and exactly one of its members points to u. The two extras cannot cover the same triangle: neither has a slot to hit the other, and at least one vertex of the opposite triangle misses both. So they cover distinct parity triangles.

In A, both extras occur among the z_i. The adjacency gate, rotation, and same-parity distinctness imply exactly two adjacent occurrences for each. The two remaining positions carry a common saturated external target at opposite cycle indices. In particular all six good residual leaves at y lie on this cycle; the two other sites are bad residual leaves. All regular groups at y contain only saturated leaves.

In B, there are exactly four external slots, hence exactly two internal secondary cycle targets, one to each extra, in its covered triangle. The residual conflict graph is the disjoint union of two K4s, one from each parity triangle with its extra. Each of the two deficient external sites occurs exactly twice as z_i (at most once per triangle). Each receives two blue actual tags from y: the ordinary step +2 is red, its other image blue. No saturated external recipient receives a y-row tag.

## 4. Case A cannot occur in a K=6 counterexample

Use A11's exact recipient identity p_y=T_y+D_y+C_y+L_y+H_y (agent11-paired-colour-flow.md) and A36's red-tag classifications (agent36-red-transport.md). In A all paths at y use only regular leaves, and the only two other sites are bad residual leaves. Ordinary transports to y from these sites are impossible: the origin would need to be good at y. A dual red tag would require its paired partner residual at y, also impossible. RR edges require a residual leaf, so H_y=0. Thus p_y=C_y+L_y; every path is a companion two-vertex path or a singleton. Those count distinct path components and their count equals the total. If any regular group meets a path, all its five vertices must lie on paths: its vertices are saturated, and A35's short-cycle theorem excludes a short regular orbit in such a group. Consequently p_y>0 implies p_y>=3.

The pinned A122 ledger (three_ledger122_k6.py, blob 6f921edf4b19020192275d1fe4f8d7780d3efcc4) has 589 rows on 54 keys. Exactly twelve rows have B=2 (two mutual pairs), only canonical masks 23 and 31, with the central mutual site label 0. In all twelve that site has odd parity and 1<=p_0<=2. No B=3 row survives. This contradicts the preceding path bound, excluding case A in any counterexample represented by that necessary ledger. The ledger replay was local, and the result depends on the inherited ledger theorem; no claim that its full graph bridge has been independently certified here.

**Intermediate obligation, now discharged in Section 5:** case B (a pure six-cycle at a site with no outgoing site-residual membership). The 54-key global frontier remains open. Do not increment the original verified-problem count. This note is a small structural gate to use alongside, not a duplicate of, the ongoing A122 54-key full projection workflow.

## 5. Case B also excluded by the singleton gate

The four external slots of y have already been spent on blue tags from cycle sources. Each of the two remaining residual sources u,u' has both images in its own parity triangle; these image pairs are disjoint. Choose the red target v of f(yu) (the other target is b, with F(u,v,b)). At the saturated recipient v, apply A36's exhaustive red classification.

* Ordinary transport would give an ordinary two-step path or cycle direction u-p-v at y, which joins the residual source u outside the pure six-cycle to v on that cycle. Impossible, since it is an actual component.
* A dual tag requires a residual partner at v, impossible at a saturated recipient.
* An outward anomaly has an external recipient relative to its source row; v belongs to R_y.
* A companion requires the other source p to be residual at y and paired with u at y. It cannot be one of the six cycle leaves, since their component is closed. The only other residual source is u', whose image pair is disjoint from f(yu); so it cannot have a companion red tag to v.

Hence the red tag (y,u,v) is singleton at v. Its other tag center p is necessarily a deficient site distinct from y; A36's singleton normal form gives u residual at p and f(pu)={y,v}. The two sites 9,10 are both represented in case B. For each u in {6,7}, and distinct v,b in the six-cycle, add the necessary implication

    F(y,u,v) and F(y,u,b) and F(u,v,b)
      => OR_{p in {9,10}} [not Q(p,u) and F(p,u,y) and F(p,u,v)].

Along with the already established no-saturated-external-target condition and the internal image pairs of 6,7, these are the only added clauses. The resulting 2,843-variable, 132,581-clause formula is UNSAT. CNF SHA256 f3f074045773f6e5045aaff0345cf5e893def272a46b737b5518c57b30cd1c5b; text LRAT SHA256 027a8718fd71b0b16d08174f867d7d33629c179f2bb9c1f978e7509167c2d4a7; local strict Lean Std.LRAT checker PASS, 3,794 steps. [Standalone replay](../sims/cycle6_singleton144.py), blob bd45fa2b96b2c61c355ed2fe224ea94a19c26774; [push-only CI revision](https://github.com/FlareZ123/sniper/commit/5543f1f52d11b872293055ba7e25188445762eaa). The two original SAT projections fail the strengthened necessary tests or the actual ledger; they are not hosts.

**Conclusion:** In the three-site K=6, q=(8,8,8) counterexample frontier, no pure residual six-cycle exists at any site, conditional on the cited structural lemmas and necessary scalar ledger. A pure five-cycle requires five deficient leaves by A58, and a pure eight-cycle has at most three secondary internal slots (two deficient forward targets and at most one directed pair i,i-3 of deficient leaves), hence at most eleven conflicts, fewer than the required twelve. For a pure seven-cycle, A58's saturated-forward-target restriction allows at most two secondary internal slots even with both other sites good and on the cycle. The mandatory +2 flags form an undirected seven-cycle in the residual conflict graph. That graph has seven independent triples: each nonedge pair occurs in at most two of those triples (at cyclic distance two there are two possible third vertices; at distance three there is one). Two additional conflict edges destroy at most four triples, leaving an independent triple. Thus seven-cycles are also impossible without assuming a pathless cover. Since q=8, all pure residual cycles are now excluded at q8 sites. Mixed regular/residual cycles and paths remain. The full 54-key global frontier, and unrestricted Problem 41, remain open. No original verified-count change.
