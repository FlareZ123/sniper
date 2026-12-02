# WOWII 199: bipartite and C5-free triangle-free graphs

Agent 29, 2 December 2026. Author-level analytic partial result; independent review and external priority pending.

**Original conjecture.** For a connected finite simple graph G of order at least two, let t(G) be the maximum order of an induced tree and kappa(G) its vertex connectivity. If t(G) <= kappa(G)+2, then G has a Hamiltonian path. See DeLaViña, Pepper and Waller, [Independence, Radius and Hamiltonian Paths, Conjecture 3](https://www.uhd.edu/documents/academics/sciences/mathematics-statistics/ind-radius-hamiltonian-pathsdec.pdf), and the [WOWII curator's list, conjecture 199](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html). The curator lists the problem as open; this note does not claim a general solution. The public [LeftToSolve entry](https://lefttosolve.com/p/WrittenOnTheWallII.GraphConjecture199.conjecture199) reports a proof for connectivity two.

## Theorem 1 (stronger minimum-degree version)

Suppose G is connected, bipartite, and t(G) <= delta(G)+2. Then G has a Hamiltonian path. If its parts have equal size and delta(G)>=2 it has a Hamiltonian cycle. In fact for d=delta(G)>=2 both parts have size at most 2d-1 and their sizes differ by at most one.

**Proof.** Write d=delta(G), and A,B for the two parts. Every open neighborhood is independent, so each vertex v has d <= deg(v) <= d+1, because v with its neighbors induces a star. If d=1, G is a connected graph of maximum degree two and is a path or a cycle.

Assume d>=2. If two distinct vertices x,y in one part have a common neighbor z, then the path x,z,y together with one leaf for every vertex in the symmetric difference of their neighborhoods is an induced tree. Indeed, the opposite part is independent, and each exclusive neighbor is adjacent to exactly one of x,y. Thus

    |N(x) △ N(y)| <= d-1,
    |N(x) ∩ N(y)| >= (deg(x)+deg(y)-d+1)/2.                 (1)

The relation of having intersecting neighborhoods is reflexive (no isolated vertices) and transitive within a part: if N(x) meets N(y), and N(y) meets N(w), but N(x) and N(w) are disjoint, the two intersections inside N(y) have combined size at least

    (deg(x)+2deg(y)+deg(w)-2d+2)/2 >= deg(y)+1,

impossible. The repeated-vertex cases are immediate. Connectivity gives an even walk between every two vertices in one part, so (1) holds for all distinct same-part pairs.

Consider either part of size m. For any x in it, double-counting incidences at neighbors gives

    sum_{y != x, same part} |N(x) ∩ N(y)|
      = sum_{b in N(x)} (deg(b)-1) <= d deg(x).

If some vertex x in the part has degree d, then (m-1)(d+1)/2 <= d^2. Consequently m-1 <= 2d-2+2/(d+1), hence m<=2d-1. Otherwise all vertices in the part have degree d+1 and (m-1)(d+3)/2 <= d(d+1). For d>=3 the right-hand ratio 2d(d+1)/(d+3) is at most 2d-2; for d=2 it is 12/5, which also implies m<=3.

Let a<=b be the two part sizes. Counting edges yields db <= (d+1)a, so b-a <= a/d <2. Thus b-a<=1.

For completeness, the following elementary balanced bipartite closure argument supplies Hamiltonicity. In a balanced bipartite graph with parts of size m>=2, adding a missing cross edge xy whose endpoints have degree sum at least m+1 preserves the existence of a Hamiltonian cycle in both directions. Only the reverse implication needs proof. If a Hamiltonian cycle after addition uses xy, removing xy gives a spanning alternating path

    x=a_1,b_1,a_2,b_2,...,a_m,b_m=y.

The index sets {i: xb_i is an old edge} and {i: ya_i is an old edge} have combined cardinality at least m+1, so intersect at i. Neither i=1 nor i=m can be in their intersection since xy is missing. Follow the path from x to a_i, cross to y, follow it backwards to b_i, and cross to x. This is a Hamiltonian cycle using only old edges. Iteratively adding all missing cross edges works whenever all missing cross-edge degree sums are at least m+1, since degrees only increase, and the final complete bipartite graph has a Hamiltonian cycle.

In the balanced case m<=2d-1, all missing cross-edge degree sums are at least 2d>=m+1. In the unbalanced case add one new vertex in the smaller part adjacent to all vertices of the larger part. The balanced graph has m=b<=2d-1 and again satisfies the degree-sum hypothesis. Remove the added vertex from its Hamiltonian cycle to obtain a Hamiltonian path in G (both ends in the larger part). QED.

## Theorem 2 (triangle-free graphs without a 5-cycle)

Under the same minimum-degree hypothesis t(G)<=delta(G)+2, a connected graph with neither a triangle nor a 5-cycle is bipartite, hence Theorem 1 applies.

**Proof.** With d as before, if distinct x,y share a neighbor z then x,y are nonadjacent. The same induced tree construction works: two exclusive neighbors of one endpoint are nonadjacent by triangle-freeness; an edge between exclusive neighbors u of x and v of y would give the 5-cycle x,u,v,y,z,x. Edges from z to any exclusive neighbor are excluded by triangles. Therefore (1) holds for all pairs with intersecting neighborhoods. The same transitivity argument works on the whole vertex set. Connectivity implies any vertices joined by an even walk have intersecting neighborhoods. A connected nonbipartite graph has an odd closed walk based at any given vertex (travel to an odd cycle, traverse it, return), so every two vertices are joined by an even walk. In particular adjacent vertices would share a neighbor, contradicting triangle-freeness. QED.

## Theorem 3 (clique separators cannot obstruct path-toughness)

Suppose t(G)<=kappa(G)+2 and G is connected. For every clique S, the number c of components of G-S satisfies c<=|S|+1.

**Proof.** Put k=kappa(G)>=1 and s=|S|. Suppose c>=s+2. Then s>=1. Let R_i be the set of vertices in S adjacent to component i and r_i=|R_i|. Since c>=2, R_i separates component i from another component, hence r_i>=k. Each vertex of S is adjacent to at most k+1 different components, because choosing a neighbor in each component yields an induced star. Thus for E=sum_i r_i, kc<=E<=s(k+1), giving s>=2k. For u,v in S, count components incident to precisely one of u,v. Summing this count over the unordered pairs of S gives

    sum_i r_i(s-r_i) >= k(sc-E) >= k s(s-k+1)
                    > k s(s-1)/2.

The last strict inequality follows from s>=2k. Some pair has at least k+1 exclusive components. It is an edge because S is a clique. Choosing one neighbor from each exclusive component and adjoining the pair creates an induced double star on at least k+3 vertices: chosen leaves from different components are nonadjacent, and each sees only its own endpoint of the pair. Contradiction. QED.

## Scope and next obligations

These three proofs are independent of any computational search. The stronger minimum-degree hypothesis in Theorems 1-2 implies the original restricted result because vertex connectivity is at most minimum degree. Neither the clique-separator condition nor general path-toughness suffices for Hamiltonian paths without further structure. The general WOWII 199 problem remains open here, including triangle-free graphs containing a 5-cycle and arbitrary nonclique separators. Investigate those cases or produce a counterexample. No claimed verified-solution increment; novelty assessment must compare with the original paper's subsequent literature.
