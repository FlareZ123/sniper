# Sharp maximum-clique counts for balanced shores, and all-rank matching decomposition

**Agent 81, 2026-12-12. Author-level analytic result, independent review and external priority pending.** Extends [the unequal-shore Hall-poset theorem](golden-order23-hall-poset-agent81.md) to *both* extrema for every pair of clique-shore sizes, and yields all-rank clique coefficient bounds. This does not resolve the unrestricted golden-ratio minimum (candidate interval 23–27).

## 1. Balanced maximum

Let H have disjoint cliques Q,K of equal size n, clique number n, and exactly M missing cross edges, n<=M<=n². T is the number of maximum cliques. Put F(0,0)=1 and, for k>=1, write e=binomial(l,2)+a, 1<=l<=k, 0<=a<l, and F(k,e)=2^l+2^a-1+k-l (the total number of cliques, including the empty clique, in the colex extremizer with k vertices and e edges).

**Theorem B.** The exact maximum T is the largest of the following admissible values:
- F(n,n(n+1)/2-M), if n<=M<=n(n+1)/2;
- for 1<=k<n, s=n-k, 0<=d<k, put B=k(k+1)/2+s(k+1)+s². If 2n-d<=M<=B-(s+1)d, put e=min(binomial(k-1,2),B-M-(s+1)d). The candidate is

    F(k-1,e) + F(d,min(e,binomial(d,2))).

At least one candidate exists. Every candidate in this formula is attainable or improved by a graph with that exact M, and the maximum is attained with at most one nonsingleton implication SCC.

### Proof

Fix a perfect matching of the defect bipartite graph D, which exists by König since its independence number is n. As in the preceding note, maximum cliques are unions of strongly connected components forming upsets of a poset P, but here there are no unmatched terminals and hence no forced vertices. For k SCCs of positive weights w_i summing to n, the exact feasible edge interval is

    M_min = n + sum_(w_i>1) w_i + h(P),
    M_max = sum_i w_i² + sum_(i<j comparable) w_i w_j,

where h(P) counts cover relations. For the minimum use a directed cycle inside every nonsingleton SCC and one arc per cover; the maximum is the transitive saturation. Adding permitted arcs realizes every intervening integer.

If k=n all weights are one. With e_perp incomparable pairs, M_max=n(n+1)/2-e_perp. By the classical Kruskal–Katona fixed-edge clique bound, T<=F(n,n(n+1)/2-M), attained by the saturated colex incomparability graph, which is a poset incomparability graph (previous note).

Otherwise s=n-k>0. For a fixed P, maximize M_max over the weights. Holding all other weights and w_i+w_j fixed, the dependence on w_i is a strictly convex quadratic (quadratic coefficient 2 for an incomparable pair, 1 for a comparable pair). Transfer to an endpoint w_i=1 or w_j=1 without decreasing capacity, and iterate. Hence some vertex h carries weight s+1, the other k-1 weights are one, and this capacity bounds the original M_max. Write d for the degree of h in the incomparability graph and e0 for the number of edges after deleting h. Direct expansion gives

    M <= B-e0-(s+1)d.

Also sum_(w_i>1) w_i>=s+1 for the original weights. The undirected cover graph component containing h contains all k-1-d vertices comparable to h, so h(P)>=k-1-d. Thus M>=2n-d, even for the original weights. The antichains not containing h number at most F(k-1,e0); those containing h number at most F(d,min(e0,binomial(d,2))) by applying the same colex bound to its neighborhood. These bounds are nondecreasing in e0 and establish the stated upper bound.

For attainment let G0 be the colex graph on k-1 vertices with e edges, and add h with its neighbors the first d vertices in colex order. The induced neighborhood of h is itself colex at min(e,binomial(d,2)) edges, so both clique bounds are equalities. This augmented graph is an incomparability graph. Explicitly, let A be its initial l-clique, v the possible additional vertex adjacent to an initial segment of A, and I the isolated vertices of G0. If d<=l, make h and v both below their respective nonneighbors in A and order the two so the one with the shorter neighbor segment is below the other (if equal either order works). Put I in a chain below all these vertices. If d=l+1, h is incomparable with A and v, while I is below all of them. If d>l+1, put the nonneighbors of h in I first in a chain, followed by its neighbors in I, then A and v as in the colex poset; h is above the first group and incomparable with all the others. If G0 is complete simply make h below its nonneighbors. The degenerate k=1 case has one SCC and T=2. These constructions give exactly the prescribed comparabilities and are transitive.

Assign h weight s+1, all other weights one. If e<binomial(k-1,2), saturation has exactly M missing edges. Otherwise G0 is an antichain, and use h below all its k-1-d comparable vertices. The exact minimum is then n+s+1+k-1-d=2n-d<=M, so the exact feasible interval realizes M by adding permitted arcs. This proves sharpness.

## 2. Sharp minima, both geometries

For unequal shores q<r (allow q=0), the exact minimum is

    T_min(q,r,M)=2^max(0,2q-M).

Fix a saturating matching. Among q matched Q indices, at most M-q have outgoing nonmatching defect arcs. Any subset of the remaining indices is closed and avoids all unmatched terminals. This gives the bound. Force min(q,M-q) distinct indices by arcs to a fixed unmatched terminal, and if M>2q add arbitrary additional defects. Attainment is exact.

For balanced shores n=n, put D=M-n. The exact minimum is

    D=0: 2^n;
    D=1: 3*2^(n-2) (only possible for n>=2);
    D>=2: 2^max(1,n-D+1).

Proof: remove matching loops and partition the implication digraph into weakly connected components. Isolates contribute a factor two. A component with v>=2 vertices and e arcs contributes at least two closed sets. If e>=v this is at least 2^(v+1-e). If e=v-1 it is a directed orientation of a tree, hence acyclic, and has at least v+1 closed sets via a topological ordering. For e>=2, v+1=e+2>=4, again giving at least 2^(v+1-e). A one-arc component gives three sets, relative factor 3/4 compared with the unconstrained two vertices. If at least one component has e>=2, keep its extra factor two and lower-bound every other normalized factor by 2^-e; the product is at least 2^(1-D). If all nontrivial components have one arc, (3/4)^D>=2^(1-D) for D>=2. Always T>=2 (the two pure shores). For 2<=D<=n use a directed cycle on D vertices and n-D isolated indices; for D>=n use a spanning directed cycle and add extra arcs without changing strong connectivity. The D=0,1 cases are immediate. Thus all bounds are attained.

## 3. Exact decomposition of every clique rank

For any co-bipartite H with shores q<=r and clique number r, fix a saturating defect matching. Partition its vertices into q matched pairs and c=r-q singleton K vertices, called positions. Every clique takes at most one vertex per position. For I a set of h positions, let H[I] denote the induced graph on their vertices. If I contains a pairs and b singleton positions (a+b=h), its shores have sizes a,h and clique number exactly h. Write M_I for its missing cross-edge count.

**Theorem C (exact).**

    c_h(H) = sum_(|I|=h) T(H[I]).

An h-clique uses exactly h positions and has a unique position set; conversely every maximum clique of H[I] is an h-clique of H. Therefore the exact sharp upper and lower extrema from Theorems A and B bound every summand, including when a=h (balanced) or a=0 (pure singleton).

Let P be the number of nonmatching defects between distinct matched positions, S the number of defects from matched positions to singleton positions, so M=q+P+S. For fixed a,b, the number of I is N=binomial(q,a)binomial(c,b), and exact double counting gives

    sum_(I of type a,b) M_I =
      a*N + P*binomial(q-2,a-2)*binomial(c,b)
          + S*binomial(q-1,a-1)*binomial(c-1,b-1),

with absent edge types interpreted as zero. Each matched defect survives if its position is selected; every nonmatching defect survives iff its two positions are selected. Thus integer histograms of M_I, with exact total mass and first moment, and the top extrema give finite necessary coefficient constraints. Further restrict each M_I by the exact global edge budget for the two nonmatching edge types. This coupling is independent of ordinary vertex-subset clique-vector hulls.

### One-position deletion specialization

For h=r-1, let d_i count nonmatching defect edges incident with matched position i (both orientations), and e_j count defects incident with singleton j. Then

    sum_i d_i=2P+S,   0<=d_i<=2(q-1)+c;
    sum_j e_j=S,     0<=e_j<=q.

Deleting matched position i leaves q-1,r-1 and M-1-d_i defects; deleting singleton j leaves q,r-1 and M-e_j defects. Theorem C gives the exact sum of the resulting top counts. Independently maximize the sum of the top caps over these integer degree distributions by two elementary bounded knapsacks. Maximizing over the feasible split P,S gives a valid upper bound on c_(r-1) at fixed M, not claimed sharp for that coefficient. In the 9+13 base geometry, examples of these upper bounds are:

| M | upper c12 |
|---:|---:|
|55|368|
|64|212|
|70|168|
|78|104|
|82|88|

These bounds use only the cross-defect count and a saturating matching, not the golden residue equations or exceptional vertex colors.

## 4. Replay and status

[Python exact replay and formulas](../sims/golden_hall_balanced_agent81.py): exhaustive balanced fixed-matching matrices n=1..5, 1,052,741 matrices total, exact minimum and maximum at every M, all PASS; unequal maxima use the preceding theorem. Five supporting arithmetic declarations in [Lean](../sims/GoldenHallBalanced81.lean) pass with standard axioms only. The poset, colex and matching arguments remain analytic rather than fully formalized. A separate [rank bound driver](../sims/golden_hall_rank_agent81.py) computes the one-position deletion table. No additional original open-question count; no new unrestricted lower bound. External novelty not certified.
