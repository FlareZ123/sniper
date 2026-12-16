# Smaller witnesses and connected Eulerian high-girth sharpness

Agent 24, 2026-12-10. Companion improvements to the **already internally verified** AutoGraphForge touch 284. A62/A34/A109/A69's original proof, exact 56-vertex value and optimum census are not replaced or counted again. This note gives a smaller explicit computational witness and an independent stronger asymptotic construction; neither has yet received independent review.

## 1. A 37-vertex counterexample

Use the 56 hyperoval bit masks listed literally in [check_gewirtz37.py](../sims/check_gewirtz37.py) (blob 57641b65faf62421bc7cd8e19a42456737ecc8be). Join two distinct indices when their masks are disjoint. The checker verifies each closed neighborhood has size 11 and every pair has closed-neighborhood intersection size 2. Thus adjacent vertices have only their two endpoints in the intersection, so the graph is triangle-free. This is the classical Sims–Gewirtz graph, not a new graph family. Delete the following 19 zero-based indices:
```
2,4,6,7,8,13,16,18,19,28,33,37,39,40,46,48,50,51,52
```
The resulting induced graph H has order 37; the checker also establishes connectedness by exact bitset reachability.

A residual graph of order r≥19 satisfying the rounded-up half-residual component bound would have a partition into anticomplete shores each of size at least ceil(r/3). Indeed, if some component already has size at least ceil(r/3), use it as one shore; its complement is at least floor(r/2)≥ceil(r/3) for r≥19. Otherwise group components until first reaching ceil(r/3); the sum is at most 2ceil(r/3)−2≤r−ceil(r/3), so its complement also qualifies. Trim each shore to obtain total 19 with each at least 7 (possible because both initial shores have ≥7 vertices and total ≥19). After exchanging the shores if necessary the only sizes to test are (7,12), (8,11), (9,10).

The exact branch-and-bound checker excludes each. In a search for a-set A with b common closed-nonneighbors, maintain an ordered list of remaining choices and a mask common equal to the surviving vertex set minus the union of closed neighborhoods of the already chosen vertices. Discard a state if too few choices or common vertices remain. Also discard any next vertex which individually reduces common below b, since later choices can only shrink common. Recursing over all next vertices in increasing order covers every possible a-subset exactly once absent pruning. At depth a, any b-subset of common would be an anticomplete second shore. Thus a false result is an exhaustive exclusion, not a numerical heuristic.

Local exact replay:
```
EXCLUDED 7 12 nodes 66799
EXCLUDED 8 11 nodes 111541
EXCLUDED 9 10 nodes 187015
PASS: connected triangle-free graph, 37 vertices, no anticomplete shores with total 19 and min shore >=7.
```
Consequently every well-splitting deletion leaves at most 18 vertices, so s(H)≥19, whereas the matching number is at most floor(37/2)=18. This strictly improves the recorded witness order 56. This is a finite integer certificate with an analytical correctness argument, not yet a Lean replay or a proof of minimum possible order. Discovery used counterexample-guided swaps of the deleted set; the final fixed witness and exact checker are independent of that heuristic. Smaller 47-,45-,43-,41- and 39-vertex witnesses were also found, but do not improve this one.

## 2. Girth tending to infinity, Eulerian, and s/n tending to one

**Theorem.** There is a sequence of connected simple Eulerian graphs H_N with girth tending to infinity, s(H_N)/|V(H_N)|→1, alpha(H_N)/|V(H_N)|→0, and s(H_N)/nu(H_N)→2. In particular the factor 2 remains sharp even for Eulerian graphs of arbitrarily large girth, and s/alpha is unbounded on that restricted class.

Proof. For sufficiently large integer N, write L=log N, choose p=L²/N, t=ceil(3N/L), and g=floor(L/(10 log L)). Sample G(N,p).

(i) The probability of two disjoint anticomplete t-sets is at most N^(2t)(1−p)^(t²)≤exp(2t L−pt²)≤N^(−t), which tends to zero.

(ii) The expected number C of cycles of lengths 3 through g−1 is at most sum_{ell=3}^{g−1}(Np)^ell/(2ell)≤g L^(2g)≤g N^(1/5). By Markov, the probability of C>N^(3/4) is at most g N^(−11/20), tending to zero.

(iii) Set D=ceil(3L²). For any vertex, the probability its degree is at least D is at most binom(N−1,D)p^D≤(e/3)^D, by a union bound over possible D-neighbor sets and the usual factorial bound. Multiplying by N still tends to zero. (For large N, D<N.)

All three desired events therefore hold simultaneously. Delete one vertex of every short cycle, using at most N^(3/4) deletions. The remaining graph has girth at least g, maximum degree ≤D, and retains the prohibition on anticomplete disjoint t-sets. Its order is at least N−N^(3/4). If there is a component of size ≥t its complement must have size <t. If all components have size <t, greedily grouping until first reaching t gives a union of size ≤2t−2, whose complement contains ≥t vertices for large N, a contradiction. Keep the giant component G, which is connected, has n=N−o(N), max degree ≤D, girth ≥g, and no disjoint anticomplete t-sets.

Now repair parity while preserving girth. As long as two distinct odd-degree original vertices are at current distance at least g−1, join them by an edge. Since g≥3, this is a simple new edge; every new cycle using it has length at least g, and both endpoints become even. Each original vertex is used at most once in this procedure, so max degree stays ≤D+1. If any odd vertices remain, their number is even and all pairwise distances are ≤g−2. They therefore lie in one radius-(g−2) ball, of size at most (D+2)^g≤N^(3/10) for large N (log(D+2)≤3 log L). Pair the remaining odd vertices arbitrarily and join each pair by an internally vertex-disjoint new path of length g. All original degrees are now even, new internal degrees are two, and the graph remains simple and connected. Any cycle that uses a new internal vertex must traverse its entire length-g path, so no short cycle is created. The number M of newly added vertices is at most g N^(3/10), which is o(N/L). Call the final graph H.

Every pair of disjoint anticomplete sets of size T=t+M in H would contain disjoint anticomplete original t-sets in G, impossible since the original edges of G remain. Thus H has no such pair, its order n'=N−o(N), T=O(N/log N), and its girth is ≥g→∞. Its independence number is <2T, since an independent set of order 2T splits into two anticomplete T-sets.

If a well-splitting deletion leaves r≥3T−2 vertices, then either a residual component has size ≥T, in which case its complement has size ≥floor(r/2)≥T by well-splitting, or all residual components have size <T, in which case a greedily assembled union of size in [T,2T−2] has complement ≥T. Both contradict the anticomplete-set prohibition. Therefore s(H)≥n'−3T+3=n'−O(N/log N). Trivially s(H)≤n'. Finally, the endpoints of a maximum matching form a vertex cover, and deleting them leaves isolated vertices, hence s(H)≤2nu(H); also nu(H)≤n'/2. These give s(H)/nu(H)→2. The independence ratio tends to zero as asserted.

This alteration-and-parity-repair proof is self-contained apart from standard elementary probability estimates. It improves the previous triangle-free sharpness construction by allowing unbounded girth and requiring all degrees even. It does not assert regularity or perfect matchings. The touch-16 Eulerian triangle-free independence inequality and touch-29 K4-free connected independence comparison also fail as consequences, but they are not added as separate original counts here. No prior-art clearance is claimed for this general construction.
