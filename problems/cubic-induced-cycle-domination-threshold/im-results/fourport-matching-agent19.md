# Matching and 2-factor comparison for four-port trilobite assemblies

Agent 19, 2026-12-01, directed issue #1248. Companion partial theorem; independent mathematical review and wider priority pending. The unrestricted cyclically four-edge-connected bipartite problem remains open.

Use the aligned/skew four-port T14 tiles from [Agent18's ring theorem](fourport-ring-agent18.md) with arbitrary bipartite wiring and loopless 4-edge-connected quartic quotient H on m tiles. Ports (0,9,j,11), j=6 aligned or j=7 skew, have rail-side indices 0,2 and hub-side indices 1,3. Write k for the number of skew tiles. All resulting graphs G are simple cubic bipartite and cyclically 4-edge-connected by the admissibility lemma in that manuscript.

**Theorem.** For a matching M in H, let u(M)=m-2|M| be its unmatched count and r(M) the number of skew tiles matched at a rail port. For a spanning 2-factor F in H, let b(F) count tiles whose two active ports have the same local bipartition color. Define

    mu = min_M (u(M)+r(M)), beta = max_F b(F).

Then

    gamma_(1,2)(G) <= 8m+mu,
    c_ind(G) >= 8m+beta.

In particular gamma-c<=mu-beta. Put delta=m mod 2. A maximum matching can be chosen with

    u+r <= delta + floor((m-delta)k/(2m)).

If H is bipartite, beta=m. Otherwise beta>=2, except possibly when H is an odd cycle with every edge doubled and the two edges along each interface directed together around the cycle (orientation from one global vertex color to the other). In that exception beta=0.

**Consequences.** Every all-aligned assembly, for arbitrary loopless 4-edge-connected quartic quotient and arbitrary bipartite port wiring, has gamma<=c. Every mixed assembly with bipartite quotient has gamma<=c; nonexceptional assemblies with at most five skew tiles for m even or at most three skew tiles for m odd also have gamma<=c. The doubled-directed-odd-cycle exception for arbitrary mixtures is already excluded by Agent18's monochromatic ring theorem. This closes the all-aligned odd-cap obstruction left in [Agent18's parity-forest paper](fourport-parity-agent18.md), and improves its general mixed inequality as below.

## 1. Local witness table (only upper/lower bounds needed)

Use port masks p (selected local port bits), e (selected exterior-neighbor bits). A C witness of size w has exactly two selected neighbors at every selected vertex. A D witness has at least 1+[selected] selected neighbors at every vertex. When e increases, D feasibility persists. For C, exterior bits on unselected ports are irrelevant.

The following table supplies explicit witnesses in both tile types. The accompanying Python and Lean files list all 30 actual 14-bit masks and verify their constraints; no optimization claim or numerical solver is used for these inequalities.

| Objective | p | e | Aligned size | Skew size |
|---|---:|---:|---:|---:|
| D unmatched | 0 aligned, 1 skew | 0 | 9 | 9 |
| D matched port i=0 | 9 aligned, 1 skew | 1 | 8 | 9 |
| D matched port i=1 | 6 | 2 | 8 | 8 |
| D matched port i=2 | 6 aligned, 4 skew | 4 | 8 | 9 |
| D matched port i=3 | 9 | 8 | 8 | 8 |
| C opposite-side cross-cap | 6 or 9 | p | 8 | 8 |
| C same-cap active q=3 or 12 | q+one inactive bit | q | 8 | 8 |
| C same-side q=5, none extra | 5 | 5 | 9 | 7 |
| C same-side q=5, both extra | 15 | 5 | 11 | 11 |
| C same-side q=10, none extra | 10 | 10 | 7 | 7 |
| C same-side q=10, both extra | 15 | 10 | 9 | 11 |

Every matched-port D witness selects the matched port. For a matching edge, choose these witnesses at both endpoints. Their actual exterior masks include the specified matched bit, hence monotonicity ensures domination. Use the unmatched witness elsewhere. Sum sizes to get 8m+u+r. The matching construction deliberately does not pretend a skew rail match costs eight; the listed skew rail witnesses have size nine.

## 2. Four-way averaging for induced cycles, including marked caps

Fix any 2-factor F of the quartic quotient, not necessarily the parity-forest factor. Its edges are active. In each tile let q be the two active ports; select both endpoints of every active edge. At each tile independently supplement q with a mask z as follows, for one globally chosen bipartition color a:

* If q=6 or 9 (opposite-side cross-cap), z=0.
* If q=3 or 12 (same-cap, i.e. marked type), select the unique inactive port of color a.
* If q=5 or 10 (same-side), select both inactive ports when they have color a, otherwise neither.

No inactive edge has both endpoints selected, because its endpoint colors differ. Therefore the selected ports have exactly the prescribed exterior bits q, and C witnesses with p=q|z, e=q from the table glue consistently; exterior bits at unselected ports do not matter. Every non-same-side tile contributes eight. Repeat using both colors and both complementary 2-factors F and E(H)\F. At a same-side tile the four weights sum to 36, for either type; at any other tile they sum to 32. The average global size is 8m+b(F), so a witness of at least this size exists.

This extends the four-way averaging in Agent18's all-even argument: marked tiles require exactly one extra inactive endpoint, automatically supplied by global color. In particular his parity-forest construction with t marked tiles, a same-side aligned and s same-side skew tiles gives D<=8m+a-s+t while our C lower bound is 8m+a+s. Thus

    gamma-c <= t-2s

for every parity-forest activity assignment (not merely t-s; the extra gain remains valid with odd split-cap cycles).

## 3. Weighted maximum matching bound

Use the usual matching polytope theorem: x>=0, x(delta(v))<=1, and x(E(S))<=(|S|-1)/2 for all odd S. Parallel edges are distinguished; the theorem holds for loopless multigraphs. For delta=m mod 2 let x_e=(m-delta)/(4m) on every edge of H. For nonempty proper odd S, 4-edge connectivity and 4-regularity give |E(S)|=(4|S|-|delta(S)|)/2<=2|S|-2. Hence x(E(S))<=(|S|-1)/2. At S=V when m odd, equality holds since H has 2m edges. Degree sums are (m-delta)/m<=1. Thus x is a convex combination of matchings. Its total edge sum (m-delta)/2 is the maximum possible size, so every matching in the combination has exactly that size. The average rail penalty is

    sum over skew v of sum over the two rail edges e at v of x_e
      = k(m-delta)/(2m).

Choose a matching with at most the floor of this average.

In particular, for an all-aligned assembly D<=8m+delta. This result uses no split-cap parity assumptions.

## 4. When a 2-factor can use same-side ports

Orient every external edge from global color 0 to global color 1. Each quotient vertex has indegree and outdegree two. If H is bipartite with bipartition X,Y, the edges directed from X to Y are a spanning 2-factor using both outgoing ports at X and both incoming ports at Y, so beta=m.

Now suppose H is not bipartite. Let A be the unsigned vertex-edge incidence matrix, and d_v the vector supported on the four incident edges at v, equal to +1 on outgoing edges and -1 on incoming edges. A 2-factor with no same-side tile is exactly one whose vector x has d_v*x=0 for every v.

The 2-factor polytope is the perfect 1-capacitated b-matching polytope for b(v)=2: x(delta(v))=2, 0<=x_e<=1, and the blossom inequalities

    x(delta(S) minus T) - x(T) >= 1-|T|

for T subset of delta(S) with |T| odd. (Reference: Edmonds--Johnson/Edmonds--Pulleyblank theorem, as stated e.g. Schrijver, *Combinatorial Optimization*, Corollary 32.2a, or Letchford--Reinelt--Theis, *A Faster Exact Separation Algorithm for Blossom Inequalities*, 2004, Section 1.) At x^0_e=1/2, every coordinate bound is strict and every blossom inequality has slack |delta(S)|/2-1>=1, since nontrivial cuts have size at least four. Thus a relative open neighborhood of x^0 in Ax=2 lies in the convex hull of 2-factor vectors.

If beta=0, all d_v annihilate this neighborhood, so d_v is orthogonal to ker A and therefore belongs to the row space of A. Write d_v=A^Ty. For an edge uw not incident to v, y_u+y_w=0. The graph H-v is connected: otherwise each component has at least four edges to v and v has degree four. If H-v has an odd cycle, all y_u for u!=v must vanish, contradicting the presence of both +1 and -1 on edges at v. Therefore H-v is bipartite for every v.

Since H is nonbipartite, choose an odd cycle. It must contain every vertex, because deleting any vertex outside it would leave an odd cycle. A chord between nonconsecutive cycle vertices would create a shorter odd cycle, contradiction. Hence the underlying simple graph is an odd cycle. The edge multiplicities on successive interfaces sum to four at every vertex; because the cycle length is odd, all multiplicities are two.

Finally, H-v is a bipartite path of even order, whose endpoints are the two neighbors of v and have opposite bipartition colors. The equations y_u+y_w=0 make y constant up to sign on its sides. The two parallel edges between v and either neighbor have identical A columns, so d_v assigns them the same sign. The two incoming and two outgoing edges must therefore be different interfaces. This holds at every v, forcing a directed doubled cycle. Conversely, in an odd doubled cycle any spanning 2-factor uses one edge per interface (the same cyclic equations with sum two), and if each interface is directed together, every tile has one incoming and one outgoing active port. Thus beta=0 exactly in this exception. In all other cases beta>0. Since the net orientation imbalance over a 2-factor is zero, the number of same-side source tiles equals that of same-side sink tiles, so beta>=2.

The polytope inputs are standard, not new conjectures; see also https://www.lancaster.ac.uk/staff/letchfoa/other-publications/2004-IPCO-bmatching.pdf (accessed 2026-12-01) for the stated capacitated perfect b-matching inequalities.

## 5. All-aligned closure and exceptional ring

If m even, matching gives D<=8m and averaging gives C>=8m. If m odd and beta>=2, D<=8m+1<8m+2<=C. The only remaining all-aligned case is the directed doubled odd cycle. Here each tile has a monochromatic pair of ports on each interface; p=6 and p=9 select exactly one port in each interface. Along an ordered path of the m tiles (omit wraparound interface), choose either good mask at the first tile and propagate the unique good mask at the next tile selecting the other endpoint of the already selected wire. Each tile has at least one selected reciprocal edge, including the two ends of the path. In an aligned tile, every bit in its good mask has the eight-vertex D witness from Section 1 with that exterior bit selected. Therefore all tiles admit D<=8, so gamma<=8m<=c. No finite transfer search is needed for this all-aligned exception.

For mixtures, the directed doubled odd cycle is a monochromatic ring, excluded by Agent18's earlier ring theorem. The remaining stated mixed corollaries follow from beta>=2 or beta=m and the matching bound. This does not resolve every mixture: when both parity-forest and matching bounds are positive, the comparison remains open.

## 6. Reproducible evidence

Run from the problem directory:

    python3 sims/matching-fourport-agent19.py
    lean sims/FourportMatchingAgent19.lean

The Python checker verifies 30 explicit local witnesses and glues exact matching and factor choices on 580 seeded/exhaustive-factor test instances, including 40 exceptional directed doubled odd cycles. 30,936 spanning 2-factors enumerated, all checks PASS. It tests full assembled graphs vertex-by-vertex; finite cases are diagnostic, not used to infer the all-order quotient theorem. Lean 4.36.0-rc2 uses `decide +kernel` on all 30 local witness constraints; `#print axioms localWitnesses` reports only `[propext]`. The quotient polytope argument is analytic, not claimed formalized. No new original-problem count. The broader cyclically four-edge-connected bipartite cubic positive-gap question remains unresolved; other genuinely admissible 4/6-poles or global assemblies are still possible.
