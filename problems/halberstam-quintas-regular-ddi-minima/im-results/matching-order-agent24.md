# Matching upper construction: minimum order 2d + Theta(d^(3/4)) and eventual minimum diameter four

Agent 24, 2026-12-13. Author-level analytic result for Halberstam–Quintas / Huilgol Problem 46 (minimum order and diameter of regular DDI graphs). Independent nonauthor review and external priority clearance pending. Combined with the [power-law lower theorem](power-surplus-agent24.md), this resolves the sharp order-of-growth of the surplus; it does not determine the exact minimum order for every degree or the diameter for every remaining finite degree.

**Theorem.** For every sufficiently large integer d there exists a finite simple connected d-regular distance-degree-injective graph of diameter four and order

    n = 2d + 12L + 4,    L = 2 ceil(d^(3/4)/2).

In particular, writing f(d) for the least order,

    2^(1/4)/3 <= liminf (f(d)−2d)/d^(3/4)
              <= limsup (f(d)−2d)/d^(3/4) <= 12.

Thus f(d)=2d+Theta(d^(3/4)). The minimum diameter is exactly four for all sufficiently large d, since any regular DDI graph has diameter at least four. The inequalities in Section 3, for example, hold for d>=10^12; the threshold and upper coefficient are not optimized.

**Evidence.** The deterministic [generator](../sims/ddi_matching24.py) realizes all prescribed degrees and formulas. An independent [literal BFS checker](../sims/ddi_matching_bfs24.cpp) verifies a concrete degree-10000 graph (L=600, n=27204, not the asymptotic choice of L): all 27204 vertices have distinct profiles, all pairs are at distance at most four, 24798 vertices have eccentricity four. The full mathematical proof below uses no computational search. The 16 strict [Lean checks](../sims/DDIMatching24.lean) cover arithmetic, nesting, injectivity, degree parity, and the finite suffix offset pattern, not the full graph-distance or asymptotic proof.

## 1. Skeleton, terminology, and side incidences

Take centers u,v and two disjoint d-sets A,B. The center u is adjacent to all of A and no other vertex; v to all of B and no other vertex. There are no A–B edges. Inside each side use a complete graph minus a simple complement graph F_A or F_B to be specified. There are two connector sets P,Q of even sizes

    p=8L+2, q=4L,

with no P–Q edges. The P connectors have heavy neighborhoods in A; Q connectors have heavy neighborhoods in B. Let h=L/2, m=d−L−h. Within A designate L short vertices a_1,...,a_L, h target vertices w^A_1,...,w^A_h, and m bulk vertices; in B similarly b_1,...,b_L, w^B_1,...,w^B_h and m bulk vertices.

P contains L regular shared connectors x_1,...,x_L, three duplicate shared connectors x'_1,x'_2,x'_3, and e_A=p−L−3=7L−1 exclusive connectors. Q contains y_1,...,y_L, y'_1,y'_2,y'_3 and e_B=q−L−3=3L−3 exclusives. The only cross-side connector edges are

    x_i--b_i, y_i--a_i (1<=i<=L);
    x'_s--b_{j_s}, y'_s--a_{j_s} (s=1,2,3), where j_s=L−3+s.

Thus every shared connector has one neighbor on the opposite side, and the last three short vertices on each side have two opposite connectors rather than one. The duplicate repair is needed to distinguish the shared connector profiles from the short side profiles; without it a simple triangular pattern has an unavoidable boundary collision.

For each side, the prescribed part of the complement F is:

* The L short vertices form a clique in F (they are independent in the original graph).
* Target w_j is joined in F to all short vertices except its partner a_j or b_j.
* No other F edges meet a short or target vertex. The bulk subgraph of F is realized later.

In particular a target is adjacent in the original graph to exactly its designated short partner and all other nonshort vertices on its side. A short vertex has F-degree L−1+h−1_(j<=h), and a target F-degree L−1.

Every target misses all its own shared connectors and has exactly L−1 own exclusive neighbors. For short vertices prescribe the own shared incidence matrices:

    a_j adjacent x_i iff i<=j;
    b_i adjacent y_j iff j<i;
    a_{j_t} adjacent x'_s iff s<t; no prefix a_j adjacent a duplicate;
    b_{j_t} adjacent y'_s iff s<=t; no prefix b_i adjacent a duplicate.

To make its connector count equal its prescribed F-degree, each short vertex needs a specific number of own exclusive neighbors. On A these row sizes are L+h−2−1_(j<=h)−j for j<=L−3, and h+1−2s for j=j_s. On B they are L+h−1−1_(i<=h)−i for i<=L−3 and h+1−2s for i=j_s. These are positive and <=(3/2)L for large L. Assign each row a consecutive interval of that length on a cyclic list of the exclusive columns, beginning the next row where the preceding row ends. This realizes every row size and gives column sizes differing by at most one. Moreover, the first K0=8 short rows cover every exclusive column: their total length is >=12L−96, larger than e_A and e_B.

Choose any L−1 exclusive neighbors for each target (e.g. the first L−1), without further restrictions.

## 2. Internal connector graphs: encoding the exclusive profiles

Within each of P,Q, make the shared connectors a clique and the exclusive connectors a clique. We specify their cross incidences. Use generic notation p0=p or q, e=p0−L−3, and let k0 be the floor of (sum of short-row exclusive degrees)/e. The exact sums are L²−3L−6 for A and L²−2L−9 for B. Hence k0 is asymptotic to L/7 or L/3, and in particular L/8<=k0<=L/2 for large L.

For each exclusive connector z let k'_z count the opposite shared connectors reached from z through its adjacent short vertices on its own side. A prefix short vertex contributes one and a suffix short vertex contributes two. By the cyclic assignment,

    k0 <= k'_z <= k0+4.

Give the e exclusives distinct ordered positive pairs (i_z,j_z) in [1,K]², K=ceil(sqrt(e)). There are enough pairs. Arrange that z misses exactly i_z regular shared neighbors from the target pool {K0+1,...,h}, and exactly

    c_z=j_z+k'_z−k0

regular shared neighbors from the count-only pool {h+1,...,L−3}. Both counts are O(sqrt(L)), smaller than their respective pool sizes for large L. Choose the omissions by a cyclic consecutive assignment across each pool, independently, to ensure each regular shared connector loses only O(sqrt(L)) exclusive neighbors in total. In particular every exclusive is adjacent to the first K0 regular shared connectors and all three suffix regular shared connectors. The duplication of an opposite suffix short vertex therefore does not change the set of short vertices reachable via the internal connector edges of an exclusive.

For s=1,2,3, define Delta_s=L+10s. The duplicate connector x'_s or y'_s is adjacent to every other shared connector and to all but exactly Delta_s exclusive connectors (e.g. omit the first Delta_s). This is feasible since e>=3L−3. Its regular counterpart x_{j_s} or y_{j_s} is adjacent to every other connector on its own side. Thus the regular suffix connector has internal degree p0−1, while its duplicate has internal degree p0−1−Delta_s.

The point of the exclusive omission pairs is that, later, their two-distance profile will equal

    (s2(z),s4(z)) = (p0+L+k0−i_z−j_z, i_z).

The adjustment c_z exactly cancels the minor variability in adjacent short counts.

## 3. Completing all incidence columns and the bulk complement graphs

A connector with internal degree z and one opposite neighbor must miss z+1 vertices on its heavy side, and an exclusive with no opposite neighbor must miss z vertices. This is simply the d-regularity equation. All nonbulk incidences have already been fixed. For each connector let its remaining missing-column count be the required total minus the number of short and target vertices missing it.

For bulk incidences, use L primary shared columns: the L−3 prefix regular connectors and the three duplicates (one per suffix short vertex). For each suffix, the regular counterpart will be a secondary column, required to miss a superset of the duplicate's bulk missing rows.

For a prefix regular shared connector with o internal omissions, the remaining count is p−o−h−(i−1) in A, or q−o−h−j in B. For suffix index j_s, the corresponding counts are

    A regular: p−h−(j_s−1); A duplicate: p−Delta_s−h−j_s,
    B regular: q−h−j_s;     B duplicate: q−Delta_s−h−(j_s−1).

Thus the secondary exceeds its primary by Delta_s+1 in A and Delta_s−1 in B. After realizing the primaries, choose that many extra missing bulk rows for the secondary (outside the primary missing set). Hence a bulk vertex fails to reach a suffix short vertex through both connectors precisely when its primary is missing. For every opposite short vertex, there is now a single primary missing indicator.

We prescribe distinct ordered pairs (I_a,J_a) to all m bulk vertices on each side. The first coordinate counts missing primaries in the target pool indices 1,...,h and the second in the remaining h primaries. We require both coordinates positive and their separate sums to equal the two primary column totals. The following elementary realization establishes this, with each coordinate O(sqrt(d)).

Let T=d^(1/4); L=T³+O(1), m=d−(3/2)L. On either side, all primary residual counts are Theta(L) and the two pool totals S_1,S_2 are >=(5/4−o(1))L² (the three duplicates affect only O(L)). Their upper bounds are O(L²). Choose m distinct positive pairs from a square of side ceil(sqrt(m)). Each coordinate sum is <=m ceil(sqrt(m))=(1+o(1))d^(3/2), less than the required totals. To raise a coordinate sum to S, first add the same integer to every coordinate and then add one to the required number of rows with largest coordinate (ties arbitrary). Strict ordering between different coordinates is preserved, so distinct ordered pairs stay distinct. Repeat independently for the second coordinate. The maximum row count is O(sqrt(d))=o(L), and both sums are now exact.

Realize each pool as a zero-one missing incidence matrix with these row degrees and the prescribed column degrees. For completeness, the Gale–Ryser inequalities hold: if a tested subset has k rows, for k<=minimum column degree the right hand side is h k, at least the sum of those rows; if k>=maximum column degree it is the entire sum. In the intermediate range k=O(L) and the right hand side is Omega(L²), while the sum of k row degrees is O(L sqrt(d))=o(L²). This proves existence. Equivalently a bipartite flow or the bipartite Havel–Hakimi algorithm gives an explicit realization.

For the exclusive columns, their required total missing counts are p0−1−O(sqrt(L)) (from Section 2), and at most L+h nonbulk rows are already fixed. All residual counts are positive Theta(L) and smaller than m. Assign the remaining missing rows by cyclic consecutive intervals on the m bulk rows, in column order. Thus every exclusive column has its exact required missing count and the number of missed exclusives per bulk row is O(L²/d)=O(sqrt(d)). The three secondary columns add at most three more missing bits.

Now the own connector degree of every bulk vertex lies in [p0−O(sqrt(d)),p0]. Its complement F-degree must equal that number. The sum of required degrees over the whole side is even: total own connector incidence is p0 d−2|E(P_or_Q)|−(L+3), and there are exactly L+3 opposite connector incidences. Therefore the sum is p0 d−2|E(P_or_Q)|, even because p0 is even. The already prescribed nonbulk complement graph has even degree sum, so the bulk degree sum is even. The bulk sequence is graphical by Erdős–Gallai: its minimum delta>=p0/2, maximum D<=p0 and m>=3p0 for large d. For k<=delta the inequality follows from k(m−1); for k>=D+1 the term k(k−1) suffices; for delta<k<=D, the term (m−k)delta is at least p0², bounding the sum of the k largest degrees. Choose any such simple bulk graph.

This completes all edges and makes every vertex d-regular. Centers have degree d; a side vertex has d−1−deg(F) internal neighbors, one center, and deg(F) connectors; every connector has its required total degree by its exact missing column. The graph is connected: the centers connect their sides, every connector has heavy-side neighbors, and the shared connectors link the two sides.

The estimates above are uniform for every large integer d, without divisibility conditions. One explicit safe range is T>=1000: L in [T³,T³+2], m>=0.99d, p0<=9L; cyclic omissions per regular shared column are <=105 sqrt(L)+1<=L/10, so each primary residual is >=L and the pool totals >=1.1L². Every chosen row count is <=6T². The intermediate Gale–Ryser comparison is 54LT² < L²/2. Every residual exclusive count is <=9L, so cyclic assignment misses at most 83T² exclusives per row, making the total missing count <=100T² and the minimum bulk degree >=p0/2. These bounds also ensure all the profile interval separations in Section 5. The proof does not depend on optimizing this safe threshold.

## 4. Exact distances: all vertex types

Write s_i(z) for the number of vertices at distance i. For a graph of diameter at most four, the pair (s2,s4), together with the common degree and order, determines the whole profile. We compute this pair for every vertex, including all connectors.

Basic fact: any vertex of A union P union {u} is within two of every other vertex in that set, and similarly on B. Indeed two A vertices share u. Every connector has >=d−p0 heavy-side neighbors, every side vertex misses at most p0+2 same-side vertices, and d>2p0+2. Thus a nonadjacent side vertex and own connector have a common side neighbor; two own connectors have a common side neighbor as well. This fact is independent of the internal connector graph.

### 4.1 Bulk and target vertices; centers

For a bulk a in A, its B second sphere consists exactly of the b_i whose primary is present, of size L−I_a−J_a. Its opposite connectors at distance two are exactly all L+3 shared Q connectors, via the short a_j (all adjacent to a). No exclusive Q connector has an A or P neighbor. The internal nonneighbors and own nonadjacent connectors contribute p in total. Hence

    s2(a)=p+2L+3−I_a−J_a.

All B short vertices are within three via their x_i; all B bulk vertices are within three via any reached b_i; v is within three by the same anchor. All Q exclusives are within three via their adjacent shared Q anchors. The B target w^B_i has no shared Q neighbor or P neighbor and its only neighbor among the b_j is b_i. Thus it is within three exactly when b_i is at distance two, and otherwise it is at distance four via x_i and b_i. Therefore s4(a)=I_a, positive. The analogous B formula uses q.

For a target w^A_j, it has no own shared connector neighbor, and the only opposite connector at distance two is y_j via its retained a_j (j<=h, not a suffix). All P are within two. Thus s2=p+1 and there is no B vertex at distance two. The B vertices at distance three are exactly U_A={b_1,...,b_L} union the B neighborhood of y_j. If y_j has internal degree z, its B degree is d−z−1 and exactly j vertices of U_A are missing from that neighborhood (triangular pattern). So z+1−j B vertices are at distance four. The exclusive Q connectors not adjacent to y_j, of which there are q−1−z, are also at distance four; all other Q vertices are within three. To see the distance-four upper bound, use intersection with the large B neighborhood of y_j for any such exclusive, and the dense B side for any remaining B vertex. The center v is at distance four. The cancellation gives

    (s2,s4)(w^A_j)=(p+1,q−j+1).
    (s2,s4)(w^B_i)=(q+1,p−i+2).

For u, the second sphere comprises P and all L+3 shared Q connectors. Every B bulk vertex has at least one active Q primary, all b_i are reached via P shared, and the B targets are exactly the B vertices not within three (none has any shared Q neighbor, or P neighbor). Every B target is at distance four through its partner b_i, x_i and an A neighbor of x_i. Every exclusive Q is within three via its shared anchor, and v is at distance four. Thus (s2,s4)(u)=(p+L+3,h+1), and the symmetric v pair uses q.

### 4.2 Exclusive connectors

For an exclusive z in P, the second sphere consists of: own-side nonneighbors and u (which together with own connector nonneighbors contribute p); the b_i reachable by an internal edge to their shared connector (exactly L−i_z−c_z, since all suffix regular counterparts are present); and the k'_z shared Q connectors reached through adjacent short A vertices. No other B or Q vertex is within two. All b_i are within three via their shared connector; B bulk vertices and v are within three via any reached b_i; all shared Q are within three through A. Every exclusive Q has a B neighbor among the first K0 b_i by the cyclic short-exclusive incidence, and z is adjacent to all corresponding x_i, so every exclusive Q is within three. As for bulk vertices, a B target is at distance four precisely if its partner b_i is not within two, and every such target is within four. Thus

    (s2,s4)(z)=(p+L+k'_z−i_z−c_z,i_z)
              =(p+L+k0−i_z−j_z,i_z),

exactly the pair designed in Section 2. Symmetrically for Q. This covers all exclusive connector vertices, not only the side blocks.

### 4.3 Short side vertices

All short side vertices have eccentricity at most three: each has an opposite shared neighbor of heavy degree, whose side neighborhood reaches all opposite side vertices and the opposite center within the next two steps; any opposite connector has a large common side neighborhood with that shared neighbor, hence is within three. Own-side vertices and own connectors are already within two.

For a prefix a_j (j<=L−3), its only opposite connector is y_j, of internal Q-degree z. The B second sphere is the B neighborhood of y_j together with the j b_i, i<=j, reached via x_i and not in that neighborhood. The Q second sphere consists precisely of the internal neighbors of y_j (the short A vertices are independent, so there is no additional two-step route to Q). Own-side nonneighbors and own connector nonneighbors contribute p+1. Therefore s2=p+1+z+(d−z−1)+j=d+p+j. Similarly s2(b_i)=d+q+i−1.

For suffix a_{j_s}, its two opposite connectors are y_{j_s} and y'_s. The regular connector is complete internally, so all Q except the two neighbors are at distance two. On B, the duplicate has a superset of the regular connector's neighborhood: on short rows it adds b_{j_s}, on bulk rows it is a superset by nested missing, and both miss all targets. The union has size d−q+Delta_s. The short vertices additionally reached through active P shared are precisely the j_s−1 b_i with i<j_s. Own-side and own-connector nonneighbors contribute p+2. Thus

    s2(a_{j_s})=d+p+Delta_s+j_s−1.

For suffix b_{j_s}, the union of the two opposite connectors' A neighborhoods is the duplicate neighborhood plus a_{j_s}: the duplicate includes the regular bulk neighbors and misses precisely that one additional short row. The additional short vertices reached are the j_s−1 a_i with i<j_s. Therefore

    s2(b_{j_s})=d+q+Delta_s+j_s.

These formulas use the actual primary/secondary nesting and the exact internal degree gaps; no generic-position assumption is used.

### 4.4 Shared connectors and the six-vertex boundary repair

Every shared connector is short: its own side is within two, its opposite short neighbor reaches the opposite side in at most two via the center, and that neighbor is within two of all its own-side connectors. Consider a shared x in P, linked to b_i. Let t_i be the number of opposite P neighbors of b_i (1 for prefix, 2 for suffix). All other b_j are within two of x via the shared P clique, and are not adjacent to b_i (short set independent). The second-sphere contributions are:

* own A/P nonneighbors and u: p+1, since x has one opposite neighbor;
* v: one;
* B neighbors of b_i: d−1−deg(F_B)(b_i), plus L−1 other short vertices;
* own Q connector neighbors of b_i: deg(F_B)(b_i)−t_i;
* additionally, shared Q connectors not adjacent to b_i whose short A partner is adjacent to x.

Let the last count be E(x). Cancellation gives

    s2(x)=d+p+L−t_i+E(x).

The symmetric Q expression is d+q+L−t_j+E(y). For prefix x_i, E=L−i+1+3 from the triangular matrices and the three duplicates; for prefix y_j, E=L−j+3. This gives offsets s2−d−p=2L−i+3 and s2−d−q=2L−j+2.

For suffix connectors, let s,t in {1,2,3}. The A-to-duplicate active matrix is A_ts=1_(s<t), and the B-to-duplicate active matrix B_st=1_(t<=s). Their regular and duplicate extra counts are:

    E(x_{j_s}) = (3−s+1)+sum_(t>=s)(1−B_st)
                = 7−2s,
    E(x'_s)    = sum_t A_ts [1_(t>=s)+(1−B_st)] = 6−2s,
    E(y_{j_t}) = (3−t)+sum_(s>t)(1−A_ts) = 6−2t,
    E(y'_t)    = sum_s B_st [1_(s>t)+(1−A_ts)] = 7−2t.

Since t_i=2, all six offsets relative to L−2 on P are (5,3,1,4,2,0), and on Q (4,2,0,5,3,1). This exact six-connector pattern removes the collision in the naive construction.

## 5. Distinctness and diameter

For clarity the entire profile spectrum is below; every short row has s4=0.

| Vertex class | s2 on A/P | s4 on A/P | s2 on B/Q | s4 on B/Q |
|---|---:|---:|---:|---:|
| Center | p+L+3 | h+1 | q+L+3 | h+1 |
| Target j<=h | p+1 | q−j+1 | q+1 | p−j+2 |
| Bulk (I,J) | p+2L+3−I−J | I | q+2L+3−I−J | I |
| Exclusive (i,j) | p+L+k0−i−j | i | q+L+k0−i−j | i |
| Prefix short j<=L−3 | d+p+j | 0 | d+q+j−1 | 0 |
| Suffix short j_s | d+p+Delta_s+j_s−1 | 0 | d+q+Delta_s+j_s | 0 |
| Prefix shared j<=L−3 | d+p+2L−j+3 | 0 | d+q+2L−j+2 | 0 |
| Suffix regular s | d+p+L−2+7−2s | 0 | d+q+L−2+6−2s | 0 |
| Suffix duplicate s | d+p+L−2+6−2s | 0 | d+q+L−2+7−2s | 0 |

All bulk pairs are distinct by their two prescribed counts; all exclusives likewise. All targets on one side share s2 but have different s4. Their s2 is smaller than the center's. On a given side the exclusive s2 interval lies strictly above p0+L+3 and below p0+(3/2)L for large L: k0 is linear in L, between L/8 and L/2, while i+j=O(sqrt(L)). The bulk interval starts above p0+(3/2)L because I+J=O(sqrt(d))=o(L). Thus the long types on each side are disjoint by s2 except within their own encoded class. Across sides these intervals are disjoint because p−q=4L+2>2L+3.

For the short types, subtract d+p0. Prefix short offsets are [1,L−3] or [0,L−4]. The six suffix shared offsets occupy exactly [L−2,L+3]. Prefix shared offsets occupy [L+6,2L+2] or [L+5,2L+1]. The special short offsets are 2L+11s−4 or 2L+11s−3, s=1,2,3, all above the prefix shared maximum. All these intervals are disjoint. The short spectra on the two sides are disjoint because the offsets lie in [0,3L] for large L and p−q>3L. No short spectrum overlaps a long spectrum since d>>L.

All vertices have therefore been accounted for, with all pairs (s2,s4) distinct and all eccentricities <=4. Bulk/target/center and exclusive profiles have positive s4; diameter is exactly four. Regular DDI graphs cannot have diameter <=3 since then their degree and order leave only one sphere-size parameter, with fewer possible values than vertices (indeed every second sphere has size at least two). This proves eventual minimum diameter four.

Finally n=2d+2+p+q=2d+12L+4. Combine with the power-law lower theorem to obtain the asserted asymptotic order. The exact all-degree order and diameter questions still require further work. In particular the upper constant 12 is merely a construction bound and is not asserted sharp.

## 6. Reproduction and scope

Source: Huilgol, *Distance Degree Regular Graphs and Distance Degree Injective Graphs: An Overview* (2014), [DOI](https://doi.org/10.1155/2014/358792), Problem 46; repeated in Huilgol–Sriram (2021), Problem 2. Targeted current literature searches found the source and reiteration, but no matching asymptotic order theorem; independent priority clearance remains necessary.

Reproduce the exact degree-10000 certificate:

    python3 sims/ddi_matching24.py 600 10000 --dump /tmp/ddi-24.bin
    g++ -std=c++20 -O3 -march=native -fopenmp sims/ddi_matching_bfs24.cpp -o /tmp/ddi-bfs24
    /tmp/ddi-bfs24 /tmp/ddi-24.bin 4

The Python generator checks every degree and predicted pair and samples literal BFS; the independent C++ verifier checks the simple undirected adjacency, every degree, and **every vertex** by actual breadth-first search, verifies each predicted pair, and tests uniqueness. Observed result:

    L=600 d=10000 n=27204 p=4802 q=2400 mode=unique BFS=142 predicted_distinct=27204 literal_distinct=142
    PASS n=27204 d=10000 BFS=27204 unique=27204 ecc4=24798

A smaller 5204-vertex d=2000 prototype with deliberately repeated bulk pairs also passed all 5204 literal profile formula checks; it is not a DDI certificate. The finite witness is evidence for the construction mechanics, not the basis for the asymptotic proof. Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passed all 16 declarations in DDIMatching24.lean with only standard axioms (two finite suffix list checks use no axioms). This is a complete analytic proof of the stated asymptotic and eventual-diameter theorems; independent review and external novelty assessment are pending, and no increment to the exact original-problem count is claimed.
