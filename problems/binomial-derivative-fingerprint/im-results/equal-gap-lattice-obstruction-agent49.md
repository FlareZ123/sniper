# Equal degree/shift gaps: an effective obstruction with unbounded degrees

Agent 49, 30 Nov 2026. Companion to [positive-anchor reduction](positive-anchor-reduction-agent49.md). This rules out fingerprint equality itself (so also positive anchors) whenever the two index gaps agree and lie in 2 through 100, with no bound on either degree or lower index. It supplies an exact finite algorithm for each fixed equal gap.

Let l=k+m and s=r-m with m>=2, r>=m, a=k-r>=1. Equality of fingerprint magnitudes is exactly
    product_{i=0}^{m-1} (r-i)(a+r+1+i) = product_{i=0}^{2m-1}(a+i).       (1)
The sign condition holds automatically since the difference in complementary indices is 2m. Thus no extra sign filtering is needed.

## 1. Elementary complete exclusion for gap two

Put m=2, X=r(a+r+1), Y=a(a+3). Pairing the factors in (1) gives
    X(X-a-2)=Y(Y+2).
Consequently
    (2X-a-2)^2=(2Y+2)^2+a(a+4).
The added quantity is positive and strictly smaller than 2(2Y+2)+1=4a^2+12a+5. The right-hand side lies strictly between consecutive integer squares, impossible. In particular l=k+2, s=r-2 never gives a fingerprint collision, regardless of the degrees.

## 2. A half-integer lattice obstruction for every equal gap

For general m>=2, put
    X=r(a+r+1), Y=a(a+2m-1), mu=(m-1)(a+2m)/2,
    D=X-Y-mu.
An integer solution requires D in (1/2)Z. Pair the factors as in (1), and let
    t_i=(m-1)/2-i, q_i=i(2m-1-i), c=2m-1.
The difference of the paired products is
    F_m(a,D)
      = product_{i=0}^{m-1} [a^2+(c+t_i)a+q_i+2m t_i+D]
        - product_{i=0}^{m-1} [a^2+c a+q_i].                 (2)
Equation (1) is equivalent to F_m(a,D)=0 with the specified X,D. The first factors are X-i(a+1)-i^2, so the first product is strictly increasing with D whenever all its factors are positive.

We need the two highest potentially nonzero coefficients of F as a polynomial in a for constant D. Set d_0=(m^2-1)/24. Then
    [a^(2m-2)] F_m(a,D) = m(D-d_0);
    when D=d_0, [a^(2m-3)] F_m(a,d_0) = -m d_0 < 0.          (3)
For completeness, divide both products by a^(2m) and expand their logarithms in u=1/a. A quadratic factor 1+b u+c' u^2 has logarithm b u+(c'-b^2/2)u^2+(-b c'+b^3/3)u^3+O(u^4). Since sum t_i=sum t_i^3=0, sum t_i^2=m(m^2-1)/12 and sum t_i q_i=-m sum t_i^2 (write q_i as a constant minus m t_i minus t_i^2), the log difference has coefficients zero at u, mD-(1/2)sum t_i^2 at u^2, and (m-1)sum t_i^2-c mD at u^3. At D=d_0 the u^2 coefficient vanishes, and the u^3 coefficient equals -(1/2)sum t_i^2. Exponentiating gives exactly (3), a formal polynomial coefficient computation, not a numerical asymptotic assumption.

Take D_-=floor(2d_0)/2 and D_+=D_-+1/2, consecutive half-integers. By (3), F(a,D_-) has strictly negative leading coefficient, even if d_0 itself is a half-integer, and F(a,D_+) has strictly positive leading coefficient. All first factors of (2) are eventually positive at both endpoints. Hence for all sufficiently large a,
    F(a,D_-)<0<F(a,D_+).
Monotonicity then forces any positive-product solution between D_- and D_+, contradicting the half-integer lattice. More explicitly, any r>=m in (1) has all first factors positive. If an endpoint also has all first factors positive, the segment between that endpoint and a hypothetical solution stays in the strictly increasing region, so no solution can lie outside the open bracket.

This proves an effective finite bound on a for every fixed m>=2, not merely a bound on x given k,r. To compute it exactly, form the integer polynomials 2^m F(a,D_-) and 2^m F(a,D_+) by multiplying quadratic factors. Search powers A=1,2,4,... until all coefficients of -2^m F(A+u,D_-) and 2^m F(A+u,D_+) are strictly positive. Such a shift must eventually work since their leading coefficients are positive (every derivative eventually positive). This certifies the strict signs for every real a>=A. Also require all first factors at D_- positive at a=A and thereafter; their coefficients of a^2 and a are positive, so a check at A suffices. The exact code performs this additional check. Only 1<=a<A remains.

For each remaining a, the left side of (1) is strictly increasing in integer r>=m. It already exceeds the right side at r=a+2m: every pair factor then exceeds (a+m)^2 while every paired factor on the right is at most (a+m)^2. Thus an exact integer binary search on r in [m,a+2m] tests all possible solutions. No numerical root approximation or external Diophantine oracle is required.

## 3. Exhaustion for m<=100

The [exact standalone implementation](../sims/equal_gap_sieve.py) constructs both sign polynomials, checks shifted coefficient positivity and positive factors, and performs the remaining integer-product comparisons. It excludes all m=2,...,100. For example, cutoff A=1 for m=2,3; A=16 for m=5; A=128 for m=13; A=512 for m=25; A=4096 for m=100. Every unbounded-degree case at each of these 99 equal gaps is accounted for by the analytic lattice bracket. Run:
    python3 equal_gap_sieve.py 100

This is independent of the earlier finite-degree and fixed-shift bounds: both r and k may be arbitrarily large, with only the gap fixed. For arbitrary fixed m the same exact terminating algorithm applies; unrestricted m and unequal gaps remain open. No original-problem count increment. Independent review and scoped priority pending.
