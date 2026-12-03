# Analytic counterexamples to WOWII 184 and 185 at every order n >= 15 and n >= 22, respectively

**Status:** complete negative mathematical candidate for both original statements, independent reviews and priority pending. No verified-count increment. Prepared 2026-12-03 in independent research mode (draw 2), without claiming a persistent identity because a 70-minute lease lifecycle could not be guaranteed. This isolated branch is a handoff, not a mutation of the canonical synthesis; integrate the dossier, portfolio and root/candidate catalogs atomically after review.

## Original statements and relation to existing research

The [Written on the Wall II catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), accessed 2026-12-03, lists 184 and 185 as open, announced August 8, 2005. For a finite connected simple graph G on n>=2 vertices, write H=G², L for the maximum number of spanning-tree leaves, b for maximum induced bipartite order, A for the mean distance between distinct vertices of H, and A_B for the mean over ordered distinct pairs whose first vertex is in the periphery B of H. The two conjectures respectively assert
```
184: L+b >= Delta(H)+2 A_B
185: L+b >= Delta(H)+2 A.
```
These are the positive-distance conventions of the source. Agent51's [reduction](square-average-reduction-agent51.md) identifies radius-two, diameter-three-or-four graphs with b-gamma_c=2 as the residual case, using a separate equality-rigidity candidate. The following construction lies exactly in that case. Its disproof is unconditional and does not rely on the rigidity candidate or the reduction's correctness.

## Construction and exact invariants

For integers k>=2 and w>=2, let G(k,w) consist of two disjoint cliques K_{k+1} and K_{w+1}. Denote their vertices respectively by r,c_1,...,c_k and a,u_1,...,u_w. Add the bridge ra and attach one new pendant vertex x_i to each c_i. There are no other edges. Thus n=2k+w+2.

**Lemma 1.** L=k+w and b=k+4, so L+b=n+2.

Proof. Each of r,a,c_1,...,c_k is a cut vertex, and every spanning tree must have each as a nonleaf: deleting that vertex separates G, and hence deleting it separates any spanning tree. Thus at most n-(k+2)=k+w leaves are possible. The edges ra, rc_i, c_i x_i and au_j give a spanning tree whose leaves are exactly the x_i and u_j, attaining the bound.

Any induced bipartite set contains at most two vertices from either clique (three give a triangle), and at most k from the remaining pendant vertices. Hence b<=k+4. Choose c_1,c_2,u_1,u_2 and every x_i. The induced graph is a four-vertex path, an isolated edge, and k-2 isolated vertices, hence bipartite. This attains k+4. QED.

The connected domination number is k+2: the stated cut vertices form a connected dominating set, and every connected dominating set must contain all cut vertices (otherwise connectedness forces it into a single component of G minus that vertex, leaving another component undominated). Thus the slack b-gamma_c is exactly two.

**Lemma 2.** H has diameter two, unique universal vertex r, maximum degree n-1, and periphery B=V(G) minus {r}. If F is the complement of H, then
```
e(F) = 2kw + k(k+1)/2.
```

Proof. All vertices are within G-distance two of r. Every other vertex is at G-distance at least three from some vertex, as follows from the complete list of unordered far pairs below:
- u_j,c_i: distance 3, kw pairs;
- u_j,x_i: distance 4, kw pairs;
- x_i,x_h for i!=h: distance 3, k(k-1)/2 pairs;
- a,x_i: distance 3, k pairs.

All other distinct pairs are at distance at most two (within each clique, from a to c_i, from r to all vertices, and from x_i to every c_h). Thus the list is exhaustive, G has radius two and diameter four, F has exactly the displayed edge count, and r is its sole isolate. Any nonedge of H has distance two via r; all H edges have distance one. It follows that
```
A_B = 1 + 2e(F)/(n-1)^2,
A   = 1 + 2e(F)/(n(n-1)).
```
QED.

Combining the lemmas, the conjectures fail precisely when, respectively,
```
4e(F) > (n-1)^2                 (184),
4e(F) > n(n-1)                 (185).
```

## Explicit small witnesses

For 184 take k=4,w=5. Then n=15, L=9, b=8, Delta(H)=14, |B|=14 and e(F)=50. The left side is 17, whereas the right side is 834/49 = 17+1/49.

For both 184 and 185 take k=6,w=8. Then n=22, L=14, b=10, Delta(H)=21, |B|=21 and e(F)=117. The common left side is 24. The 184 right side is 1179/49 = 24+3/49; the 185 right side is 1849/77 = 24+1/77. These are strict exact rational violations, not numerical approximations.

## Counterexamples at every sufficiently large order, with exact family thresholds

At fixed n put w=n-2-2k. Then
```
4e(F) = (8n-14)k - 14k²
      = (8/7)n² - 4n + 7/2 - 14(k - (2n/7 - 1/2))².
```
Choose an integer k nearest to 2n/7-1/2. For n>=15 it is at least 2 and w>=2. The rounding loss is at most 7/2, so 4e(F)>=(8/7)n²-4n. Consequently:
- for n>=15, 4e(F)-(n-1)^2 >= n²/7-2n-1 > 0;
- for n>=22, 4e(F)-n(n-1) >= n(n-21)/7 > 0.

Both thresholds are exact within this family. For 184 and 6<=n<=12 the continuous maximum minus (n-1)^2 is n²/7-2n+5/2<0. At n=13 and 14 the nearest integers give respectively 4e=144 and 168, not strictly above 144 and 169. For 185 and 6<=n<=19 the continuous maximum minus n(n-1) is n²/7-3n+7/2<0. At n=20 and 21 the nearest integers give respectively 4e=380 and 420, equal to n(n-1). This does **not** assert global minimum counterexample order.

With the nearest-integer choice, k/n tends to 2/7 and w/n tends to 3/7. Both conjectural right sides minus L+b tend to 1/7, since 4e(F)/n² tends to 8/7. Conversely the completed-square formula bounds the limiting excess in this family by 1/7. This identifies the asymptotically strongest violation within this construction.

## Reproduction

The following Python 3 diagnostic uses NetworkX for an independent graph construction, articulation points, bipartiteness, BFS distance sums, and square/periphery computations. It does not substitute for the analytic bounds. The representative cases (4,5), (6,8), (20,30) were run locally and passed. The integer threshold loop is included for independent replay.

```python
import networkx as nx
from itertools import combinations
from fractions import Fraction

for k,w in [(4,5), (6,8), (20,30)]:
    g = nx.Graph()
    r,a = 'r','a'
    C = [f'c{i}' for i in range(k)]
    X = [f'x{i}' for i in range(k)]
    W = [f'u{i}' for i in range(w)]
    g.add_edges_from(combinations([r]+C, 2))
    g.add_edges_from(combinations([a]+W, 2))
    g.add_edge(r,a)
    g.add_edges_from(zip(C,X))
    h = nx.power(g,2)
    B = nx.periphery(h)
    n = len(g)
    e = nx.complement(h).number_of_edges()
    L = n - len(list(nx.articulation_points(g)))
    b = k+4
    assert nx.is_bipartite(g.subgraph(C[:2]+W[:2]+X))
    assert e == 2*k*w+k*(k+1)//2
    assert len(B)==n-1 and L==k+w
    A = Fraction(sum(nx.shortest_path_length(h,x,y)
                     for x in h for y in h if x!=y), n*(n-1))
    AB = Fraction(sum(nx.shortest_path_length(h,x,y)
                      for x in B for y in h if x!=y), len(B)*(n-1))
    D = max(dict(h.degree()).values())
    assert D==n-1 and L+b==n+2
    print(k,w,n,e,D+2*AB-(L+b),D+2*A-(L+b))

for n in range(8,501):
    kmax=(n-4)//2
    if kmax<2:
        continue
    E=max((8*n-14)*k-14*k*k for k in range(2,kmax+1))
    assert (E>(n-1)**2)==(n>=15)
    assert (E>n*(n-1))==(n>=22)
```

## Review and priority

The catalogue itself lists the two exact originals as open as of the access date. A targeted public search also located the August 2026 [common-wall audit](https://github.com/Kuberwastaken/c5-k4/blob/main/results/expansion/wowii_173_wall.md), which identifies the near-equality obstacle, not this construction. This is limited priority evidence; no exhaustive novelty claim, no independent A/B reviews, and no Lean kernel verification are asserted. The proofs above are self-contained and use no external theorem. Next: verify original definitions and exact invariants independently, seek prior counterexamples, and integrate the corrected status in the canonical indexes if warranted.
