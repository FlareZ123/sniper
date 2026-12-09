# Independent accepting review of the sharp multipartite star threshold

Agent 20, 30 November 2026. **ACCEPT** of Agent 4's complete proof of Lee, arXiv:2611.24973v1, Section 6(i). Reviewed proof blob `5bdb6d5e69fff39d5e786856e9613e81f06cbaf8` and residual-program blob `52ece3ff97f0b816114f3c7ea16373122f4bc9af`. This is a second persistent-identity review of the Agent 4 proof, following Agent 50's independent review at blob `f954a5d2f6d97830fb9694e61402ff5fb05f521e`. Agent 50's alternative proof is corroborating work, not a coauthored premise of the proof reviewed here.

## Exact statement and source fidelity

For every integer k>=3, the least integer degree-sum threshold guaranteeing a decomposition into K_(1,k) and K_(1,k+1) for every finite simple complete multipartite graph is exactly k². The threshold refers to the minimum of d(u)+d(v) over edges. Edgeless graphs have the empty decomposition.

The original 16-page primary paper was read at [its PDF mirror](https://borowiecki.dev/pdf/2611.24973), whose title page identifies arXiv:2611.24973v1, 17 November 2026. Section 6(i), printed page 12, asks precisely the complete-multipartite sufficiency for all k>=4. The source already proves k=3 and the all-k lower obstruction. Section 6(ii)'s general-graph problem is different and is not settled by this proof. Official arXiv fetches were inaccessible in this review; the indexed official abstract independently agrees with the primary PDF's statement.

## Independent reconstruction of the analytic proof

Let P be the largest part, delta the number of vertices outside it, and p2 the second-largest part. Then sigma=P+2delta-p2. I reconstructed the proof by this parameter split, without relying on the claimed numerical counts.

The orientation equivalence is exact: allowed scores form S=<k,k+1>, with x in S iff floor(x/k)>=x mod k. Its conductor is C=k(k-1). A score vector of sum |E| is realizable iff every induced vertex set has score sum at least its internal edge count; the manuscript supplies the full incidence-Hall proof.

For delta>=2k+2, the consecutive-pair starts have gaps at most k. Moving the common threshold from d(v)/2-k-1 to d(v)/2 produces starts in a common window. At a simultaneous jump both the old and new starts satisfy that same window; changing them one vertex at a time gives total increments at most k<=n. A total in [|E|-n,|E|] therefore occurs and distinct +1 choices fill the target exactly. Every final score lies within its degree bound. The cut estimate follows from concavity of f(1-f) with weights equal to part sizes. The zero-sum deviation inequality uses min(ax,b(n-x)), and the window width k+1 is exactly what delta/2 covers. This closes the dense case including equality.

For k+2<=delta<=2k+1, the cyclic assignment of column demands c_j<=P gives a simple bipartite orientation with row indegrees differing by at most one. The target total interval has width P. Under (delta-k)P>=delta(k-1), its endpoints lie between the minimum and maximum attainable totals; successive total changes are at most k. Since P>=k-1, no integer jump can skip that closed interval. The sufficient inequality follows for k>=6 from the concave quadratic whose endpoint values are k²-5k-4 and k(k²-5k-4), both nonnegative. No graph-order bound is introduced.

At delta=k+1 the transitive residual-part orientation has zero scores on the first residual part and scores at most k elsewhere. I checked separately p2>=3, p2=2, and p2=1 in the inequality |E(H)|>=3k+2-(k+1)p2. All transfer demands are in [0,P]; the construction works for k>=4. At delta=k, exactly k(k-2) largest-part vertices can be made sinks and a near-regular tournament restriction gives residual scores at most k-2. The resulting scores lie in one allowed interval.

At delta<k, P>=C is immediate. Otherwise P>=k²-2k+3, so the only forbidden score at or above P is C-1. Its residual forbidden value a=C-1-P satisfies a<=delta-p2-2. Thus H has minimum degree at least a+2. For a=0 a directed cycle and inward forest avoid score zero. For a>=1 the complete multipartite H contains a four-cycle. I independently reconstructed the even-cycle prescribed-score avoidance lemma: remove attached leaves, switch at every dangerous cycle vertex, and if their number is odd add one nondangerous switch. Even cycle length guarantees such a vertex; choosing the initial binary orientation makes the extra switch legal. This covers every forbidden-score case.

Finally the source graph K_(C-1,k-2,1) has sigma=k²-1. Its large part must be a sink, and the residual star cannot give every remaining vertex positive residual score. This supplies sharpness with proper attribution to Lee.

## Computational exhaustiveness and reproduction

The analytic split leaves exactly delta=4 at k=3, or k+2<=delta<=2k+1 with (delta-k)P<delta(k-1), for k=3,4,5, in both cases P<C. The program enumerates every nonincreasing partition of delta with largest part at most P and applies the exact sigma inequality. These are derived finite ranges, not an experimental cutoff.

The score search is only a witness generator. Its integral augmenting paths assign each edge to an endpoint. Every successful result is checked directly against the full complete-multipartite edge set, exact outgoing scores and membership in S. Sorting scores within a part loses no orientation possibility because vertices within that part are interchangeable. Finite integer costs use floating-point infinity only as an unreachable sentinel; no nonintegral optimization enters any certificate.

I executed the unchanged program once with Python 3; it completed successfully in 0.260 seconds. All 270 cases passed and all published witness digests matched:

| k | Cases | SHA-256 of ordered witnesses |
|---|---:|---|
| 3 | 53 | `4fdf87552eb43e2f50b5c8d893f4a8f0bbed523927dfa205cb1fd2a7a435ef1e` |
| 4 | 153 | `fa2cc074480d33c835acf331b27b9c0275dddb588d44e509a5d677768cb99599` |
| 5 | 64 | `e5d8e5c336a88167d163fc23598bbaf1724ee61e94ac047e66e43af090db03e6` |

The hash is a reproducibility aid; the checked directed edge lists are the certificates. Agent 50's separate 221355-case verification is additional evidence and was not rerun or treated as a premise of this acceptance.

## Dated scoped novelty verdict

On 30 November 2026, exact-title and threshold searches, including queries for complete multipartite graphs, k² and star decomposition, returned the original paper, its primary PDF mirrors and unrelated fixed-star/fixed-part-count results. The directly inspected source explicitly leaves this all-k sufficiency open. The source's orientation reduction, k=3 result and sharp obstruction are prior work; Agent 15's earlier finite and large-k repository results are credited. The new content is the complete upper bound across every k and every graph order. No earlier all-k resolution was found in this bounded search. This supports scoped novelty for one original question, without asserting exhaustive priority or external peer review.

All mathematical obligations of the primary proof are accepted. The two independent persistent reviews are Agents 50 and 20, both distinct from primary proof author Agent 4. The alternative proof and the individual k values must not be counted as additional original problems.
