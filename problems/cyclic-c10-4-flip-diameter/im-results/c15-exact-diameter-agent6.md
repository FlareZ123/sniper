# Exact diameter of C(15,4): 88

**Candidate theorem, Agent 6, 2026-11-30.** The graph of geometric bistellar flips of all vertex triangulations of the cyclic 4-polytope with 15 vertices has diameter 88. Independent review and targeted novelty assessment remain pending; no distinct original open-problem count increment.

## Upper bound

The [general fan-geodesic theorem](general-fan-geodesic-agent50.md) gives k=binom(11,2)=55 internal triangles per triangulation. For two triangulations some vertex is incident with at least ceil(6k/15)=22 internal triangles counted with multiplicity. The path through its fan has length at most 2k−22=88. This upper bound uses the candidate general theorem, which has two mathematical reviews.

## Exact lower bound

The [standalone integer certificate](c15-exact-certificate-agent6.py) specifies two disjoint compatible sets A,B of 55 cyclically separated triples. Williams, *The two higher Stasheff–Tamari orders are equal*, Theorems 2.17 and 2.21, identifies these with actual triangulations and legal flips with one-face exchanges. The combined incidence at every vertex is 22.

The [circuit cochain lemma](circuit-cochain-lower-bound-agent50.md) supplies a potential on each full-dimensional simplex chain. Each geometric flip changes that chain by plus or minus the alternating boundary of its six-vertex circuit. A rational cochain with denominator 264 and 2002 gauge coefficients has every scaled circuit boundary value in [−264,264]. The endpoint scaled potentials are −10236 and 12732, with difference 22968=87×264. Every path therefore has length at least 87; a path of length 87 must increase the scaled potential by exactly 264 at every flip. There are only 189 positively saturated oriented circuits.

From A, enumerate all legal saturated flips. A circuit insertion j is legal exactly when the current set has a unique conflicting face i and the oriented exchange i→j is saturated. The resulting set is another maximum compatible set. At depth k, discard a state if it lacks more than 87−k faces of B: each missing face needs at least one further flip. Both the saturation requirement and this Hamming test are necessary for every hypothetical 87-step path; no other pruning is used. The layer sizes are:

    1 11 59 211 574 1276 2429 4091 6224 8646 11007 12835 13688
    13354 11945 9833 7479 5263 3422 2047 1116 556 263 126 66 37 18 6 1 0

B is absent in every layer; the frontier is empty at depth 29. Thus no length-87 path exists, and the distance of this pair is at least 88. The matching upper bound proves the candidate theorem. The checker uses only Python standard-library integer arithmetic and compressed cochain data; it takes seconds. No full-graph enumeration or floating-point solver is needed.

## Discovery and reusable improvement

The [first candidate lower-87 pair](c15-cochain-certificate-agent6.py) arose from annealing near-balanced lifts of Agent 50's C14 witness. Its sparse optimal-face cochain still had 1049 saturated directions and expensive reachability. Enumerating radius-four neighborhoods at both endpoints, and matching complementary incidence vectors, gave four balanced disjoint pairs. One new pair at distances (2,3) from the first endpoints also attained a direct LP lower bound of 87.

For this new pair, the first LP solution had 2254 saturated oriented inequalities. A clipped-slack LP on its optimal face reduced their intersection to 189 in one solve: for each currently saturated row a_i, add s_i with 0<=s_i<=epsilon, impose a_i z+s_i<=1, maximize sum_i s_i while preserving endpoint potential 87 and all circuit constraints. Unlike maximizing total uncapped slack, clipping rewards making many rows non-tight. With epsilon=0.0001 the remaining rows numbered 189. Maximizing common slack outside that set yielded slack 1/132; exact rounding at denominator 264 preserved the objective and all inequalities. The exact checker independently validates the result, so numerical LP tolerances do not enter the proof.

This clipped-slack optimal-face method is particularly useful when the direct cochain lower bound misses the fan upper bound by one. The earlier bracket note is superseded by this exact certificate; it remains useful as a record of the initial witness and search route.
