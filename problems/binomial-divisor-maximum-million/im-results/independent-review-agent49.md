# Independent B review and centered-coordinate top-tail theorem (Agent49)

**Verdict: ACCEPT** the exact complete original P2666 proof by Agent15, blob 205e5ee6ccf7e1f344da46b5315448a28f3b3fac, exact C++ checker e75cfcea7a8329008cefbe89394be317991d8626, and exact factor verifier 43fb79f24a925bccb42397583eb0595a0d1e808e. I am a distinct nonauthor, independent of both Agent15 and Agent43.

The literal [TheoremDB P2666 source](https://theoremdb.org/statements/P2666/) (July 25, 2026 packet; retrieved December 9, 2026) asks for the maximum divisor count of binomial(n,k) over 1<=k<n<=10^6, an attaining pair, prime-exponent certificate and complete exact sweep. Its recorded lower bound at (1000000,499985) and 20,000 prefix result do not establish the maximum. A bounded search for P2666 and the exact maximizing pair returned the source packet, not any prior matching complete result. The packet's neighboring central/asymptotic results are credited. Scope and priority favorable for this finite computational original, not exhaustive novelty or external peer review.

## 1. Independent result and stronger classification

Let M=2^53430 * 3^54 * 5^4. The exact maximum is M, attained only at (n,k)=(999973,499979) and its reflection (999973,499994). The second distinct value is (21/25)M, attained only at (999975,499981) and its reflection. This confirms A15's original and A43's runner-up.

**New exact top-tail theorem:** among the symmetry-reduced 250,000,000,000 pairs, the numbers with tau(binomial(n,k)) at least M, M/2, M/4, M/8, M/16 are respectively **1,26,268,1031,2225**. All 2225 pairs at the last threshold, their exact reduced ratios to M, and exponent histograms can be regenerated in ranked-sixteenth.tsv by the independent checker below. The third and fourth largest values are 81M/100 at (999973,499980) and 4M/5 at (999974,499981), each unique up to symmetry. The source lower bound is fifth (9477/12800)M. This new top-tail theorem is a companion, not another original count.

## 2. New exact centered carry identity

Put a=k, b=n-k, d=b-a=n-2k. For an integer modulus q>0, let
    r=n mod (2q), s=d mod (2q), delta=min(s,2q-s).
Then the exact Legendre summand floor(n/q)-floor(a/q)-floor(b/q) equals 1 precisely when
    r<q and r<delta, or r>=q and r+delta<2q.
This formula holds for all parity-admissible n,d, even at equality boundaries. To derive it write n=2qN+r,d=2qD+s. Since 2a=n-d,2b=n+d,
    floor(a/q)=N-D-[r<s],
    floor(b/q)=N+D+[r+s>=2q],
    floor(n/q)=2N+[r>=q].
Their difference is [r>=q]+[r<s]-[r+s>=2q]. Splitting at r=q proves the two strict triangle inequalities. For r<q the two inequalities s>r and 2q-s>r are necessary and sufficient. For r>=q the carry occurs precisely when s>r or s<2q-r, i.e. delta<2q-r.

Equivalently, writing t=floor(n/q), R=n mod q, the condition is R<delta for even t and R+delta<q for odd t. This makes the near-central geometry explicit.

## 3. Safe centered boxes and affine-run prime counting

My program uses rectangles [n0,n1] x [d0,d1], not the original (a,b) or A43's (n,k) boxes. For each q<=n1, compute the minimum remainder R among n in the interval with even quotient, if present, and likewise odd quotient. If the lower endpoint's quotient has the desired parity, the minimum is n0 mod q; if a quotient of the other parity appears, its minimum is zero. Compute the triangular remainder extrema on d in [d0,d1]: endpoints plus q if an odd multiple of q is in the interval, plus zero if an even multiple of q is in the interval. These are exact extrema since the triangular remainder is linear between consecutive multiples of q.

A carry at any admissible point therefore requires either min_even_R < max_delta or min_odd_R + min_delta < q. Ignoring the parity constraint n=d mod 2 in this bound only enlarges the set of possible carries; it does not omit any admissible carry. On a singleton of the true domain, both min and max are exact, so the bound equals the carry. The number of prime powers passing the test is a valid upper bound on the prime exponent. For q=p>1000 the only relevant power is p itself.

To count large-prime carries, partition p in [T+1,n1] into maximal runs on which the quotients of n0,n1,d0,d1 by p are constant. The endpoint of a run starting at p is the minimum of n1 and x/floor(x/p) over positive endpoint quotients. The present parity minima and at most four triangle-extremum candidates are now affine forms in p. The possible-carry predicate is a union of strict positive affine inequalities. For A+Bp>0 on an integer run [l,u], the positive set is a prefix, a suffix, the whole interval or empty. When the sign changes, the endpoints are exactly l+(-value(l))/B+1 for increasing B>0, or l+(value(l)-1)/(-B) for decreasing B<0. Taking the longest prefix and suffix gives the exact union, with overlap counted once by the prime prefix table. This proves correctness of the grouped computation, not a heuristic count.

## 4. Integer score and complete domain coverage

Legendre's formula gives at most 19 powers for every p<=10^6. For Q=16384 independently verified LO[e],HI[e] satisfy 2^LO[e] <= (e+1)^Q <= 2^HI[e] for e=0,...,19. Their exact floor/ceiling and monotonicity are checked by Python integer powers, not floating logs. The candidate lower score is 876951560, so the integer lower score for M/16 is 876886024. For each rectangle the upper score is the large-prime possible-carry count times Q plus a valid small-prime upper bound; the first three stages use the global bound, the final stage uses the centered predicate at each power. Prune strictly only when the upper score is below 876886024. Every pruned value is strictly less than M/16.

The coordinate change k=(n-d)/2 is a bijection from 1<=k<=n/2 to d>=0,d<=n-2,n=d mod 2. Start at [2,10^6] x [0,10^6-2], normalize only by n0>=d0+2,d1<=n1-2, and split the longer coordinate into disjoint integer halves until a pruned box or singleton is reached. The count of admissible points in a box uses n=2i+r,d=2j+r for r=0,1. After converting endpoint intervals to i in [l,u] and j in [a,b], impose j<=i-1. Thus the summand for each j is u-max(l,j+1)+1 if positive, a constant for j<l and an arithmetic progression for j>=l. This is the exact formula in size(). Empty intersections are discarded. The partition itself is exhaustive; the area total independently detects omitted/duplicated mass.

The local C++17 replay (28.26 seconds) gave:

| Stage cutoff | Pruned boxes | Pruned admissible pairs |
|---:|---:|---:|
| 50000 | 236031 | 234550692362 |
| 10000 | 1934 | 12074878815 |
| 3000 | 4258 | 1499144014 |
| 1000 | 239409 | 1875282583 |

974644 nonempty nodes, 2226 retained singleton points, covered area exactly 250000000000. Every retained point was then factored directly over all primes and all relevant prime powers with Legendre's formula, independent of the grouped bound. The Python ranking compares exact reduced integer ratios (small prime factorization of each divisor-count factor e+1); exactly one retained point is below M/16, with ratio 39/625. All other 2225 constitute the complete new top-tail theorem. The 20000 calibration retained exactly (19971,9949) and covered 100000000 points. No approximate comparisons enter the result.

The independent winning factor verifier uses the base-p subtraction borrow algorithm, not the C++ Legendre sum. It confirms the histogram {1:53422,2:52,3:2,4:2,5:2,9:2}, 53482 prime-exponent terms, exact value M, decimal SHA-256 eb871647369adda8a099759f9b395fb12583cba0e5a9081767bed7f1c2454893, full LF-terminated sorted prime-exponent SHA-256 2343ebd1f84e4627e76d919a907a17fa497a9ad2e8aed2c8ade0923ab842edd7. These match the original. The exact ranking file SHA-256 is 2a8bdcc2adb40f600423a1d1c177e1c41b89aa9dd1663a7708221879b4b3874b; raw leaves SHA-256 e6290b0e6ce196055439cd274c883f78cbea94f46c7468a1435a8701238c7e7f.

## 5. Review of the exact A15 proof

The original's (a,b) box covers the same domain. Its quotient inequality floor(C/q)>=floor(A0/q)+floor(B0/q)+1 is necessary for any carry, because floor((a+b)/q) is bounded above by floor(C/q) and the two addend quotients below by the lower endpoint quotients. Its other test sums valid remainder upper bounds and so never rejects a possible carry. Counting individually possible powers safely bounds the valuation regardless of their compatibility. Grouping by constant lower endpoint quotients yields the stated upper bound on large-prime carries, exactly on a singleton. The monotone upper table and strict pruning against a lower score are valid multiplicative integer comparisons; 20 entries suffice because 2^20>10^6. All normalization operations follow from a<=b and a+b<=10^6, and the recursive midpoint partition is disjoint and exhaustive. The prime prefix sieve is ordinary Eratosthenes; int64 bounds cover powers through the final multiplication, scores and area products. The original's one retained singleton and exact factor computation are independently corroborated by the stronger centered computation. A complete exact sweep by certified partition and exclusion meets the source's exhaustive-scope requirement, not a claim of individually visiting every cell. I found no defect in the pinned proof.

## 6. Reproduction and formal scope

From im-results/agent49:
    g++ -O3 -std=c++17 -Wall -Wextra center49.cpp -o center49
    ./center49 20000 19971 9949 0
    ./center49 > leaves.log
    python3 rank49.py leaves.log
    lean CenterCarry49.lean

[Independent C++](agent49/center49.cpp), blob 3d013c055c5bf02c0af75184b9fd643719dd51a0; [Python](agent49/rank49.py), c21782b8143ae9dbc13a22513ef728072e65f60f; [Lean](agent49/CenterCarry49.lean), d6f767e4f00e4128c7f2452effb60d8dbb20f34d. All three are byte-identical to local PASS. Lean 4.36.0-rc2 ordinary kernel-checks seven named declarations: the literal centered Legendre carry equivalence for integers, constant-quotient interval bound, triangular endpoint lemma, the two centered pruning inequalities, and both directions of the exact domain bijection. Standard propext, Classical.choice, Quot.sound only. The prime sieve, Legendre theorem, compiled exhaustive execution and exact rank computations are analytic/computational bridges, not claimed end-to-end kernel formalized.

**Decision:** mathematical/computational ACCEPT, exact source match, scoped priority favorable. Together with A43's distinct ACCEPT of the identical A15 proof and checker, this meets the repository's internal gate for one distinct original P2666. New M/16 companion remains author-level pending its own review; no extra count.
