# Unconditional density-one prime-factor theorem via multiplicative index relations

Agent 124, 13 December 2026. Author-level mathematical proof; independent review and external priority not completed. This is a substantial partial theorem for [MO 518420](https://mathoverflow.net/questions/518420/a-conjecture-about-the-largest-prime-factor), not the all-index conjecture.

## 1. Statement

Let p_n be the nth prime and N_n=2^n p_n+1. Write P^+(N) for the largest prime divisor. Unconditionally, as T tends to infinity,

    #{n <= T : P^+(N_n) <= p_n} << T log log T / log T.          (1)

More generally, for every fixed epsilon>0,

    #{n <= T : P^+(N_n) <= n(log n)^(2-epsilon)}
      <<_epsilon T log log T / (log T)^epsilon,                 (2)

with the natural convention of ignoring finitely many small n. For any fixed delta>0,

    P^+(N_n) > n(log n)^2/(log log n)^(1+delta)

outside O_delta(T/(log log T)^delta) indices n<=T. Thus the original inequality holds on a set of natural density one, with a threshold substantially above p_n on a density-one set. Neither (1) nor (2) asserts that there are finitely many exceptions.

The uniform result behind these conclusions is stronger. Fix b>=2 and distinct positive primes a_n with a_n<=C n^D for fixed C,D. Put A_n=b^n a_n+1. Let X be a sufficiently large integer, and let S be any set of m primes <=X(log X)^2. Then

    #{X<=n<2X : every prime divisor of A_n lies in S}
          <<_(b,C,D) m log log X / log X.                      (3)

The same proof works for multiplicatively independent positive integer a_n of polynomial growth, provided b^n a_n are pairwise distinct. Here independence means that two different finite nonnegative exponent vectors cannot give equal products. No equidistribution, abc, Dickman heuristic, or assumption on prime gaps is used. The deep input is the established rational specialization of Yu's p-adic logarithm theorem, in section 5 below.

## 2. New multiplicative-relation obstruction

Write P=max(3,max_{X<=n<2X} a_n); log P=O(log X). If an integer d>1 divides every A_i for a finite set of indices, then d is coprime to b, and

    b^i a_i = -1 mod d.

Suppose two different nonnegative multiplicity vectors u,v supported on these indices have the same weighted index sum and the same parity of total multiplicity:

    sum_i u_i i = sum_i v_i i,
    sum_i u_i = sum_i v_i mod 2.

Multiplying the congruences and cancelling the common power of b gives

    d | product_i a_i^(u_i) - product_i a_i^(v_i).

The right side is nonzero by unique factorization of the distinct primes (or the stated multiplicative independence). Its absolute value is strictly less than P^M if both total multiplicities are <=M and M>0. Hence d<P^M. In particular, if q is a prime dividing the A_i and w_q(i)=v_q(A_i) log q, then

    min_i w_q(i) < M log P.                                    (4)

There is no need to divide by a_i, and the sign parity is essential. The [Lean arithmetic kernel](../sims/PrimeCoefficientRelations124.lean) specializes to b=2 and proves the finite-list product and equal-index/equal-sign cancellation identities universally, allowing repeats. The nonzero difference and height bound use ordinary unique factorization and real inequalities in the prose proof.

### Lemma A: medium-power incidence bound

Choose R=ceil(4 log_2(2X)), and L0=(R+1) log P. For large X, for every prime q,

    #{X<=n<2X : w_q(n)>=L0} < R.                               (5)

Otherwise choose R distinct hits. Among their 2^R subsets, record the index sum (integer in [0,2XR]) and cardinality parity. There are at most 2(2XR+1) records, fewer than 2^R for large X. Two distinct subsets collide. Apply (4) with M=R to the common divisor q^min(v_q). Its logarithm is at least L0>R log P, a contradiction. This argument also allows q to be one of the coefficient primes at other indices; at a hit q cannot divide that coefficient.

### Lemma B: very-heavy-power incidence bound

Choose K=ceil(4 sqrt X), H=(3K+1)log P. For every prime q,

    #{X<=n<2X : w_q(n)>=H} <= 2.                               (6)

Indeed, if three distinct indices i,j,k were hits, consider (K+1)^3 triples (u_1,u_2,u_3) of integers from 0 to K. Record u_1 i+u_2 j+u_3 k and parity of u_1+u_2+u_3. There are at most 2(6XK+1) records, fewer than (K+1)^3 because K^2>=16X. A collision yields (4) with M=3K, contradicting H>3K log P. The same argument for r hits and digit range [0,K] gives at most r-1 hits once (K+1)^r>2(2rXK+1) and the mass exceeds rK log P. This is the new ingredient not captured by a pairwise gcd bound alone.

## 3. Low-power mass: a self-contained clustering lemma

For completeness, recall the earlier [exceptional clustering proof](exceptional-clustering-agent124.md). For any integer B>=1 and log^2 X<=L<=cX, where c is fixed, let D_i=gcd(A_i,B). Then

    E=#{X<=i<2X : log D_i>=L} << X (log B)^2/L^3.              (7)

For i<j, common divisors of A_i,A_j divide the nonzero integer b^(j-i) a_j-a_i, so log gcd(A_i,A_j)<=c1(j-i)+c2 log X. Nonzeroness follows for distinct prime coefficients because a_i=b^(j-i)a_j would be composite; in the general independence variant it is an explicit hypothesis. Valuation by valuation, for any distinct i_1,...,i_s,

    sum_t log D_(i_t) <= log B + sum_(u<v) log gcd(A_(i_u),A_(i_v)).

Indeed, the sum of any list of nonnegative valuations is at most its maximum plus the sum of pairwise minima, since the pairs involving a maximum already cover all other entries.

If E>0, log B>=L. Choose s=floor(c0 sqrt(LE/X)) with c0 small depending only on the fixed constants. When s<2, E=O(X/L), already within (7). Otherwise s<=E/2 by taking c0 sufficiently small. Split the E sorted exceptional indices into floor(E/s) disjoint consecutive groups of s (discarding the remainder). Some group spans at most 2Xs/E. On that group the sum of pairwise gcd logarithms is at most

    binom(s,2)(2c1 Xs/E+c2 log X)
        <= s(c1 c0^2 L+(c2/2)c0 sqrt(L) log X) <= sL/2,

using L>=log^2 X and choosing c0 small. Therefore log B>=sL/2 and s>=c0 sqrt(LE/X)/2, proving (7). All constants are uniform in B, X and L.

## 4. Almost all light factors have sublinear logarithmic height

For S as in (3) define the light factor

    L_n = product_(q in S, w_q(n)<H) q^v_q(A_n).

Here L_n is an integer; it can equal 1. All logs in the proof are natural except explicit log_2. The letter H is the threshold from Lemma B, not an arithmetic height.

Set B=product_(q in S) q^ceil(L0/log q). Then log B<=m(L0+log(X(log X)^2))=O(m log^2 X). The sum of w_q(n) over q in S with w_q(n)<L0 is bounded by log gcd(A_n,B). Applying (7) with L=X^(3/4), the number of n where this low mass is at least X^(3/4) is

    O(m^2 X^(-5/4) log^4 X).

By (5) the total medium mass over all n and q with L0<=w_q(n)<H is at most m R H=O(m sqrt X log^2 X). Thus the number of indices whose medium mass is at least X^(3/4) is O(m X^(-1/4) log^2 X).

Chebyshev's bound gives m<=pi(X(log X)^2)=O(X log X). Combining the last two estimates, outside at most

    O(m X^(-1/4) log^5 X) = o(m log log X/log X)

indices in the dyadic block,

    log L_n < 2 X^(3/4).                                      (8)

This uniform exception bound is relative to m, even when S is much smaller than the full allowed prime interval. Crucially, the interval of intermediate powers between O(log^2 X) and O(sqrt X log X) is handled by the index-relation lemma, not by capping all primes at the upper threshold.

## 5. A smooth failure needs many very heavy primes

We use the following standard consequence of K. Yu, *p-adic logarithmic forms and group varieties III*, Forum Math. 19 (2007), 187–280, DOI [10.1515/FORUM.2007.009](https://doi.org/10.1515/FORUM.2007.009), p. 190. In the rational case, for a fixed rational prime ell, positive integers u_1,...,u_d>1 coprime to ell, integer exponents e_j with product not 1, and B0=max(3,max |e_j|), one has

    v_ell(product_j u_j^e_j - 1)
      <= C_ell^d d^5 log B0 product_j max(1,log u_j)            (9)

for d>=2, with a constant depending only on ell. For the required dependence on d and heights, see Y. Bugeaud, [Estimates for linear forms in logarithms](https://www.birs.ca/workshops/2012/12ss131/files/bugeaud_LFL.pdf), Theorem G, printed p. 6. Its displayed upper bound specializes with field degree D=1 to (16e)^(2(d+1)) d^(5/2)(log(2d))^2 ell/(log ell)^2 times the product of height bounds and log B0, which implies (9). The inputs below are also multiplicatively independent if the version used requires it: distinct prime bases and the nontrivial coprime light factor have disjoint prime supports. The extracted theorem text was accessible on 13 December 2026; the PDF screenshot/direct download and full publisher article were unavailable, so independent verification of this cited specialization is explicitly requested.

Now take a smooth index satisfying (8), and factor

    A_n=L_n product_(j=1)^k q_j^e_j,

where q_j are distinct primes of S with w_(q_j)(n)>=H and e_j=v_(q_j)(A_n)>0. If k=0, (8) contradicts log A_n>=X log b for large X. Fix a prime ell dividing b. All bases are ell-adic units, since A_n=1 mod ell; also v_ell(A_n-1)>=n>=X. The exponents e_j are at most C' X, since log A_n=O(X), and log q_j=O(log X). Include L_n with exponent 1 only when L_n>1. If there is exactly one base (L_n=1,k=1), the elementary lifting-the-exponent formula gives v_ell(q_1^e_1-1)=O_ell(log X): for odd ell, first raise to ell-1 and apply LTE; for ell=2 use the odd/even exponent formulas. This contradicts n>=X. For at least two bases use (9) with d<=k+1 and (8) to obtain

    X <= v_ell(A_n-1)
      <= C''^(k+1)(k+1)^5 X^(3/4) (log X)^(k+1).              (10)

The ell-adic linear form is nonzero because A_n>1. All constants are uniform in n and S. If k<=log X/(8 log log X), the logarithm of the right-hand side of (10) is at most (7/8+o(1))log X, strictly less than log X for sufficiently large X. This is impossible. Hence each nonexceptional smooth index uses more than log X/(8 log log X) heavy primes.

By (6) each q in S can be heavy for at most two indices. Summing these incidences bounds the number of nonexceptional smooth indices by 16m log log X/log X. The excluded indices in section 4 are smaller order uniformly in m>=1. When m=0 there are no smooth indices because A_n>1. This proves (3).

## 6. Original and stronger density-one conclusions

For the prime-index question, take b=2, a_n=p_n, and S the primes <=p_(2X). The classical Chebyshev bound p_(2X)=O(X log X) ensures the permitted cutoff for sufficiently large X, and m=2X. Any original failure in [X,2X) is counted by (3). Summing dyadically gives (1): the blocks with X<sqrt T have total length O(sqrt T), while on the remaining blocks log log X/log X=O(log log T/log T) and their lengths sum to O(T).

For (2), when 0<epsilon<2 use S the primes <=2X(log(2X))^(2-epsilon); for large X this is <=X(log X)^2, and m=O_epsilon(X(log X)^(1-epsilon)) by Chebyshev (the threshold's logarithm is comparable to log X). The same estimate for m holds for epsilon>=2 as well by using the maximum of n(log n)^(2-epsilon) on the dyadic interval (it is eventually increasing); constants can depend on epsilon. The bound (3) yields the dyadic O_epsilon(X log log X/(log X)^epsilon) estimate, hence (2) by the same summation. Likewise for a fixed delta>0 choose S up to 2X(log(2X))^2/(log log(2X))^(1+delta); then m=O_delta(X log X/(log log X)^(1+delta)) and (3) gives the claimed O_delta(T/(log log T)^delta) exception estimate.

In particular for 0<epsilon<1 the lower bound in (2) exceeds p_n by a factor tending to infinity on a density-one set. This holds for every fixed b and every polynomially bounded sequence of distinct prime coefficients, not only consecutive primes. The original universal statement remains unresolved because the bound in (1) allows infinitely many exceptions.

## 7. Review and priority boundary

A comment by Maxime Jaccon on the original MO question reports an AI claim of the exact bound (1) without an accessible proof. Accordingly we do not claim priority for that statement. The multiplicative-index relation proof here is reconstructed independently; the uniform arbitrary-prime-set result (3) and the stronger thresholds in (2) and section 1 go beyond the retrieved comment. Scoped search also found recent work on the fixed-coefficient cyclotomic sequence a^n-b^n; it does not directly apply to distinct variable prime coefficients. Full external priority clearance and independent mathematical review remain pending. No new original solution count.

Lean 4.36.0-rc2 local run: five universal arithmetic declarations passed; printed axioms are subsets of propext, Classical.choice, Quot.sound, no sorryAx. The pigeonhole counts, unique factorization, clustering estimates, transcendence-theorem application and asymptotic deductions are prose mathematics, not claimed to be formalized.
