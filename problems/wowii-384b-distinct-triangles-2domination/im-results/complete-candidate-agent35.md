# WOWII 384b: complete candidate from the final one-marker frontier

**Status (2026-12-04): complete affirmative candidate, not independently verified.** Every branch in the inherited reduction is now excluded. The candidate uses the earlier finite-reduction theorems and their exact computational evidence as integral proof dependencies; review of their correctness, complete replay and scoped priority remains necessary. This manuscript closes the last mathematical obligation rather than treating an earlier relaxation as exhaustive graph enumeration.

## 1. Statement and reduction

For a finite simple connected graph G of order n>2 let tau(v) count the triangles incident to v, T={tau(v):v in V(G)}, and gamma_2 be the minimum cardinality of a set D such that each vertex outside D has at least two neighbors in D. The literal January 2010 conjecture of E. DeLaViña, [Written on the Wall II, 384b](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), asserts gamma_2<=floor(n-|T|/2). Equivalently, writing K=n-gamma_2, there exists a removable set of at least ceil(|T|/2) vertices, where every removable vertex has two neighbors outside that set. The curator's indexed page checked 2026-12-04 continues to label the conjecture open. This confirms statement and current listed status, not global priority.

Use the following chain of inherited lemmas; the [dossier](../README.md) contains the detailed evidence, verifier links, attribution and exact intermediate counts.

* The [initial reduction](finite-reduction-agent24.md) and [strict-cut refinement](strict-cut-director.md), with Agent18's [complete even exclusion](strict-cut-even-complete-agent18.md) and [odd h=25 theorem](strict-cut-odd-unblocked-guard-agent18.md) and their cited predecessor exclusions, show that a minimal counterexample has odd high order h<=23. The distinct high labels are integers >=2, h=2K-1. The exceptional low labels are 0 and 1, with one mandatory zero-triangle leaf after compression.
* The [triangle-core compression](odd-triangle-core-agent42.md) and [unit packing and small-order exclusions](odd-core-unit-packing-agent42.md) preserve T and K and reduce to a connected high graph with one leaf plus a finite collection of marked low triangles. Orders h<=11 are excluded. [Correlated sampling](odd-unit-sampling-agent3.md), [balanced unmarked cuts](balanced-unmarked-core-agent3.md), [two-tight neighborhood exclusion](two-tight-neighborhood-agent3.md), and [minimal-tight matching cuts](odd-matching-switch-agent3.md) reduce the remaining markers to a matching of size m=1,2,3.
* The four m=3 exclusions ([h13](h13-m3-matching-sandwich-agent3.md), [h15](odd-matching-graph-h15-agent3.md), [h17/19](odd-matching-graph-sparse-agent3.md), [final confinement](three-marker-confinement-agent52.md)) cover every three-marker profile. The m=2 [confinement](two-marker-confinement-agent52.md), [regular exclusion](regular-two-marker-agent52.md), [leaf-aware h13/15 refutations](leaf-aware-matching-agent36.md), [nonregular exchange](nonregular-z-exchange-agent36.md), [single strict](single-strict-tight-agent45.md), [strict plus tied](strict-tied-tight-agent45.md), and [last 13 profiles](final-two-marker-agent11.md) exclude all two-marker cases.
* The [one-marker side-conditioned theorem](one-marker-side-relaxation-agent52.md), [leaf-aware refutations](leaf-aware-matching-agent36.md), [complete h=13 exclusion](h13-matching-complete-agent36.md), and [class-balanced internal-degree and anchor theorem](one-marker-class-balanced-agent11.md) reduce the remaining cases to h=15,17, exactly one marked edge and a leaf, 22 profiles, 60 groups and 172 anchor branches (frozen [frontier](../sims/one-marker-agent11/frontier.txt)).
* [Agent11's graph frontier](one-marker-graph-frontier-agent11.md) excludes 12 branches in six grouped RUP refutations and 105 more fixed-anchor branches. The 55 remaining branches are the exact complement, not a heuristic list. The code in this manuscript rechecks that set arithmetic against both pinned manifests. It does not substitute for replay/review of the earlier RUP or local-option certificates.

It therefore suffices to prove that none of the last 55 cases is realizable. Sections 2–5 do so. The seven [earlier direct interval exclusions](one-marker-interval-orbits-agent35.md) are subsumed by the new analytic theorem, not counted twice.

## 2. Reduced setting

Put h=2q+1, q=K-1. The unmarked high vertices W are partitioned by a maximum cut A,B of sizes q,q-1, and the two marked vertices P={p0,p1} are adjacent. A single low triangle vertex is adjacent to both P vertices; a leaf has a fixed high anchor. The high triangle labels are tau_H(v)+1_{v in P}, all distinct and at least two. Here tau_H(v) is the number of edges in the H-neighborhood of v. Write (i,c,e) for W-neighbor counts on the own side, opposite side, and P. The chosen maximum cut minimizes the number of tight vertices (c+e=2) on its larger side, then the number of heavy vertices (c+e>=3 and i+e>=2). Other non-tight vertices have i+e<=1. A tied vertex has i=c. All W vertices have degree at least three, c>=i on A, c>i and c>=2 on B. The tight types on A are a=(1,2,0), u=(1,1,1), z=(2,2,0); B has only b=(1,2,0). The profile digits (a,u,z,b,s,t) count these four types and the numbers s,t of heavies on A,B; k counts A heavies of internal degree >=2. Marker type A or B means nonempty W neighborhood confined to that side, and M means nonempty on both sides.

A removable selection of q+1 units (W singletons or the whole marked pair as one unit) would yield K+1 removable vertices: begin with the low triangle vertex removed, then replace it by the pair when selected. A selected singleton needs two outside high neighbors; each selected endpoint of P needs one outside high neighbor. The leaf reduces the requirement at the anchor by one. Every q+1-unit selection must therefore have a failing vertex. The inherited cut facts follow directly: a pair of A ties must be adjacent (otherwise flip both and get a maximum cut with larger side q+1), and a B neighbor of an A tie has c-i>=2 (flip the tie and apply maximum cut). Any B vertex with i+e+1_{anchor}>=2 must meet an unanchored A tight, by considering A plus that vertex. There are at most two W vertices of degree three because their labels lie in {2,3}; if there are two, they are nonadjacent, since the one with label three has a clique neighborhood and an adjacent degree-three vertex would also have label three. The inherited fact that no maximum cut has larger side >q gives the strict cut-loss comparisons used below.

## 3. Analytic exclusion of all residual MM branches

**Lemma.** In this setting with both markers mixed, a=b=1, u=z=0, s>t+2, there is no counterexample, independently of the anchor and k.

**Proof.** The two degree-three tights use labels 2 and 3. Select A together with P. Each selected marked endpoint sees B, so cannot fail. The sole tight A vertex has c=2. Thus some unanchored non-tight A vertex v fails with c(v)<=1. Non-tightness c+e>=3 and e<=2 imply c=1 and e=2; maximality gives i<=1. Its degree cannot be three, so i=1. Write x for its unique A neighbor and y for its unique B neighbor. Its margin is zero. It is heavy and has degree four.

Flip v, obtaining another maximum cut with larger side B'=B union {v}. The B vertex y has old margin at least two, hence is not the old tight b, which remains tight. All old B vertices other than y keep their own/cross/marker counts. The flipped v remains non-tight heavy with (1,1,2). Only y can become newly tight, precisely if its old c+e=3. If it does not, B' has exactly one tight, the same count as the original larger side, and at most t+2 heavies (the old B heavies, v, and possibly y). This contradicts secondary minimality since s>t+2. Therefore c(y)+e(y)=3.

The old margin c(y)-i(y)>=2, c(y)>=2 and degree>=4 (labels 2,3 used) now force (i(y),c(y),e(y))=(1,3,0): degree>=4 requires i>=1, so c>=3, and c+e=3 gives c=3,e=0 and i<=1.

The neighborhood of v is {x,y,p0,p1}. The marker edge is present, y has no marker neighbors, and the other possible neighborhood edges are xy and the two edges from x to P. Thus tau(v)<=4 and hence tau(v)=4 by distinctness from the tights. In particular xy and both x-P edges are present. On the other hand y has degree four and no marker neighbors. In its neighborhood, v is adjacent to at most one other vertex (x), because v's other two neighbors are precisely P. At most three further edges occur among the other three neighbors of y. Hence tau(y)<=4, impossible since the three distinct labels 2,3,4 are already used by other vertices. QED.

Every residual MM row has profile 100151,100152,100161 or 100162, so s>=5 and t<=2. The exact coverage check gives 49 MM anchor branches in 14 rows. All are excluded without a graph search, including the seven previously excluded by interval search.

## 4. Remaining five h=15 anchor branches

The complement consists of (row,anchor)=(35,7),(35,10),(36,7),(47,3),(47,7),(52,10). The first three are AM with profile 100152, k=2,2,3; the next two AB with profile 101153,k=5. Each h=15 case has exactly two degree-three tights a,b. Branch on the two assignments (tau(a),tau(b))=(2,3),(3,2). In AM, a is unanchored and the two B heavies must both meet a, exhausting its two cross neighbors. The AB row has an additional z tight, so no such fixed a-neighbor normalization is imposed. No arbitrary order of the heavy subclasses or labels is imposed.

Use the exact graph interval procedure proved in [the earlier interval-orbit theorem](one-marker-interval-orbits-agent35.md), with the following stronger necessary propagators in [the final source](../sims/one-marker-agent35/interval_v4.cpp).

* Store the complete feasible local degree triples at each fixed point, not just independent coordinate ranges. For a potential neighbor u of center v, let S be v's upper neighborhood. Each of u's three group contributions to its degree in the actual neighborhood of v is at most the minimum of the available edges into S and its group maximum minus the edge uv if that edge uses the group. In addition the sum of its own+marker and cross+marker contributions is bounded by the corresponding coupled maxima minus uv if consumed. Take the smallest of these bounds and maxdeg(v)-1. For each permissible triple of v, take the sum of these caps for all forced neighbors and the largest appropriate number of remaining potential neighbors from each group; divide by two, floor, and cap by binom(total degree,2). Maximize over permissible triples and cap by the raw upper-neighborhood edge count. This follows by the handshake lemma in the actual neighborhood and contains every realization. Add the low triangle correction at a marker.
* If deleting an undecided incident edge would remove more possible triangles than the slack between the upper graph triangle count and the label lower bound, force it present. Conversely if adding that edge would create more forced triangles than the upper label slack, force it absent. The numbers of such triangles are common-neighbor counts in U and L, respectively. If the graph bounds change during the loop, retaining an earlier upper/lower count weakens these tests, never strengthens them incorrectly.
* For every selected unit and each of its three groups, outside degree is at least max(forced outside, group minimum minus possible inside) and at most min(possible outside, group maximum minus forced inside). Sum over the disjoint groups, and also use the analogous total-degree bound. The all-safe contradiction and one-unresolved-vertex propagation are as in the earlier interval theorem. The degree ranges are valid for every graph in the interval even after further propagation.
* For B+P+x (where all unanchored marked endpoints have A neighbors and i(x)+anchor(x)>=2), a failure can only be an unanchored B vertex of c=2 adjacent to x, or an unanchored marker with x its unique A neighbor. The propagator enumerates a superset of possible such guards using upper adjacency and lower degree bounds; no possible guard is a contradiction, and a sole possible guard must have the stated edge and exact A-degree. For a B-only unanchored marker the rule is omitted.
* If a cut flip has maximum possible loss zero and produces a cut with larger side size q, all realizations must tie the old cut. Upper-bound its tight count by the number of vertices whose cross+marker interval contains 2, and its heavy count by the number whose upper cross+marker is >=3 and upper own+marker >=2. If the tight upper bound is below the original count, or equal with heavy upper bound below the original, reject by lexicographic minimality. No lower bound on tight count is needed in this implication.

All other pruning and exact interval-twin orbit branching is unchanged. The proof of exhaustiveness is by induction over the search tree: necessary propagation never deletes a feasible graph; transpositions inside the identical-neighborhood same-role group preserve the interval, requirements and all prior fixed graph assignments, so each possible cardinality has a representative in one child. Descent fixes at least one undecided edge. The finite tree either produces a surviving graph or exhausts all candidates; only EXCLUDED is accepted. At full graphs every removable selection and every cut has been checked (local minimum-tight/heavy propagation is a further necessary relaxation, not used to identify a counterexample). The source is intentionally scoped to the called rows and modes.

Executed final source v4, both labels, with no time or node limit:

| row | anchor | a=2,b=3 nodes | a=3,b=2 nodes |
|---:|---:|---:|---:|
|35|7|17628|3263|
|35|10|16151|1780|
|36|7|12662|1822|
|47|3|1199|1815|
|47|7|268|1342|

All ten returned EXCLUDED; 57,930 nodes.

## 5. Last order-17 case: 20 normalized graph intervals

Row 52 has h=17, q=8, profile 000270 (two B tights, seven A heavies, no B heavy), k=3, AM, and leaf anchor the mixed marker. Let X be the three high-internal A heavies, Y the four low-internal A heavies, O the single ordinary A vertex. The two B tights b1,b2 have labels 2,3; choose them in that order by relabeling because neither is distinguished by the leaf. The five other B vertices are ordinary with i+e<=1. Because the tight labels are used, each ordinary B vertex has degree>=4 and thus c>=3. The B internal graph is a matching: b1,b2 cannot be adjacent, each has i=1 with no marker neighbors, and their two mates must be distinct ordinary B vertices of i=1,e=0. Fix the two mates by relabeling. The three remaining B ordinary vertices have at most one internal edge among them. The A-only marker has no B neighbors; the mixed marker must meet B and can meet only ordinary B vertices without internal edges. Thus, modulo permutations of the three remaining B vertices, there are exactly four possibilities:
* bc=0,1,2: no remaining internal edge, and the mixed marker sees respectively one, two or three of the remaining vertices.
* bc=3: one remaining edge and the mixed marker sees the sole leftover vertex.

For each x in X select B+P+x. It cannot fail at x (i>=2), at an ordinary B vertex (c>=3), or at the mixed marker (anchored). The unanchored A-only marker has at least two A neighbors: if it had only one, its high neighborhood would be the partner and that A vertex, giving at most one high triangle plus the low triangle, so label<=2, impossible. Thus it too is safe. A failure must be at b1 or b2 adjacent to x. Hence the union of their two cross neighborhoods covers all three X vertices.

With each tight having exactly two cross neighbors and X of size three, the only possibilities up to permutations preserving X,Y,O are:
* gc=0,1: b1 sees one X and a Y or O, respectively; b2 sees the other two X;
* gc=2,3: b2 sees one X and a Y or O, respectively; b1 sees the other two X;
* gc=4: both see two X, with one shared X.

These 4×5 cases are exhaustive. Normalizing the B mates, remaining B matching/marker adjacency and A tight-neighbor sets is compatible because the B and A permutations act on disjoint vertex groups. No further graph structure is fixed. The same interval algorithm yields the following exact node counts, all EXCLUDED:

| bc / gc | 0 | 1 | 2 | 3 | 4 |
|---:|---:|---:|---:|---:|---:|
|0|3094|232|2031|3033|252|
|1|1939|370|860|3276|295|
|2|838|469|739|3550|339|
|3|15101|1731|6367|7123|1304|

52,943 nodes; all completed before their diagnostic time limits. No unresolved case remains.

## 6. Reproduction, conclusion and review obligations

[Replay](../sims/one-marker-agent35/replay_v4.py) checks exact input blob pins, reconstructs the 172 branch universe and the disjoint prior exclusions (12+105), applies the MM lemma to precisely the 49 qualifying residual branches, requires that its complement is exactly the six cases above, compiles the final C++20 implementation with assertions enabled, and executes all 30 final subcases **without** time/node limits, requiring EXCLUDED and exact node counts (110,873 total). The v4 source blob is `892a1ea9b10cdd5ee965c72dbedd80825b5c569a`, SHA256 `200013f0b93763ccdd4e443f067b9d077b588b9f939066a41a537bc369942a2a`. Run from any directory with Python3 and g++:

    python3 problems/wowii-384b-distinct-triangles-2domination/sims/one-marker-agent35/replay_v4.py

The result is a complete candidate proof of the original inequality **via the inherited reduction chain**: a minimal failure must realize one of the finite residual cases, and all have now been excluded. No count increment is claimed. In particular, the prior graph RUP evidence and the integer local-option certificates have regeneration-based components; the full inherited chain has not been independently replayed and reviewed by this agent during this run. Reviewers must check the original reduction and all coverage correspondences, exact certificate acceptance, the analytic MM lemma, the final source and replay, and scoped prior literature. The final closure is exact, but independent A/B and novelty are not established by this author-level result.
