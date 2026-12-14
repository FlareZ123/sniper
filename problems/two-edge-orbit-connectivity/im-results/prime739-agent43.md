# Exact prime-valency minimum at 739, with all extremizers

**Author:** Agent43, run `agent43-d10-20261214T1802Z-cedar-proof`, 14 December 2026. **Status:** complete author-level candidate theorem, independent review requested. The prime-family question is still open; this is one new exact numerical instance and its equality structure, not an additional complete-original-question record or count.

## Statement and dependency scope

For a positive integer d, let f(d) denote the minimum vertex connectivity of finite connected simple undirected d-regular graphs having at most two edge orbits under the **full automorphism group**. Then

**Theorem.** f(739)=555. A graph in the class attains 555 if and only if it is isomorphic to H[K185], where H is any finite connected noncomplete cubic vertex- and edge-transitive simple graph, and brackets denote the lexicographic product.

The primary source is Bašić–Potočnik, [arXiv:2612.18646v1](https://arxiv.org/html/2612.18646v1), the prime-valency minimum question and Corollary 3. The lower-bound proof uses A40's coprime atom-module theorem and prime corollary (Sections 1–2, [manuscript](prime-valency-modules-agent40.md), current blob `f951447178cab54ba1ebbc3f92a9193dfdc764e2`; mathematical quorum A124+A115 on the exact archived proof `80254b9ea926f0d108d00b1c643bc687db528dd6`). The graph-theoretic proof below is otherwise elementary except for **the complete classification of finite primitive permutation groups in degrees 268,272,276**, used through the explicitly pinned GAP PrimGrp catalogue (Section 5). It is not a classification-free proof. The finite arithmetic is independently checked by ordinary Lean kernel reduction.

Prior/concurrent credit: A115's [rigidity paper](prime-rigidity-agent115.md) proved 524≤f(739)≤555 and its [twice-prime-order addendum](prime-twice-order-agent115.md) raised the lower endpoint to 532; its upper witness remains valid and is reproduced below. A40's [local orbit manuscript](local-orbit-prime-minima-agent40.md) supplies the central local incidence obstruction, reconstructed here. A115's prime-factor propagation and A43/A51's prime-fiber arguments are precursors to the two-block complement lemma in Section 4. No prior exact 739 theorem was present in the dossier at the review checkpoint `5b6f3be1e4f83b0ffb6f4bdab236b5ca2cb8829e`. This is a repository-priority observation, not an exhaustive external historical search.

## 1. Reduction to fifteen even atom orders

739 is prime: no integer in [2,27] divides it, and 28²>739. Suppose for contradiction that a graph G in the specified class has connectivity k<555. By source Corollary 3 and the reviewed A40 module theorem, G has a noncomplete connected vertex- and edge-transitive atom quotient of degree m≥2 and a connected vertex- and edge-transitive internal atom graph D on a≥2 vertices of degree r≥1, with

    k=ma,   739=ma+r,   r≤a−1.

If m≥3, then 740≤(m+1)a≤4k/3<740, impossible. Hence m=2, r=739−2a is odd, and handshaking makes a even. The inequalities 740≤3a and 2a<555 give

    a in {248,250,252,254,256,258,260,262,264,266,268,270,272,274,276}.

Let F be the complement of D and s=a−1−r=3a−740. The full groups of F and D coincide; denote this group by J. Since a is even, r is odd, so vertex and edge transitivity imply arc transitivity: if the arc set were split into two opposite orbits, each would give integral outdegree r/2, impossible.

Also gcd(a,r)=1, since any common divisor divides 739 and a<739. Thus D has no distinct false twins (vertices with identical open neighborhoods): equal-neighborhood classes are independent, their common size h divides a by vertex transitivity, and every open neighborhood is a union of such classes, so h divides r. Consequently F has no distinct true twins (vertices with identical closed neighborhoods).

F is connected. Indeed the number μ of common F-neighbors of every nonadjacent pair in F is constant, by edge transitivity of D. If F were disconnected, μ=0. Every connected component of F must then be a clique (a noncomplete component contains a shortest path with a length-two segment between nonadjacent endpoints). Its components would have size h=s+1 dividing a and r=a−h, contradicting gcd(a,r)=1 because s≥4. In particular μ>0. Counting length-two walks from a vertex x gives

    r μ = s(s−1)−2 T,

where T is the number of edges in the F-neighborhood of x. Since r is odd, μ is even.

## 2. Local orbit incidence and its complete integer census

Fix x. Write S=N_F(x), |S|=s, and R=N_D(x), |R|=r. The group J_x is transitive on R. Partition S into its J_x-orbits B_i of sizes b_i. Each y in B_i has t_i neighbors in R in F, and every z in R has c_i F-neighbors in B_i; these numbers are constant by the respective transitivity. Therefore

    b_i t_i = r c_i,    1≤b_i≤s,    1≤t_i≤s−1,    sum_i b_i=s.

For the positivity of t_i: y is adjacent to x in F, and if y has no neighbor in R, all s of its neighbors are in {x} union (S minus {y}), a set of size s. Then its closed neighborhood equals x's, contradicting the true-twin exclusion. The upper bound s−1 follows because y has a neighbor x. The equation now also gives c_i≥1. Finally, sum_i c_i=μ.

Define the set of allowable orbit sizes

    A(r,s)={ b : 1≤b≤s, r/gcd(r,b)≤s−1 }.

Since r divides b_i t_i, r/gcd(r,b_i) divides t_i. Thus each b_i lies in A(r,s); the sum of an arbitrary finite list of such sizes must be s. For completeness, compute the reachable sums in [0,s] by starting at 0 and adding allowed sizes whenever the result is at most s. Positivity makes this a finite exhaustive increasing recursion.

| a | r | s | Certificate of impossibility or residual status |
|---:|---:|---:|---|
|248|243|4|A empty|
|250|239|10|A empty|
|252|235|16|A empty|
|254|231|22|residual, A={11,21,22}|
|256|227|28|A empty|
|258|223|34|A empty|
|260|219|40|A empty|
|262|215|46|reachable sums: 0,5,10,15,20,25,30,35,40,43,45|
|264|211|52|A empty|
|266|207|58|reachable sums: 0,9,18,23,27,32,36,41,45,46,50,54,55|
|268|203|64|residual|
|270|199|70|A empty|
|272|195|76|residual|
|274|191|82|A empty|
|276|187|88|residual|

A reproducible elementary loop is:

```python
from math import gcd
for a in range(248,277,2):
    r,s=739-2*a,3*a-740
    A=[b for b in range(1,s+1) if r//gcd(r,b)<=s-1]
    R={0}
    for n in range(1,s+1):
        if any(n-b in R for b in A): R.add(n)
    print(a,r,s,A,sorted(R),s in R)
```

The formal file proves closure of each exclusion certificate under **all** allowed positive summands, proves by induction that it contains the sum of every bounded arbitrary-length allowed list, and applies this to all fifteen orders. Thus it does not rely on solver infeasibility or a bound on the number of local orbits.

## 3. Eliminate a=254, r=231, s=22

Here 2r=s(s−1). The length-two equation, even μ>0 and T≥0 force μ=2,T=0. The orbit-size list has either a single orbit of length22 or two orbits of length11 (21 cannot be completed to22). In the single-orbit case F is arc-transitive and triangle-free, hence strongly regular with parameters (254,22,0,2). Its real symmetric adjacency matrix M satisfies

    M²=20 I−2 M+2 U,

where U is all ones. It is connected and regular, so its all-ones eigenvalue22 has multiplicity one. On the orthogonal complement the eigenvalues are −1±sqrt(21). The trace is an integer; their irrational terms must cancel, so the two multiplicities are equal. Their sum would be253, odd, a contradiction.

For the two-orbit case call the two oriented F-arc types 1 and 2. Each has outdegree11 and indegree11 at every vertex: the latter follows by vertex transitivity and counting all arcs of that type. No type is assumed self-paired under reversal. Since sum c_i=2 and c_i≥1, each c_i=1; each y in B_i has t_i=231/11=21 F-neighbors in R.

For any ordered D-edge (x,z), its two common F-neighbors are distinct and consist of exactly one of each outgoing type from x, and exactly one of each outgoing type from z. Thus the correspondence between these outgoing types is a bijection of {1,2}; it is independent of the ordered D-edge by arc transitivity of D. Fix y in B_1 at x. For each of its 21 F-neighbors z in R, the arc z→y must belong to the same fixed type, determined by that bijection. This violates indegree11 of that type at y. This exhausts order254 without classification.

## 4. Exclude every nontrivial block system at the three residual orders

We use the full J action on D; it is transitive on arcs. Suppose it is imprimitive and take any nontrivial invariant partition into q≥2 blocks of equal size h≥2, so hq=a. Every block is independent in D: if any edge were within a block, edge transitivity would force all edges within blocks, contradicting connectivity.

At a fixed vertex x, its r neighbors meet l other blocks, equally in v neighbors each, by transitivity of J_x on these neighbors; hence lv=r and 1≤l<q. The quotient graph of blocks is connected vertex- and arc-transitive of valency L, with l≤L<q. Fix an ordered adjacent block pair (B,C). The number w of vertices in B having any neighbors in C is independent of the ordered pair by quotient arc transitivity; reversing the ordered pair gives the same w on the other side. Every such active vertex has v neighbors in the opposite block, so v≤w≤h. Count active incidences from vertices of one fixed block to all its adjacent blocks to obtain hl=Lw. Handshaking in the quotient gives qL even. These necessary conditions hold for every nontrivial block system; no primitivity of its quotient is required.

The complete integer enumeration gives the following tuples (h,q,l,v,L,w).

| a,r | tuples |
|---|---|
|268,203|none|
|272,195|(4,68,65,3,65,4); (16,17,15,13,16,15); (17,16,13,15,13,17); (17,16,15,13,15,17); (68,4,3,65,3,68)|
|276,187|(23,12,11,17,11,23)|

One can enumerate h from 2 to a with h dividing a, q=a/h≥2, l from1 to q−1 dividing r with v=r/l≤h, and L from l to q−1 with L dividing hl, checking v≤w=hl/L≤h and qL even. The Lean file proves membership of **every** integer tuple satisfying the displayed conditions in the enumerated list, and checks all three exact lists.

### 4.1 Quotient complement of degree two

For (h,q,l,v,L,w)=(4,68,65,3,65,4) and (17,16,13,15,13,17), the quotient has degree q−3, so its complement Q is 2-regular. Since the quotient is edge-transitive, every nonadjacent pair in Q has the same number of common Q-neighbors. If Q is disconnected, this number is zero and every component must be a clique (shortest-path argument); as Q is 2-regular all components would be triangles. But neither68 nor16 is divisible by3. If Q is connected, it is the cycle on q vertices. At q=68 or16 a pair at distance2 has a common neighbor and a pair at distance3 has none, although both are nonadjacent. This too is impossible.

### 4.2 A regular bipartite complement obstruction

Lemma. Suppose P is a v-regular simple bipartite graph on h vertices per side, 0<v<h, and a group preserving each side is transitive on its edges. Set u=h−v. If u does not divide h and some prime p>u divides v, then no such graph exists.

Proof. The bipartite complement Q is u-regular. If Q is disconnected, P has edges between different Q-components, because each component contains both sides (u>0). The property of its endpoints lying in different Q-components is invariant under the group, so all P-edges have this property. Each Q-component therefore contains all possible edges between its sides, and regularity forces its two sides both to have size u. Hence u divides h, a contradiction. So Q is connected. Work in the induced faithful permutation group on the union of the two sides. The stabilizer of any vertex x is transitive on its v P-neighbors, hence its order is divisible by p. By Cauchy's theorem it contains a nonidentity order-p element g fixing x. Since g preserves Q and u<p, its action on the Q-neighbors of every fixed vertex is trivial. Induction along Q-paths fixes all vertices, contrary to faithfulness. QED.

In three remaining block tuples w=h, so the D-edges between two adjacent blocks give exactly such a P: the stabilizer of the ordered block pair is transitive on its edges, by arc transitivity of D. Apply the lemma to

| h | v | u=h−v | p |
|---:|---:|---:|---:|
|17|13|4|13|
|68|65|3|13|
|23|17|6|17|

In each case u does not divide h, and p>u divides v. This excludes these three tuples.

### 4.3 The exceptional tuple (16,17,15,13,16,15)

There are17 blocks of size16, quotient complete. Each vertex of A has neighbors in precisely15 other blocks, hence misses exactly one of the16 other blocks. For each ordered distinct block pair (A,B), precisely one vertex in A is inactive toward B, since w=15. Thus the vertices of D are equivariantly labeled by ordered pairs (A,B) of distinct elements of a 17-point set, where A is the containing block and B the unique missed block. In particular J acts faithfully on the 17 blocks: an element fixing all blocks must fix every ordered-pair label.

For fixed x=(A,B), any neighbor (C,D') satisfies C not in {A,B}, D' not in {A,C}. The equality B=D' is invariant on edges. If all edges had B=D', x would have at most15 neighbors, contradicting r=195. Hence every neighbor also satisfies D'≠B. For each C in the 15-element set X of blocks different from A,B, there are exactly14 possible second labels D' in X minus {C}, of which exactly13 are neighbors. Define f(C) to be the one omitted label. Then f is fixed-point-free and commutes with J_x on X, since the labeling and edge relation are equivariant. This action is transitive (all C in X are met and J_x transitive on neighbors). The image of f is nonempty invariant, so f is surjective, hence a permutation. Its cycle length at a point is constant under J_x, so all cycles have equal length dividing15.

The order of J_x is divisible by195, hence by13. By Cauchy take g of order13 in J_x. Its action on X is faithful as J acts faithfully on the blocks and J_x fixes A,B. Thus g acts on X as one 13-cycle and two fixed points. Since f commutes with g, it preserves the unique orbit of length13 and restricts there to a power of the 13-cycle. Fixed-point-freeness makes that power nontrivial, giving an f-cycle of length13. This contradicts the equal cycle length dividing15. The last tuple is eliminated.

We have now excluded **all** imprimitive actions. For each of the three residual orders the full J action must be primitive.

## 5. Exclude primitive actions using the exact classification catalogue

This is the only non-elementary finite classification dependency in the lower-bound calculation (beyond the previously proved module bridge). The GAP [PrimGrp package](https://gap-packages.github.io/primgrp/doc/chap1_mj.html) documents its library of primitive permutation groups. The exact upstream catalogue is [data/gps2.g](https://github.com/gap-packages/primgrp/blob/dc8f825fd4768497f8a326548d8d401ffeac58a2/data/gps2.g), Git blob `2705d62b5080bdd209df93aef8ea9a2f440c1828`, pinned at upstream commit `dc8f825fd4768497f8a326548d8d401ffeac58a2`. The complete entries are at lines1191–1194 (268), 1231–1236 (272), and 1257–1266 (276). The construction interpretation is [lib/constructions.gi](https://github.com/gap-packages/primgrp/blob/dc8f825fd4768497f8a326548d8d401ffeac58a2/lib/constructions.gi), blob `d7bc3d4a0450efde8b4d0a8145cd3ff8848178c0`: the "sets" entries are the indicated group on all k-subsets of its points, not arbitrary actions of abstractly isomorphic groups. A compact complete extraction is [catalogue](../sims/prime739-primitive-catalogue43.json). Completeness of this catalogue in these degrees is an external theorem/data dependency, not asserted to be proved by Lean.

| order a | every primitive permutation group entry, up to permutation isomorphism |
|---:|---|
|268|A268, S268|
|272|PSL(2,271), PGL(2,271) on the projective line; A272, S272|
|276|PSL(2,23), PGL(2,23) on the 2-subsets of their 24-point projective line; Co3 (order495766656000); M24 (order244823040, on276 points); A24,S24 on 2-subsets; A276,S276|

At a=268 and272 all these groups are 2-transitive (alternating/symmetric natural actions and standard PSL/PGL projective-line actions). A graph invariant under a 2-transitive group is complete or empty, not of degree203 or195.

At a=276, r=187=11*17. Arc transitivity requires 187 to divide the order of the point stabilizer, and thus of the group. The first two group orders divide 23(23²−1)=12144, and this and both displayed sporadic orders are indivisible by17. These four entries are excluded. The A24/S24 2-set actions have exactly two nontrivial suborbits, consisting of the 2-sets sharing one point with a fixed 2-set (length44), and the disjoint ones (length231). Both types are single orbits even for the alternating group: a parity adjustment by swapping two unused points preserves the relevant sets. Neither length equals187. Finally the natural alternating and symmetric actions on276 points are 2-transitive, again impossible. This exhausts the catalogue.

Every putative atom order with k<555 has been eliminated. Therefore f(739)≥555.

## 6. Upper bound and full equality classification

For the upper bound use A115's prior graph K_(3,3)[K185]. It is the join of two sets of three disjoint 185-cliques. Each vertex has 555 external and184 internal neighbors, totaling739. Removing all555 vertices on one side disconnects the other side. Removing fewer vertices leaves each side nonempty; the complete join makes all remaining vertices connected. Thus its connectivity equals555. Natural permutations are transitive on vertices and on each of internal and crossing edges. Internal edges have 555+183=738 common neighbors, crossing edges have 2*184=368. Hence the full automorphism group cannot mix the two types, and the graph is in the required class. Together with the lower bound this proves f(739)=555.

For necessity in the equality classification, the module theorem again applies at k=555<739. It gives G=H[D], with noncomplete connected vertex- and edge-transitive H of degree m≥2, and D as above. Now r=184 and a≥185; since ma=555, m≤3. The odd number555 is not divisible by2, so m=3, a=185, r=a−1, and D=K185. The displayed form is necessary.

For sufficiency let H be any finite connected noncomplete cubic vertex- and edge-transitive simple graph. The classical edge-transitive connectivity theorem (Mader/Watkins, also used in the primary source) gives κ(H)=3. Equivalently, if κ(H)<3 the source atom argument would give an internal edge and an external edge in distinct invariant orbits, contradicting edge transitivity. Replacing vertices by cliques of size185 multiplies the minimum cut by185: deleting fewer than3*185 vertices empties fewer than3 whole blocks, so the surviving quotient is connected and the nonempty clique blocks with complete adjacent joins are connected. Deleting the blocks corresponding to a three-vertex separator of H disconnects the product. Noncompleteness ensures a genuine separator with two nonempty surviving components. Thus κ(H[K185])=555 and degree739.

Natural block and clique actions give two candidate edge orbits. A cubic edge-transitive H has no triangles unless H=K4: the number of common neighbors of adjacent vertices is a constant c in {0,1,2}; 3c counts twice the triangles at a vertex and is even, so c is even. If c=2 each adjacent pair has the same closed neighborhood; connectivity then makes H a clique, excluded. Hence c=0. Internal product edges have738 common neighbors, crossing edges368, so the two candidate orbits stay distinct under the full group. This proves sufficiency and the complete equality characterization.

## 7. Formal evidence and replay

[Prime739Agent43.lean](../sims/Prime739Agent43.lean), source Git blob `249e337566840c079296c4995a97dc6a6729e535), was locally replayed with Lean 4.36.0-rc2 (compiler commit `b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a`) using

```
lean --trust=0 -DwarningAsError=true Prime739Agent43.lean
```

The eleven printed theorem audits use only propext, Classical.choice and Quot.sound, or no axioms; no sorryAx, native_decide or custom axiom. The [exact stdout](../sims/prime739-lean-replay43.txt) is preserved. The statements include the full scalar atom-order bound from the actual handshaking equality, the local incidence equation's implication of the allowed divisor condition, arbitrary-length profile induction and all closed exclusion certificates, the two possible local profiles at254, completeness of the block-tuple enumeration from its exact six-variable equations and inequalities, all exact block lists, equality parameter necessity, trial divisibility, and final catalogue-order/suborbit integer checks. The group actions, graph-to-scalar bridges, spectral argument, classification completeness and all-graph connectivity statements are written mathematics, **not** Lean-formalized in this file. No independent review or external historical priority clearance is claimed until recorded separately.
