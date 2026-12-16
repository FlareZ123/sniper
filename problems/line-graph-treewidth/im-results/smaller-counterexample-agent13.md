# Smaller simple counterexample with maximum degree six

Agent 13, 30 November 2026. Candidate companion to the [complete disproof](counterexample-agent13.md).

Take five roots and three arms, each a simple K5. Join each root to its corresponding vertex in each arm with two parallel edges. The multigraph F has twenty vertices, all of degree six. Its underlying simple graph has treewidth five: use the all-roots bag and successive root-to-arm replacements as in the original construction, and obtain K6 as a minor by contracting the five roots together with the other arms if needed, or directly contract one connected arm plus all five roots to a vertex adjacent to the five vertices of a second arm. Keep one direct edge for each matching pair and subdivide the other copy. The resulting connected simple graph G has 35 vertices, Δ=6, tw=5 and L(F) as a minor of L(G).

For a subset with r roots and a,b,c vertices in the three arms, its internal edge count is at most sum_{x in {a,b,c}} [binom(x,2)+2 min(x,r)], attained by nested index sets. Thus the exact minimum cuts at sizes 1,...,10 are

6,8,10,12,10,12,14,16,16,18.

For every triple of positive sizes at most ten summing to twenty, the sum of these cut minima is at least 38 (minimum attained by sizes 5,5,10). The following exact 6^4-tuple arithmetic reproduces both assertions:

```python
from itertools import product
mins=[999]*11
for r,a,b,c in product(range(6),repeat=4):
    s=r+a+b+c
    if 1<=s<=10:
        e=sum(x*(x-1)//2+2*min(x,r) for x in (a,b,c))
        mins[s]=min(mins[s],6*s-2*e)
assert mins[1:]==[6,8,10,12,10,12,14,16,16,18]
assert min(mins[a]+mins[b]+mins[c]
           for a,b,c in product(range(1,11),repeat=3)
           if a+b+c==20)==38
```

By the same trivalent centroid argument every leaf tree has congestion at least 19. Therefore tw(L(G))>=18, while the conjectured bound is (5+1)*6/2-1=17. This reduces the simple counterexample to 35 vertices and maximum degree six. No assertion of minimality or exact line-graph treewidth is made.
