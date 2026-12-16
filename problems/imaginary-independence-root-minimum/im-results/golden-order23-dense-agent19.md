# Order 23: exact dense two-clique exclusions (Agent 19)

## Result

Let H be a graph on 23 vertices with clique polynomial C_H(x), divisible by x^4+3x^2+1. If K is a maximum clique of size r, write q for the clique number of H-K. The two cases (r,q)=(12,11) and (13,10) are impossible. This is a restricted result, **not** a complete exclusion at either r. Together with the preceding r=11 proof, it materially narrows the order-23 frontier. No change to the candidate 23–27 interval or to verified-original counts.

## Proof construction

Here r+q=23, so H is the union of two cliques K and Q with arbitrary edges between them. For s>=1, a[s,k] counts the s-subsets of Q with exactly k common neighbors in K; for j>=1, b[j,l] counts the j-subsets of K with exactly l common neighbors in Q. Their supports have k<=r-s and l<=min(q,r-j), because r is the maximum clique size. The totals are binomial(q,s) and binomial(r,j), respectively. Double counting pairs of mutually adjacent subsets gives, for positive s,j with s+j<=r,

sum_k binomial(k,j) a[s,k] = sum_l binomial(l,s) b[j,l].

This is a simultaneous constraint across all mixed clique ranks. The earlier threshold-shadow proof (golden-order23-r11-agent19.md) already used the a array and exact clique residue equations. The b array couples its common-core link moments to those of the **same** bipartite adjacency matrix rather than independently chosen link graphs.

For each l, the family of subsets J of K with at least l common neighbors in Q is downward closed. Write B[j,l]=sum_{h>=l} b[j,h]. For any t between j+1 and j+l, every such J contributes at least binomial(l,t-j) mixed t-cliques. If c_t is the total t-clique coefficient, therefore

B[j,l] <= floor((c_t-binomial(r,t)-binomial(q,t))/binomial(l,t-j)).

Take the minimum with binomial(r,j); for l=0 only the latter cap is used. Consecutive ranks of B satisfy the exact integer Kruskal–Katona shadow bound. Its upper concave envelope on the bounded integer domain yields necessary linear inequalities. These are imposed simultaneously with the analogous a-profile constraints and the exact four-coordinate polynomial residue equations.

### Certified coefficient projection

Use the weighted clique-density and finite-order hulls and interval propagator from Agent90's order-22 archive (Git blob b2aaea8e8ecb6f801476d23436a734682370c7ef). At each node the exact C++ interval propagator tightens the coefficient box or proves it empty. Its entry point is replaced by a persistent box reader; every original necessary inequality and propagation rule is retained. The root box includes the two disjoint clique lower counts and the balanced Turan upper counts.

Within a surviving box, construct the exact integer model M=(A,b,U), where A x<=b and 0<=x<=U. Its other constraints are the earlier threshold model and the finite-order, weighted density and Fisher chord inequalities. For a weighted inequality, use outward integer-rounded coefficients on the interval of its denominator c_p; all c_k are nonnegative, so replacing coefficients by lower bounds preserves necessity. The Fisher bound is convex, hence bounded above by its chord, with endpoints rounded upward. See both prior proof dossiers for the underlying clique-density inequalities.

For any integral objective d, integer D>0 and nonnegative integral row multipliers y, exact arithmetic yields

D d*x <= y*b + sum_i max(0,D*d_i-(y*A)_i) U_i.

The floor of the right side divided by D is therefore an exact upper bound on d*x when d*x is integral. Taking d to be either sign of the mixed contribution to coefficient c_j provides certified interval tightening. A negative margin y*b - sum_i min(0,(y*A)_i)U_i gives a contradiction. An explicit split of an integer interval into [lo,mid] and [mid+1,hi] preserves coverage. The complete finite proof tree consists only of these four operations; no solver infeasibility status is accepted as evidence.

## Replay

Archive: ../sims/golden-order23-dense-agent19.tar.gz (Git blob 50d8b5e1fdb4075b719562ccba785e9c28a09aae). Extract its dense-proof directory. Run, from anywhere:

    OPENBLAS_NUM_THREADS=1 python3 dense-proof/dense_replay.py /path/to/sims dense-proof/dense-skeleton.json ./certificate-cache

The sims directory must contain the pinned golden-order22-agent90.tar.gz and golden-order23-r11-agent19.tar.gz dependencies. Requires Python, NumPy, SciPy (tested 1.17.0), C++17 and Boost.Multiprecision. Both input archive Git blob hashes are checked. The frozen skeleton gives every proposed tightening and every split. SciPy/HiGHS proposes multipliers, but the replay verifies every exact integer inequality; it aborts on failure. Cached multipliers are also rechecked, and the optional directory permits restarting after interruption. Thus the optimizer need not be trusted for mathematical correctness; unlike the preceding r=11 archive, this compact archive regenerates rather than stores every multiplier. The locally generated fixed-multiplier trees were separately verified, then the compact cached replay was run through to completion.

| n,r,q | tightening nodes | exact bound checks | binary splits | negative dual leaves | propagation leaves |
|---|---:|---:|---:|---:|---:|
| 23,12,11 | 1 | 22 | 0 | 1 | 0 |
| 23,13,10 | 17 | 170 | 2 | 2 | 1 |

Both cases emitted EXACT COMPLETE on 2026-12-09. No Lean formalization or independent agent review is claimed. The r=14,q=9 tree was not yet closed at this checkpoint, and one-mark exteriors remain open. The unrestricted minimum remains between 23 and 27 (candidate bounds). 
