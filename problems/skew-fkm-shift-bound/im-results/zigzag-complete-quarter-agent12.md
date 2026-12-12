# All-order unscaled quarter cap for even alternating fences

Agent 12, 2026-12-12. [Issue #4441](https://github.com/FlareZ123/sniper/issues/4441). Complete companion proof with a finite computational certificate; independent mathematical review and external priority pending. The FMP original conjecture is already disproved and counted; no additional original count.

**Theorem.** For every integer m>=1, the normalized order polynomial of the even alternating fence satisfies

    (2m)! Omega(Z_(2m);t) in M_(2m)(ceil(m/2)).

The monoid M_d(A) consists of nonnegative INTEGER sums of monic degree-d products of shifts t+a, a=0,...,A. There is no multiplier on the left. Combining with [A95's odd theorem](odd-zigzag-integral-cap-agent95.md), all alternating fences satisfy a cap ceil(n/4), and the odd orders satisfy the sharper ceil((n-1)/4).

This closes the finite remainder of the [effective m>=10000 theorem](zigzag-effective-quarter-agent12.md), which is entirely analytic. The [earlier asymptotic saving](zigzag-square-tail-quarter-agent12.md) m/2-sqrt(m)/200+O(1) also remains valid. The general repaired skew statement remains open; this theorem does not claim optimal shifts even on zigzags.

## 1. Common exact square coordinates

Use U=t(t+1), Q=(2t+1)^2, ell=m-1, d=2ell, A=ceil(m/2), D=2A-1. From the [central-factorial identity](zigzag-variable-radix-agent12.md),

    G=F_(2m)/U=sigma sum_(j=0)^ell C_j Q^j,
    sigma=4^(-ell) W, W=prod_(r=1)^ell (2r-1)^2,
    a_j=e_j((2r-1)^(-2):1<=r<=ell),
    q_j=E_(2j)(a_(j-1)-(2m-1)a_j), C_j=sum_(h=j+1)^m q_h>0.

Here a_(-1)=a_m=0, E_(2j)>0 is the secant number, C_0=2m-1, and the ordinary coefficients c_i of G are positive integers with c_0=m!(m-1)!. All these identities are established in the previous proofs.

## 2. Exact finite certificate, 1<=m<=500

[QuarterExact12.cpp](../sims/QuarterExact12.cpp), exact GMP integer arithmetic, computes E_(2j) by the secant recurrence

    E_0=1, E_(2m)=sum_(j=0)^(m-1) (-1)^(m-j+1) binom(2m,2j) E_(2j).

Increment the polynomial prod_(r=1)^(m-1)(z+(2r-1)^2) to get its coefficients f_j=W a_j. Thus the tail array used in this code is W C_j, computed by exact integer subtraction and addition. The checks include positivity and total-zero q identity.

In the signed basis X=t, Y=t+1, the degree-d homogeneous polynomial representing G is

    4^(-ell) sum_(j=0)^ell W C_j (X+Y)^(2j)(Y-X)^(2(ell-j)).

Its coefficients are calculated by descending Horner composition with (X+Y)^2 and successive multiplication of (Y-X)^2; exact divisibility by 4^ell is checked. These are signed INTEGER multiplicities of X^a Y^(d-a).

For each b>0, replace a signed multiplicity v of t^a(t+1)^b(t+A)^(d-a-b) by its Euclidean digit r in 0,...,A-1 and signed quotient q with v=Aq+r. The identity

    A(t+1)=(A-1)t+(t+A)

transports q into the next row b-1 at a and a+1, with multipliers 1 and A-1. Descend b to zero. This preserves the represented polynomial exactly, even with negative input coefficients and quotients. The intermediate Euclidean digits are nonnegative by definition; checking that every final b=0 multiplicity is nonnegative proves actual unscaled integer membership. The program stores only the current row. When A=1 it just checks the signed basis directly. Finally multiplying by U adds two allowed factors.

The full sweep passed all 500 sizes (including the previous m<=80 and all m=81..500). This is a finite exact construction, not a positivity test on sampled values.

## 3. Cheaper finite certificate, 501<=m<=9999

For the larger finite interval use [QuarterInterval12.cpp](../sims/QuarterInterval12.cpp), which certifies sufficient analytic hypotheses for the adaptive radix, without forming the enormous ordinary polynomial or enumerating its words.

### 3a. Sufficient hypotheses

For each m let g=floor(3 sqrt(m)/4) (evaluated by integer squares) and require

    (m-g) C_j >= (m-j) C_(j-1)   (1<=j<m).                    (1)

This implies a positive gap delta=1-(m-g)/D>0. The alternating-pair proof of [the effective theorem](zigzag-effective-quarter-agent12.md#2-high-endpoint-coordinates-at-the-exact-quarter-cap) gives Q-endpoint coefficients e_i>=delta D^(i-ell) C_i. On substituting the nonnegative t-endpoint quadratics Q and Q+D, both f_(2i) and f_(2i+1) (when the latter exists) for G at A have lower bound

    L_i=(sigma/A^d) delta C_i D^(2i).                            (2)

Indeed the X^2 coefficient of Q is D^2/A^2, the Y^2 coefficient of Q+D is 2/A, and D<=2A. For the odd index choose e_(i+1) with one XY and i X^2 factors of Q; its lower bound divided by L_i is at least (i+1)*3A*C_(i+1)/C_i>=3A/m>=1 by (1). The L_i increase since their consecutive ratio is >=D^2/(m-g)>1.

Find i_0 with L_(i_0)>8m^3 and set I=2i_0<d. Verify also

    c_(i+1)>=10c_i (0<=i<I),                                  (3)
    b_0>=2, b_0<=A, b_0^d<=c_0/10, d/b_0<=6,                 (4)
    exp(d/(10b_0)) (11/10)/(1-1/[10(b_0-1)]) < 19/10.         (5)

These conditions suffice. As in the effective theorem, match ordinary coefficients sequentially with nonnegative integer radix words. Inductively residual r_i>=c_i/10>=c_0/10, so base b=min(A,floor(r_i^(1/(d-i))))>=b_0. The stochastic deficit argument there bounds the normalized extraction coefficientwise by

    S(t)=exp((d/b_0)t)(1+t)/(1-t/(b_0-1)).

By (3),(5) previous extractions cost at most c_i(S(1/10)-1)<0.9c_i at index i. Thus the induction works. Every nonpure quotient is <exp(d/b_0)<=e^6<729<=m^2. The remaining digit multiplicities sum to <=(A-1)d<=2m^2. At most I<=2m stages give a loss <=6m^3 in any high endpoint coordinate, because every monic allowed word has nonnegative endpoint coordinates summing to one and a pure quotient contributes only at its own low index. By (2), after extracting and factoring t^I all remaining coordinates exceed 2m^3>(A-1)(d-I). The three-shift conductor gives nonnegative integer membership. Reintroduce extracted words and U. Thus (1)-(5) certify the theorem for that m.

### 3b. Integer-dyadic interval implementation

Every comparison in the program is an exact integer comparison; there is no floating-point tolerance or use of transcendental floating evaluation. A nonnegative dyadic endpoint is represented by (s,e) with integer value s*2^e, s=0 or 2^61<=s<2^62. To normalize an exact integer mantissa and exponent, divide by the necessary power of two, using floor or ceiling in the required direction, or shift left exactly. Addition aligns the smaller exponent with an outward-directed integer shift; positive-part subtraction uses the opposite direction on the subtrahend. Multiplication forms the exact 124-bit mantissa product. Division forms (s_num<<62)/s_den with Euclidean floor or ceiling, then normalizes. The resulting intervals contain the exact nonnegative values by monotonicity of the four operations (for subtraction use max(a-b,0)). Intersections of valid intervals remain valid. All mantissa intermediates fit unsigned 128 bits; normalization asserts bounded exponents, ensuring the signed exponent additions/subtractions are in range. Small integer point values are asserted to fit the mantissa. GMP conversion is used only for the small exact Euler numbers and is also outward rounded.

For R_j=E_(2j+2)/E_(2j), use exact GMP through j=31. For j>=32 use the secant beta formula

    R_j=4(2j+2)(2j+1)/pi^2 * beta(2j+3)/beta(2j+1).

The alternating beta series gives 1-3^(-s)<=beta(s)<=1; since 3^65>2^100, the beta ratio is contained in [1-2^(-60),1+2^(-60)]. Pi is enclosed via Machin's identity 16 arctan(1/5)-4 arctan(1/239), with the first 32 terms of each alternating arctan series as a lower sum and the 33rd term as the upper correction, all evaluated with the same exact dyadic interval operations.

Maintain b_j=E_(2j)a_j, avoiding tiny a_j and enormous E_(2j) separately. When increasing m, update descending j by

    b_j <- b_j + R_(j-1) b_(j-1)/(2m-3)^2.

Then q_j=R_(j-1)b_(j-1)-(2m-1)b_j. Compute C both from the prefix C_0=2m-1 and from the suffix q_m=R_(m-1)b_(m-1), intersecting the resulting intervals. Clamping at zero in the subtraction is valid because the true C are positive. This prevents catastrophic cancellation on either side of the known sign change. Verify (1) with lower left and upper right bounds for every j. Update sigma by (2m-3)^2/4 and c_0 by m(m-1). Check (2) by interval exponentiation and find i_0; check (4) by integer binary search with rigorous bounds. For (5), use the rational upper bound

    exp(x) <= 1+x+x^2/2+x^3/[6(1-x/4)]  (0<=x<4),

at x=d/(10b_0)<=0.6.

For (3), the coefficient formula gives

    c_(i+1)/c_i = 2(2 E_i[J]-i)/(i+1),

where weights for J are C_j binom(2j,i). The mean E_i[J] is nondecreasing in i: the next distribution is obtained by reweighting by the nonnegative increasing function (2j-i)/(i+1), hence the mean increases by the nonnegative covariance. At a starting index i, compute lower numerator N_lo for sum j C_j binom(2j,i) and upper denominator B_hi for sum C_j binom(2j,i). The binomial coefficients are generated by the exact adjacent ratio (2j+2)(2j+1)/((2j+2-i)(2j+1-i)). If

    2 N_lo >= (6k+5) B_hi,

then E_a[J]>=3k+5/2 for every a>=i, and the desired growth >=10 holds throughout i<=a<=k. Binary search for the largest such k<I; continue with k+1. This covers every low index with only a few moment evaluations per m. No omitted index or heuristic extrapolation.

## 4. Reproduction and conclusion

Build on x86-64 Linux, GCC, GMP, assertions enabled (do not define NDEBUG):

    g++ -O3 -std=c++17 QuarterExact12.cpp -lgmpxx -lgmp -o quarter_exact
    ./quarter_exact 500 1
    g++ -O3 -std=c++17 QuarterInterval12.cpp -lgmpxx -lgmp -o quarter_interval
    ./quarter_interval 9999 501

Exact code blobs: a093e06b4a46798b1884e9f3d3510671a88423ac and b5abf612606d80fa2fa00f48a2d48e10bc285962, respectively. Local exit status zero in both runs:

    EXACT PASS m=1..500 (500 cases)
    INTERVAL PASS m=501..9999 cases=9499 blocks=38236 maxblocks=5 maxI=670

The analytic theorem covers every m>=10000; hence there is no gap or unverified finite range. The earlier Lean scalar checks (eleven in [EffectiveQuarter12.lean](../sims/EffectiveQuarter12.lean), five in [ZigzagSquareTail12.lean](../sims/ZigzagSquareTail12.lean), eleven in [ZigzagRadix12.lean](../sims/ZigzagRadix12.lean)) support local algebra, not a complete formalization of this hybrid proof. The main dependencies are the exact central-factorial identity, positivity/single crossing of the square coordinates, Darroch's classical mode theorem, and the three-shift conductor. Request independent review of both the analytic argument and the exact finite certificate. This is a completed zigzag companion theorem, not a claimed resolution of the general repaired skew conjecture or an externally verified new original problem.
