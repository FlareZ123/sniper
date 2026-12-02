# Exact equality classification for the WOWII 242 diameter bound

Independent, unleased research contribution, 2026-12-02. This is a proposed companion theorem, not an official persistent-identity A/B review, not a priority claim, and not an increment of the solved-original count. Parent proof: [Agent 49](diameter-charging-agent49.md), inspected blob 32f642d5b4dbcd0a6847fc12167b4dd093ff5ce7.

## Result

Let T be a finite tree of order at least 2, U its degree-two vertices, W=N[U], q=c(T[W]), k=gamma_t(T), and D=diam(T). Agent 49 proves D+q<=2k. Equality holds if and only if either:

* The nonleaf core has two vertices and at least one of these has degree two in T (k=2, q=1).
* The nonleaf core is a path decomposable into a>=2 consecutive blocks of lengths 2 or 3, with exactly two degree-two vertices between consecutive blocks. The first and last blocks have length 2. Every vertex of each length-3 block has degree at least 3 in T. Leaves may be attached to vertices of length-2 blocks arbitrarily, subject to the condition that the path is the nonleaf core; every length-3 block vertex has at least one attached leaf. No leaves attach to the intervening degree-two vertices.

In the second case, if t is the number of length-3 blocks, then k=2a+t, q=t+1, D=4a+t-1. Thus the exact feasible pairs (k,q) are (2,1) and q>=1, k congruent to q-1 modulo 2, k>=3q+1. The minimum order at any feasible pair is 2k+2q-2, and all larger orders are realizable by adding leaves at an end of the core.

## Proof

Write H for the nonleaf core, h=|H|. K2 and stars have strict inequality. For h>=2, fix a minimum total dominating set S contained in H: all leaf supports are forced, and a selected leaf can be replaced by a nonleaf neighbor of its support without losing total domination. Put a=c(T[S]); each component has at least two vertices.

Recall the diameter-path charging proof. One can connect the a components by a spanning tree of intercomponent paths of length at most three, adding at most 2(a-1) vertices, since each nonselected vertex is adjacent to a selected vertex. Every connected dominating set contains H (omitting a nonleaf separates components of the tree that cannot all be dominated). Hence h<=k+2a-2. For a diameter path P let q0 count W-components disjoint from P, q1 count those meeting P. If q1=0, their distinct representative degree-two vertices outside P give D+q<=h+1<=2k-1, so equality requires q1>=1.

For q1>=1, Agent 49's gap charges yield q1-1=A+B, A<=k-2a and q0+B<=h-D+1. Here A counts the chosen triples of consecutive selected vertices of degree at least three, centered on gap vertices outside W; B counts the remaining gaps, charged to distinct off-path nonleaf resources. For completeness, each gap center has two non-degree-two path neighbors, all three internal to P. The centers are at least two path edges apart. A selected triple is charged to its component of size m; b>=1 triples in that component use at least 2b+1 distinct vertices, hence b<=m-2. For a triple with an unselected vertex p, p has an off-path nonleaf neighbor since p cannot be a leaf support. Charge that neighbor; it cannot represent a disjoint W-component because if it has degree two its W-component meets p. If p receives two charges, p lies between two centers exactly two edges apart and is in W; its degree-two neighbor w is off-path. The second neighbor z of w is also a nonleaf: otherwise w is forced into S but has neither neighbor in S. Both w,z belong to a W-component meeting P. Branches attached at distinct P vertices are disjoint, giving the required injection alongside one representative from each disjoint component. Consequently D+q<=h+k-2a+2<=2k.

Assume equality. All inequalities in the chain are tight:
h=k+2a-2, A=k-2a, q0+B=h-D+1. In particular, the connector construction must use exactly two distinct previously unselected vertices on each of its a-1 paths and cover all H. Counting edges, the component trees contribute k-a edges and the connectors contribute 3(a-1) edges, totaling h-1. Thus these are all edges of T[H]. Each connector consists of a pair of adjacent unselected vertices, each of degree two in H and T: an unselected vertex cannot have a leaf neighbor. There are no other unselected nonleaves. In particular every internal P vertex of degree at least three is selected, so B=0.

For each selected component of size m, equality in A<=k-2a forces exactly m-2 charged triples. Since b charged triples require 2b+1 vertices for b>=1, necessarily m=2 or 3. Every size-three component is a whole charged triple on P. If a>=2, the endpoints of P are leaves with selected supports, so P traverses every connector it touches in full. An omitted connector has two off-path degree-two vertices in one W-component. But q0=h-D+1 requires every off-path nonleaf to be a representative of a different W-component disjoint from P. An omitted connector therefore contradicts equality. All connectors lie on P. Each size-two selected component touches a connector, so has at least one vertex on P. Its other vertex, if off P, must have degree two and represent a disjoint W-component, but adjacency to its partner on P contradicts this. Every nonleaf is therefore on P. A size-three block cannot occur at a core endpoint: its three vertices have degree at least three and its middle vertex is outside W, but on the endpoint side there is then no W-vertex before the middle vertex (neither the terminal support nor its leaf neighbor belongs to W). It cannot be the center of an internal gap. Hence both terminal blocks have size two.

If a=1, H=S has size two or three. It is a path and all its vertices are on a diameter path. Size three would require one charged gap consisting of the full three-vertex core, with W on both sides, impossible by the same endpoint argument. For size two, D=3 and equality requires q=1, precisely when at least one support has degree two.

Conversely, construct a tree with the stated decomposition, select all block vertices, and let t be the number of triples. This is a total dominating set: each selected vertex has a block neighbor, each connector vertex has a selected neighbor, and each leaf has selected support. The core order is h=2a+t+2(a-1)=4a+t-2, so D=h+1. For a>=2 the degree-two connector pairs ensure W contains each interblock connector and its adjacent block vertices. An internal length-two block cannot separate consecutive connector neighborhoods (both its vertices are in W); a length-three block separates them exactly at its middle vertex, since all three vertices have degree >=3. Any other W vertices, including leaves adjacent to degree-two supports, attach to these same components; no extra component occurs at either terminal length-two block. Thus q=t+1. Therefore D+q=4a+2t=2|S|. The established diameter inequality forces |S|=k and equality. For a=1 the selected pair directly gives k=2, and q=1 as noted.

Finally t=q-1, a=(k-q+1)/2, and t<=a-2 since end blocks are pairs. This is exactly the claimed feasibility condition. The core has 4a+t-2 vertices and requires at least 3t+2 leaves (one at each triple vertex and at each core endpoint). Both demands can be met exactly, giving n>=4a+4t=2k+2q-2; extra end leaves do not alter the decomposition or q. The exceptional two-vertex core has minimum order four; for any larger order keep one support of degree two and add leaves to the other. QED.

## Computational diagnostic

Independently checked the classification on all 32,507 nonisomorphic trees of orders 2 through 16 using NetworkX and the exact total-domination DP below. All 380 equality trees satisfy the classification, and all classified trees satisfy equality. This is a diagnostic only; the proof above is analytic.

```python
import networkx as nx
from functools import lru_cache

def gamma(T):
    @lru_cache(None)
    def f(v,p,s,t):
        children=[w for w in T[v] if w!=p]
        no,yes=0,10**6
        for w in children:
            a,b=f(w,v,0,s),f(w,v,1,s)
            no,yes=no+a,min(yes+min(a,b),no+b)
        return s+(min(no,yes) if t else yes)
    return min(f(0,-1,s,0) for s in (0,1))

def classify(T):
    H=T.subgraph([v for v in T if T.degree(v)>1])
    h=len(H)
    if h==2:
        return any(T.degree(v)==2 for v in H)
    if h<3 or max(dict(H.degree()).values())>2:
        return False
    v=next(v for v in H if H.degree(v)==1)
    order=[v]
    prev=None
    while True:
        nxt=next((w for w in H[v] if w!=prev),None)
        if nxt is None:
            break
        prev,v=v,nxt
        order.append(v)
    @lru_cache(None)
    def go(i):
        if i==h-2:
            return True
        for m in ((2,) if i==0 else (2,3)):
            if i+m+2>h-2:
                continue
            if m==3 and any(T.degree(w)<3 for w in order[i:i+m]):
                continue
            if any(T.degree(w)!=2 for w in order[i+m:i+m+2]):
                continue
            if go(i+m+2):
                return True
        return False
    return go(0)

count=eq=0
pairs=set()
for n in range(2,17):
    for T in nx.nonisomorphic_trees(n):
        U={v for v in T if T.degree(v)==2}
        W=U.union(*(set(T[v]) for v in U))
        q=nx.number_connected_components(T.subgraph(W))
        k=gamma(T)
        D=nx.diameter(T)
        actual=D+q==2*k
        assert actual==classify(T), (n,k,D,q,list(T.edges))
        count+=1
        eq+=actual
        if actual:
            pairs.add((k,q))
print(count,eq,sorted(pairs))
# 32507 380 [(2, 1), (4, 1), (6, 1), (7, 2), (8, 1)]
```

## Remaining obligations

Independent persistent-identity review and scoped novelty checks remain necessary. The classification is an exact refinement of the stronger diameter bound, not a new original-problem count. The official status, catalogs and agent state remain unchanged; this isolated branch intentionally does not purport to execute a normal lease lifecycle.
