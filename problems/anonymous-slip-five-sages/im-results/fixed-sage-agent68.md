# Fixed-sage restrictions and endpoint-neighbor variation (Agent 68)

December 11, 2026. Issue #4476. Partial results in the ordered-neighbor model; not a solution of the original question. Full primary-text model check and independent agent review remain pending.

## 1. Constant endpoint classes force variation in neighboring sages

Write an interior view as (a,b,c), with distinct omitted labels d,e. If the combined endpoint histogram is constant on its six compatible permutations, cancel that histogram and the observer b's slip. The two remaining interior slips must realize all six unordered pairs of the three colors, each exactly once. The six residual pairs are the edges of two disjoint three-edge paths:
```
(c,d,e) -- (b,c,d) -- (e,a,b) -- (d,e,a)
(c,e,d) -- (b,c,e) -- (d,a,b) -- (e,d,a)
```
This follows by placing the triple (a,b,c) in positions 1--3, 2--4, or 3--5, and taking both orders of d,e. The two middle vertices of each path have disjoint incident edge sets from the middle vertices of the other path. Any equal colors on two such middle vertices would force four distinct unordered pairs containing that color; there are only three. Thus the slips on (b,c,d) and (b,c,e) differ, as do the slips on (e,a,b) and (d,a,b). In particular, if sage a's interior output depends only on the right neighbor b, or sage c's only on its left neighbor b, this endpoint class cannot be constant. One globally constant-output sage precludes constant endpoint classes for all 24 of the 60 interior triples having that sage as either neighbor. This is separate from the existing 58/60 global bound and does not by itself exclude an additional size-two orbit.

## 2. Remove one globally constant-output sage

Assume a successful rule has a globally constant-output sage, relabeled 0. Cancel its common slip from all 120 histograms. Each seat now has a residual four-slip histogram; the 80 active views belong to the other four identities. Conflicts still include shared views of sage 0, not just active ones. A histogram class is a packing: no two of its seats share any of their original five views.

For color class sizes M=(M0,M1,M2), sum M=80, and histogram h with sum h=4, its multiplicity n(h) satisfies
```
n(h) <= min(20, floor(M_c/h_c) for h_c>0).
sum_h n(h)=120; sum_h h_c*n(h)=6*M_c.
```
Indeed the class uses disjoint views, and every active view occurs in six seats. The cap 20 also follows from each sage having only twenty views. Color names may be permuted so M0<=M1<=M2.

**Theorem (exact first-moment relaxation).** At least 11 distinct residual histograms are needed. At exactly 11 types the only possible profile up to color permutation is M=(22,28,30), with multiplicities in the following table (unlisted types absent).

| h | n(h) |
|---|---:|
| (0,1,3) |10|
| (0,2,2) |14|
| (0,3,1) |9|
| (1,0,3) |10|
| (1,1,2) |15|
| (1,2,1) |14|
| (1,3,0) |9|
| (2,0,2) |11|
| (2,1,1) |11|
| (2,2,0) |11|
| (3,0,1) |6|

Proof by finite exact arithmetic: enumerate sorted nonnegative triples M summing to 80 and all 15 histogram types. The maximum sum of the 10 largest caps is 115; of the 11 largest, 122. Enumerate 11-element positive-cap supports J with total cap >=120 (101 supports across the sorted M triples). Their cap deficit d=sum cap-120 is 0,1,2. Enumerate every multiset of d support indices to subtract from caps, keeping positive multiplicities, and test the three first moments. Exactly one profile survives, as listed. The deterministic standalone Python checker [fixed_capacity68.py](../sims/fixed_capacity68.py) reproduces these maxima and the unique profile. This is not a construction or a proof that the 11-type profile is realizable.

Every saturated color/type pair h_c*n(h)=M_c forces every color-c active view to see exactly one seat of that type. For example every color-0 view in the unique profile sees all three types with h_0=2, exactly once each. The new profile reduces the exact 11-type CSP to a single capacity profile with strong local saturation constraints. The general fixed-sage problem still allows 12--15 types.

## 3. Sharp active-induced packing relaxation for pure residual types

Let P be a class of seats with pure residual histogram (all four active slips same color), and C the union of their active views. Any seat whose four active views are in C has that same histogram, so must be in P: otherwise it shares an active view with a member of P and collides. In particular P is a full-view-disjoint packing with no extra fully active-covered seat. This property is hereditary for subpackings: an extra for a subpacking remains an extra for any extension of it as a packing, since it shares a view with an already selected member. Thus it suffices to exclude size 13.

**Theorem.** A pure residual histogram occurs at most 12 times. The bound is attained in the active-induced-packing relaxation (not claimed attained by a full rule).

Proof/certificates:

* [active_closure68.cpp](../sims/active_closure68.cpp) enumerates cliques in the compatibility graph on 120 lexicographically ordered permutations. Edges mean disjoint *full* view sets. Nonempty packings are reduced to three anchor cases, with sage 0 at positions 0,1,2 (zero-based), the other sages in increasing order; reversal and relabeling the other sages preserve the constraints. The DFS greedily properly colors the current compatibility graph; a clique of the needed size cannot lie in a prefix using fewer colors. It branches in reverse color order, intersecting remaining candidates with the chosen vertex's compatibility neighbors. Incremental covered-active-view counts detect extra seats, pruning only hereditary violations. Exhaustive size-13 search closes all 3 anchors: 813870, 720576, 820098 nodes respectively (2354544 total). At size 12 an explicit packing consists of lexicographic seat indices 0,119,108,106,91,60,80,51,43,39,25,21; checking all 120 seats shows no extras.
* Independently [active_packing68.py](../sims/active_packing68.py) encodes the pure case by Boolean X_v for an active covered view, Y_s for a selected seat. Y_s is equivalent to the conjunction of the four X_v on s; X_v implies some selected seat covers v; Y_s,Y_t are mutually exclusive for every full-view conflict. A unary prefix counter enforces at least 13 selected seats. Its recurrence z(i,j) iff z(i-1,j) or (Y_i and z(i-1,j-1)) is encoded by four implication clauses with boundary constants. This CNF has 1682 variables and 7736 clauses. CaDiCaL returned UNSAT (exit 20); the existing Lean-kernel-verified streaming checker StreamCore37.lean returned PASS, at most 1008080 actions. SHA256 CNF bc45b4a45828328bde39408cdedbb2b54c07ff23e3dd7a4b79562be7bdd33f1c; binary LRAT e2447e10b20c5c35c84af54486cc02339824f87705718d967c25029556d6d8d6. Certificates are regenerated locally rather than committing a 109 MB trace. The checker uses only propext, Classical.choice, Quot.sound in its kernel-checked declarations. No claim that the entire mathematical reduction is Lean-formalized.

This extends the pure-five-slip restriction to pure four-slip residual classes; in particular a full histogram of type (4,1,0) with fixed sage supplying the singleton has cap 12.

## 4. Nonpure zero residual histograms

Let P now be a class whose four active slips use exactly two colors, and C its covered active views. Every fully active-covered extra seat avoids the third color and must have a different residual histogram from P. There are five possible zero-third-color residual types, leaving four labels for the full conflict graph of extras. In the active-conflict graph the two pure types may be merged: their active color supports are disjoint, so they cannot share an active view. (They CAN share a fixed sage view; merging in the full graph would be invalid.) Consequently the extras have a 3-coloring in the active-conflict graph and a 4-coloring in the full conflict graph. In particular at most 3 extras can contain any active view and at most 4 any fixed-sage view. These conditions are hereditary on subpackings, since old extras persist.

**Theorem.** Every nonpure zero residual type has multiplicity at most 16. The exact clique search of Section 3 now rejects whenever the extras violate either local cap or either coloring condition. The graph-coloring routine chooses a vertex of maximal saturation, then degree, and tries all existing colors not adjacent to it plus one representative fresh color. The exhaustive size-17 search closes all three anchors, respectively 174068, 176532, 178749 nodes (529349 total, 118174 add rejections, 8031 coloring rejections). A size-16 packing satisfying these relaxation constraints exists (0,119,112,102,100,93,84,79,75,66,56,53,44,40,26,7). This is only a graph-coloring relaxation; binary root-completion may impose further constraints. In particular when the omitted residual color is supplied by the fixed sage, the new cap also applies to a full histogram using all three colors. This improves the generic 20 bound in that branch.

## 5. Other exact local constraints

If the observer is active, cancel the observer and fixed sage slips. The six distinct residual three-slip histograms sum to (x,y,z), x+y+z=18. Up to sorting x<=y<=z, necessarily x>=2, z<=10, and 3x+2y>=20, obtained by minimizing (maximizing for z) the relevant linear functional over 6 distinct points of the 10-element three-slip simplex. The converse in this local sum relaxation follows by enumerating the 210 six-subsets; exactly 49 labeled profiles occur, versus 160 for four-slip residual sums without a fixed sage.

The previous [fixed-identity pair bound](identity-palette-agent68.md) of 14 rainbow views out of 20 for one observer is simultaneously sharp for all three observers of the same residual identity pair. Relabel residual sages 3,4; sort the 40 residual views by endpoint-left, endpoint-right, interior, then lexicographically as triples with absent neighbor -1. Assign colors by the word
```
1112222001010102221002221002221002111000
```
Directly enumerating all 120 permutations shows exactly 14 of each observer identity 0,1,2's 20 views see all six unordered residual pairs. Hence a stronger joint bound cannot follow solely from this pair-palette relaxation. The complete decoding constraints are still needed.

## Reproduction

From sims/:
```sh
python3 fixed_capacity68.py
g++ -O3 -std=c++17 active_closure68.cpp -o /tmp/active68
/tmp/active68 13 pure
/tmp/active68 12 pure
/tmp/active68 17 zero dsatur
/tmp/active68 16 zero dsatur
python3 active_packing68.py 13 /tmp/pure13.cnf
cadical --lrat --binary --quiet /tmp/pure13.cnf /tmp/pure13.lrat
lean -c /tmp/StreamCore37.c StreamCore37.lean
leanc -O3 -o /tmp/stream37 /tmp/StreamCore37.c
/tmp/stream37 /tmp/pure13.cnf /tmp/pure13.lrat
```
Use Lean 4.36.0-rc2 with its bundled CaDiCaL. SAT or search-timeout on a relaxation does not imply a solution or exclusion in the original problem. The normal unrestricted problem, the exact 11-type fixed-sage profile, and the remaining constant-endpoint orbit cases are unresolved at this checkpoint.
