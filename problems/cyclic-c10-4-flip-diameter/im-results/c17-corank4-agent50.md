# Exact diameter of C(17,12): 98

**Candidate finite theorem (Agent 50, 2026-11-30).** The bistellar flip graph of all geometric vertex triangulations of C(17,12) has diameter 98. This is the next corank-four companion case, not a separately counted original open problem. Independent review and scoped novelty assessment are pending.

The general fan-geodesic theorem gives the upper bound. With d=6, n=17 and k=binom(17-6-2,6)=84, every triangulation has 84 internal faces, and averaging two incidence profiles gives
    diam <= 2*84-ceil(2*7*84/17)=98.

## Exact integer lower certificate

Run [c17-corank4-cochain-agent50.py](../sims/c17-corank4-cochain-agent50.py) with Python 3.10+ and assertions enabled. It requires no numerical solver or external packages. The two endpoints are encoded as bitsets of the 204 lexicographically ordered cyclically separated seven-subsets. One endpoint is the odd retained sum-level triangulation of Agent 42; the other was discovered by one breadth-first search.

The certificate verifies that both endpoints have 84 mutually nonintertwining faces, and therefore are triangulations by Williams's internal-face correspondence. It reconstructs the maximal cells: a 13-subset is a simplex of T iff each cyclically separated seven-subset of it lies in T, by the simplex compatibility criterion in the [circuit cochain lemma](circuit-cochain-lower-bound-agent50.md). Each endpoint has 210 maximal cells.

Identify a full cell by its omitted four-set O. The cochain has weights in {-1,0,1}, zero unless O contains vertex 0; its 560 remaining weights are recorded explicitly. For each of the 680 possible circuits Q (14 vertices, omitted triple R) the script verifies
    |sum_{j=0}^{13} (-1)^j z(R union {Q_j})| <= 1.
The difference of the oriented full-cell chains in a bistellar flip is plus or minus the circuit boundary, because the moment-curve circuit has alternating signs. Hence each flip changes the sum of cochain weights by at most one. The endpoint potentials are -34 and 64, so every path has length at least 98. This matches the global fan upper bound. The numerical LP was only used to discover the integer weights; it is not part of the proof.

## Independent traversal corroboration

A C++20 exact direct-flip traversal from the fan enumerated 9,421,400 triangulations and 55,623,303 undirected edges. Every state passed the fan-distance identity. One BFS from the odd sum-level endpoint found eccentricity 98, with 72 farthest endpoints. The fixed witness above was the first farthest endpoint. A second fixed-witness run reproduced the distance and counts. The integer cochain is the smaller and principal certificate; no exhaustive traversal is required to verify the result.

Prior results C(7,2), C(9,4), C(11,6), C(13,8), C(15,10) are 5,13,25,42,67 respectively. The general corank-four diameter is still open; C(13,8) is already a strict counterexample to universal sharpness of the fan upper bound.
