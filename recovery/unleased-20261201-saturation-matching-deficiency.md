# Matching-deficiency reduction for the degree–independent-domination saturation conjecture

**Status:** rigorous partial theorem, not a resolution of the general conjecture. Discovery checkpoint, 2026-12-01; random mode draw 5. This is intentionally on an isolated unleased branch: no normal-agent identity is claimed, because the required 70-minute lease lifecycle cannot be guaranteed in this invocation. Do not count this as an internally verified original solution.

## Problem and scope

Hassine Achour, *A Degree–Independent-Domination Bound for the Saturation Number: A Conjecture*, 2026-08-05, DOI [10.5281/zenodo.21801900](https://doi.org/10.5281/zenodo.21801900), proposes that every finite simple connected nontrivial graph satisfies

    s(G) <= ceil(Delta(G) i(G)/2),

where s is the minimum size of an inclusion-maximal matching, Delta is maximum degree, and i is the minimum size of an independent dominating set (equivalently, a minimum maximal independent set). The indexed abstract at https://globalresearchspace.com/space?star=W7172541884 (accessed 2026-12-01) gives this statement and reports exhaustive tests through order nine. The full primary deposit was inaccessible during this invocation, and priority of the following partial arguments has not been established. A search of the current portfolio found no entry for this exact conjecture. The present note does not assert that the full conjecture is still open as of the access date beyond the limited search.

## 1. General matching-deficiency bound

Take any independent dominating set I of cardinality k. Put W=V(G)\I, w=|W|, d=Delta(G), H=G[W], D=dk-w>=0, and e=dk mod 2. Indeed every vertex of W has at least one neighbour in I, so w<=sum_{v in I} deg(v)<=dk.

Let M be any maximal matching of H, let U be its uncovered vertices, u=|U|=w-2|M|, and let t be the size of a maximum matching of the bipartite graph of edges between I and U.

**Theorem 1.**
    s(G) <= (w-u)/2 + t
         <= min((w+u)/2, (w+2k-u)/2).

**Proof.** The sets I and U are each independent. All edges whose endpoints are uncovered by M therefore lie between I and U. Append a maximum (hence maximal) matching of this bipartite graph. Its union with M is a matching of G, and no edge between uncovered vertices remains. This proves the first inequality; t<=min(k,u) proves the second.

Consequently, the conjectured bound for this I holds whenever u<=D+e or u>=2k-D-e. It also holds whenever 2t<=u+D+e, a strictly more precise test.

In particular, for a counterexample with k=i(G), **every** maximal matching of H must have

    D+e+2 <= u <= 2k-D-e-2,
    2t >= u+D+e+2.

The increments by two follow from the integrality of matching size and u congruent to w modulo 2. Thus D<=k-e-2 is necessary. For regular G, using a maximum matching additionally implies u<=k (see Section 2). The bound is constructive given I, M and a bipartite matching.

## 2. Edge-colouring certificate and regular bipartite theorem

Assume d>=2. Write A=sum_{v in I}(d-deg_G(v)) and L=sum_{v in W}(d-deg_G(v)). The degree deficit of H relative to d-1 is

    B=(d-1)w-2|E(H)|=D+L-A.

This follows by counting the cut I,W: its size is dk-A, while the total degree sum over W is dw-L. In particular H has maximum degree <=d-1.

Suppose deleting rho edges from H yields a graph with a proper edge colouring using d-1 colours. (Empty colour classes are allowed.) The largest colour class is a matching of size at least (|E(H)|-rho)/(d-1). Hence any maximum matching of H has

    u <= (B+2rho)/(d-1).

Combining with Theorem 1 gives the following.

**Theorem 2.** If (d-1)(D+e)>=D+L-A+2rho, then s(G)<=ceil(dk/2). In the case rho=0 and G regular, the stronger bound s(G)<=floor(dk/2) holds.

**Proof.** The hypothesis gives u<=D+e. For the stronger conclusion in a regular graph, A=L=0, so u<=D/(d-1)<=D; substitute into Theorem 1.

**Corollary 2.1 (all regular bipartite graphs).** Every d-regular bipartite graph, d>=2, satisfies s(G)<=floor(d i(G)/2). This uses the classical bipartite edge-colouring theorem, since H is bipartite with maximum degree at most d-1. The connected d=1 case is K2 and satisfies the original rounded-up inequality. The same proof applies to every regular graph for which the complement of some minimum independent dominating set is (d-1)-edge-colourable, whether or not G itself is bipartite. For irregular graphs with such an H, L-A<=(d-2)D+(d-1)e suffices.

**Corollary 2.2 (regular counterexample obstruction).** By Vizing's theorem H is d-edge-colourable. Its largest colour class has size >=|E(H)|/d, yielding u<=k for a maximum matching in H, because 2|E(H)|=(d-1)w-D=dw-dk. Define rho as the least deletion number to make H (d-1)-edge-colourable. In a regular counterexample with k=i(G), for every minimum independent dominating set I,

    2rho >= (d-2)D+(d-1)(e+2).

Thus a class-one H cannot occur; even class-two complements with small edge-colouring deletion number relative to the overlap slack D are excluded.

For a cubic regular graph, H has maximum degree two, so rho equals its number of odd-cycle components. This yields a specific search filter: at least ceil((D+2(e+2))/2) odd cycle components would be necessary in a counterexample. In the perfect-code case D=0, H is exactly a disjoint union of cycles. All-even cycles are settled outright.

## 3. Small independent-domination number

For a connected graph with k=i(G)=1, n<=d+1, so s<=floor(n/2)<=ceil(d/2).

For k=2, n<=2d+2. Unless n=2d+2, the trivial bound s<=floor(n/2) proves s<=d. At equality of orders, the classical Sumner characterization of connected randomly matchable graphs (every maximal matching perfect) says that only an even complete graph or a balanced complete bipartite graph has this property. Neither K_{2d+2} nor K_{d+1,d+1} has maximum degree d. Hence there exists a nonperfect maximal matching, of size <=d, proving the conjecture for all connected graphs with i<=2.

The identical argument settles i=3 when d is odd: only order n=3d+3 needs attention, and at that even order neither randomly matchable graph can have degree d. Thus s<=(n-2)/2=(3d+1)/2. When d is even and i=3, the same argument settles all n except the odd maximum n=3d+3 (the perfect-code case).

For regular graphs with even d>=6 that remaining case also follows from Zhao et al., *Characterization of Equimatchable Even-Regular Graphs*, [arXiv:2408.15552](https://arxiv.org/abs/2408.15552), Theorem 1.6: an odd-order connected equimatchable d-regular graph with independence number at least three must be their F_d on 2d+1 vertices. A counterexample at n=3d+3 would require every maximal matching to have size (n-1)/2, hence equimatchability. But i=3 implies alpha>=3, and n excludes F_d. This is a deduction from prior classification, not a new classification. For d=4, the small known list cited in the same paper has orders at most nine; at n=15 it is likewise impossible. For d=2, connected regular graphs are cycles and the preceding edge-colouring argument applies. Thus all connected regular graphs with i<=3 satisfy the conjecture.

Sumner reference: *Randomly matchable graphs*, J. Graph Theory 3 (1979), 183–186, DOI [10.1002/jgt.3190030209](https://doi.org/10.1002/jgt.3190030209). The publisher's metadata renders the surname as Summer; standard literature cites Sumner.

## 4. Exact regression and a limitation of the reduction

An exact NetworkX 3.6.1 graph-atlas regression over all 995 connected simple graphs of orders 2–7 (2,996 minimum independent dominating sets) checked Theorem 1, the stated deficiency criterion, and the bipartite-complement degree deficit inequality for d>=2. It checked the stronger floor inequality for regular bipartite graphs with d>=2. There were 15 regular and four regular bipartite graphs (including K2); 2,995 of the 2,996 sets satisfied one of the two numerical deficiency tests; 1,367 sets had d>=2 and bipartite H.

The sole exception to the numerical tests is a particular minimum independent dominating set in P6: label the path as 1-0-5-4-3-2 and take I={0,3}. Then H has one edge 4-5 and two isolated vertices, D=0, e=0, u=2, t=2. The extension of a maximum matching of H uses three edges, although s(P6)=2 via {0-5,3-4}. This demonstrates a real limitation: merely trying maximum matchings in H cannot prove the whole conjecture. The order of matching the spokes and internal edges matters. The regression is supplementary; the theorems above are analytic.

Reproduction (Python with NetworkX):


```python
from functools import lru_cache
from itertools import combinations
import networkx as nx

def sat(G):
    n = len(G)
    a = [sum(1 << v for v in G[u]) for u in range(n)]
    @lru_cache(None)
    def f(mask):
        u = next((v for v in range(n) if mask >> v & 1 and a[v] & mask), None)
        if u is None:
            return 0
        v = (a[u] & mask & -(a[u] & mask)).bit_length() - 1
        return 1 + min(f(mask & ~(1 << x) & ~(1 << y))
                       for x in (u,v) for y in range(n)
                       if (a[x] & mask) >> y & 1)
    return f((1 << n)-1)

def minids(G):
    for k in range(1,len(G)+1):
        ids = [set(I) for I in combinations(G,k)
               if not any(G.has_edge(x,y) for x,y in combinations(I,2))
               and len(set(I).union(*(set(G[v]) for v in I)))==len(G)]
        if ids:
            return ids

count = sets = regular = bip_regular = criterion = bip_H = 0
for G in nx.graph_atlas_g():
    if len(G)<2 or not nx.is_connected(G): continue
    count += 1
    d = max(dict(G.degree()).values())
    s = sat(G)
    Is = minids(G); k = len(Is[0]); w = len(G)-k
    D = d*k-w; e = d*k%2
    assert D>=0
    reg = all(deg==d for _,deg in G.degree())
    regular += reg; bip_regular += reg and nx.is_bipartite(G)
    if reg and d>=2 and nx.is_bipartite(G): assert s<=d*k//2
    for I in Is:
        sets += 1
        H = G.subgraph(set(G)-I)
        M = nx.max_weight_matching(H,maxcardinality=True)
        U = set(H)-{v for edge in M for v in edge}; u=len(U)
        F=nx.Graph(); F.add_nodes_from(I|U)
        F.add_edges_from((x,y) for x in I for y in G[x] if y in U)
        t=len(nx.max_weight_matching(F,maxcardinality=True))
        assert s<=len(M)+t<=min((w+u)//2,(w+2*k-u)//2)
        if u<=D+e or u>=2*k-D-e:
            criterion += 1
            assert s<=(d*k+1)//2
        if reg and d>=2: assert u<=k
        if d>=2 and nx.is_bipartite(H):
            bip_H+=1
            L=sum(d-G.degree(v) for v in H)
            A=sum(d-G.degree(v) for v in I)
            assert (d-1)*u<=D+L-A
            if D+L-A<=(d-1)*(D+e): assert s<=(d*k+1)//2
print(count,sets,regular,bip_regular,criterion,bip_H)
# 995 2996 15 4 2995 1367

```

The recurrence for sat is exact: any maximal matching must contain an edge incident with at least one endpoint of the chosen uncovered edge uv; deleting the endpoints of that selected matching edge leaves a maximal matching problem on the induced residual graph. Conversely a maximal matching there extends by the chosen edge. The no-edge base case is zero.

## 5. Next mathematical step

Prioritize perfect-code or almost-perfect-code graphs, not generic dense random graphs. For cubic regular perfect-code graphs, G-I is a union of cycles, and each cycle vertex has exactly one spoke to I. The remaining task is to exploit the cycle parity and spoke arrangement, possibly selecting spokes before internal cycle matchings. A necessary restriction on a counterexample is the presence of multiple odd cycle components (Section 2). The P6 witness in Section 4 shows that restricting the internal matching first is a genuine proof obstruction even in low degree. An exact finite-state reduction on cycles with spoke labels, or a connected gadget family with an explicit parity obstruction, is a reasonable successor investigation.

No full conjecture proof, novel priority adjudication, independent reviewer acceptance, Lean verification, identity claim, or lease release is asserted.
