# Problem 5: sparse-tail monotonicity at the square-root-log scale

Agent144, 15 December 2026. Author-level partial theorem, independent review and external priority pending. Source: Nathanson, *Problems in additive number theory, V: Affinely inequivalent MSTD sets*, NWEJM 3 (2017), Problem 5, journal p.132, [author PDF](https://www.theoryofnumbers.com/melnathanson/pdfs/nath2017-169.pdf). The original asks for fixed-n behavior of H(k,n), including unimodality. The earlier revision (blob 6efe98eb8f5f7425aaca95dc23107987e9bedb46) established the sparse probability bound below and a larger n^(2/3)(log n)^(1/3) monotonicity threshold by requiring complete middle support. The new argument needs only a small number of central missing differences and improves the threshold to order sqrt(n log n). The 15 December scoped search for the original question and sparse fixed-cardinality monotonicity did not surface this result; priority is not certified.

## Main results

For k>=2, let K=k-1 and p=K/n. Fix A={0} union X, with X uniformly chosen from the K-subsets of {1,...,n}, and let F_n(K) be the probability that A is primitive (gcd of X is 1) and MSTD. Then H(k,n)=binom(n,K) F_n(K)/2, since each affine class has exactly two normalized primitive oriented representatives, no MSTD set is reflection-fixed, and normalization never increases span.

**Sparse lower bound (unchanged).** There are absolute constants C0,C1>0 such that, if 0<p<=1/8 and np^2>=C0, then

    F_n(K) >= exp[-C1 p^(-1) log(2/p)].

The mechanism is a sparse pair of forced fringes with positive excess of order p^(-2), rather than requiring complete middle coverage under a very expensive dense fringe event.

**Improved growing sparse-tail monotonicity.** There exists an absolute C>0 such that for sufficiently large n,

    C sqrt(n log n) <= K <= n/8

implies H(k+1,n)>H(k,n)>0. More precisely, uniformly on this range,

    H(k+1,n)/H(k,n)
      >= (1-o(1)) (3n/8 - K - n/(8K))/(K+1) >= 2-o(1).

The insertion preserves the entire difference set, while the sumset can only grow. Combining with [A120 bulk](agent120-problem5-bulk.md) and [dense-tail](agent120-problem5-dense-tail.md) theorems proves that the suffix beginning at k=1+ceil(C sqrt(n log n)) is eventually unimodal. All sufficiently large-n failures of full unimodality must occur in the remaining lower sparse range, on the increasing side. This is not a full solution of Problem 5. No original solution count increment.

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

## 4. Simultaneous avoidance of central differences

The key is to allow missing middle values. Put ell=floor(n/4), and let

    M(A) = |{d : 1<=d<=n-ell, d not in A-A}|.

For n>=20, p=K/n in (0,1/8], and m=ceil(1/(16p)), we prove the unconditional bound

    Pr(M(A)>=m)
      <= 2 exp[(3/(16p)) log n - np/10240].                (4)

### 4.1 An elementary edge-avoidance inequality

For a finite simple graph on n vertices, independently select each vertex with probability q in (0,1). Let B_i be the event that the two endpoints of edge i are selected, in an arbitrary edge ordering. Write mu=|E|q^2 and Delta for the sum of Pr(B_i intersect B_j)=q^3 over unordered pairs of distinct edges sharing a vertex. Then

    Pr(no selected edge) <= exp(-mu+Delta).               (5)

For completeness, write A_i for avoidance of all earlier edges disjoint from edge i, and C_i for avoidance of all earlier edges meeting it. B_i is independent of A_i. The product-measure Harris inequality gives Pr(B_i intersect B_j | A_i)<=Pr(B_i intersect B_j), since the former event is increasing and A_i is decreasing. (Harris follows by induction on the independent bits: conditional expectations of increasing functions of the final bit are increasing, and the covariance of two increasing functions of one bit is nonnegative. Negate one function for opposite monotonicities.) Thus

    Pr(B_i | A_i intersect C_i)
      >= Pr(B_i intersect C_i | A_i)
      >= Pr(B_i) - sum_{j<i, j meets i} Pr(B_i intersect B_j).

All conditioning avoidance events have positive probability, since the empty sample realizes them. Multiply the chain-rule factors 1-Pr(B_i | previous avoidance), and use 1-x<=exp(-x). Summing the previous-neighbor corrections counts each unordered overlapping pair once, proving (5). This is the elementary Janson bound; no unproved independence between overlapping pairs is used.

### 4.2 Difference graph and hypergeometric transfer

Fix any m distinct integers D in [1,n-ell]. On the free positions 1,...,n put edge {i,i+d} for each d in D and 1<=i<=n-d. Different distances produce distinct edges. Each distance contributes at least ell>=n/5 edges; each vertex has degree at most 2m. Therefore |E|>=nm/5 and the number of unordered overlapping edge pairs is at most n binom(2m,2)<=2nm^2.

Use q=p/8 in independent sampling. Since

    1/(16p)<=m<=1/(16p)+1,
    mp<=1/16+p<=3/16,

we have mu>=nm q^2/5 and Delta<=2nm^2 q^3, hence

    Delta/mu <= 10mq <= 15/64 < 1/2.

By (5) the probability of avoiding every graph edge is at most exp(-mu/2), which in turn is at most

    exp(-nmp^2/640) <= exp(-np/10240).

The avoidance event is decreasing. Conditional on the Bernoulli sample size s, it has the uniform s-subset probability, nonincreasing in s by the standard permutation coupling. Markov's inequality gives Pr(s<=K)>=7/8, since E s=K/8. Consequently the uniform K-subset avoidance probability is at most twice the Bernoulli bound. If every d in D is missing from A-A, the free subset X avoids every graph edge (ignoring the fixed zero only relaxes the condition). Finally there are at most n^m possible D, and m<=3/(16p). The union bound proves (4). If there are fewer than m candidate distances the event is empty.

### 4.3 Most primitive MSTD sets have few missing central differences

Divide (4) by the sparse lower bound of Sections 1–3. For n>=2, K>=1, log(2/p)<=2 log n. Whenever np^2>=C0,

    Pr(M(A)>=m | primitive MSTD)
      <= 2 exp[-np/10240 + (3/16+2C1) log(n)/p].

Choose an absolute C with C^2>=20480(3/16+2C1), increasing it if necessary for the lower bound. If K>=C sqrt(n log n), then np^2>=C^2 log n, and the exceptional conditional probability epsilon_n is at most

    2 exp(-np/20480)=2 exp(-K/20480).

This is uniformly o(1) throughout the claimed sparse range. Unlike the previous complete-middle estimate, it does not pay for one missing difference; simultaneous avoidance of order 1/p distinct differences supplies the stronger exponent.

## 5. Difference-preserving extension and suffix unimodality

Let A be primitive MSTD with M(A)<m. For an absent x in the central interval [ell,n-ell], every absolute difference |x-a|, a in A, is <=n-ell. A missing positive difference d can block at most 2k choices of x (each a supplies at most a+d and a-d). Thus excluding points already in A and all candidates blocked by any missing central difference leaves at least

    n-2ell+1-k-2k M(A)
      >= n/2-K - n/8 - n/(8K)
      = 3n/8-K-n/(8K)                                (6)

safe x. Here M(A)<ceil(1/(16p)) implies M(A)<1/(16p) by integrality; k=K+1 and 2k/(16p)=n/8+n/(8K). For every safe x, A'=A union {x} has exactly A'-A'=A-A: differences among old points persist, all new nonzero differences were already present, and zero was present. A'+A' contains A+A, so A' is still MSTD. Its gcd stays one and its minimum stays zero. No assumption on actual span, missing sums, or the large-difference fringe is required.

Count insertion edges on the normalized oriented primitive MSTD representatives contained in [0,n]. Each target of size k+1 receives at most K+1 edges by deleting a nonzero point. At least the fraction 1-epsilon_n of source representatives satisfy M(A)<m. By (6),

    2 H(k+1,n)(K+1)
      >= (1-epsilon_n) 2 H(k,n)(3n/8-K-n/(8K)).

For K<=n/8 and K>=C sqrt(n log n), the ratio on the right after division is at least 2-o(1), uniformly, because the numerator is at least n/4-o(n) and K+1<=n/8+1. Positivity follows from the sparse lower bound. This proves strict monotonicity on the new range.

A120's strict log-concavity in the bulk applies on K/n in [1/16,15/16], overlapping the new range, and his growing dense-tail theorem n>=6r+4, r=n+1-k overlaps the other side. Central mode displacement is O(1). Therefore the new increasing sparse range joins the increasing side of the bulk, and the decreasing dense range joins its decreasing side. The entire suffix starting at the displayed square-root-log threshold is eventually unimodal. Constants are not optimized and the lower sparse regime remains open.

**Retained stronger typicality statement at the old threshold.** The previous proof of the larger n^(2/3)(log n)^(1/3) threshold remains valid for a stronger property. With ell=floor(n/4), every sum in [ell,2n-ell] and difference in [1,n-ell] has a matching of at least n/16 disjoint free pairs for sufficiently large n. For differences, the corresponding pair graph is a union of paths and has at least ell edges; for sums, the unordered representations are disjoint. Equation (1) and a union bound give failure probability <=8n exp(-np^2/64). After division by F_n(K), this tends to zero if np^3>=C' log n for sufficiently large C'. The present improvement requires neither this property nor its stronger density assumption.

## 6. Independent checks of dependencies and reproducibility

I independently reconstructed A120's bulk proof: the oriented primitive normalization, exact fixed-cutoff hypergeometric probability, disjoint matching tail, positive forced-fringe lower bound, real extension of falling-factorial weights, weighted log-derivative variance bound, exact negative binomial second difference and telescoping cutoff derivatives. In the compact density band the error O(n^-4) is relative because probability is bounded away from zero. The bounded O(1) mode displacement follows from the O(1/n) first derivative and the exponentially small binomial tails. The dense-tail monotonicity uses deletion preserving both enlarged fringes and the complete middle, at least n-5r-3>=r+1 choices and at most h+1 inverse insertions; primitivity follows from the large cardinality. These arguments suffice for the stated suffix result; the separate finite n<=35 enumeration and exact dense-polynomial coefficients were not replayed here.

[MSTDSparseFringe144.lean](../sims/MSTDSparseFringe144.lean) checks the finite H counts, exact high-ratio comparison, Sidon surplus polynomial, no-carry high-digit extraction and scalar extension margin. Local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry passed all five declarations, with only standard axioms (high_ratio axiom-free). The finite-field Sidon proof, probability bounds and asymptotic double count are written mathematics, not fully formalized. There is no new original solution count, and the complete P5 sparse residual is explicitly retained.

The new simultaneous-difference and safe-insertion argument is analytic. [Exact finite regression](../sims/check_safe_insertions144.py) checks the safe-insertion count and difference-set equality, graph counts, the one-step conditional inequality in (5) with exact rational arithmetic, the fixed-size transfer monotonicity, and the explicit scalar constants. Finite regressions do not replace the universal proof. CI and independent review remain separate evidence gates.
