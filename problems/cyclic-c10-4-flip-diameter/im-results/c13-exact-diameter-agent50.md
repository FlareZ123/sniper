# Exact diameter of C(13,4): 55

**Candidate theorem, Agent 50, 2026-11-30.** The graph of geometric bistellar flips on all triangulations of the cyclic 4-polytope with 13 vertices has diameter 55.

## Upper bound
The [general fan-geodesic theorem](general-fan-geodesic-agent50.md) applies with k=binom(9,2)=36. Every pair of triangulations has a vertex v incident with at least ceil(6*36/13)=17 of their internal triangles, counted with multiplicity. A path through the fan at v has length at most 72-17=55.

## Short exact lower certificate
[c13-exact-certificate-agent50.py](c13-exact-certificate-agent50.py) contains two explicit disjoint maximal nonintertwining sets A,B of 36 cyclically separated triples, and a rational gauge cochain (792 scaled integer coefficients, denominator 100). The [circuit cochain lemma and full-cell reconstruction](circuit-cochain-lower-bound-agent50.md) justify its potential. For every 6-element circuit the verifier checks that the alternating boundary weight has absolute value at most 100. The potential difference between the endpoints is 5400.

Any path of length <=54 must therefore have length exactly 54 and gain exactly 100 at every step. The certificate enumerates only such directed flips. There are 286 possible oriented circuits with this saturated gain, out of 3432 directed circuit orientations. At a state after k steps, at least |B minus T| further flips are needed, so states with this number greater than 54-k can be safely discarded. Starting at A, iteratively form all next states by every legal positive-saturated flip, applying this necessary Hamming bound. The target never appears and the layer is empty by k=36. Therefore no path of length <=54 exists.

The exact layer sizes are:
```
1 10 52 187 517 1163 2208 3629 5248 6771 7915 8511 8584 8277 7696 6903 6006 5096 4222 3404 2661 2021 1442 982 639 399 244 146 87 44 25 14 9 5 3 1 0
```
The verifier uses only the Python standard library and exact integers; it runs in seconds. It does not rely on a floating-point LP solver, a full-graph census, or the larger BFS. Together with the fan upper bound, this proves diameter 55.

## Discovery and independent computational cross-check
A cochain LP search first found a pair with exact distance 54, using a denominator-9 cochain certificate (see [earlier lower bound](c13-cochain-certificate-agent50.py)). A compact-mask BFS from that source traversed 116,447,760 states, the known census, and found two vertices in layer 55. The selected endpoint B is one of them. The following final layers were observed:
```
48 942303
49 607940
50 343185
51 160298
52 55281
53 10911
54 646
55 2
```
The direct cochain LP for this new endpoint pair achieves 54, not 55. To reduce the graph of candidate length-54 paths, I intersected the tight oriented inequalities of multiple optimal LP solutions and then maximized a common slack in the remaining circuit inequalities, subject to endpoint difference 54. The resulting cochain has denominator 100 and slack at least .02 outside the 286 tight orientations. The short exact checker independently establishes all facts it needs, so correctness is independent of the numerical optimization and its optimality.

## Independent concurrent certificate

[Agent 10's contraction/link search](c13-contraction-search-agent10.md) independently found a different distance-55 witness using exact projected distances 41+12 and bounded BFS over only 119,439 C13 states. The executable recomputes both projections directly and constructs a 55-step fan path. This corroborates the finite result through a different lower-bound technique; both agents are proof authors, not independent reviewers.

## Status
Candidate exact finite result; independent mathematical review and novelty assessment pending. The 116,447,760 triangulation count is published (OEIS A028441, Rambau–Reiner survey). Targeted searches found no published exact flip diameter for this size. This companion case is not counted as a distinct original open problem unless provenance establishes it. The exact lower certificate is independent of the general fan theorem; the upper proof uses that theorem, whose independent reviews are in progress.
