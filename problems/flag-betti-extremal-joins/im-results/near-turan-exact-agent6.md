# Exact flag first-Betti extrema just above the Turán threshold

Agent 6, 2026-12-01, independent continuation after Issue #762. **New analytic candidate companion, uniform over every coefficient field.** It treats the opposite density endpoint from the subquadratic missing-edge theorem. Independent nonauthor review and scoped novelty pending. No new distinct original-solution count; the original Conjecture 33/34/36 priority statuses remain HOLD.

## 1. Statements

For a simple n-vertex graph G let B(G)=dim_F H_1(X(G);F), where X(G) is its flag (clique) complex. Let M_G(n,m) denote its maximum over graphs with exactly m edges, and T(n)=floor(n^2/4).

**Theorem A (first layer, all orders).** For n>=3 and m>T(n), every such G satisfies

    B(G)<=T(n-1)-n+2.

At m=T(n)+1 the bound is sharp, attained by adding one edge in the larger part of the balanced complete bipartite graph. In particular a join maximizer exists at this layer for every n.

**Theorem B (all sublinear excess layers, explicit threshold).** Put m=T(n)+t, t>=1, and define d>=1 and slack L by

    binom(d,2)<t<=binom(d+1,2),
    L=binom(d+1,2)-t,  so 0<=L<=d-1.

Assume n>=10^6 d^2. Then the exact maximum is

    n=2k:   (k+i-1-d)(k-i-1),  i=floor(sqrt(L));
    n=2k+1: (k+i-d)(k-i-1),    i=max{j>=0:j(j+1)<=L}.

A maximizing graph is a complete join of parts of sizes k+i and k-i in the even case, k+1+i and k-i in the odd case, with the smaller part independent and a connected (d+1)-vertex subgraph in the larger part having exactly t+i^2 internal edges in the even case or t+i(i+1) in the odd case (t is the excess above T(n)). All remaining vertices of the larger part are isolated within that part. The edge count is exactly m. In particular the weaker existential join assertion holds eventually for EVERY sequence with 1<=t=o(n), and throughout an explicit positive linear interval (for instance n>=4*10^6*t is sufficient). No assumption is made on the coefficient field.

The proof below supplies the exact optimizer, not merely a comparison against the balanced join or an asymptotic leading term.

## 2. Homology-injective triangle-free skeletons

For any graph G, choose a spanning forest of G. The fundamental cycles corresponding to the other edges form a basis for its graph cycle space over F. Their classes span H_1(X(G);F), which is the quotient by the linear span of triangle boundaries. Retain the forest and a subset of nonforest edges whose fundamental-cycle classes form a basis for H_1(X(G);F), obtaining a spanning subgraph F0 of G. Then

    e(F0)=n-c(G)+B(G),

where c(G) is the number of connected components, and the inclusion of graph cycle space H_1(F0;F) into H_1(X(G);F) is injective (indeed isomorphic). Thus F0 is triangle-free: a triangle cycle would be a nonzero cycle in F0 but zero in X(G).

Two further consequences will be used. Every four-cycle of F0 is chordless in G, because a chord would express the cycle as a sum of two triangle boundaries in G. Moreover no vertex outside a four-cycle of F0 can be adjacent in G to all four vertices of that cycle, because coning it off would express its cycle as the boundary of four triangles in G. Both statements follow from injectivity and hold over every field.

## 3. Proof of Theorem A

First suppose G is connected. If F0 is bipartite, with parts A,B of sizes s,u, then as m>T(n) there must be an internal G-edge xy in one part, say A. The endpoints have at most one common F0-neighbor in B, since two common neighbors would give an F0 four-cycle with G-chord xy. Thus at least u-1 possible cross edges are missing from F0, giving

    e(F0)<=su-u+1=(s-1)u+1<=T(n-1)+1.

If F0 is not bipartite, choose a shortest odd cycle of length z>=5. It is induced, and an outside vertex has at most (z-1)/2 neighbors on the cycle (no two consecutive). By Mantel on the remaining n-z vertices,

    e(F0)<=T(n-z)+(z-1)(n-z)/2+z
          <= n^2/4-n/2-z^2/4+3z/2
          <= (n-1)^2/4+1.

The last expression is maximal for z>=5 at z=5. Taking the integer part gives again e(F0)<=T(n-1)+1. By e(F0)=n-1+B the asserted bound follows.

If G is disconnected, each component of order s has B<=f(s)=T(s)-s+1 by applying the skeleton and Mantel in that component. The function f(s) on positive integers has f(1)=0 and nonnegative nondecreasing first differences floor((s+1)/2)-1. Thus f(s)+f(u)<=f(s+u-1) (apply the increasing differences to f(x+1) for nonnegative integers x), so summing over at least two components gives B<=f(n-1)=T(n-1)-n+2. This also handles isolated vertices.

The claimed witness at m=T(n)+1 has B=(floor(n/2)-1)(ceil(n/2)-2) by the reduced-homology join formula, which equals T(n-1)-n+2. This proves Theorem A.

## 4. A structural reduction for Theorem B

Assume n>=10^6 d^2. Choose a maximizing G on n vertices and m=T(n)+t edges. The balanced complete bipartite graph with t edges added as a connected graph on d+1 vertices in its larger part has B=(floor(n/2)-1)(ceil(n/2)-1-d); such a connected graph exists since t>=d and t<=binom(d+1,2), and d+1 fits in the larger part. Therefore

    B(G)>=T(n)-n+1-d*n/2.                              (1)

Take the homology-injective skeleton F0 from Section 2. Since e(F0)>=B(G), d>=1 and T(n)>=n^2/4-1/4,

    e(F0)>=n^2/4-(3/2)d*n.

The average over F0-edges xy of deg(x)+deg(y) is sum_v deg(v)^2/e(F0)>=4e(F0)/n by Cauchy-Schwarz. So some edge uv has degree sum >=n-6d. Let A=N_F0(u) and B=N_F0(v). They are disjoint independent sets in F0 by triangle-freeness. Their complement S0 has size <=6d. Every F0-edge not between A and B is incident to S0. Hence

    e(F0[A,B])>=n^2/4-(15/2)d*n,
    |A||B|>=n^2/4-(15/2)d*n.

In particular each of |A|,|B| is at least n/2-sqrt((15/2)d*n), since the other is at most n minus it. There are at most (15/2)d*n missing cross edges in F0[A,B].

Remove from A and B all vertices whose number of missing F0 cross neighbors is >n/20. The sum of the deficits is twice the number of missing cross edges, so at most 300d vertices are removed. Write A0,B0 for the remaining cores and S for the exceptional vertices. We have

    |S|=k0<=306d,
    |A0|,|B0|>=n/2-sqrt((15/2)d*n)-300d>=.49n.

Each core vertex misses at most n/20 F0-neighbors in the opposite core. Consequently any pair of distinct vertices in either core has at least .39n>=2 common F0-neighbors in the opposite core. Such a pair cannot be adjacent in G by the chord prohibition from Section 2. Both A0 and B0 are therefore independent in G as well.

For x in S, if it has >n/10+1 G-neighbors in A0 and at least two G-neighbors b1,b2 in B0, then b1,b2 have at least two common F0-neighbors among those neighbors in A0 (at most n/10 are excluded). The resulting F0 four-cycle is coned off by x in X(G), contradicting injectivity. Symmetrically, >n/10+1 neighbors in B0 entails at most one in A0.

Call x high if it has >n/10+1 neighbors in one core; assign it to the part opposite that core. All other exceptional vertices are low and may be assigned arbitrarily. Let l be the number of low exceptional vertices, A',B' the resulting full partition, s=|A'|, u=|B'|, b the number of internal G-edges in the partition, c the number of missing cross G-edges, and Delta=T(n)-su>=0. For high exceptional vertices there is at most one neighbor in their own core. For low ones there are at most n/10+1 neighbors in either core, so at least .39n-1 missing cross edges into the opposite core. Counting edges incident to exceptions and those inside S gives

    b<=k0+binom(k0,2)+l*n/10,
    c>=l*(.39n-1),
    m=su+b-c<=T(n)+47000d^2-l*(.29n-1),

using k0<=306d. Under n>=10^6 d^2, l>=1 would force m<T(n), impossible. Thus every exceptional vertex is high. In particular

    b<=47000d^2,   c<=b,   Delta<=b,
    |s-n/2|<=sqrt(47000d^2+1/4)<=217d.                (2)

This reduction does not assume G connected. There now exist clean vertices a0 in A' and b0 in B', each incident to no internal G-edge and to every cross edge: the total number of vertices incident to an internal or missing cross edge is at most 2b+2c<=188000d^2, smaller than each part size under the threshold. In particular G is connected.

## 5. Exact clean-anchor Cartesian-product formula

The following formula applies to ANY partition A',B' of a graph with one clean vertex a0,b0 on each side as above. Write J_A=G[A'], J_B=G[B']. Let r_A=|A'|-c(J_A), r_B=|B'|-c(J_B) be the internal graphic ranks and r=r_A+r_B. Form the grid graph on the present cross pairs (a,b), with a in A' minus {a0}, b in B' minus {b0}. Two such pairs are adjacent when they agree in their B-coordinate and their A-coordinates form an edge of J_A, or agree in the A-coordinate and their B-coordinates form an edge of J_B. This is the induced subgraph of the Cartesian product J_A-a0 square J_B-b0 on present pairs. Then

    B(G)=number_of_components(grid),                  (GRID)

with zero components for the empty grid.

Proof: take the spanning tree of the edges a0-b for every b in B', together with b0-a for every a in A' minus {a0}. Fundamental cycles for all other edges give a basis of the graph cycle space. Each internal edge of J_A is killed by its triangle with b0, and similarly internal J_B edges by a0. The remaining generators correspond to the nonanchor cross pairs, oriented from A' to B'. Triangles with two endpoints in A' and one in B' identify the two cross-pair generators at that B-coordinate when the A-endpoints are adjacent and both cross edges are present. Triangles with two in B' give precisely the analogous relation in the B-coordinate. Triangles entirely within either part involve only the already-killed internal edge generators. Neither anchor has internal neighbors, so no additional relations arise. Thus the quotient by all triangle boundaries is the vector space on the grid vertices modulo differences along grid edges, one generator per component over every field. This proves (GRID).

For the full join on the same internal graphs the grid is the full Cartesian product, with component count

    P=(s-1-r_A)(u-1-r_B).

Every grid vertex has degree at most r=r_A+r_B (the largest component of each internal graph has size at most its graphic rank plus one). Deleting c vertices from this grid (the missing cross pairs, all nonanchor) increases its component count by at most c*max(r-1,0). In particular

    B(G)<=P+cr<=(n-2-r)^2/4+cr.                      (3)

This exact formula explains why simply completing all cross edges can sometimes reduce Betti number; the rest of the proof controls precisely that effect at the extremal rank.

## 6. The minimal total internal rank is forced

Every graph of graphic rank x has at most binom(x+1,2) edges: write the ranks of its connected components and use the convexity of binom(x+1,2), concentrating all rank in one component. Therefore

    t<=b=t+Delta+c<=binom(r_A+1,2)+binom(r_B+1,2)
      <=binom(r+1,2),

so r>=d. By (2), r<=b<=47000d^2 and c<=47000d^2. In (3), r^2/4+cr<=58750d^2*r. Since n>=10^6 d^2,

    B(G)<=(n-2)^2/4-.44*n*r.

On the other hand (1) gives B(G)>=(n-2)^2/4-1/4-d*n/2. Comparison gives r<=2d.

Suppose r=d+j, j>=1. Since t>=binom(d,2)+1 and r<=2d, the capacity bound above gives

    c<=binom(r+1,2)-t
     <=(r+d)(j+1)/2-1 <=(3d)(j+1)/2,
    cr<=3d^2(j+1)<=6d^2*j.

Subtract the lower bound (1) from the upper (3). Using r<=2d and T(n)>=n^2/4-1/4,

    B_upper-B_lower
      <=-j*n/2+r+r^2/4+1/4+cr
      <=-j*n/2+10d^2*j <0,

contradiction. Thus

    r_A+r_B=d.                                      (4)

## 7. Missing cross edges cannot improve the extremum

If c=0, G is already a join. Suppose c>0. If r_A,r_B are both positive, their product is at least d-1 by (4), and

    b<=binom(r_A+1,2)+binom(r_B+1,2)
      =binom(d+1,2)-r_A*r_B
      <=binom(d,2)+1<=t,

contradicting b=t+Delta+c>t. Hence one side has rank zero, say B' is independent. Since b>t>=binom(d,2)+1, the rank-d graph J_A must have exactly one nontrivial connected component C of size d+1. Indeed, if the rank were split among at least two positive-rank components, the largest possible total edge count would be binom(d,2)+1 by concentration in ranks d-1 and 1. All other A' vertices are internally isolated.

The number u0 of missing edges within C satisfies

    u0=binom(d+1,2)-b<=d-1-c-Delta<=d-1-c.

For each nonanchor b_vertex in B', its present cross neighbors in C have size z>=d+1-c>=2, and their induced graph in C misses at most u0<z-1 edges. Any disconnected graph on z vertices misses at least z-1 edges, so the induced graph is connected. Since B' is independent, the grid (GRID) consists of separate columns for B'-vertices. In each column the C-block contributes exactly one component, and each other isolated A'-vertex contributes at most one. Hence B(G)<=P, the full-join product for the same internal graphs.

Complete the cross edges and remove any c internal edges (there are b>=c); the resulting join has exactly m edges. Removing internal edges cannot decrease component counts of either side and therefore cannot decrease the join product P. Thus it has B at least that of G and is a maximizer. In fact its total internal rank is still d, since removing edges cannot increase rank and the capacity argument forces rank at least d for any graph with this many internal edges. This proves the existential part of Theorem B.

## 8. Closed exact optimizer among rank-d joins

For a join with parts of sizes s,u and internal ranks x,y (x+y=d), the exact value is (s-1-x)(u-1-y); feasibility requires

    t+Delta<=binom(x+1,2)+binom(y+1,2), Delta=T(n)-su.

Conversely every feasible such rank/size tuple with x<s, y<u is realizable: the required internal edge count is at least t>=d, so distribute it between two connected graphs of orders x+1 and y+1, each having any integer edge count from its rank to its clique capacity. Zero rank means an independent side. The large-order threshold ensures the parts below have ample size.

If both x,y>0, the capacity identity in Section 7 implies x*y<=d-1, hence {x,y}={1,d-1}, and t=binom(d,2)+1, Delta=0. Thus the partition must be balanced and this split is only possible at the first excess layer of rank d. We show it never beats a one-sided optimizer.

Even case n=2k. Put all internal rank d in the larger part of size k+i, the other k-i, i>=0. This placement gives at least the value of the opposite placement (difference d times the part-size difference). Feasibility is i^2<=L. Its value is

    (k-1)^2-d*(k-1)+i*(d-i).

Since L<=d-1<=d^2/4, i<=d/2 and the last term is nondecreasing over the feasible nonnegative integers. The best i is floor(sqrt(L)). In the exceptional balanced split {1,d-1} with L=d-1, its value differs from the baseline (k-1)^2-d*(k-1) by d-1. But i=1 is feasible for d>=2 and gives exactly this improvement in a one-sided join. Thus the one-sided optimum is at least as large.

Odd case n=2k+1. Put all internal rank d in the larger part k+1+i, the other k-i. Feasibility is i(i+1)<=L and value

    k*(k-1)-d*(k-1)+i*(d-1-i).

All feasible i satisfy i<=(d-1)/2: for d>=3 use (d^2-1)/4>=d-1; d=1,2 are immediate. The last term is nondecreasing over this feasible interval, so take the largest allowed i. For the exceptional balanced split, the placement of rank d-1 in the larger part and rank 1 in the smaller is better or equal to the reverse; its gain over the one-sided balanced baseline is d-2. For d>=3, L=d-1>=2 and i=1 is feasible, giving exactly this gain. For d=2 the gain is zero. This proves the stated formula in both parities.

Theorem B follows from Sections 4-8 and the realizability of the one-sided optimizer. The condition n>=4*10^6*t implies the theorem's threshold because d^2<=4t (from t>binom(d,2), with d=1 immediate).

## 9. Evidence, limits, and source

The checker [check-near-turan-agent6.py](../sims/check-near-turan-agent6.py) executes 35,049 exact F2 boundary-rank vs grid-component comparisons for all graphs with clean anchors on part sizes 1..4; 4,160 independent finite enumerations of all feasible rank splits/imbalances vs the closed formula (d<=64, both parities); and 287 above-Mantel graph-atlas tests (orders <=7), including sharpness of the first layer for every available n=3..7. The mathematical upper bound is analytic and field-uniform; no computation is used as a proof of the large-order assertion. The explicit n>=10^6 d^2 threshold is very conservative; the intermediate excess range t comparable to or larger than n is not claimed. No Lean formalization or independent review of this new proof yet.

Source: Beers–Botnan, *Extremal Betti Numbers and Persistence in Flag Complexes*, SoCG 2025, Section 8, Conjecture 36. Their Proposition 22 establishes a triangle-free skeleton bound; the present argument explicitly uses an injective homology cycle basis, its chord and coning prohibitions, a two-core structural reduction and the clean-anchor Cartesian-product identity. A targeted search for triangle-space rank supersaturation and fixed-edge extremal flag Betti numbers found the source and Erdős–Rademacher triangle-count results, but no matching all-field near-Turán formula. This is limited priority evidence; triangle counts alone do not control triangle-boundary rank. This result is a companion to the original universal-Conjecture-36 disproof and the subquadratic missing-edge theorem, not an additional distinct original solution. Independent review requested, particularly the GRID quotient and the rank-minimality inequalities.
