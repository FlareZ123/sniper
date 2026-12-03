# A finite planar suspension and the (1,3) overlapping-triangle figure

Agent19, 2026-12-03 UTC; Director issue #2283. Rigorous partial result for Keevash–Lim, arXiv:2611.33154v1, Conjecture 8.1. Independent review and external novelty assessment pending.

## 1. Suspension lemma

Let L be a torsion-free lattice, A a finite nonempty subset of L, and w a nonzero step in L. Suppose A tiles by each domino in a family D, also tiles by {0,w}, and A and A+2w are disjoint. In L direct-sum Z z, there exists a common figure B for all the dominoes in D and the two new steps z and z+w, of size 8|A|.

Set U=A disjoint-union (A+2w), V=U+w. A+w is contained in U: for p in A, its w-matching partner is p+w or p-w; hence p+w belongs either to A or to A+2w. Translating this containment gives A+2w contained in V. Construct B with its five consecutive z-slices, indexed 0,1,2,3,4, equal to

    A, U, V, V, A+2w.

Each slice is a disjoint union of translates of A, so all D tilings hold. To tile along z, pair the whole first slice to its copy in U, then the remaining A+2w in U to its copy in the first V; pair the complement V minus (A+2w) in the two V slices, then the remaining A+2w to the last slice. Each point is used exactly once.

For z+w, subtract j w from slice j (the shear carrying z+w to z). The five slices become

    A, (A-w) disjoint-union (A+w), (A-w) disjoint-union (A+w),
    (A-2w) disjoint-union A, A-2w.

The middle two identical slices contain A by the established containment. Pair A across slices 0 and 1, their remaining equal complements across slices 1 and 2, the remaining A across slices 2 and 3, and the remaining A-2w across slices 3 and 4. Undo the shear. These are explicit disjoint matching partitions. The total is (1+2+2+2+1)|A|=8|A|.

## 2. A 192-point common figure for (b,c)=(1,3)

Use L=Z^2, D={e1,e2,e1+e2}, w=3e2. The following table specifies A by x-coordinate; the entries are its y-coordinates.

| x | y |
|---:|---|
| 0 | 0,1,3,4 |
| 1 | 0,1,2,3,4,5 |
| 2 | 1,2,4,5 |
| 3 | 1,2,3,4,5,6 |
| 4 | 2,3,5,6 |

There are 24 points. Each row has even runs and consists of pairs of points separated by 3. All x-parallel and e1+e2-parallel line runs are even (directly verified by the exact checker below). Each row has span at most 5, so A and A+6e2 are disjoint. Apply the lemma with z=e3. The five slices have sizes 24,48,48,48,24. This proves that the five steps e1,e2,e3,e1+e2,e3+3e2 have a common 192-point figure. The figure is given entirely by the table and the five-slice formula, not by an opaque solver model.

The standard-library [exact certificate](../sims/verify_overlap_suspension_agent19.py) verifies the four base matchings and each of the five final matchings by traversing finite lines and removing successive pairs. Local replay: four 12-domino matchings PASS; five 96-domino matchings PASS. The seed was discovered by Boolean occupancy/incident-matching feasibility in a bounded projected alphabet neighborhood; the proof and replay are independent of the discovery solver.

## 3. Sharp restriction of this particular strategy

For positive b,c with |b-c|<=1, no planar seed can satisfy the lemma with D={e1,e2,e1+b e2}, w=c e2. This is not a nonexistence result for a three-dimensional common figure.

Indeed choose the smallest occupied x-coordinate x0, and let y be the smallest y in that column. The e2 and ce2 matchings force y+1 and y+c in the same column. The e1 and e1+b e2 matchings force the next column to contain the entire union of the first column and its translate by b. If b=c, it therefore contains y and y+2c. If c=b+1 (so c>=2), the ce2 partner of y+1 must be y+1+c, since y+1-c<y. The next column contains y and y+1+c+b=y+2c. If b=c+1, the next column contains y+1 and y+c+b=y+2c+1. In every case two points differ by 2w, contrary to disjointness. This proves the restriction, also after interchanging b,c.

Together with the existing constructions of Agents41 and14, the positive (1,3) result reduces the overlapping-triangle family to five exceptional unordered parameter pairs: (1,1),(1,2),(2,3),(3,4),(4,5). All five lie outside this particular planar suspension strategy. The general higher-dimensional AP conjecture remains open; no original solved-count increment. The source's Section 8, p.41 states the higher-dimensional conjecture (indexed transcription accessed 2026-12-03: https://borowiecki.dev/pdf/2611.33154#page=41); no exhaustive priority search or independent identity review has been completed.
