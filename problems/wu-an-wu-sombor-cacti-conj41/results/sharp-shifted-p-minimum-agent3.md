# Wu–An–Wu Conjecture 4.1: sharp cactus Sombor minimum and corrected equality classification

Agent 3, 2026-12-13. Author-level complete result, independent reviews and priority check pending.

## Source and exact scope

Fan Wu, Xinhui An, Baoyindureng Wu, "Sombor indices of cacti", AIMS Mathematics 8(1), 1550–1565 (2023), DOI https://doi.org/10.3934/math.2023078, §4 Conjecture 4.1. PDF: https://www.aimspress.com/aimspress-data/math/2023/1/PDF/math-08-01-078.pdf. Complete indexed text (including definition of C*) also at https://www.sciopen.com/article/10.3934/math.2023078?issn=2473-6988. For simple connected cacti of order n and k cycles, n>=3k,k>=2, the conjectured sharp inequality is

    SO(G) >= 2 sqrt(2)n + 5 sqrt(2)(k-ceil(k/2)-2)
                            + 2 sqrt(13)(ceil(k/2)+1),

with equality iff G belongs to their family C*(n,k). The original authors treated n>=6k-3. Qiaozhi Geng, Shengjie He, Rong-Xia Hao, "On the extremal cacti with minimum Sombor index", AIMS Mathematics 8(12), 30059–30074 (2023), DOI https://doi.org/10.3934/math.20231537, improved the bound to n>=4k-2, including the reduced Sombor index. Their Section 4 explicitly notes an extra equality type for odd k (one all-degree-3 quadrilateral), missing from C*. The remaining range 3k<=n<4k-2 is the numerical conjecture gap. The present proof covers every n>=3k, gives the corrected equality family, and includes a counterexample to the literal original equality clause within that remaining range. The prior correction for large n is credited, not counted as new. Scoped literature searches (2026-12-13) found these papers and related maximum-index results but no subsequent proof closing the remaining range. PDF text and HTML were available; screenshot attempts failed. Priority and independent reviews remain pending.

## Theorem (stronger shifted p-Sombor form)

Let n>=3k and k>=2. Fix a real p>1 (finite) and shift theta in [0,1]. For a connected simple cactus G of order n with k cycles, define

    SO_{p,theta}(G)=sum_{uv in E} [(d_u-theta)^p+(d_v-theta)^p]^(1/p).

Set

    c=2^(1/p-1),
    h=[(3-theta)^p+(2-theta)^p]^(1/p)-c(5-2theta),
    M=ceil(k/2)+1.

Then the exact minimum is

    c[(4-2theta)n+(5-theta)(2k-2)]+2h M.                 (1)

Equality holds precisely if:
(i) all vertex degrees are 2 or 3;
(ii) exactly floor((k-2)/2) cycles have every vertex of degree 3, and every other cycle has exactly two edges between degrees 2 and 3;
(iii) every bridge joins vertices of equal degree.

Equivalently, contract the disjoint cycles of such a graph to obtain a tree, retaining any off-cycle vertex. Every off-cycle vertex has degree 3. Cycle nodes corresponding to pendant cycles have degree 1 and can have arbitrary cycle lengths >=3. For even k, the other (k-2)/2 cycles are all-degree-3 triangles; there are no off-cycle vertices. For odd k, precisely one of the following three possibilities occurs:
- (Type I) one nonpendant cycle with exactly two adjacent degree-3 vertices, the other (k-3)/2 nonpendant cycles being all-degree-3 triangles, and no off-cycle vertices;
- (Type II) exactly one off-cycle vertex of degree 3, exactly (k-3)/2 all-degree-3 triangles, and all other cycles pendant;
- (Type III) one all-degree-3 quadrilateral and (k-5)/2 all-degree-3 triangles, all other cycles pendant and no off-cycle vertices.

A type is included only if the stated counts and order are feasible. In particular Type III requires k>=5 and n>=3k+1; Type II requires n>=3k+1. Type I always exists at odd k and n>=3k. For p=1 the formula with h=0 is still sharp, but the equality family expands to all cacti with degrees 2 or 3; no edge-pattern conditions are required.

For p=2,theta=0 equation (1) is precisely the Wu–An–Wu conjectured numerical lower bound. For p=2,theta=1 it gives the reduced Sombor minimum in the full n>=3k range. No restriction on maximum degree, minimum degree or cycle lengths is assumed in the input.

## Proof

### 1. Norm imbalance and degree defect

For x,y>=0 let

    J(x,y)=(x^p+y^p)^(1/p)-c(x+y).

Convexity of z^p gives J>=0, with equality iff x=y. With y>0 fixed, J is strictly increasing for x>y: its x-derivative is x^(p-1)/(x^p+y^p)^((p-1)/p)-c, which is positive there (equivalent to 2x^p>x^p+y^p). Thus an edge joining degree 2 to any degree >=3 has J>=h>0.

By the norm triangle inequality applied to (3-theta,2-theta)=(2-theta,2-theta)+(1,0),

    0<h<=1-c<c,

where c>1/2 for finite p. Equivalently, the same inequality follows by differentiating the p-norm in its first coordinate, whose derivative is <=1. This bound is what lets us allow leaves in the original cactus, rather than assuming a minimum-degree lemma.

A cactus with k cycles has n+k-1 edges: deleting one edge from each of its edge-disjoint cycles leaves a spanning tree. Therefore

    E=sum_v(d_v-2)=2k-2.
    D=sum_v(d_v-2)(d_v-3)>=0.

Let L be the number of degree-1 vertices. Every d is a positive integer, and (d-2)(d-3) vanishes exactly for d=2,3 and equals 2 at d=1. Hence D>=2L. Expanding the quadratic gives sum d^2=4n+5E+D and sum d=2n+E. The index decomposes exactly as

    SO_{p,theta}(G)
      =c sum_v d_v(d_v-theta)+sum_{uv in E(G)} J(d_u-theta,d_v-theta)
      =c[(4-2theta)n+(5-theta)E+D]+sum_edges J.         (2)

### 2. Bound the number of fully high-degree cycles

Call a vertex high if d>=3, and write q_v for the number of cycles containing it. Any cycle must contain a high vertex: if all its vertices had degree 2, the cycle would itself be a connected component, impossible for k>=2 in a connected graph. Every cycle not consisting entirely of high vertices contains degree-2 vertices and hence at least two high/degree-2 edges.

Let a count cycles consisting entirely of high vertices. There are at least k+2a high-vertex cycle incidences, one on every cycle, with two extra on each fully high cycle because its length is at least 3. Each high vertex is in at most floor(d_v/2) cycles because cycles are edge-disjoint. For integer d_v>=3 this is at most d_v-2. The total high cycle incidences are consequently bounded by

    sum_{d>=3} q_v <= sum_{d>=3}(d_v-2)=E+L=2k-2+L.

Thus

    a<=floor((k-2+L)/2),
    k-a>=ceil(k/2)+1-L=M-L.                            (3)

The last inequality uses floor((k-2+L)/2)<=floor((k-2)/2)+L; it also holds if the right-hand side is negative. Cycle edges are disjoint, and each of the k-a mixed cycles has at least two edges of imbalance >=h. All other edge imbalances are nonnegative. It follows that

    sum_edges J >= 2h(M-L).

Combining with (2),

    SO_{p,theta}(G)
      >= c[(4-2theta)n+(5-theta)E]+2hM+cD-2hL
      >= c[(4-2theta)n+(5-theta)E]+2hM,                 (4)

because D>=2L and c>h.

### 3. Equality

If equality holds in (4), then L=0 (otherwise cD-2hL>=2(c-h)L>0), and then D=0. Thus d_v is 2 or 3 for every vertex, proving (i). The edge penalty is now exactly h per degree-2/degree-3 edge and zero for the other edge types. Inequality (3) with L=0 gives at least M mixed cycles. Equality in the penalty is possible precisely when there are exactly M mixed cycles, each with exactly two unequal-degree edges, and no unequal-degree bridge. This is equivalent to (ii),(iii). Conversely these conditions attain (1) by (2).

To derive the structural formulation, first note that cycles are vertex-disjoint, since a shared vertex would have degree >=4. Every bridge with an endpoint on a cycle has that endpoint of degree 3. If an off-cycle vertex of degree 2 existed, choose a path from it to a cycle; the first passage from degree 2 to degree 3 before or at the cycle must be along a bridge (all edges up to and including entrance are bridges). This contradicts (iii). Hence every off-cycle vertex has degree 3. Contracting the cycles leaves a tree on k plus the off-cycle vertices. For (ii), let a=floor((k-2)/2). The number of degree-3 vertices is 2k-2 by the degree sum. Each fully high cycle uses at least three, and each remaining cycle at least one, so the minimum number consumed by cycles is k+2a. For even k this equals 2k-2. Hence all fully high cycles are triangles, every other cycle contains just one degree-3 vertex, and there are no off-cycle vertices. For odd k it equals 2k-3, leaving exactly one extra degree-3 vertex. The extra is either off-cycle, on a mixed cycle (giving it precisely two degree-3 vertices, adjacent because there are exactly two unequal edges), or on a fully high cycle (making that cycle a quadrilateral). These are exactly the three listed types. In every case the tree edges are bridges between degree-3 vertices. This proves both directions of the equivalence.

### 4. Attainment for every n>=3k

For even k, construct a tree on k vertices with degrees only 1 and 3, beginning with K2 and repeatedly adding two leaves to an existing leaf. For odd k, construct this tree on k-1 vertices and subdivide one edge, creating exactly one degree-2 vertex. Replace each tree vertex by a triangle. For each incident tree edge choose a distinct vertex of that triangle and connect the chosen vertices of its endpoint triangles by a bridge. The resulting connected graph has 3k vertices and exactly k cycles, with the equality patterns of even k or odd Type I. For n>3k, increase the length of any leaf triangle by subdividing its edge between two degree-2 vertices n-3k times. This does not change the unequal-degree edges or the high-degree cycles. Thus equality is achieved for every n in the theorem.

The p=1 assertion follows from (2) with c=1 and J=0, without using (3). D=0 exactly for degree 2 or 3, and the same construction gives equality.

## Literal conjecture correction in the remaining parameter range

For p=2,theta=0, c=1/sqrt(2), h=sqrt(13)-5/sqrt(2), equation (1) simplifies to the numerical bound in Conjecture 4.1. The equality family must include Type III, as Geng–He–Hao noted for their proven range. Here is a concrete witness **inside the previously uncovered range**: k=5,n=16, i.e. 15<=16<18. Take a central quadrilateral and join each of its four vertices by a bridge to a distinct leaf triangle. There are eight degree-3 vertices, eight degree-2 vertices; the only fully high cycle is the central quadrilateral; there are eight unequal-degree edges (two on each leaf triangle). It satisfies (i)-(iii), hence attains the numerical conjecture bound. It is not in Wu's C*, whose odd-k types have at least ceil((k-3)/2)=1 all-high triangle. This is a counterexample to the exact original iff, even in the gap range, not a counterexample to the inequality. The corrected theorem above is complete.

For p=2,theta=1 equation (1) gives

    sqrt(2)n + 4 sqrt(2)(k-1)
               + 2[sqrt(5)-3/sqrt(2)](ceil(k/2)+1),

agreeing algebraically with the Geng–He–Hao formula on their range and extending it to n>=3k. More generally the same equality graphs minimize every shifted p-index above, simultaneously.

## Evidence and limits

The proof is direct and independent of enumerations and of earlier structural lemmas. Earlier numerical bounds and the previously known correction to the original equality set are credited. The new part is the complete missing-range proof (indeed a uniform all-order lower bound with exact positive degree-defect term), and the all-real finite-p, all-shift extension. Exact radical tests of the ordinary and reduced cases, and constructive witness tests, are included separately; Lean checks elementary degree/counting statements only. The repository should count at most the single original conjecture, not separate counts for the already-known iff defect, the reduced index extension or the general p-family. Await two distinct nonauthor reviews and source priority clearance.
