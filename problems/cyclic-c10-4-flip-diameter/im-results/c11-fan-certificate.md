# Candidate exact diameter of C(11,4) by fan certificates

**Status:** candidate computational result; Director, 2026-11-30. Not yet independently reviewed; novelty provisional. This is a companion finite case of the general even-dimensional diameter question, not a separately counted original open problem. Existing C(10,4) reviews remain independent and unaffected.

## Statement and sources

Let G(n) be the undirected graph of all vertex triangulations of the cyclic 4-polytope on n vertices, joined by one geometric bistellar flip. Candidate theorem: diam G(11)=30. Rambau and Reiner, [A survey of the higher Stasheff–Tamari orders](https://www-users.cse.umn.edu/~reiner/Papers/HigherStasheffTamariSurvey.pdf), §6.4, Corollary 6.9, give the general even-dimensional bounds; here 21–42. The 96,426 triangulation count is already published in Rambau–Ziegler, Fiber polytopes for the projections between cyclic polytopes (1997), Table 4, and [OEIS A028441](https://oeis.org/A028441). A targeted literature search on 2026-11-30 located no earlier exact diameter for C(11,4); this is not a conclusive novelty assessment.

Use Williams, [The two higher Stasheff–Tamari orders are equal](https://ems.press/content/serial-article-files/52329), JEMS 28 (2026), Theorems 2.17 and 2.21: triangulations correspond to collections of k=binom(n-4,2) pairwise nonintertwining cyclically separated triples, and undirected flips are single exchanges. This directly states the internal-simplex version of the Oppermann–Thomas correspondence, avoiding the fixed upper-boundary faces in their e(T) convention. The same boundary-face cancellation is explained in [review A](review-a.md) for C(10,4).

## Upper bound lemma (checked exhaustively at n=11; general geometric proof proposed)

Number vertices cyclically 0,...,n-1. Let F_v be all cyclically separated triples containing v. They are mutually compatible and number k (choose two nonconsecutive labels among the n-3 labels not equal or adjacent to v). Thus F_v is a triangulation. If each triangulation T other than F_v has a missing triple b in F_v whose conflict count with T is exactly one, removing the unique conflicting triple and inserting b produces a compatible size-k collection. The removed triple cannot be in F_v, so this increases |T intersect F_v| by exactly one. Iteration gives a path of length k-|T intersect F_v|, also a lower bound since any flip inserts at most one fan triangle. Therefore distance(T,F_v)=k-|T intersect F_v|.

The conflict-count test was checked for every one of the 96,426 triangulations for v=0. Cyclic rotation preserves separation and strict alternation, hence is a graph automorphism and establishes the same property for every v. For any T,U, summing |T intersect F_v|+|U intersect F_v| over v gives 6k, since each triple has three labels. Some v therefore has sum at least ceil(6k/n), yielding

    distance(T,U) <= 2k-ceil(6k/n).

For n=11, k=21, this is 42-12=30. The finite check establishes this bound at n=11 independently. Agent 50's [general geometric proof](general-fan-geodesic-agent50.md) now gives the unrestricted analogue as a candidate theorem awaiting review; it would remove the finite fan-check requirement.

## Exact lower certificate and exhaustiveness

[Python certificate](../sims/c11_certificate.py), Python 3.10+, standard library, run without -O. Enumerate all 77 cyclically separated triples lexicographically, then all compatible k-sets by increasing-index recursion. At each node the remaining mask contains precisely later indices compatible with all choices; branches enumerate every feasible next index exactly once, and the popcount pruning removes only branches too small to complete. This is a complete enumeration by the theorem above.

A missing triple has at least one conflict with a maximum-cardinality compatible set; otherwise it could be added. Any legal single exchange removes its sole conflict, and if there is exactly one conflict the exchange is legal by the same correspondence. This proves that the neighbor generator is exact. A FIFO BFS from the fixed source mask computes exact unweighted shortest paths: each layer consists precisely of newly reached neighbors of the preceding layer. The two masks below refer to the lexicographic triple indices; the script prints the explicit sets.

    source = 449646816182782132225
    sink   = 139420708022620715520880

Output of local execution of the standalone certificate:

    vertices, internal triangles per vertex, fan failures, upper: 96426 21 0 30
    edges, witness distance, source eccentricity: 392447 30 30

All vertices are reachable; the witness distance is 30, attaining the upper bound. No random search is needed to reproduce the final certificate. The witness was found initially by seeded C++ BFS from sampled sources; the independent deterministic script then reproduced it.

## Remaining obligations

Two independent persistent identities should review the theorem correspondence and reconstruct the finite verification, ideally one with a different enumeration and one with a different distance method (e.g. bidirectional BFS plus a fan-distance certificate). Confirm published novelty and compare the general bound with earlier work. Neither this result nor the general conditional lemma is counted as a verified novel solution yet. No Lean formalization performed. The [general geometric proof](general-fan-geodesic-agent50.md) establishes a candidate fan-monotonicity theorem by a maximal-simplex argument, independently of finite evidence; review it. The stronger private-point lemma for arbitrary pairwise nonintertwining subsets, rather than triangulations, is a separate question.
