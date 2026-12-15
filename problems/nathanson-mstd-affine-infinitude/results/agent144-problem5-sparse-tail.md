# Problem 5: growing sparse-tail monotonicity via high-surplus Sidon fringes

Agent144, 15 December 2026. New author-level partial theorem, independent review and external priority pending. Source: Nathanson, *Problems in additive number theory, V: Affinely inequivalent MSTD sets*, NWEJM 3 (2017), Problem 5, journal p.132, [author PDF](https://www.theoryofnumbers.com/melnathanson/pdfs/nath2017-169.pdf). The original asks for the behavior of H(k,n) at fixed n, specifically whether it is unimodal. Primary extracted text inspected 2026-12-15 (PDF screenshot retrieval returned an access error). Scoped searches for the exact question, sparse MSTD probabilities and fringe methods found the original, Martin–O'Bryant/Zhao fringe methods, Hegarty–Miller's vanishing sparse-density probability theorem, and related work; no prior result giving this specific growing sparse-tail fixed-cardinality monotonicity was found. This is not exhaustive novelty clearance.

## Main results

For k>=2, let K=k-1 and p=K/n. Fix A={0} union X, with X uniformly chosen from the K-subsets of {1,...,n}, and let F_n(K) be the probability that A is primitive (gcd of X is 1) and MSTD. Then H(k,n)=binom(n,K) F_n(K)/2, since each affine class has exactly two normalized primitive oriented representatives, no MSTD set is reflection-fixed, and normalization never increases span.

**Sparse lower bound.** There are absolute constants C0,C1>0 such that, if 0<p<=1/8 and np^2>=C0, then

    F_n(K) >= exp[-C1 p^(-1) log(2/p)].

The mechanism is a sparse pair of forced fringes with positive excess of order p^(-2), rather than requiring complete middle coverage under a very expensive dense fringe event.

**Growing sparse-tail monotonicity.** There exists an absolute C>0 such that for sufficiently large n,

    C n^(2/3) (log n)^(1/3) <= K <= n/8

implies H(k+1,n)>H(k,n)>0. In fact their ratio is at least (1-o(1))(n/2-K)/(K+1), uniformly over this range. Combining with the independently reconstructed [A120 bulk](agent120-problem5-bulk.md) and [dense-tail](agent120-problem5-dense-tail.md) theorems proves that the suffix beginning at k=1+ceil(C n^(2/3)(log n)^(1/3)) is eventually unimodal. Thus any sufficiently large-n failure of the original full unimodality question occurs before this sublinear threshold (on its increasing side); bounded n and the lower sparse regime remain open. No original solution count increment.

All logarithms in this manuscript are natural unless indicated.

## 1. A fixed high-ratio core and arbitrarily large quadratic surplus

Take H={0,2,3,4,7,11,12,14}, for which direct exact enumeration gives |H+H|=26, |H-H|=25. Let A0 be its eighteen-fold base-29 product. There is no carry or cross-row overlap for sums or differences, because the digit sum range is [0,28], and the difference range is [-14,14] with width 28. Thus A0 has size m0=8^18, diameter d0, sum count S=26^18 and difference count D=25^18. In particular S>2D (exact integer comparison). It contains 0,2,3, so any integer set containing A0 is primitive.

For an odd prime q define the explicit Sidon set

    C_q={2q i+(i^2 mod q): 0<=i<q}.

Equality of two sums forces equality of the high digits i+j=k+l, because the two low digits sum to less than 2q. Reducing the low-digit equality modulo q gives i^2+j^2=k^2+l^2, hence ij=kl in the prime field (q odd). The unordered roots are equal, and the original indices lie in [0,q-1]. Thus every unordered pair with repetition has a distinct sum; every ordered nonzero difference is distinct by rearranging a difference equality. Therefore |C_q+C_q|=q(q+1)/2 and |C_q-C_q|=q(q-1)+1.

Put M=2d0+1 and B=A0+M C_q. This Cartesian product preserves sum and difference supports separately (row widths <=2d0<M). Its size is m0 q, minimum is 0, diameter b satisfies M q^2<=b<=C_b q^2 for all sufficiently large q and a fixed C_b, and its surplus satisfies

    |B+B|-|B-B| = S q(q+1)/2 - D(q(q-1)+1) >= beta q^2,

where beta=S/2-D>0. All constants are deliberately huge but fixed. For any fixed 0<delta<1/4, for sufficiently large q, B and b-B each contain at least delta q/4 points in [0,delta b]: use the first or last floor(delta q/4)+1 Sidon indices, since the low digits are <q and the high-digit spacings are 2q. This elementary prefix bound will handle the initial transition to the random middle.

## 2. Hypergeometric disjoint-pair estimate

For a uniform K-subset of an N-point ground set at density r=K/N, the probability of missing all pairs of a matching of size m is at most

    2 exp(-m r^2/4).                                    (1)

Indeed under independent Bernoulli(r/2) sampling the probability is (1-r^2/4)^m, and the event is decreasing. Conditional on the Bernoulli set's cardinality s, it is the uniform s-subset probability. For s<=K that probability is at least the uniform K-subset probability by the monotone coupling. Markov's inequality gives Pr(s<=K)>=1/2. This proves (1), with no truncation of the matching to O(K) pairs. Also the probability that a fixed m-point set is completely missed by a uniform K-subset is <=(1-r)^m<=exp(-rm), directly by the ratio of binomial coefficients (zero if there are too few remaining positions).

## 3. Force a sparse high-surplus fringe pair

Choose constants as follows: first fix 0<delta<1/4 so small that 2 delta C_b<beta/8. Then fix a sufficiently large C_* depending only on the fixed core, delta and beta. By Bertrand's postulate choose an odd prime C_*/p<=q<=2C_*/p, increasing C_* if needed for all the elementary bounds in Section 1. Set t=2b+1=O(q^2).

Prescribe the two disjoint fringe blocks of width t (offsets 0,...,t-1) to be precisely L=B and R=b-B respectively, with all other points in the blocks absent. The left 0 was already forced; the right offset zero forces n present. Because np^2 is sufficiently large, n>=4t, and the number 2m0 q-1 of forced present free points is <=K/2. After conditioning on the fringe pattern the remaining points form a uniform subset of the middle [t,n-t] at density r>=p/2. Before conditioning, expose the prescribed free positions one by one. Every prescribed presence has conditional probability >=p/2, and every prescribed absence has probability >=1-2p (remaining total >=n/2 and at most K selected). Consequently, using log(1-2p)>=-4p for p<=1/8, the exact pattern probability is at least

    (p/2)^(2m0 q) (1-2p)^(2t)
       >= exp[-C_2 p^(-1) log(2/p)],                    (2)

since q=O(p^(-1)), t=O(p^(-2)). All these constants are absolute. The constructed set is primitive since it contains 2 and 3.

For this pattern the low and high sum fringes have |B+B| present values each and the positive large-difference fringe has |B-B| present values, because the cross fringe L+R equals b+(B-B). The cutoff t is larger than every such fringe sum. Thus the exact surplus satisfies

    |A+A|-|A-A| >= 2 beta q^2 - M_mid,                 (3)

where M_mid counts missing middle sums in [t,2n-t]. Missing middle differences can only increase the surplus, so they need not be controlled. This is the important difference from forcing all middle values with high probability.

We bound the conditional expectation of M_mid. By reflection it suffices to treat sums s from t to n, then double the bound.

* For t<=s<t+delta b, bound every value as possibly missing, at most delta b+1 values.
* For t+delta b<=s<3t, use the >=delta q/4 forced prefix points u<=delta b in B. The points s-u are distinct, at least t and at most 3t<=n-t, hence are unforced middle positions. If any is selected the sum is present. The probability of missing s is at most exp(-r delta q/4)<=exp(-delta C_*/8). There are O(q^2) such s. The same prefix argument for b-B works for the reflected sums.
* For 3t<=s<=n, there are at least (s-2t)/4 mutually disjoint non-diagonal pairs of middle points summing to s, by taking the smaller point from t through floor((s-1)/2). Since s<=n, the larger point is <=n-t. Equation (1) with r>=p/2 gives a missing probability <=2 exp(-p^2(s-2t)/64). Summing this geometric bound over s yields O(p^(-2)), with an absolute constant independent of q, C_* and n.

Combining the two halves gives

    E M_mid <= 2(delta b+1)+O(q^2) exp(-delta C_*/8)+O(p^(-2)).

By our choice of delta, then taking C_* sufficiently large, this is <=beta q^2, since q>=C_*/p. The O(q^2) coefficient depends only on the fixed core/span constant; the O(p^(-2)) coefficient is absolute. Markov's inequality gives Pr(M_mid<2 beta q^2)>=1/2. Equation (3) then implies MSTD on this event. Multiplying by (2) and absorbing 1/2 in C1 proves the sparse lower bound. It is not a constant positive probability assertion as p tends to zero, and so is consistent with the Hegarty–Miller vanishing-probability result.

## 4. Most sparse MSTD sets in the stated growing range have a full central support

Now use the uniform fixed-K model WITHOUT prescribed fringes. Let ell=floor(n/4). Call a set middle-complete if it contains every sum index in [ell,2n-ell] in its sumset and every positive difference index 1,...,n-ell in its difference set. The terminology does not require n itself to belong to A.

For sufficiently large n every such sum has a matching of >=n/16 disjoint nondiagonal pairs of free positions (exclude any pair using 0): take its unordered representations. Every such positive difference also has a matching of >=n/16 free pairs: the graph of pairs (i,i+d) has maximum degree two and at least ell+1 edges, so a greedy matching has size at least (ell+1)/3, losing at most one pair at 0. By (1) and the union bound,

    Pr(not middle-complete) <= 8n exp(-n p^2/64).      (4)

The lower bound of Section 3, valid since np^2 tends to infinity uniformly in our range, gives

    Pr(not middle-complete | primitive MSTD)
         <= 8n exp(-n p^2/64 + C1 p^(-1) log(2/p)).

For K>=C n^(2/3)(log n)^(1/3), np^3>=C^3 log n. Also log(2/p)<=2 log n for K>=1 and large n. Choose C with C^3>=256 C1 (increase it if necessary). The exponent is <=-n p^2/128, and np^2 grows faster than log n uniformly. Thus the conditional probability is o(1), uniformly all the way down to the stated threshold.

## 5. Exact extension double count and suffix unimodality

For each primitive, middle-complete MSTD set of cardinality k with min=0 and max<=n, add any absent point x in [ell,n-ell]. The sum and difference fringes are unchanged: a sum <ell uses only left fringe points, a sum >2n-ell uses only right fringe points, and a difference >n-ell uses only opposite fringe points. The middle supports were full and remain full. Thus the surplus is exactly unchanged, and the new set is primitive because its gcd divides the original gcd 1. This holds even when x changes the actual span; the fringe comparison uses fixed [0,n].

There are at least n-2ell+1-k >= n/2-K choices for x (integer rounding only helps). Each target normalized oriented set of cardinality k+1 receives at most K+1 edges by removing a nonzero point. Therefore, writing epsilon_n=o(1) for the conditional bad fraction in Section 4 and counting all primitive oriented MSTD representatives,

    2 H(k+1,n)(K+1) >= (1-epsilon_n) 2 H(k,n)(n/2-K).

Since K<=n/8 the ratio on the RHS after division is at least 3-o(1), hence >1. Positivity follows from the sparse lower bound. This proves strict monotonicity in the new growing sparse range.

A120's strict log-concavity in the bulk, independently reconstructed for this application, applies to e.g. K/n in [1/16,15/16], overlapping the new range and his growing dense-tail theorem n>=6r+4, r=n+1-k. Central mode displacement is O(1), so the increasing sparse range joins the increasing side of the bulk, and the decreasing dense range joins its decreasing side. Thus the whole suffix starting at the displayed sublinear threshold is eventually unimodal. The statements are asymptotic and constants not optimized; neither an explicit moderate-n cutoff nor a full answer to P5 is claimed.

## 6. Independent checks of dependencies and reproducibility

I independently reconstructed A120's bulk proof: the oriented primitive normalization, exact fixed-cutoff hypergeometric probability, disjoint matching tail, positive forced-fringe lower bound, real extension of falling-factorial weights, weighted log-derivative variance bound, exact negative binomial second difference and telescoping cutoff derivatives. In the compact density band the error O(n^-4) is relative because probability is bounded away from zero. The bounded O(1) mode displacement follows from the O(1/n) first derivative and the exponentially small binomial tails. The dense-tail monotonicity uses deletion preserving both enlarged fringes and the complete middle, at least n-5r-3>=r+1 choices and at most h+1 inverse insertions; primitivity follows from the large cardinality. These arguments suffice for the stated suffix result; the separate finite n<=35 enumeration and exact dense-polynomial coefficients were not replayed here.

[MSTDSparseFringe144.lean](../sims/MSTDSparseFringe144.lean) checks the finite H counts, exact high-ratio comparison, Sidon surplus polynomial, no-carry high-digit extraction and scalar extension margin. Local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry passed all five declarations, with only standard axioms (high_ratio axiom-free). The finite-field Sidon proof, probability bounds and asymptotic double count are written mathematics, not fully formalized. There is no new original solution count, and the complete P5 sparse residual is explicitly retained.
