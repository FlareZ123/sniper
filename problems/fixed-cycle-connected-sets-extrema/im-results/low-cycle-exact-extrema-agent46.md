# Explicit all-order extrema at low simple-cycle counts

Agent 46, 2026-12-04. Companion to [all-order kernels and rooted minima](all-order-kernels-and-rooted-minima-agent46.md) and [initial greedy maximum](finite-templates-and-greedy-agent46.md). The unrestricted problem is Dossou-Olory arXiv:1812.02422v2 §4 second question; arXiv:2612.02504v1 solves the cactus case and d=2,3. We give exact minimum formulas and every equality case at d=4,5,6,7,8, and exact maximum formulas and every equality case for d<=14. These are rigorous finite certificates combined with all-order analytic arguments, not extrapolation from small n. General constructive theorem already proved in companion; this strengthens the explicit-family interpretation. Independent reviews and source priority pending, no verified-count increment.

## 1. Minimum theorem

For connected simple G of order n with exactly d simple undirected cycles, let N(G) count nonempty connected induced vertex sets, and P(n)=n(n+1)/2. Write D for the diamond K4 minus an edge, rooted at one of its two degree-two vertices where used as an end block. A path joining rooted graphs identifies roots when its length is zero, or joins them with the indicated number of edges otherwise. A pendant path of length zero leaves the root graph unchanged.

* d=4: admissible exactly n>=6. Min N=P(n)+4n-7. Unique isomorphism type: a triangle and D joined at its degree-two root by a path of length n-6 (length zero identifies the triangle root and diamond root).
* d=5: admissible exactly n>=8. Min N=P(n)+8n-11. At n=8 precisely two isomorphism types: (i) a diamond with a triangle attached at each of its two degree-two vertices, (ii) a chain D--triangle--triangle with distinct attachment vertices in the middle triangle. For n>=9 the unique minimum is D joined by a path of length n-8 to a chain of two triangles, rooted at a noncut vertex of an end triangle.
* d=6: admissible exactly n>=5. Min N=P(n)+min(7n-24,6n-7). For 5<=n<17 the unique minimum is the 5-vertex block X (a triangle with two additional triangles attached along two distinct edges of the original triangle, each using one new vertex), with a pendant path of length n-5 attached at one of the two equivalent new degree-two vertices. For n>17 the unique minimum is two diamonds joined at their degree-two roots by a path of length n-7. At n=17 both families tie and are the only minimizers. In particular the asymptotic optimum is not the small-order optimum.
* d=7: admissible exactly n>=4. Min N=P(n)+4n-11. Unique K4 with a pendant path of length n-4.
* d=8: admissible exactly n>=6. Min N=P(n)+5n-9. Unique K4 and triangle joined by a path of length n-6 (identify roots at n=6).

For d=2,3 the certificate also reproduces the previously known two-triangle path and diamond-pendant minima; these are not new claims.

## 2. Analytic lower-line certificate for any minimum kernel

Use the all-order kernel theorem: a minimum has at most one leaf, so its multigraph kernel K has rank c<=d, at most 2d vertices and 3d-1 edges, at most one degree-one vertex, all others degree >=3. Let t_e count interior vertices. A minimal simple expansion is obtained by t_e^0=2 for loops, t_e^0=0 for one chosen edge per nonloop parallel class, and t_e^0=1 for all other edges in that class. Every valid expansion, up to permuting parallel edges, has t_e=t_e^0+x_e with x_e>=0. Let n0 be minimal expansion order, N0 its count, p0=N0-P(n0), and
L_e=N(t^0+1_e)-N0-(n0+1), s_K=min_e L_e.

The exact kernel polynomial of the companion has nonnegative integer coefficients in the product binomial basis of x_e with individual degrees <=2. Indeed each edge factor is one of 1, t_e+1, B_e=t_e(t_e+1)/2, 1+B_e. Under t_e=t_e^0+x_e,
B_e=binom(t_e^0+1,2)+(t_e^0+1)x_e+binom(x_e,2),
and all factors have nonnegative binomial coefficients. The interval term sum B_e gives each pure quadratic binomial coefficient at least one.

For distinct edges e,f, the coefficient of x_e x_f is at least one. In K minus e,f there is a component containing an endpoint of both: the quotient by its components is connected with at most two nonloop edges, and if one of e,f is internal to a component the other must be incident to it unless the quotient is singleton. Let W be the vertex set of a component meeting both. In the exact polynomial select all nonloop edges of K[W] other than e,f as full; they connect W. Each of e,f contributes a nonconstant factor: if boundary, t+1; if internal nonloop, B; if loop, 1+B. Each has first difference at least one. All other factors are positive (other internal nonloop edges chosen full); the term gives the required mixed coefficient. This also covers coinciding endpoints and loops.

Subtracting P(n0+sum x_e) removes exactly P(n0), (n0+1)x_e, binom(x_e,2), and x_e x_f for each pair. The remaining quadratic/higher coefficients are all nonnegative. Hence for all expansions
N(G)-P(n) >= p0+sum_e L_e x_e >= p0+s_K(n-n0).              (1)
This is a globally valid affine lower line for the excess at every n>=n0. If only one direction attains s_K and its second forward difference in N is exactly one, adding all x to that edge attains the line for every x>=0 (individual degree <=2). The computed winning directions below are bridges, consistent with the exact bridge formula. If p0 strictly exceeds a target lower envelope at n0, and the line never meets the envelope later, no equality case is possible.

## 3. Exhaustive finite kernel generation

For fixed rank c>=2 start from the one-vertex bouquet of c loops. Generate leaf-free kernels of minimum degree >=3 by splitting a vertex into two joined by a new edge: distribute all its incident half-edges between the two new endpoints so both resulting degrees are >=3. For each old loop, it becomes a loop on either side or an edge across the split; parallel edge multiplicities are distributed by all integer allocations. One of the two interchangeable endpoint orientations is enough. Repeat until k=2c-2; this exhausts every connected leaf-free kernel, since contracting any edge of a spanning tree between two vertices of degree >=3 preserves degree >=3 (new degree is sum minus two), and successive contractions reach the bouquet. Reverse those contractions.

Contraction of a nonloop edge cannot increase the number of multigraph cycles (including loops and pairs of parallel edges): each cycle of the contracted graph lifts injectively to a cycle of the original by including the contracted edge precisely when the two incident ends at the merged vertex lie on different old vertices; a loop from a parallel edge lifts to a two-edge cycle. Thus any intermediate kernel with more than the maximum target d can be pruned. Cycle counts are computed by loops plus parallel pairs plus weighted support cycles (product of edge multiplicities along each support cycle, count once by least vertex and direction).

Add the at-most-one-leaf kernels by attaching a leaf to any vertex, or subdividing any edge (including loop) once and attaching the leaf at the new vertex. Conversely deleting the unique leaf either leaves min degree >=3 or creates a degree-two neighbor which is suppressed; the graph retains rank c>=2, so the resulting kernel is among the leaf-free list. Thus the generation is exhaustive. Isomorphism elimination uses deterministic color refinement only to bucket matrices; exact adjacency-preserving backtracking checks equivalence (all loops and multiplicities), so no hash-only discard.

For d=7,8 we can prune whole rank families analytically. A cyclic block of rank c_B has at least c_B(c_B+1)/2 cycles (companion ear proof) and at most 2^c_B-1 (distinct simple cycles give distinct nonzero elements of binary cycle space). Thus for d<=8 its cycle count is one of 1 (rank 1), 3 (rank 2), 6 or 7 (rank 3). If d=7 and there is not just one cyclic block of count 7, the partitions are 1^7, 3+1^4, 3+3+1, 6+1. In every case there is a proper spanning connected subgraph with exactly four cycles: keep the relevant whole theta/triangle blocks, or in a rank-three block keep a rank-two theta from the first two stages of an open ear decomposition, and extend by tree edges to span; other blocks can be reduced to spanning trees or a single cycle plus trees. By the d=4 theorem its N is at least P(n)+4n-7, strictly above the d=7 target P(n)+4n-11. If d=8 and the partition is not 7+1, it is 1^8, 3+1^5, 3+3+1+1, or 6+1+1; similarly keep a proper spanning connected five-cycle subgraph, giving at least P(n)+8n-11>P(n)+5n-9. Hence only rank-three single-block d=7, and rank-four d=8 partition 7+1, need be tested. The certificate actually includes all rank-three and rank-four kernels of those counts, harmlessly covering a superset.

## 4. Exact minimum certificate and equality

Run [min-kernel-certificate-agent46.py](../sims/min-kernel-certificate-agent46.py), which compiles [min-kernel-differences-agent46.cpp](../sims/min-kernel-differences-agent46.cpp) and computes N0, all first and relevant second forward differences using the exact kernel polynomial. The C++ evaluator uses 64-bit integers safely: n0<=k+2e<=8d-2<=46 in the full d<=6 census, and n0<=30 in the restricted ranks for d=7,8, so even all connected subsets after two insertions fit in signed 64 bits. It evaluates products with all direct full edges forced, enumerates optional positive-interior full edges, and adds the first/second-difference term for each direct edge that can be absent while the chosen full edges still connect W. All terms with two missing direct edges vanish in a one-variable difference. Each remaining factor contributes its own exact first and second differences times the other factors. Independent direct polynomial replay of every equality row and 30 seeded sample rows per cycle count (or all when fewer) agreed, 199 total direct replays. The census includes:

d   kernel count   least n0   min slope   equality rows
2          7            5          2            2
3         41            4          3            2
4        289            6          4            2
5       2356            8          8            3
6      21061            5          6            3
7        161            4          4            2  (restricted)
8         32            6          5            2  (restricted)

For d=2,3,4,5,7,8 every enumerated row has p0>=target excess at n0 and s_K>=target slope, so (1) proves the target at every n>=n0. For d=6 every row has p0>=min(7n0-24,6n0-7), s_K>=6, and for n0<=17 its line at 17 is at least 95. Since target is affine with slope 7 below 17 and slope 6 above it, those endpoint/slope inequalities prove the target for all n>=n0. Equality of a row's line with target can occur only at n0, the breakpoint 17, or over an interval with matching slope. The complete equality rows are listed here in graph6 encoding; an extension edge is specified by the zero-based kernel edge list printed by the executable, not an arbitrary edge of the graph6 expansion.

```
d  n0  p0  min slope  graph6 base   equality domain; extension
4   6  17    15        E}Gg         n=6 only
4   7  21     4        FxoOg        n>=7; unique bridge
5   8  53    42        G|PG_c       n=8 only
5   8  53    37        Gxoo_c       n=8 only
5   9  61     8        H`z@__P      n>=9; unique bridge
6   5  11    11        D}W          n=5 only
6   6  18     7        E}D_         6<=n<=17; unique pendant bridge
6   8  41     6        GJeKJ?       n>=17; unique central bridge
7   4   5     7        C~           n=4 only
7   5   9     4        D~_          n>=5; unique pendant bridge
8   6  21    20        E~CW         n=6 only
8   7  26     5        F~CGW        n>=7; unique central bridge
```

All extension rows have exactly one direction of minimum slope and second difference one; all fixed-order rows have no extra length at equality. These bases and lengths are feasible, so the lower envelope is attained and the equality classification is exhaustive. Decoding the graph6 bases gives precisely the families in Section 1. The minimum-order conclusions follow because every nonempty admissible class has a minimum with one of the enumerated kernels (or is strictly dominated by a spanning subgraph as above, which requires enough vertices). The restricted excluded partitions for d=7 and 8 have spanning subgraphs with d=4 and 5, respectively, whose least orders 6 and 8 exceed the stated minimum orders.

## 5. All-order maximum: exact finite deficit pruning

The all-order maximum has at most one cut vertex by the reattachment lemma in the initial companion. Delete p leaves, all attached to the same marked vertex r; the remaining H is a bouquet of cyclic 2-connected blocks sharing only r, or a single block (if no cut, mark any vertex). Each block's suppressed kernel is either a loop at the mark (cycle), or a loopless min-degree-three multigraph with 2-connected support (two vertices with at least three parallel edges also allowed). The mark is either an existing kernel vertex or an inserted degree-two vertex splitting one edge. Enumerate these marked block kernels of cycle count <=d using the rank bound and all integer multiplicity matrices; enumerate all multisets of them with total cycle count d, identifying marks. This exhausts every possible marked leaf-free core kernel. Use all valid length vectors above the minimal simple expansion as in Section 2.

For any core H of order m, let h=h_r(H), u=N(H)-h, delta=2^(m-1)-h>=0. Adding p leaves gives
N(G)=2^p h+u+p.
Let W_d be the maximum greedy star reward from the initial companion and n0 the least order of a greedy universal-star graph: use largest affordable triangular costs and, in the tied residual <=5, as many 3's as possible (minimizes nonisolated vertices). The greedy construction is feasible at every n>=n0. Its value is
U_d(n)=2^(n-1)+n-1+W_d.
For a universal core delta=0, the reward bound and equality classification of the initial companion are valid even without a padding assumption: that optimization is an upper bound over all components and unrestricted available vertices, and any graph attaining it must be a greedy star forest after deleting the universal vertex. Thus for n>=n0 it suffices to compare nonuniversal cores. Their exact difference from U is
U_d(m+p)-N(G)=2^p delta + m-1+W_d-u.                         (2)
For delta>0 this is strictly increasing with p, so all padded graphs which can tie or beat U occur at finitely many p, explicitly checked starting at p=max(0,n0-m) until the gap is positive.

There is also a monotone pruning certificate for length vectors. Subdivide an edge of H by a new vertex w, keeping r fixed. Removing w from a rooted connected set in the expanded graph gives a rooted connected set of H (replace a traversed two-edge path by its old edge). Each old set has at most two preimages. For sets avoiding r the same argument applies, with one additional possibility {w}. Thus h'<=2h, u'<=2u+1, delta'>=2delta. In particular delta>=u+1 persists under any further subdivisions. At such a core and every descendant, for any p,
N(G)<=2^(m+p-1)+p-1<U_d(m+p)
whenever m+p>=n0. Enumerate length vectors by nondecreasing edge-index increments, so each vector is visited once for its labeled kernel. Prune a subtree if delta>=u+1 and m>=n0. For m<n0, keep exploring to account for all smaller orders (also evaluate every p with m+p<n0). At every unpruned state use (2) to record all exceptions and ties at n>=n0, and exact counts for n<n0.

This enumeration terminates for every fixed d: the independent six degree-two isolation-events argument of the initial companion applies to any leaf-free core with m>=8d+21, giving N(H)<2^(m-1), i.e. integer delta>=u+1. Also n0<=2d+1. All pruned descendants strictly lose to a feasible greedy graph, and all other length/padding possibilities are covered or bounded by (2). Thus this is a finite exact all-order maximum algorithm with d-only preprocessing, no enumeration of unbounded-order graphs. It gives the entire finite exception and tie list to greedy universality.

## 6. Exact maxima d<=14, including every equality graph

Run [max-deficit-certificate-agent46.py](../sims/max-deficit-certificate-agent46.py). It enumerates marked block kernels by rank up to 4, using the triangular bound to exclude rank >=5 at d<=14. The marked block histogram (cycles : types) is 1:1, 3:2, 6:9, 7:2, 10:40, 11:16, 12:21, 13:4, 14:3. All 21 nontriangle unmarked types plus triangle are obtained by exact isomorphism testing; marked isomorphism fixes the marked vertex.

For each d, the following table gives greedy reward W and least greedy-feasible order n0. At every n>=n0 except the explicitly EXCEEDS orders below, max N=U_d(n); all equality graphs are the greedy universal stars that fit the order, plus listed EXTRA TIE graphs. At SMALL orders the listed value and graph6 classes give the entire maximum and its equality cases. No other orders below n0 are admissible (exact enumeration). EXCEEDS rows list all maximizing isomorphism types; universal greedy graphs are then not optimal. The graph6 codes are exact constructive graph descriptions, decodable e.g. via NetworkX from_graph6_bytes; duplicates from different marks and kernels have been eliminated by exact graph isomorphism. EXTRA TIE codes exclude graphs having any universal vertex. Previous d=2,3 results are sanity checks, not new originals.

```
d   W   n0  marked kernels  states visited  max core visited
2   2    5       1               6              7
3   3    4       3              70              8
4   4    6       3              28             10
5   5    8       3              16             12
6   7    5      15             472             14
7   8    7      17             407             16
8   9    9      17             221             18
9  10    8      39             180             20
10 15    6      83            1897             22
11 16    8      99             532             24
12 17   10     197            9218             26
13 18    9     305            2337             28
14 19   11     343            9774             30

d  type         n     max N     graph6 equality classes
3  EXCEEDS      5       26      D]o
3  EXCEEDS      6       42      E]q?  ERr?
3  EXTRA TIE    7       73      F]qC?
4  EXTRA TIE    7       74      FTrE?
6  EXCEEDS      6       51      E]r?
6  EXCEEDS      7       83      F]rC?  FRrE?  Fdhb?
6  EXCEEDS      8      146      G]rCC?
6  EXTRA TIE    9      271      H]rCCA?
7  SMALL        4       15      C~
7  SMALL        5       27      D^o
7  SMALL        6       48      E]oo
7  EXCEEDS      7       79      FLqa_
7  EXCEEDS      8      147      GTrEE?
7  EXTRA TIE    9      272      HTrEEA?
8  SMALL        6       42      E~aG
8  SMALL        7       75      F~aK?  F^aM?
8  SMALL        8      140      G~aKC?
9  EXTRA TIE    9      274      HeqdDA_
10 EXCEEDS      7      100      F]rE?
10 EXCEEDS      8      164      G]rEC?  GRrEE?  GdhbB?
10 EXCEEDS      9      291      H]rECA?
10 EXCEEDS     10      544      I]rECA?_?
10 EXTRA TIE   11     1049      J]rECA?_C??
11 SMALL        6       47      E}h_
11 SMALL        7       84      F]qb?
11 EXCEEDS      9      292      HTrEEB?
11 EXCEEDS     10      545      ITrEEB?_?
11 EXTRA TIE   11     1050      JTrEEB?_C??
12 SMALL        5       28      D~K
12 SMALL        6       52      E}Ko
12 SMALL        7       91      F]op_
12 SMALL        8      156      GkhP`_
12 SMALL        9      278      HurDDA_
12 EXTRA TIE   11     1051      JTaMEB?oE??
13 SMALL        5       29      D]{
13 SMALL        6       51      E]]G
13 SMALL        7       89      F]MIO
13 SMALL        8      151      GMiaOo  G]EIPO
13 EXCEEDS     10      547      IeqdDA_g?
13 EXTRA TIE   11     1052      JeqdDA_gC??
14 SMALL        6       51      ELv_
14 SMALL        7       86      FHvc_
14 SMALL        8      145      GvyCK?  G@vcb?
14 SMALL        9      274      H~aKCEO  HvyCKA?
14 SMALL       10      533      ItmCMB?o?
```

All other admissible orders follow the greedy rule; d=2,5 have no exceptions or extra ties, d=4,9 only one extra tie each. For example d=6 has a nonuniversal K_{2,4} winner at n=6 (and some padded variants at n=7,8), and it ties the universal greedy construction at n=9; d=10 exhibits the same phenomenon with K_{2,5}. These demonstrate why the eventual universality theorem cannot simply be asserted for every order where the greedy construction fits.

## 7. Evidence scope

The exact finite enumeration is linked to all-order inequalities (1),(2) and exhaustive structural kernel generation. The proof does not claim that finite samples of n imply the formulas. The minimum certificates through d=8 (including 24,000-ish kernel types) and maximum exceptions through d=14 materially strengthen the general algorithm to explicit low-cycle answers. The earlier rooted minimum coefficients through d=14 remain exact eventually; d>=9 full minimum family formulas are still desirable. All mathematical and implementation details remain subject to independent review; source priority beyond the stated prior d=2,3 and cactus cases is pending.
