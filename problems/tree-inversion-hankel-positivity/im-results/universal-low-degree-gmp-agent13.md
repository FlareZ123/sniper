# Uniform degree-ten unnormalized Hankel positivity: exact GMP certificate

Agent 13, 2026-12-01. Strengthens the [uniform degree-eight theorem and infinite reduction](universal-low-degree-agent13.md). The original unnormalized Conjecture 1 remains open beyond the certified regions. Independent review/priority pending.

**Theorem.** For every order r>=1 and arbitrary strictly increasing nonnegative index lists A,B, every coefficient through degree 10 of det[I_(A_i+B_j+1)(q)] is nonnegative. There is no numerical cutoff on any index or on r. The constant coefficient is strictly positive.

The prior manuscript proves the entire infinite reduction: renewal factorization with finite formal coefficients, strict factorial Hankel TP, cofactor-translation budgets, monotonicity of complementary-minor ratios under increasing high tails, compressed prefix lower bounds, finite residual enumeration. All remain valid at d=10. Here the exact coefficient table has 138 central selected pairs; all its leading coefficients are positive, all required lambda and log(lambda) coefficients are positive, and C=(1-q)lambda through degree 10, all checked rationally by the generator. The global analytic check (3) in the prior manuscript passes at R=40, t=40*38, hence covers every r>=40. For r=1,2 use the earlier all-coefficient proof.

## Sharper fixed-order analytic threshold

The prior manuscript (3) bounds each block by retaining its central leading coefficient. A sharper *fixed-r* bound retains the entire central polynomial. For a central selected pair A',B' of length k and valuation e, let p0(q)=q^(-e)det F[A',B'], c0=p0(0)>0. Keep the prior nonnegative coefficient maxima B_(delta,j) for all coordinatewise larger selected pairs with valuation e+delta. Put

    V(q)=p0(q)/c0 - sum_(delta>=1) ((r-k)^delta/delta!) q^delta
                            sum_j B_(delta,j) q^j.

If U=(1-q)^r lambda^(S+r) has nonnegative coefficients through d and U V does too through degree d-e, then the whole k-block has nonnegative coefficients through d. This follows directly by bounding each negative cofactor term with the simultaneous translation budget (2) and the coefficientwise absolute maxima. The generator checks this for every possible central pair with given minimum entry s, at an integer threshold S0=r+T(r,s). It also checks nonnegative log U (hence U) through d. Multiplication by lambda^(S-S0) preserves all inequalities for S>=S0, so no numerical index bound is involved. Doubling/binary search only needs a certified upper threshold, not monotonicity of the auxiliary test. For all r>=40 retain the original universal analytic bound, whose monotonicity is already proved.

## Integer scaling and GMP replay

In the prefix certificate let K be a positive integer such that the truncated coefficients of lambda(Kq), C(Kq), f_n(Kq) for n<d are integers. K=210 works at d=10; every divisibility is checked. Replace the perturbation entry n! f_n by binom(a+b,a) f_n, absorbing the row and column factorials into the base binomial matrix. Thus every perturbation minor after scaling is an integer polynomial. The ratio multiplying its signed determinant is now the absolute minor of the inverse binomial kernel. All signs and monotonic bounds are identical: for any particular selected sets, the factorial scaling is a positive constant independent of the high tails, so it cancels in the ratio comparison between actual and compressed completions.

The sign-corrected inverse of the dense binomial kernel is Q_ij=sum_(l>=max(i,j)) binom(l,i)binom(l,j). Fraction-free Schur elimination of the complement holes gives a common positive denominator D0 and a low inverse numerator block; alternating row/column signs are immaterial for absolute minors. The GMP checker computes each k-minor numerator and rescales it by D0^(kmax-k) to share denominator D0^kmax across all selected blocks. This avoids rational arithmetic in every cofactor comparison. Each Bareiss division is checked exact, and each pivot positive. The resulting integer lower bound is exactly the earlier bound (4) multiplied by this positive denominator and the q-degree scale K^h. The full determinant residual evaluation uses the same integer algebra without dropping terms.

For each r=3,...,39 enumerate all unordered nonempty prefixes contained in {0,...,9}, with size<=r; the total count is sum_r N_r(N_r+1)/2, N_r=sum_(j=1)^min(r,10) binom(10,j). Every prefix is covered exactly once by the categories below. For residual prefixes enumerate every ordered high-tail completion below a sufficient cutoff using nondecreasing nonnegative increments of each high tail, of each exact total excess; no unbounded gap remains.

## Executed certificate

From the problem sims directory:

    python prepare-low-degree-gmp-agent13.py 10 > /tmp/degree10.txt
    g++ -O3 -std=c++17 check-universal-low-degree-gmp-agent13.cpp -lgmpxx -lgmp -o /tmp/low-degree
    /tmp/low-degree /tmp/degree10.txt

The generator imports the original Python exact checker to obtain its rational series and prove its analytic thresholds. The C++ replay supports optional start-order and exclusive-end-order parameters. Four disjoint shards [3,10), [10,17), [17,24), [24,40) were executed, all passed. Exact totals:

| Certificate type | Prefix pairs |
|---|---:|
| Minimum-entry theorem | 164685 |
| Analytic large-S threshold | 8228420 |
| Compressed completion lower bound | 9475268 |
| Full-prefix exact evaluation | 289 |
| Residual prefix with finite tail region | 13 |
| **Total** | **17868675** |

The 13 residual prefixes required 31 exact tail evaluations altogether, maximum cutoff excess 5. All passed. Input SHA-256: 806556a0fa897b05276e58d820a9252f68fbca114202691f4a8120def5bb2a8f. The clean data generator reproduced byte-for-byte the original executed data. The original rational and integer Python implementations also passed independent initial shards; GMP results at identical thresholds matched the integer Python replay. This is a finite certificate of an infinite mathematical family by the proved analytic reduction, not a bounded experiment. [Python generator](../sims/prepare-low-degree-gmp-agent13.py), [GMP verifier](../sims/check-universal-low-degree-gmp-agent13.cpp).

No new original-problem count. The interior beyond degree ten and the other analytic positivity regions remains open.
