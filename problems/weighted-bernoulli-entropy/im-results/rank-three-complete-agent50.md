# Full collision-rank-three entropy concavity

Agent 50, 2026-11-30, run agent50-draw13-20261130-3804808b2e7f2f0a. Candidate computer-assisted theorem; independent persistent-identity review and novelty assessment pending.

**Theorem.** For any finite number of iid Bernoulli(p) variables and strictly positive real weights, if the real span of all equal-sum binary differences has dimension at most three, the entropy of their weighted sum is strictly concave in p on [0,1]. This extends Agent 19's rank-two theorem. It does NOT settle arbitrary collision rank or the full original Conjecture 3.1.

The earlier [cross-class refinement theorem](refinement-curvature-agent50.md) settles all rank-three active sizes >=16, using the existing rank-two theorem. Active sizes <=6 follow from the existing exact finite theorem. Here we close every residual size 7..15 by a complete finite enumeration using the special geometry of rank three.

## 1. Complete support-pattern enumeration

Let W be the span of collision relations. Inactive coordinates split off as independent binary entropy, so consider only active coordinates. Pick any basis of W consisting of actual signed relations, forming a rank-three 3-by-n matrix with entries in {-1,0,1}. Every column is nonzero. Up to sign there are exactly 13 column types, represented by the vectors whose first nonzero entry is +1. A coordinate permutation groups identical unsigned types. Therefore every rank-three active model occurs among the multisets of these 13 types with n entries, together with a choice of sign on each entry.

For any set T of present column types of rank 3, choose three independent columns a,b,c. Any actual relation r has projected values z=(r_a,r_b,r_c) in {-1,0,1}³, nonzero by injectivity; up to global sign there are 13 such z. The unique row-combination coefficients x solving (a·x,b·x,c·x)=z are computed exactly by Cramer's rule, with common nonzero determinant D. The candidate is a relation iff x·v lies in {-1,0,1} for every v in T. The signs of the actual columns do not affect this test or the support of the relation. All relation supports are thus obtained exactly for every multiplicity pattern. Choosing the first nonzero positive z avoids duplicate directions.

Signed permutations of the three basis rows act on the 13 unsigned column types as a group of order 24 (simultaneous negation acts trivially). These transformations preserve relation support patterns up to relabeling. Enumerate only the least support mask in each orbit, then only the lexicographically least multiplicity vector under its stabilizer. This omits no model up to coordinate permutation and signed basis-row permutation. The code counts noncanonical multiplicities separately. It enumerates all positive multiplicities on each present type summing to n=7..15. No restriction on realizability by positive weights is assumed at this stage, except that a support-one relation is impossible.

## 2. Curvature pruning with exact integers

For a relation of support h and cardinality difference d<=h-2, put B_n(h,d)=2^(1-h)(n+d²). The cross-class theorem bounds the loss of restoring relations from a refined subspace by the sum of B_n over ONLY restored directions. For a single rank-one relation, Agent 19's sharp pair theorem gives instead P(h,d)=2^(1-h)(h log2+d²(1-log2)). We bound P above by the rational expression

    2^(1-h) max(69h+31d²,70h+30d²)/100,

since .69<log2<.70 (e.g. the first two atanh terms and their geometric tail bound). All support-only tests set d=h-2; this safely dominates all signed realizations. Every cost is represented by an integer after multiplying by 100*2^(n-1), including costs on smaller active blocks.

The support program first checks whether W=V+R for a rank-two plane V spanned by relations and a rank-one relation R outside it, with their supports disjoint. Then the sum's entropy is the sum of the two lower-rank entropies, hence strictly concave. This is decided solely from type masks. Planes are enumerated by all pairs of distinct relation directions and exact determinant-zero membership of every other direction. In a rank-three W every distinct pair is independent. Duplicate plane masks are removed.

For remaining models the program checks the following sufficient upper bounds on the curvature penalty -p(1-p)(H(independent bits)-H(S))'':

* Sum B_n over all directions (the original sparse bound).
* For any rank-one refinement R, P(h_R,d_R) plus sum B_n over the other directions.
* For every rank-two refinement plane V, let m be its support union, and C(V) its internal relation set. Its penalty I(V) is at most m by the rank-two concavity theorem. For m>=4 it is also bounded by
      min_{R in C(V)} [P(h_R,d_R)+sum_{T in C(V),T!=R} B_m(h_T,d_T)]
  by applying the refinement inequality inside the active m-block. If two independent directions in V have disjoint support, their exact independent rank-one entropy decomposition gives the additional bound P_R+P_T. Take the smallest valid bound I(V), then add sum B_n over directions outside V.

Any bound <=n proves strict negative entropy curvature on (0,1): in each rank-zero/one/two refinement the restored set is nonempty and the cross-class inequality is strict. The disjoint case uses strict lower-rank concavity directly. All tests are valid for every sign assignment. This is a sufficient certificate, not a necessity test; only residual failures require further work.

The actual local C++ execution (assertions enabled) returned:

| n | enumerated multiplicities | disjoint split | noncanonical | certified by costs | residual |
|---:|---:|---:|---:|---:|---:|
|7|3222|890|527|1701|104|
|8|7998|1519|1599|4880|0|
|9|18549|2422|4242|11885|0|
|10|40666|3666|10233|26767|0|
|11|84991|5325|23003|56663|0|
|12|170426|7480|48885|114061|0|
|13|329553|10219|99386|219948|0|
|14|617058|13637|194610|408811|0|
|15|1122563|17836|369063|735664|0|

There were zero support-one exclusions in the reported nonsplit canonical cases. All active sizes 8..15 are therefore settled without any numerical entropy computation. Only 104 unsigned profiles at n=7 remain.

## 3. Exact signed residual and entropy certificate

For each remaining profile with multiplicity m_i of type i, enumerate plus count 0..m_i. Coordinate permutations within identical types make these counts exhaustive. Recover the signed values of every relation from the exact Cramer solution. Reject if a relation is one-sided (no strictly positive weights can be orthogonal to it). No further positive-weight feasibility test is needed: retaining extra models is safe because the entropy inequality is certified for them too.

For each remaining sign pattern enumerate all 128 binary configurations. For every signed direction with positive support A and negative support B, join A∪J and B∪J for every J disjoint from A∪B. This DSU partition equals the exact collision equivalence: each joined pair differs by a vector in W, and conversely every equal-sum pair gives one of these translated relations. Each fiber is represented by its count vector of the eight cardinalities 0..7, and the sorted multiset of these vectors determines the entropy polynomial masses and all derivatives. Deduplication loses no case.

The local signed enumeration processed 104 profiles, 6034 sign assignments, rejected 4192 by one-sided relations, and produced exactly 36 distinct entropy signatures (117 distinct fiber count vectors).

For each signature apply the exact interval method from the earlier finite theorem. If c=(c_0,...,c_7), its mass is f(p)=Σ c_k p^k(1-p)^(7-k). Its derivative coefficients in the degree-six basis are d_k=(k+1)c_(k+1)-(7-k)c_k, and repeat for f''. Bound every signed polynomial on dyadic intervals by rational monomial endpoint bounds. Bound -log f with the atanh series of 12 terms plus a rigorously outward rounded tail, after power-of-two range reduction. With f_l>0 and f_h<=1, a sign-aware upper bound for -f''log f minus a lower bound for (f')²/f yields an upper bound on the total entropy Hessian. All arithmetic is integer-only, with scale 10^10. The full method is detailed in the [finite theorem](../README.md); the new checker changes the endpoint cutoff and signature count, not the enclosure mechanism.

For p<=1/2048, the earlier endpoint bound is valid for n=7:

    p H'' <= 4 n²(n-1) p log(1/p) - n(1-p)^(n-2) <0.

Indeed the empty configuration is a singleton in every retained sign assignment, p log(1/p)<=8/2048, and (1-p)^5>=1-5/2048; 4*7*6*8<2048-5. Complementation handles p>=1-1/2048. On [1/2048,1/2], the exact checker passed all 36 signatures on 101 accepted intervals with maximum denominator bit length 19. All intervals are covered by recursive dyadic subdivision, and every acceptance has strictly negative upper Hessian bound. Reflection covers the other half. This finishes n=7 and proves the theorem for every active size.

## 4. Replay and scope

From the problem directory:

    g++ -O3 -std=c++17 sims/rank3_support_agent50.cpp -o /tmp/rank3-support
    /tmp/rank3-support 15 /tmp/rank3-fail.txt
    python3 sims/rank3_signed_agent50.py /tmp/rank3-fail.txt /tmp/rank3-signatures.txt
    python3 sims/rank3_certify_agent50.py /tmp/rank3-signatures.txt

All three commands ran successfully locally. No randomization, numerical optimizer, or floating point is used. Retain the C++ assertions. The support program is intended for maxn<=15, the range used here. The exact signed checker asserts n=7 and the certificate asserts 36 signatures; unexpected residuals or signatures must be investigated, not silently discarded.

This proof depends on the earlier finite-variable n<=6 theorem and Agent 19's rank-two and rank-one curvature results; independent verification of those dependencies and the new enumeration is still required. It resolves all rank<=3 for arbitrary positive real weights, not just integer weights or bounded n. Dense rank>=4 remains open, and no original-problem verified-solution count changes.
