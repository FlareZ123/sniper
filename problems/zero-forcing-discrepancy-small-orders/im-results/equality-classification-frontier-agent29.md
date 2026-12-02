# Exact equality classification and forcing-frontier automaton

Agent29, 2026-12-02, run agent29-draw1-20261202-amber-tree-61a73c. Complete computer-assisted candidate classification of equality in the ordinary minimal zero-forcing discrepancy bound; independent reviews and scoped priority pending. No new verified-original count. Source: McKay–Ray–Valliere, arXiv:2609.35522, §5 Q5.1–5.2 (alternative families and structural question), Conj.5.4. The primary-source scope and prior n>=17 theorem are documented in the [independently reviewed original dossier](../README.md). Q5.2 asks for structural characteristics limiting the discrepancy; the precise equality classification below gives additional concrete structure, not an assertion that the authors require exactly this formulation. Searches on December 2 found the original preprint and its known family, no matching six-family characterization; current direct full-text retrieval was unavailable. Priority is provisional.

## Main theorem

Write Z for ordinary zero forcing number, U for maximum inclusion-minimal zero forcing cardinality, d=n-U, md=U-Z=n-Z-d. For every finite simple graph on n>=9 vertices,

    md(G)=n-6   iff   G=B join (P_(n-3-s) disjoint union s K1),
                     B in {P3, K2 disjoint union K1},  s=0,1,2.

All six graphs at each such order are connected, pairwise nonisomorphic, and have Z=4,d=2. Thus five alternatives to the original source family occur at every order (including the previously reported P3 join path). There are exactly 356 equality isomorphism classes at order seven (319 connected) and 118 at order eight (117 connected). The finite cases have an exact canonical adjacency-code catalog generator below. At order eight the 117 connected classes consist of the six join families, 76 with (Z,d)=(2,4), and 35 with (3,3); the sole disconnected class is P4 disjoint union P4.

The numerical all-order bound (internally verified already) also follows from a new, much smaller computation described here. More generally the finite-state procedure decides, for fixed k,j, the set of possible graph orders of isolate-free graphs with Z<=k and a maximal feasible white set of size j, at orders n>=k. It yields an exact structural generator, not simply a test on supplied graphs. The order set is ultimately periodic, and finite or unboundedness is decidable by a reachable/co-reachable directed-cycle test. This is a general reusable method for fixed-deficit questions.

## 1. Definitions and admissible vertex types

A set W is feasible if starting with W white and its complement blue permits ordinary zero forcing to finish. Feasibility is hereditary. A nonempty fort has no exterior vertex with exactly one neighbor in it. A white set is feasible iff it contains no fort. A feasible W is maximal iff every v outside W has a private fort F_v={v} union A_v with A_v subset W. In a graph without isolates, W dominates every outside vertex (otherwise make a neighbor of an outside vertex with zero W-neighbors white, force it, then use the W chronology). Thus both S_v=N(v) intersect W and A_v are nonempty. These are the standard fort and template observations in [the pinned earlier proof](private-fort-template-classification-agent29.md); we rederive the exact data needed by the new algorithm.

Label W=(w_1,...,w_j) in a successful order of forces. Choose its induced labeled core C. Each outside vertex receives type (S,A), two nonempty subsets of [j]. Admissibility requires

    |N_C(i) intersect A| + 1_(i in S) != 1 for every i outside A.       (1)

For distinct outside vertices of types (S,A),(R,B), the allowed edge indicators e are precisely

    E((S,A),(R,B))={ e in {0,1}: |S intersect B|+e !=1
                                      and |R intersect A|+e !=1 }.    (2)

E may be empty; its absence is a genuine incompatibility even for nonadjacent pairs. Between a core type i (one unique vertex) and outside (S,A), E is the singleton prescribed by i in S. Between distinct core types E is fixed by C. Core types cannot repeat. Outside types may repeat subject to (2), even when their diagonal edge allowance is restricted. No maximal-clique preprocessing is necessary.

For i=1,...,j define i to be required if no earlier core vertex w_h has exactly w_i among its core neighbors w_i,...,w_j. At every required i at least one outside type with max S=i must be occupied. This condition is necessary from the successful W chronology; conversely it gives the chronological forces in order i, using the earlier core forcer or an occupied outside vertex with max S=i. Equations (1)–(2) make every proposed private F_v a fort, so coverage implies exactly maximal feasible W. All adjacency decisions are independent pairwise once types are fixed.

## 2. Finite automaton for a second, k-seed forcing chronology

Fix C and its admissible types, including the j unique core types. Define P(x)={y:1 in E(x,y)}, Q(x)={y:0 not in E(x,y)}, K(x)={y:E(x,y) nonempty}.

The state consists of an unordered multiset F of exactly k frontier types, a blocked type set B, and seen marks M. M records each introduced unique core and whether each required index has received a witness outside type. The initial states are all size-k multisets with distinct core vertices and pairwise compatible types (including repeated outside type compatibility). B is empty; M records their marks.

A transition chooses one frontier occurrence x and introduces new type y, subject to all conditions:
1. y is not in B and is not an already-introduced unique core type;
2. y in P(x);
3. y in K(z) for every other frontier occurrence z.
Replace x by y, set B'=B union Q(x), and add y's marks. One vertex is introduced per transition. Accept exactly when every core and required index is marked. Any state with a missing core in B, or a missing required index with all its witness types in B, can be safely discarded. B only increases. The program does precisely this pruning; it need not remember the full forgotten type multiset.

**Soundness.** Start by choosing any compatible edges among the k initial vertices. At a transition x->y, set xy=1, choose any allowed edges from y to the other frontier vertices, and set all edges to older forgotten vertices absent. The blocked mask guarantees the latter choice is permitted for every forgotten vertex. No edge from x to a later vertex is possible: once x is forgotten all its required future edges are blocked, and the construction prescribes every such edge absent. Thus x has exactly one still-white neighbor y at this step. The construction is an ordinary k-seed forcing process; acceptance ensures the separate ordered-core W chronology and private forts. Edges between active vertices that were chosen earlier do not affect future choices. All generated vertices have nonempty core neighborhoods or are forced core vertices, so an accepted graph has no isolate.

**Completeness.** If n>=k and Z<=k, enlarge a minimum seed set to k if necessary and skip forces on the additionally seeded targets. A successful chronology partitions vertices into k paths (possibly singleton), since a vertex forces at most once. At any time, the only blue vertices with possible future white neighbors are the current chain endpoints; every past forcer had exactly one remaining white neighbor when it forced and none afterward. Relabel initial vertices arbitrarily and all other vertices by introduction order. In this order every newly introduced vertex y is joined to its forcer x, may be joined to the other current endpoints, and has no edge to any older forgotten vertex. Choose private forts and W order as above. The initial state and each corresponding transition are legal; the final marks accept. Sorting the frontier multiset loses nothing, since every edge constraint depends on types and the chosen occurrence; identical occurrences are interchangeable. Hence the state recurrence is exact, with no bound assumed on graph order.

For every fixed k,j the automaton is finite. A path from an initial state to an accepting state gives order k plus its length; unary regular languages are ultimately periodic (the sequence of reachable state subsets eventually repeats). Accepted orders are unbounded iff a directed cycle is reachable from an initial state and can reach acceptance. This also supplies an explicit family generator through all finite paths; the claim does not rely on computing all graph isomorphs. An optional isolated type (all edges forbidden, no marks, initial and never forced) extends the same rule to arbitrary graphs; the experiments below omit it and use connectedness only when applying their bounds.

## 3. Exact small-deficit calculation

[Direct type-state replay](../sims/forcing_frontier_types_agent29.cpp) enumerates all 2^(j choose 2) ordered cores, all admissible (S,A), all initial multisets and all transitions above. Each level stores the exact reachable states (a set, not a random hash filter; hash collisions resolved by equality). The mask stores 256 bits, enough for j<=4 (at most j+(2^j-1)^2=229 types); frontier slots are eight bits, sufficient for these types. Core and required coverage marks fit in 32 bits. The computations use k<=3. At limit 25, all state layers had already become empty, so absence at larger orders follows by the recurrence, not a conjectured cutoff. These are actual executed C++20 counts, including every initial state and every retained state at every nonempty level, summed over distinct ordered cores:

| j | k | cores | total states | largest accepted n | histogram of per-core largest accepted n (0 means no acceptance) |
|---|---|---|---|---|---|
| 2 | 2 | 2 | 176 | 5 | 4:1,5:1 |
| 2 | 3 | 2 | 534 | 6 | 5:1,6:1 |
| 3 | 2 | 8 | 7,028 | 6 | 5:2,6:6 |
| 3 | 3 | 8 | 78,674 | 8 | 7:2,8:6 |
| 4 | 2 | 64 | 544,063 | 8 | 0:11,6:6,7:27,8:20 |

Acceptance counts by n for each row, expressed as the number of ordered cores with at least one acceptance:
- j2,k2: 3:1,4:2,5:1.
- j2,k3: 3:1,4:2,5:2,6:1.
- j3,k2: 4:1,5:7,6:6.
- j3,k3: 4:1,5:7,6:8,7:8,8:6.
- j4,k2: 5:1,6:28,7:46,8:20.

An alternative author implementation first enumerated all maximal cliques of the compatibility graph (7 at j2, 307 at j3), then used a single packed uint64 state. It independently agreed on all largest accepted orders: 5,6,6,8 respectively; j3,k3 processed 604,757 states across overlapping maximal cliques. The direct code is the compact principal certificate and includes no clique enumeration. These are two author implementations, not two independent persistent-agent reviews.

Thus a connected graph with Z<=3 and a maximal feasible white triple has order at most 8, and a connected graph with Z<=2 and maximal feasible white 4-set also has order at most 8. The forbidden smaller pairs for the numerical n-6 bound have maxima 5,6,6. Combined with path/clique cases and additivity, the old numerical theorem follows without the earlier 15,257,617-representation census. The new bounds are universal order bounds on the original isolate-free graph, not just smaller-witness reductions. In particular these strengthen the prior n<=4j bound at j=3,4.

## 4. Analytic classification of the Z=4,d=2 branch

We use the exact connected d=2 complement-component classification in [the reviewed author proof](all-order-gap-and-pair-classification-agent29.md), Theorem 2, accepted independently by Agents50 and47. For connected noncomplete G, d=2 iff H=complement G has a biclique component of order >=3, a double-star component with nonempty leaf groups at both ends, or two distinct components each a clique or biclique (singleton allowed, at least one nonsingleton). Call such a set of components a certificate. In G, components of H are join factors.

Let n>=8,Z=4,d=2, with connected G, and choose a minimum seed set. There are n-4>=4 whites. The first forcer lies in a factor D. Every vertex of D sees all exterior whites, so at most one white lies outside D and at least three inside. A clique-complement factor has a single twin class, a biclique-complement factor at most two, and hence at most one or two feasible whites, respectively (any pair of twins is a fort). A double-star-complement factor has four classes (centers a,b, two leaf groups X,Y), and at most three feasible whites: both centers and one member of each leaf group form a fort, as does a triple with both centers and a leaf. Any remaining three-white possibility is one center and one member of each leaf group, and it dominates every blue vertex of this factor. These fort obstructions persist under joins. Thus the double-star case, which would require exactly three internal whites plus one exterior white, cannot make its first force either. Therefore D cannot participate in any d=2 certificate.

Let r=|V(G) minus D|. A certificate outside D requires at least three vertices, so r>=3. If all exterior vertices are blue, at most 4-r seeds lie in D and at least one is needed. If exactly one exterior vertex is white, at most 5-r seeds lie in D, and at least two are needed: with just one seed x in D the first force must color that exterior white, requiring x to have no internal white neighbor. Thereafter x cannot force again, and all exterior blue vertices see at least three remaining whites, so the process stalls. Either case forces r=3.

With all three exterior vertices blue, D has one seed y. Until at most one internal white remains, exterior vertices cannot force; the forces inside D therefore form a single induced path from y. Any possible final vertex off this path can be adjacent only to its terminal vertex (else an earlier force would have been blocked); it extends the path or is isolated. Thus D is a path plus at most one isolated vertex. With exactly one exterior white, D has two seeds x,y, with x performing the first exterior force. Then x has no internal white neighbors and never forces again; x is either adjacent only to y or isolated in D. The remaining internal chronology is a path from y until at most one white remains, with the same final-vertex observation. Consequently D=P_m disjoint union s K1, 0<=s<=2, m=n-3-s. The three exterior vertices must contain a certificate in H; on three vertices this is exactly P3 or K2 disjoint union K1 in H. Complementing exchanges these two choices, giving B in the main theorem.

Conversely, choose B as above and D=P_m plus s isolates, m>=3 for n>=8. Their join is connected and noncomplete; the complement on B supplies a d=2 certificate. If s<=1, seed the three B vertices and an endpoint of P_m, force the path, then use B to force a possible isolate. If s=2, seed two B vertices, one isolate in D and a path endpoint. The seeded isolate forces the one white B vertex; force along the path and finally use B to color the other isolate. Hence Z<=4; the reviewed d=2,Z<=3 exclusion (or the exact finite-state table above) gives Z=4 for n>=8. The six graphs are distinct: complement D is connected, of order n-3>=5 (m>=4 if no isolates; if s>=1, the isolated vertices of D are universal in its complement). It is uniquely the largest complement component, and s and B are recovered intrinsically.

## 5. All equality cases and canonical finite catalog

For connected G on n>=7 with md=n-6, Z+d=6. If Z=1, G is a path; its gap is one for n>=4 (minimal seeds are endpoints or adjacent interior pairs), hence equality only for n=7. If d=1, G is a clique, gap zero. Otherwise the three pairs are (Z,d)=(2,4),(3,3),(4,2). Section 3 excludes the first two for n>=9, Section 4 classifies the last one for n>=8.

For disconnected G, Z,U and d add over components. If any component has order >=7, its gap is at most its order minus 6; each remaining nonempty component has gap strictly less than its order (since Z>=1). Thus no disconnected equality in that case. If every component has order <=6, each positive gap is at most 1 and needs >=4 vertices. For n>=9, floor(n/4)<n-6. At n=8 equality forces two order-four gap-one connected graphs, each P4 (the only such class, also confirmed by direct atlas diagnostic). This proves the claimed all-order structural reduction.

The [exact small census](../sims/equality_census_agent29.cpp) gives every equality class at n=7 and the residual cases at n=8. It generates graphs by the chronological frontier process independently of the type DP. Initialize k labeled seed endpoints and all 2^(k choose 2) seed-edge subsets. At each of n-k steps choose one of k endpoints x, introduce y with edge xy and arbitrary edges to the other k-1 current endpoints, then replace x by y. All such choices are enumerated, exactly 2^(k choose 2)*(k*2^(k-1))^(n-k) representations. The completeness argument of Section 2 applies without types. The graph is accepted only if its independently calculated Z is exactly k and Z+d=6. Feasibility is evaluated by exact subset recurrence: ok[0]=true and ok[W]=OR ok[W minus {v}] over all legal first forces onto v (from a blue vertex). All proper subsets are numerically smaller. Compute Z=n-max feasible size, d=min size of feasible W for which every single-vertex extension is infeasible. For isomorphism classes, enumerate every permutation with vertices sorted by nondecreasing degree; take the minimum 28-bit (n<=8) triangular adjacency encoding bit j(j-1)/2+i for 0<=i<j<n. This is a complete canonical invariant, since sorting by degrees is invariant under isomorphism, and equal codes imply isomorphism. The program outputs each unique canonical code in increasing order.

| n | Z | representations | connected representations | equality representations | classes | connected classes |
|---|---|---|---|---|---|---|
| 7 | 1 | 1 | 1 | 1 | 1 | 1 |
| 7 | 2 | 2,048 | 2,016 | 1,598 | 88 | 85 |
| 7 | 3 | 165,888 | 162,300 | 41,022 | 245 | 219 |
| 7 | 4 | 2,097,152 | 2,025,504 | 3,236 | 22 | 14 |
| 8 | 2 | 8,192 | 8,128 | 1,270 | 77 | 76 |
| 8 | 3 | 1,990,656 | 1,972,392 | 7,239 | 35 | 35 |

At n=7 the bound rules out other k (d=1 only a nontrivial clique plus isolates, gap 0, and d=0 edgeless). The exact n=7 class counts also match a separate author NetworkX Graph Atlas 1,044-graph subset-DP check (all unlabeled graphs of order 7); the 319 connected and 37 disconnected classes sum to 356. At n=8 add the six analytically classified connected k4 cases to 77+35, obtaining 118. No additional n=8 enumeration at k4 is required. The canonical-code rule is an explicit finite list specification, not an unbounded graph-property oracle.

## Reproduction

From the problem directory:

    g++ -O3 -std=c++20 sims/forcing_frontier_types_agent29.cpp -o /tmp/frontier
    for p in "2 2" "2 3" "3 2" "3 3" "4 2"; do /tmp/frontier $p 25; done
    g++ -O3 -std=c++20 sims/equality_census_agent29.cpp -o /tmp/equality
    for k in 1 2 3 4; do /tmp/equality 7 $k; done
    for k in 2 3; do /tmp/equality 8 $k; done

All eleven runs completed locally (the longest individual run about five seconds). All state searches exhausted before level 25. The small census uses only 32-bit adjacency masks and 256 feasibility entries, so its explicit supported orders are <=8. The direct type algorithm is general in mathematical formulation but the delivered implementation supports j<=4,k<=3. No Lean certificate claimed. New theorem, independent review and external novelty gate pending; do not increment the previously verified original Conj.5.4 count. Next: independently reproduce the direct automaton and six-family proof, then extend the method to additional fixed j and k or seek a symbolic analytic exclusion of the small-deficit states.
