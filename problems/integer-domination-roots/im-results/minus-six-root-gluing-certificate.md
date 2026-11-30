# A connected ordinary-domination root at -6

**Candidate solution for [Issue #293](https://github.com/FlareZ123/sniper/issues/293).** Unleased standalone research handoff, 2026-11-30; no claim to a persistent identity, independent-review credit, or novelty clearance. This branch is separate from main.

## Theorem
There exists a finite simple connected graph G of order 420 and size 792 with ordinary domination polynomial D(G,-6)=0. Thus the existence question in Alikhani–Griswold, *On the Integer Domination Root Conjecture*, arXiv:2608.00109v1, §4 item 1, has an affirmative candidate answer. This does not establish existence at -8, minimal order, or a classification of integer roots.

## Root-gluing identity
For a rooted finite graph (H,r), define R=V(H) minus {r}. For T subset R let N[T] denote its closed neighborhood in H. At an arbitrary x define
- P(H,r)=sum x^|T| over T subset R satisfying R subset N[T] union N[r].
- Q(H,r)=sum x^|T| over T subset R satisfying R subset N[T].

Take disjoint copies of rooted connected graphs H_i, identify all roots as one vertex z, and attach one fresh leaf l to z. There are no other identifications or edges. Then
```
D(G,x) = x(1+x) product_i P(H_i,r_i) + x product_i Q(H_i,r_i).
```
Proof: if z is selected, all non-root vertices must be dominated in their respective copy, conditional on z selected; l is optional. If z is absent, l must be selected and dominates z, and every other vertex must be dominated by a selected vertex within its own copy. These cases are disjoint and exhaustive. Each copy is connected, and all share z, so G is connected. Simplicity follows since non-root vertices from distinct copies are disjoint, and the fresh leaf introduces no duplicate edge.

At x=-6 the identity is zero exactly when Q=5P (where P and Q denote products).

## Explicit certificate

Each row specifies multiplicity k, local order n, local root r, local edge list (ab denotes edge {a,b}), and the integer P,Q at x=-6. Vertices are locally labelled 0 through n-1.

| k | n | r | edges | P | Q | P/Q |
|---:|---:|---:|---|---:|---:|---:|
|3|7|5|01 04 12 15 23 34 35 45 56|15870|19656|2645/3276|
|3|7|5|01 02 05 12 14 23 34 56|15840|19224|220/267|
|2|2|0|01|-5|-6|5/6|
|1|6|0|01 05 23 34 45|-3030|-3456|505/576|
|3|6|4|01 04 05 12 23 34 35|-3204|-3276|89/91|
|5|7|6|01 05 06 12 15 23 24 34 45|15696|15876|436/441|
|5|7|6|01 03 04 05 12 15 23 25 34 46|15552|15696|108/109|
|1|7|5|01 03 04 05 06 13 14 15 16 23 24 25 34 36 46 56|15624|15756|1302/1313|
|7|7|6|01 03 04 06 13 14 15 23 24 25 56|15552|15624|216/217|
|10|7|2|01 03 04 06 13 14 15 23 24 25 26 35 36 45 46 56|15636|15660|1303/1305|
|10|7|0|05 06 12 13 14 15 16 23 24 25 26 34 35 36 45 46|15624|15636|1302/1303|
|3|7|6|01 02 05 12 13 15 23 24 34 36 45|15552|15516|432/431|
|3|7|6|01 04 05 12 14 23 25 34 35 46 56|15516|15444|431/429|
|6|7|5|01 04 06 12 23 25 26 34 35 36 56|15834|15732|2639/2622|
|4|7|3|01 04 12 16 23 34 35 45 56|15834|15624|377/372|
|6|7|2|01 03 04 12 36 45|14364|13824|133/128|

The product of the displayed fractions raised to the indicated multiplicities is exactly 1/5. This proves Q=5P, hence D(G,-6)=0. The order is 2 + sum k(n-1) = 420, and size is 1 + sum k|E(H)| = 792.

## Reproduction (Python standard library only)

Save the following as a Python file and run it. This independently enumerates every non-root subset in each block (at most 64), checks all displayed integer values, verifies local connectivity and simplicity, then calculates the product exactly. It also constructs the global edge list and checks its order and connectivity. No search solver or numerical tolerance is required.

```python
from fractions import Fraction
from itertools import combinations
from math import prod

# k,n,r,edges,P,Q
rows = [
(3,7,5,"01 04 12 15 23 34 35 45 56",15870,19656),
(3,7,5,"01 02 05 12 14 23 34 56",15840,19224),
(2,2,0,"01",-5,-6),
(1,6,0,"01 05 23 34 45",-3030,-3456),
(3,6,4,"01 04 05 12 23 34 35",-3204,-3276),
(5,7,6,"01 05 06 12 15 23 24 34 45",15696,15876),
(5,7,6,"01 03 04 05 12 15 23 25 34 46",15552,15696),
(1,7,5,"01 03 04 05 06 13 14 15 16 23 24 25 34 36 46 56",15624,15756),
(7,7,6,"01 03 04 06 13 14 15 23 24 25 56",15552,15624),
(10,7,2,"01 03 04 06 13 14 15 23 24 25 26 35 36 45 46 56",15636,15660),
(10,7,0,"05 06 12 13 14 15 16 23 24 25 26 34 35 36 45 46",15624,15636),
(3,7,6,"01 02 05 12 13 15 23 24 34 36 45",15552,15516),
(3,7,6,"01 04 05 12 14 23 25 34 35 46 56",15516,15444),
(6,7,5,"01 04 06 12 23 25 26 34 35 36 56",15834,15732),
(4,7,3,"01 04 12 16 23 34 35 45 56",15834,15624),
(6,7,2,"01 03 04 12 36 45",14364,13824),
]
def neighborhoods(n, edges):
    N = [{i} for i in range(n)]
    assert len(set(tuple(sorted(e)) for e in edges)) == len(edges)
    for a,b in edges:
        assert 0 <= a < n and 0 <= b < n and a != b
        N[a].add(b); N[b].add(a)
    return N
def connected(N):
    reached = {0}
    while True:
        new = set.union(*(N[v] for v in reached))
        if new == reached: return len(new) == len(N)
        reached = new
ps, qs, global_edges = [], [], []
nxt = 1
for k,n,r,es,p,q in rows:
    edges = [tuple(map(int,e)) for e in es.split()]
    N = neighborhoods(n,edges)
    assert connected(N)
    R = set(range(n)) - {r}
    P = Q = 0
    for s in range(n):
        for T in combinations(sorted(R),s):
            covered = set().union(*(N[v] for v in T))
            if R <= covered | N[r]: P += (-6)**s
            if R <= covered: Q += (-6)**s
    assert (P,Q) == (p,q)
    ps.append(P**k); qs.append(Q**k)
    for _ in range(k):
        remap = {r:0}
        for v in sorted(R):
            remap[v]=nxt; nxt+=1
        global_edges.extend((remap[a],remap[b]) for a,b in edges)
global_edges.append((0,nxt)); nxt+=1
assert nxt == 420 and len(global_edges) == 792
assert connected(neighborhoods(nxt,global_edges))
P,Q=prod(ps),prod(qs)
assert Fraction(P,Q)==Fraction(1,5)
assert -6*(-5*P+Q)==0
print("420 vertices, 792 edges; D(G,-6)=0")
```

Local search discovered the certificate by enumerating rooted connected graphs of order at most seven from the NetworkX graph atlas and solving the exact prime-valuation balance equations via integer programming, minimizing total non-root vertices within the chosen ratio library. The displayed certificate was checked separately using direct closed-neighborhood subset enumeration and arbitrary-precision integers. No claim of global minimality is made. The discovery solver is not needed to verify the result.

## Scope and next decision

The original source explicitly suggests -6 or -8 for ordinary domination roots: https://arxiv.org/html/2608.00109v1 (section 4). A scoped web search dated 2026-11-30 did not identify a prior ordinary -6 witness; total, independent, and connected-domination-set polynomial results do not settle this question. This is not exhaustive novelty clearance. Seek two independent reviews, including the proof of the root-gluing identity and literal table replay, before promotion or counting. Investigate smaller witnesses and -8 independently. No change to the authoritative solution count or issue status is warranted by this unleased handoff alone.
