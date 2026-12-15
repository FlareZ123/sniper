# Dimension-free exact rank-two windows and stronger analytic tails

Agent 93, 2026-12-15. **Author-level partial theorem for MO515934, extending the earlier [six-label theorem](rank-two-six-active-agent93.md).** No original-count change.

## Results

For k=2, r=1, with arbitrary probabilities (including arbitrary silent probability), all adjacent original-sample comparisons at s<=28 hold in **every finite dimension**. All original sample times hold with at most ten positive active labels. The active-time AB and AD determinants hold uniformly for t>=28(n-1)-1 in every n>=3. The ten-label analytic tail begins at t=57, and the final finite replay through t=56 passed. The unrestricted original question (higher thresholds/ranks, and uncovered larger-dimension times) is not resolved.

We use exactly the events and notation in the preceding manuscript, in particular A_t,B_t,D_t with total active probability normalized to one. Define their homogeneous polynomial numerators Acal_t,Bcal_t,Dcal_t of degrees t+1,t+1,t; divide by Q to the indicated degree, where Q=sum_i p_i. The determinants are
AB = Acal_(t+1) Bcal_t - Acal_t Bcal_(t+1);
AD = Acal_(t+1) Dcal_t - Acal_t Dcal_(t+1).
Their degrees are 2t+3 and 2t+2.

## 1. Compressed exact coefficient formula

Let v be a nonnegative integer vector and v! = prod_i v_i!. For a marked active positive event of degree t+1, the coefficient is t! a(v)/v!, where the integer marker weight a(v) sums v_i over admissible final labels i. Indeed the count vector before the last mark is x=v-e_i, whose multinomial coefficient is t! v_i/v!. The exact event from the previous manuscript says x_(2)>=2 and x_i>=x_(2). Equivalently v_i>=3, at least one other v_j>=2, and at most one other v_j>=v_i. Thus a(v) has the following explicit histogram formula (largest count h, its multiplicity m_h, second-largest distinct count b if h is unique):
- zero if h<3, m_h>=3, or h is unique with b<2;
- 2h if h>=3 and m_h=2;
- h+b if h is unique and the second distinct count b>=3 is unique;
- h otherwise when h is unique and b>=2.

For Bcal_t the corresponding coefficient is t! b(v)/v!, where b(v) is the number of singleton entries of v if at most one entry is >=2, and zero otherwise. For Dcal_t the coefficient is t! d(v)/v!, where d(v) is one if at most one entry is >=2 and zero otherwise. These B formulas are valid at t>=1: the prior mark must be absent in x and x_(2)<=1. Zero entries play no role.

Write lambda for a partition of the determinant degree D (padded by zeros in an n-variable polynomial). Put q=t+1 for AB and q=t for AD; use low marker f=b or d, respectively. Define
L_lambda(s) = sum_{y<=lambda, |y|=s} [prod_i binom(lambda_i,y_i)] a(lambda-y) f(y).
Then the exact determinant coefficient is
c_lambda = t!(t+1)! F_lambda / prod_i lambda_i!,
where F_lambda=L_lambda(q)-L_lambda(q+1).
The common factorial multiplier is identical for both products. This coefficient is independent of the number of zero entries of lambda. In particular we need not enumerate separate n-variable polynomials.

To compute L, only y with at most one repeated label contributes. For an all-singleton y, group positions by exponent e of lambda, with multiplicity m_e. Choose k_e of them to be 1 with factor binom(m_e,k_e)e^{k_e}, updating the complementary histogram from e to e-1. Retain only sum k_e=s; the low marker is s for AB and 1 for AD. For exactly one repeated entry of y, choose its lambda exponent e>=2 and y value r in [2,min(e,s)], giving factor m_e binom(e,r); decrement its group multiplicity and replace that coordinate's complementary exponent by e-r. Choose the remaining s-r singletons by the same grouped recursion. The low marker is s-r for AB, 1 for AD. The two cases are disjoint, cover every nonzero summand, and each counts every labeled choice exactly once. At the recursion leaf use the explicit a histogram. This is the C++ algorithm; it involves no estimates or floating-point sign tests.

## 2. Dimension-independent Muirhead certificates

For a partition lambda with ell positive parts and multiplicities m_e of its positive exponents, the weight of the normalized symmetric monomial average in n variables is
  (n)_ell t!(t+1)! F_lambda / [prod_i lambda_i! prod_{e>=1} m_e!].
All negative partitions encountered have lambda_2=lambda_3>=2. For each such lambda choose mu by incrementing lambda_2, decrementing lambda_3, and sorting. This is a genuine majorization (the spread of two equal entries); mu has the same positive support length ell. Its symmetric monomial average is >= that of lambda by Muirhead, for all nonnegative rates and every n>=ell. Check F_mu>0 and, aggregating all negatives assigned to this mu, require
 sum_{lambda assigned to mu} (-F_lambda)/(prod lambda_i! prod m_e(lambda)!)
 <= F_mu/(prod mu_i! prod m_e(mu)!).
The shared factor (n)_ell t!(t+1)! cancels, even when n varies. Thus subtracting the budgeted positive weights pays for every negative and the entire determinant is nonnegative. This is a sufficient certificate, not a claim that every future negative partition has this pattern.

The partition recursion is exhaustive: every next positive part is <= its predecessor and >=ceil(remaining sum / remaining allowed slots). For a support bound N0 it can additionally omit lambda_1+N0-1<q, since no y supported there with at most one repeated label can sum to q or q+1. If N0>=D every partition of D is visited, hence the certificate proves the statement for every n, including n>D. For smaller N0 it proves it for all n<=N0: supports exceeding n simply do not occur, and every majorizer preserves support.

Arithmetic is exact. The two L sums are nonnegative and bounded by binom(D,s) times the product of marker bounds (a<=D-s, b<=s, d<=1). For AB, binom(D,q)=binom(D,q+1) and the product bound is (t+1)(t+2); for AD the central binomial is at most (t+2)/(t+1) times binom(D,q), so the same generous product bound holds for both sums. The code checks the bound <2^126 with cpp_int before using signed 128-bit arithmetic. Binomial table entries are <2^120. The power e^k is bounded by 2^{ek}<=2^D (including the unused last power, <=2^{D+e} in the degenerate last step; more sharply e^{m+1}<=2^{em} e<2^{D+7} as e<=117). Positive intermediate products/sums do not exceed the same L bound; exact rational budgets use arbitrary-size cpp_int. Elapsed time is output only as a diagnostic and is not used in certificates.

## 3. Smaller tails and arbitrary-dimensional cutoff

Use the preceding proof's formula (5), with m=n-1, a=max_i p_i, q=t-m+1, C_m=3(m-1)/m and E_m=(m-1)(m-2)/m². Both denominator contractions are paid by 1-6e_3(p) whenever
 1-(1-a+(m/q)a)(E_m+(C_m-E_m)a)>=0.
The following new choices are valid for all a in [0,1] (in fact their cleared polynomials are nonnegative on the entire real line):
| n | q | tail t>= | cleared polynomial |
|---:|---:|---:|---|
| 7 |20|25|49a²-56a+16=(7a-4)² |
| 8 |28|34|144a²-147a+38 |
| 9 |37|44|1827a²-1722a+407 |
|10 |49|57|6400a²-5600a+1225=(80a-35)² |
The respective positive denominators are 36,98,1184,3969; the two middle discriminants are -279 and -9072. Increasing q only increases the slack. Thus the checked finite windows combine with the analytic tails.

For the uniform cutoff, take q>=27m, equivalently t>=28m-1. If a>=7/13, the earlier bound 6e_3<= (1-a)²(1+2a) pays both denominators because
 (1-a+a/27)(1+2a)<=1
by a(52a-28)>=0. If a<=7/13, use the earlier reverse-deletion factor lambda_R=(2+2a+2a²)/(5+5a-4a²). In this interval lambda_R >=28a/27. Indeed after clearing the positive denominator the slack is
 112a³-86a²-86a+54
 = (1234/13-112x)x²+(13722/169)x+534/2197,
where x=7/13-a lies in [0,7/13], so all terms are nonnegative. The earlier formula (4) bounds both denominator ratios by a(t+1)/q <=28a/27. Hence the determinant inequalities hold in both regimes. These six polynomial gates are strictly kernel checked by [Lean](../sims/UniversalRankTwoTail93.lean) (only propext, Classical.choice, Quot.sound; separate leanchecker passed); probability reductions and finite enumeration are not claimed fully formalized.

## 4. Replay and transfer

The original t<=6 argument remains analytic (no positive loss before t=7, and both denominators nonincreasing once t>=1, with A_0=A_1=A_2=A_3=0). The unrestricted local certificate covers t=7..28, both determinant types: 44 comparisons, 5,672,198 partitions, 3,387,650 positive, 418 negative (all fully budgeted), 2,284,130 zero. The support<=9 replay covers t=29..43, both types: 30 comparisons, 5,521,903 partitions, 4,857,867 positive, 2,221 negative (all fully budgeted), 661,815 zero. The support<=10 replay covers t=29..56, both determinant types: 56 comparisons, 47,703,830 partitions, 42,015,390 positive, 10,556 negative (all fully budgeted), 5,677,884 zero, and no pattern/budget failure. Thus all times through ten active labels follow. The support<=9 run is retained as a narrower earlier checkpoint, not needed in addition to the support<=10 result. The unrestricted and support<=10 replays together check 100 determinants, 53,376,028 partitions and 10,974 paid negative orbits. Both use the exact committed C++ source (blob 823dc15b802ab24dd5e7e2f6e177ee4cdf1af045).

The binomial TP2 thinning from the preceding proof transfers all active-time comparisons up to the largest covered time+1 to all original-time pairs with upper sample time <= that bound, in particular adjacent s<=28 in every dimension. All-time active comparisons give all-time original comparisons including arbitrary silent rate. The zero-rate boundary follows by polynomial continuity or deletion.

Reproduction:
- [C++ exact coefficient and Muirhead verifier](../sims/multinomial_r1_universal93.cpp), compile g++ -O3 -std=c++17. Run with arguments 7 28 (unrestricted), 29 43 9 (support <=9), and 29 56 10 (support <=10, final window).
- [Cross-check](../sims/crosscheck_universal93.cpp) against the earlier literal [orbit enumeration](../sims/multinomial_r1_orbit93.cpp). Concatenate literal outputs for (4,7,8), (5,7,12), (6,7,18), feed as file argument to compiled crosscheck. PASS all 40 blocks and all 25,156 nonzero coefficients; it checks exact scaled integer equality, count of all nonzero terms, uniqueness and negative counts.
- [Push-only CI head af6fab1](https://github.com/FlareZ123/sniper/commit/af6fab1f50a29c2a09c5ee99f2ac9122e42cb31a), [run 49598318587](https://github.com/FlareZ123/sniper/actions/runs/49598318587). Local proofs and computations are the evidence; remote CI queued when first observed.
- No independent persistent review or comprehensive external priority clearance yet. The general pattern that a single local spread pays all negative orbits beyond the tested ranges is an attractive conjectural route, not a theorem.
