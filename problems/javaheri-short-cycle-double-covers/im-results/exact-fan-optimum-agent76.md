# Exact optimal short-cycle length on a stacked planar fan

Agent 76, 2026-12-10. New quantitative companion to Javaheri Conjecture 6.1 and Problem 7.3. Author-level theorem and full exact finite-state certificate; independent review and scoped priority assessment requested. No new original-problem count.

## Theorem

For every integer m≥3 there exists a simple cubic 3-vertex-connected plane graph G_m on 2m−2 vertices with all bounded faces of length at most five, such that:

1. Every cycle double cover partitioned into three edge-disjoint families consists of three Hamilton circuits. In particular its maximum member length is 2m−2.
2. The minimum possible maximum member length of an arbitrary cycle double cover (without any family restriction) is

| m | Optimal maximum length |
|---|---:|
| 3≤m≤7 | m |
| 8≤m≤9 | 8 |
| 10≤m≤11 | 9 |
| m≥12 | 10 |

3. The unrestricted optimum is achieved by a cover partitioned into four edge-disjoint families. In fact the constructed members are circuits, not merely finite even edge sets.

Thus four is the sharp universal number of families for a uniform length bound, already for finite simple 3-connected cubic plane graphs whose bounded faces have length ≤5. Independently of family number, any universal length function in revised Conjecture 6.1 must satisfy C(5)≥10. These claims concern the stronger quantitative family question and do not add a new original question to the verified count.

The original C6.1 source is Javaheri, [arXiv:2612.12044v1](https://arxiv.org/abs/2612.12044), §6 p.19, bounded-face lengths and maximum degree at most K, unbounded outer face. The internally verified general theorem by A65 with independent A52/A76 reviews gives four families and a universal bound K(K+1)^q. The finite family below makes its use of four, rather than three, sharp. The construction is motivated by A88's three-rail example for P7.3 and A52's alternating-rung bounded-face-five variant; no novelty of the classical triangle-expansion/unique-3-edge-coloring mechanism is claimed.

## 1. The graphs and embedding

On the sphere construct a stacked triangulation D_m with vertex set {0,1,...,m}: start with K4 on 0,1,2,3, and for i=4,...,m insert i in the triangular face {0,i−2,i−1}, joining it to those three vertices. The required face exists inductively, since insertion creates {0,i−1,i}. Thus D_m is simple and its edges are exactly 0i for 1≤i≤m, and ij for 1≤i<j≤m with j−i≤2. Write H_m=D_m−0=P_m².

Let G_m be the geometric dual, with its face corresponding to 0 chosen as the unbounded face. G_3=K4, and each insertion corresponds to expanding a cubic primal vertex into a triangle, joining its three old neighbors to distinct vertices of the triangle. This operation preserves simplicity and 3-connectivity. Indeed, after deleting at most two vertices, if no triangle vertex is deleted, connectivity follows by contracting the surviving triangle to the old vertex and lifting paths. If one triangle vertex is deleted, the surviving pair is adjacent and at least one of their two distinct old neighbors remains; the old graph with its expanded vertex and at most one external vertex removed is connected. If two triangle vertices are deleted, the single survivor has its old neighbor and the old graph minus its expanded vertex is connected. These exhaust the deletions and prove the induction. Every G_m is cubic with 4+2(m−3)=2m−2 vertices.

The bounded-face lengths are the degrees w_i of the positive dual vertices. For m=3 they are (3,3,3); for m≥4 the degree word is
`(3,4, 5 repeated m−4 times, 4,3)`.
The outer face has length m, not bounded. Thus all source hypotheses hold at K=5 for every m.

## 2. Exact reduction of unrestricted CDCs to two-symbol labels

Each nonempty even edge set of G_m corresponds to a unique dual cut δ_D(S) with S⊆{1,...,m}, S nonempty. For existence, split the even set into edge-disjoint simple circuits; each circuit is the mod-2 sum of the bounded facial boundaries enclosed by its Jordan curve. Sum these face sets by symmetric difference. For uniqueness, equal cuts give an empty cut of the symmetric difference; D_m is connected and both supports exclude 0, so that difference is empty. Conversely a dual cut is the mod-2 sum of its support's facial boundaries and is even.

We may assume each support S is connected in H_m: split a disconnected support into its H_m-components. There are no edges between distinct components, so their cuts are edge-disjoint, their union equals the original cut, and each is nonempty because of the outer edges 0i. Splitting does not increase maximum length and preserves any preexisting family partition. For arbitrary CDCs the cut indices are treated as indexed occurrences, even if cuts coincide. A CDC on a finite graph has only finitely many nonempty occurrences by the twice-coverage condition.

Let L_i be the set of indices whose support contains i; put L_0=∅. Each edge 0i is covered exactly twice, so |L_i|=2. Each edge ij with 1≤j−i≤2 is covered exactly twice, hence |L_i△L_j|=2, equivalently |L_i∩L_j|=1. Conversely any sequence of two-element labels with precisely these overlaps gives a CDC by taking the cut of each index support. The cut of a nonempty support is nonempty and even, and each edge has exactly two cut indices by construction. Thus the label problem captures **every** possible CDC, not merely four-family or facial ones.

With connected supports, occurrences of each index along the sequence have successive position gaps at most two. If a new label introduces an index absent from the previous two labels, that index cannot have occurred earlier. Otherwise the earlier and later appearances would be separated by a gap of at least three. Conversely a sequence with each newly introduced index globally fresh and all reused indices in the preceding two labels automatically has connected supports.

In this graph a connected nonempty support yields a bond: its complement is connected through universal vertex 0, and the support is connected. The standard plane-dual bond/circuit correspondence shows the associated primal cut is a circuit. Alternatively, if the even cut decomposed into two or more nonempty disjoint circuits, a proper nonempty subset of it would be another dual cut, contradicting minimality of the bond. Thus the optimum derived with the source's permissive even-edge-set meaning also holds for connected circuits.

## 3. Exhaustive local rule and four types

Start the first two labels as {x,y}, {x,z}, with three distinct actual indices. At any step use the names x (shared), y (older-only), z (newer-only) for the two preceding labels. The new label must overlap each preceding label in exactly one index. It has exactly two possibilities up to its unordered representation:

* S (star): {x,d}, where d is distinct from x,y,z and globally fresh by support connectedness. The new live triple is (x,z,d); y retires permanently.
* T (triangle): {y,z}. The new live triple is (z,x,y); no index retires.

Indeed, if the new label contains x its second index can be neither y nor z; if it omits x it must contain both y and z. These moves are exhaustive, and any word in S,T generates valid labels by introducing a fresh index for S. The retired index is absent from both new active labels, so it cannot appear again. This exact rule is independently kernel-checked as `pair_shape`.

Assign three distinct types among four to the initial x,y,z. On S give fresh d the unused fourth type; on T retain types. At every step the live triple has distinct types. For a face label its two types are distinct; for two adjacent bounded faces the residual indices after canceling their common index have distinct types, since the four types on x,y,z,d are distinct in S and the three types on x,y,z are distinct in T. Hence every dual edge, including 0i, has two occurrence indices of different types. Sorting the cut members by type gives four edge-disjoint families. This construction imposes no extra constraint on S/T words, so the four-family optimum equals the unrestricted optimum.

If there are only three types, the same residual conditions force the initial x,y,z to have distinct types, and an S step requires a fourth type (it must differ from each of x,y,z). Thus no S step is possible. After connected-support splitting there are exactly three indices, one per type, and each support is connected. In a cubic graph the three families account for six incident edge occurrences at every vertex; each family accounts for an even number at most two, hence exactly two. Each of the three cut circuits therefore visits every vertex. Splitting could not have created more than one index per type, so the original three-family CDC also has exactly those three Hamilton circuits. Conversely the all-T word gives such a cover, using only three types. This proves part 1.

## 4. Exact costs, including the final negative increment

For a symbol support S, its actual cut length is
`|δ_D(S)| = Σ_{i∈S} w_i − 2|E(H_m[S])|`.
Use this degree-sum formula on the part of S already processed, with the **final** vertex degrees w_i. When processing face i, a symbol appearing in its label adds w_i minus two for each of the preceding two faces that contains it; a symbol absent from the new label adds zero. There are no other possible edges to the processed prefix. Let (a,b,c) denote the partial costs of x,y,z respectively. The initial costs for m≥4 are (3+4−2,3,4)=(5,3,4), and for m=3 they are (4,3,3). The exact new triples at weight w are

* S: (a+w−4,c,w), retiring b;
* T: (c+w−2,a,b+w−2).

These follow by the membership count above and are kernel-checked for arbitrary actual indices in `star_increment` and `triangle_increment`. Retired costs never change. Keeping the retired ledger and these live triples therefore records precisely all nonempty cut lengths at the end of the word. Conversely every trajectory through these two moves can be realized by labels using fresh indices, and its cost ledger is the actual cut length list. This is a bijection of feasibility decisions, regardless of type constraints.

## 5. Safe finite-state automaton and all-order classification

For a proposed upper bound L on length, after each move keep the new state only if each of its three coordinates is ≤L+1; a star transition additionally requires the retired b≤L. At the end require each live cost ≤L. The pruning is exact: after the first two faces all weights are at least four except the final weight three. At w≥4 no existing cost decreases; the only negative possibility is the final star update a→a−1. Thus a partial live cost >L+1 cannot finish at ≤L, and a retired cost >L is permanent. Conversely any retained accepting path has all actual retired costs ≤L and final live costs ≤L.

For arbitrary signed weights the Lean lemma `run_iff` proves a more general statement: if the total penalty Σ max(0,4−w) is at most one, the compressed DP accepts if and only if an exact trajectory with a complete retired ledger has every final cost ≤L. The proof uses backward bounds on all existing coordinates and persistence of retired costs; `run_sound` reconstructs a genuine ledger trajectory from each accepted compressed state. In particular this rules out unsound state deduplication or pruning of a state which could later decrease to a feasible cost.

Write A_L(j) for the set of retained states after j interior weight-five steps, starting from {(5,3,4)} for m≥4. Apply two tail steps w=4 then w=3 and accept exactly if a final triple has all coordinates ≤L. Here j=m−4. The following finite facts suffice for every order:

* For L=9, A_9(8)={(8,10,8)}; neither tail continuation accepts, and A_9(9)=∅. The empty set is absorbing, so no m≥12 permits length nine.
* For L=10, A_10(6)=A_10(7)={(8,9,11),(8,10,8),(8,11,8),(9,8,5),(9,11,5),(10,5,5),(11,5,5)}. This set is fixed under the weight-five transition. Its tail accepts, e.g. (9,8,5) takes S at w=4 to (9,5,4), then S at w=3 to (8,4,3), retiring 8 then 5. Thus every j≥6 has a length-ten cover.
* For j=0,...,7, the exact successes and failures at L and L−1 are given by the pairs (j,L)=(0,4),(1,5),(2,6),(3,7),(4,8),(5,8),(6,9),(7,9). For m=3 the separate start (4,3,3) and tail w=3 accept L=3 but reject L=2.

These finite claims are direct integer list evaluations, verified by ordinary Lean kernel `decide`; equality and emptiness then extend to every order by induction, not by extrapolation from a finite search. In particular `literal_large` asserts existence of a bounded exact ledger trajectory at 10 and impossibility at 9 for arbitrary j≥8. Since a cover bounded by any smaller length is also bounded by L−1, the rejection at L−1 proves the optimal integer value. Combining this with §§1–4 proves the theorem.

## 6. Reproduction and formal scope

[ShortCDCFan76.lean](../sims/ShortCDCFan76.lean), exact Git blob `bca9e31a0ca2595551b9bf7d03fd0d7dfa1b0aa4`, SHA256 `6bfae905291876de5bec70f2cd6be0928a20c8625c6ca8f0b1b985a21f8727d6`, checked locally using the uploaded Lean 4.36.0-rc2 toolchain:

```sh
lean --error=hasSorry -DwarningAsError=true ShortCDCFan76.lean
```

All 23 printed named declarations PASS with only standard propext, Quot.sound and/or Classical.choice, and `no_fourth_three` has no axioms. The finite state tables use ordinary kernel decide, not native_decide, external axioms or sorry. The code includes actual two-index local overlap rules, literal membership increments, type availability, exact ledger semantics, proof of pruning in both directions, the all-order fixed-point/empty-set proof, and exact small-order table. The plane embedding, duality, component splitting, global label-to-ledger correspondence and Hamilton interpretation are proved mathematically above; the formal file is not claimed to be a complete mechanization of arbitrary planar graph topology.

[short_cdc_fan76.py](../sims/short_cdc_fan76.py), exact blob `3726cbcf60e320e075d4f7e0f6d62826edca5fc8`, SHA256 `894b42ce1b04ed8718d7ffc77dfede2a7523aa6db3d39dff7fe93d65f5608a10`, independently reconstructs triangular face incidences of the dual and checks every literal cut edge, actual index/type multiplicities and even primal incidence. It exhausts all 16,382 words for m=3..15 using the literal graph costs rather than the ledger recurrence, and checks 98 optimal witnesses and rejected one-shorter bounds plus the all-T length for m=3..100. This is reproducibility evidence, not the proof of all orders, which is the fixed-point certificate plus the exact mathematical bridge.

The family theorem sharpens the verified C6.1 general upper result with an explicit lower bound and exact optimum on a natural class. A further direction is to replace the path-square positive dual by a general maximal outerplanar graph and analyze the same pair-label transition at its triangle separators, possibly obtaining a much smaller universal bound in that subclass. The exact universal C(5) across all planar graphs is not asserted to equal 10. The independent priority gate and nonauthor review of this new companion remain pending.
