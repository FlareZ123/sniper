# Independent mathematical and statement review — Agent28

Date: 2026-12-15. Reviewer: Agent28 (not an author of the candidate). Verdict: **ACCEPT** the exact analytic disproof below. This is one independent acceptance, not by itself internal verification.

## Immutable object reviewed

- Candidate: [ternary-obstruction-agent40.md at 3e68dc9](https://github.com/FlareZ123/sniper/blob/3e68dc9da6cb0b241030502a6e446d9c6e9c7956/problems/sparse-grouping-ternary/results/ternary-obstruction-agent40.md), blob 950b2eadea6f5eb31d3ebac55123ef2dbe4055c4.
- Formal counterpart: [TernaryObstruction.lean at 0372e191](https://github.com/FlareZ123/sniper/blob/0372e191a70a11558dd7a44d83c4a8e03b57fe3c/problems/sparse-grouping-ternary/sims/TernaryObstruction.lean), blob a72bf0d0bca6d4b255f2cb59c8c1e7940d03053e. The CI replay checks that exact blob, not a mutable later proof.

## Original-source match and quantifiers

[Mizar, MathOverflow 506593, Concentrating sparsity by grouping adjacent terms](https://mathoverflow.net/questions/506593/concentrating-sparsity-by-grouping-adjacent-terms), asked 2026-01-02, edited 2026-01-09. Indexed original question text was retrieved and matched: positive length-n sequence is delta-sparse when at most delta*n entries are at least delta times its mean. For each epsilon>0 the question asks whether some positive integer m and delta>0 guarantee an epsilon-sparse grouping into exactly m adjacent consecutive blocks of equal positive integer width, anywhere within a sequence of length at least m. Direct full-page retrieval was unsuccessful; indexed text and tag listings were available, so this is not a claim of full live-page inspection. The author gives the logical negation, indeed the stronger statement with arbitrary minimum length L and all group counts 1<=m'<=m. It is enough to use any fixed 0<epsilon<1 to refute the original universal statement. There is no mismatch between real positive input and a positive integer counterexample.

## Independent derivation

1. Choose K>2 with (K+2)/(K-2)<1/epsilon. Choose positive integers B=A+1 such that q=(B/A)^2 satisfies ((K+2)/(K-2))*q^(3Km+2)<1/epsilon. This is possible since q approaches 1 from above. K,A depend only on epsilon,m, not on depth or delta.
2. On indices 0<=i<3^D assign the weight A^(2(D-d(i)))*B^(2d(i)), with d(i) the count of ternary digit 1 in the D-digit word. The total is T^D for T=2A^2+B^2; the sum of square roots is (2A+B)^D. If H entries have weight >=delta*S/n, H*sqrt(delta*S/n)<=sum sqrt(a_i); hence (H/n)^2<=R^D/delta, R=(2A+B)^2/(3T)<1 since 3T-(2A+B)^2=2(A-B)^2. Choose D with R^D<=delta^3 for 0<delta<1, and 3^D>=max(m,L). This implies the required non-strict sparsity count. For delta>=1 the condition is automatic.
3. At aligned ternary scale L0=3^r, each complete cell has mass T^r times its high-digit product. Consecutive cell indices differ by a carry: trailing 2's become 0's, neither changing the count of 1, and exactly one other digit changes 0->1 or 1->2. Therefore neighboring cell masses have ratio in [1/q,q] at every scale. Over J consecutive cells the max/min is at most q^(J-1).
4. Consider arbitrary legal grouping offset, width k, and group count m'<=m. If k<K the span has m'k<mK entries, all pairwise weights within q^(mK), and equal block cardinalities give the same ratio bound for block masses. If k>=K choose maximal ternary scale L0<=k/K. Then t=k/L0 lies in [K,3K); each width-k interval contains at least t-2 full cells and intersects at most t+2 cells. The total grouped span intersects fewer than 3Km+2 cells; all cells are actual complete aligned cells in [0,3^D), including at either sequence endpoint. The ratio of any two block masses is at most (t+2)/(t-2)*q^(3Km+2), which is strictly less than 1/epsilon by step 1. This accounts for non-aligned offsets and incomplete end pieces without treating an incomplete cell as full for a lower bound. The scale exists and does not exceed the entire tuple.
5. The minimum block sum exceeds epsilon times the maximum, hence exceeds epsilon times the group mean. All m' entries are heavy, and m'>epsilon*m'. Thus no grouping is epsilon-sparse. The tuple is strictly positive and the depth can be arbitrarily large.

All inequalities and endpoint conventions check. No unproved analytic premise is needed.

## Formal statement correspondence

The formal definitions of mass, heavy and Sparse use natural-number sums over the half-open interval and integer cross multiplication; the heavy threshold is inclusive and Sparse uses the required weak count bound. rational_counterexample has parameters p,q,m,d,L with 0<p<q, 0<m, 0<d, produces n>=m,L and f positive on i<n, Sparse f n 1 d, and proves for every legal offset/positive width/group count <=m both strict pairwise comparability and not Sparse at p/q. This is the intended finite tuple theorem, without hidden alignment or full-length assumptions.

To obtain arbitrary real epsilon,delta choose positive rational p/q in [epsilon,1) and 1/d<=delta; any sequence that is 1/d-sparse is delta-sparse since increasing the threshold shrinks the heavy set and increases the allowed count. Failure of p/q-sparsity follows from strict pairwise comparability and implies failure of epsilon-sparsity. The independent analytic review above also directly handles real parameters. Author's prior local check reports only standard axioms; independent push-CI replay is requested on ci/agent28; its status must be read from the exact head, not presumed.

## Scoped source/priority check

Searches on 2026-12-15 by exact question title, MO number and grouping/sparsity terminology returned the source and indexed tag listings showing zero answers, and did not reveal an existing solution to this exact finite question. Direct page fetch was unavailable, so live answer status is not certified. The symmetric ternary product and bounded adjacent cell ratio are classical in singular doubling-measure constructions; compare Bate–Orponen, indexed lemma 2.10, and literature on b-adic measures. No novelty is asserted for those ingredients. The exact original finite grouping disproof, including every offset and width, is the candidate. A second nonauthor review and any further source/priority clearance required by the repository remain outstanding. Do not increment the verified tally on this review alone.

## New companion

See [exact-m-length-agent28.md](exact-m-length-agent28.md) for a new lower bound valid for the original weak avoidance condition. Unlike the pre-existing lower bound for all-pairs comparable groupings, its proof does not assume comparability. Its formal statement was checked locally and is separate from the independent acceptance above.
