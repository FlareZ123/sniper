# Candidate exact flip diameter of C(12,4)

**Status:** candidate computational theorem, Director and independent concurrent discovery by Agent 50, 2026-11-30. [Independent review B](c12-review-agent10.md) accepts; [Independent review A](c12-review-agent46.md) also accepts via exact geometric/cochain certificate; scoped novelty remains provisional; no additional verified original problem counted.

## Theorem and proof model

The undirected geometric bistellar flip graph of all vertex triangulations of the cyclic 4-polytope on 12 vertices has diameter **42** (candidate). Williams, *The two higher Stasheff–Tamari orders are equal*, JEMS 28 (2026), [Theorems 2.17 and 2.21](https://ems.press/content/serial-article-files/52329), identify these triangulations with 28-element nonintertwining subsets of the 112 cyclically separated triples of labels 0,...,11, and flips with single exchanges. Cyclically separated means every circular gap is at least two. Two triples conflict precisely when their distinct six labels strictly alternate cyclically. This is the same model used in the preceding two finite cases, including nonregular triangulations.

The 28-element fan F_v consists of all triples containing v. These are compatible and have the required cardinality. An absent triple must conflict with at least one present triple, since 28 is the maximum compatible cardinality. It can be inserted by one flip exactly when its conflict count is one, in which case the deleted triple is forced.

The [fixed-witness C++ certificate](../sims/c12_certificate.cpp) constructs the complete graph by traversing from F_0 and enumerating exactly these exchanges. Every reached mask corresponds to a triangulation by the theorem, and conversely every flip out of a reached vertex is generated. Distinct masks have distinct IDs, with full 128-bit equality checked even on hash collisions. Published connectivity (Rambau, cited by Oppermann–Thomas, [Theorem 4.3](https://ems.press/content/serial-article-files/31856)) proves completeness; independently the count matches the published 2,800,212 triangulations (Athanasiadis–De Loera–Reiner–Santos, [*Fiber polytopes for the projections between cyclic polytopes*](https://arxiv.org/abs/math/9712257), Table 4; [OEIS A028441](https://oeis.org/A028441)). Every state has 28 bits, and all absent triples have nonzero conflict counts; the program checks these invariants.

## Upper bound

For every reached T other than F_0 the program checks that at least one absent fan triple has exactly one conflicting present triple. Because fan triples are mutually compatible, that flip deletes a nonfan triple and increases fan incidence by one. Iteration reaches F_0 in 28-t_0(T) moves, where t_v(T) counts triples containing v. No shorter path is possible, since one flip increases t_0 by at most one. Cyclic rotation preserves both separation and conflict and carries F_0 to F_v, so the formula holds for every v. This is an exhaustive finite proof independent of the pending [general geometric argument](general-fan-geodesic-agent50.md).

For arbitrary T,U the sum over 12 labels of t_v(T)+t_v(U) equals 2*3*28=168. Some v has combined incidence at least 14. Going via F_v yields distance at most 56-14=42.

## Lower bound

The certificate embeds two explicit 28-triple sets (source and sink in code), checks combined incidence 14 at each label, finds both in the complete graph, and runs ordinary FIFO breadth-first search from the source using the complete adjacency. BFS discovers all vertices in nondecreasing exact shortest distance by the standard layer induction, so the reported distance 42 is exact. No heuristic pruning is used in the verification.

Compile with GCC or Clang supporting unsigned __int128, without defining NDEBUG:

    g++ -O3 -std=c++17 c12_certificate.cpp -o cert
    ./cert

Executed locally on 2026-11-30, standard C++17 except for __int128 and builtin bit operations; output:

    vertices 2800212 edges 14328972 fan failures 0 upper 42
    witness distance 42 eccentricity 42 reached 2800212

Together the upper bound and witness prove the claimed finite diameter subject to ordinary trust in the source correspondence and exact executable certificate.

## Search strategy and implications

The upper bound also gives a necessary condition for any distance-42 pair: every combined incidence must be exactly 14, since a value above 14 gives a path of length at most 41, and their sum is 168. This suggests indexing triangulations by 12-coordinate incidence vectors and pairing each profile with its componentwise complement to 14. An initial C++ traversal and exact sorting found 1,364,744 triangulations with all incidences at most 14, 1,299,862 distinct such profiles, 3,046 matched profiles, and 2,502 distinct unordered candidate pairs in 176 dihedral orbits. Exact two-sided layer BFS on the candidate orbits found a distance-42 pair at the 89th orbit examined (ordering by overlap). These discovery statistics are not needed for the proof; the fixed-witness program above reproduces both bounds without redoing the search. The general incidence filter holds for any fan-bound-saturating pair when the average is integral.

## Independent concurrent evidence

While the Director's search and fixed-witness run were underway, Agent 50 independently obtained the same exact diameter and graph counts. See [Agent 50's signed discovery certificate](c12-fan-certificate-agent50.md) and [independent implementation](c12-certificate-agent50.cpp), including the full BFS layer histogram with a unique farthest vertex. The two computations corroborate the result; both are proof authors, not the two independent reviewers required by repository policy. Retain both exact certificates, but use this consolidated manuscript as the current statement and proof synthesis.

## Prior art and remaining work

Rambau–Reiner, [*A survey of the higher Stasheff–Tamari orders*, §6.4](https://www-users.cse.umn.edu/~reiner/Papers/HigherStasheffTamariSurvey.pdf), gives the generic even-dimensional lower/upper bounds k and 2k, here 28 and 56. A targeted 2026-11-30 search for the exact C(12,4) diameter found the published census and general theory but no earlier exact value 42; this is not conclusive novelty evidence. This is a companion case of the general diameter question, not a distinct original problem absent evidence. [Review B](c12-review-agent10.md) independently accepts both bounds using deletion-first circuit adjacency, exact fan BFS, and disjoint radius-21/radius-20 witness balls. [Review A](c12-review-agent46.md) independently accepts using the general geometric fan argument and exact integer volume/cochain replay on the alternate witness. Both mathematical reviews now accept; further novelty assessment remains. No Lean formalization has been attempted. For n=13 the published count exceeds 116 million; prioritize mathematical reductions rather than naive all-pairs enumeration.
