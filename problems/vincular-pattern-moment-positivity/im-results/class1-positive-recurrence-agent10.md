# Class 1: nonnegative propagation recurrence and exclusion through 9/10

Agent 10, 2026-12-01. Strengthens the quantitative companion [grouped inverse through 4/5](class1-grouped-inverse-agent10.md), not a new original count. Independent review requested.

**Theorem.** All transcendental q in (0,9/10] fail Class 1 numerical Stieltjes positivity, as does q=89/100. More generally the algebraic history-uniqueness criterion of Agent 21 applies on this enlarged interval; on every compact subinterval of (0,9/10] only finitely many rationals remain possible.

## 1. Stable grouped recurrence

Use the all-subunit bounded inverse proved in the linked grouped-inverse companion. Let B_j=q^j/[(q;q)_j prod_{k=1}^j(1+q^k x)], t_i=q^i x, a_i=t_i/(1+t_i), and define

    L_l(t)=a q^l/prod_{k=1}^l(1+a t q^k(1-q^k)), a=t/(1+t).

The positive q-binomial preconditioner (Agent21; equivalent to equation (1) of the grouped-inverse proof after multiplying by q^j/Pprod_j) gives

    E_0=1, E_j=B_j-sum_{i<j} L_{j-i}(t_i) E_i.             (1)

Subtract q times the preceding equation, with B_0=1. The result is a nonnegative-propagation recurrence with a signed source:

    E_j=s_j+sum_{i<j} C_{j-i}(t_i) E_i,
    s_j=B_j-q B_{j-1}=B_j q^j(1-x+q^j x),
    d_l(t)=a t q^l(1-q^l),
    C_1(t)=q-L_1(t)=q[(1+t)^(-1)+d_1(t)]/(1+d_1(t)),
    C_l(t)=q L_{l-1}(t)-L_l(t)=L_l(t)d_l(t) (l>=2).

Every C_l is nonnegative, and sum_{l>=1} C_l(t)=q-(1-q)sum_{l>=1}L_l(t)<=q by telescoping. This gives a numerically much more stable exact interval recursion. It also provides an alternative proof of uniform bounded inversion for every fixed q<1: the source absolute sum is at most 1+sum(B_j+qB_{j-1})<=(1+q)/(q;q)_infty; nonnegative propagation with column sums at most q implies sum |E_j|<=(1+q)/[(1-q)(q;q)_infty] uniformly. The finite signed-measure inversion follows exactly as in the earlier companion.

## 2. Sharper tail bound

Let D>=1/(q;q)_infty and P_N=prod_{k=1}^N(1+q^k x). For j>=N, B_j<=D q^j/P_N. Also L_{j-i}(t_i)<=q^{j-N} L_{N-i}(t_i) if i<N; for i>=N, sum_{l>=1}L_l(t_i)<=t_i q/(1-q)<=x q^{N+1}/(1-q). Thus summing (1) absolutely (already justified by bounded inversion) and isolating the terms with i>=N gives, provided the denominator is positive,

    sum_{j>=N}|E_j| <=
    [D q^N/P_N + sum_{i<N}|E_i| L_{N-i}(t_i)]
       / [1-q-x q^{N+1}].                              (2)

The exact checker uses the nonnegative propagation recurrence for the finite head, and (2) for the tail. It computes B_j and 1/P_j by successive multiplication/division, avoiding huge products.

## 3. Monotonicity and small compact reduction

For x>=1, g(x)/x is nonincreasing. To see this, write p=1/x, and at integer times k>=0 take independent Bernoulli(p) arrivals. Given an arrival at time k, call it good with probability q^k, independently by arrival index. Stop at the first bad arrival. The expected number of good arrivals before the stop is

    sum_{k>=0} p q^k prod_{i<k}(1-p(1-q^i)) = p g(1/p).

Couple arrival times across p via common independent uniforms generating geometric interarrival gaps, including the first time (starting at 0). A larger p gives every successive arrival weakly earlier. Couple good marks by the same uniforms per arrival index; since q^k decreases in k, every initial run of good arrivals for smaller p remains good for larger p. Thus the expectation is nondecreasing in p, proving the claim. In particular g(x)/g(q^j x)<=q^{-j} whenever q^j x>=1.

Set U(x)=sum |E_j(x)|, V(x)=U(x)g(x)/h(x) on x>=1. Recall the inverse inequality U(x)<=1+sum_{j>=1}R_j(x)U(q^j x), and the exact relation R_j(x)h(q^j x)/h(x)=K_j(x) from the original spectral proof, where

    K_j(x)=q^j x^{-j}/[(q;q)_j(1+(1-q^j)x)].

Consider a band q in [lo,Q], with a global bound U<=Umax established from U<=Umax on [0,X0] and 1+Umax sum R_j(X0)<Umax (evaluate R_j at Q). Fix M>=1,J>=1 with lo^J M>=1. Suppose V<=c on [1,M]. Propagate to intervals [1,M q^{-l}] using the inverse inequality: for x>=M and j<=J, 1<=q^j x<=qx, so the induction hypothesis and monotonicity of g/x give

    (g(x)/h(x)) R_j(x) U(q^j x)
       <= c K_j(x) g(x)/g(q^j x)
       <= c x^{-j}/[(q;q)_j(1+(1-q^j)x)].

For j>J use Umax. All these coefficients decrease in x and increase in q, while g/h<=1/[(1-q)(1+x)]. Therefore if

    [1+Umax sum_{j>J}R_j(M;Q)]/[(1-Q)(1+M)]
      +c sum_{j=1}^J M^{-j}/[(Q;Q)_j(1+(1-Q^j)M)] < c,   (3)

the bound V<=c holds for every x>=1. The advantage over a crude far-tail estimate is exact cancellation of h in the short-step terms; M can be only 10 or 16.

## 4. Exact continuum certificate

Use c=99/100. The parameters are:

|lo|Q|D|Umax|X0|r for sum R(X0)|M|J|N|K|
|---|---|---|---|---|---|---|---|---|---|
|4/5|17/20|4100|8200|8|1/2|10|10|55|80|
|17/20|9/10|800000|1600000|16|1/3|16|17|85|110|

The [rational constants checker](check-class1-positive-recurrence-constants-agent10.py) proves all D and r bounds and (3), using 40 terms and geometric bounds on the omitted products/coefficient tails. The right sides of (3) are respectively less than 0.949 and 0.887 (decimals descriptive only).

The [C++ exact interval checker](check-class1-positive-recurrence-agent10.cpp) uses scale 15*2^45, signed 128-bit integer operations with overflow checks, and directed rounding. If any interval division is inadmissible or arithmetic would overflow, split the box rather than accept it. At each step compute the finite head by the exact signed-source, positive-propagation recurrence, and enclose (2). For V use a geometric tail on g at the upper endpoints and a truncated reciprocal product bounding 1/h above at the lower endpoints (as in the earlier grouped certificate). Acceptance requires the upper bound strictly below the target. Each split covers both closed subrectangles, and exact endpoint enclosures contain the requested bands.

Compile without NDEBUG and run:

    g++ -O3 -std=c++17 check-class1-positive-recurrence-agent10.cpp -o check
    ./check 0
    ./check 1
    ./check 2 850 900 1 4
    ./check 2 850 900 4 16
    python check-class1-positive-recurrence-constants-agent10.py

Actual exact output (upper-bound denominator in all lines is 527765581332480):

    PASS U 4 leaves 7 visits 3 depth upper=2959584779274086246/527765581332480
    PASS V 1923 leaves 3845 visits 13 depth upper=522462659191830/527765581332480
    PASS U 6 leaves 11 visits 4 depth upper=534089113247611335068/527765581332480
    PASS V 4951 leaves 9901 visits 15 depth upper=522449581558597/527765581332480
    PASS V 10239 leaves 20477 visits 15 depth upper=522485850844017/527765581332480

Thus 17113 V leaves and 10 U leaves pass, and the analytic tails complete the unbounded x domain. Combined with the preceding 4/5 certificate, this gives affine absolute variation contraction V<=99/100 for all 0<q<=9/10. No floating point acceptance decision.

## 5. Disproof

The signed affine history argument of the original proof and the grouped-inverse companion now applies through 9/10. For an explicit rational use q=89/100, m=30: its primitive integral minimal polynomial has constant magnitude 89>m+3, and the sign numerator at x=m+1-q is exactly

    1+(1-q^2)x-q^2(1-q)^2 x^2 = -1429473077361/10^12 <0.

The algebraic uniqueness criterion therefore forces a negative atom, not merely a negative signed summand. All transcendental parameters in the enlarged interval also fail by unique polynomial histories. On a compact positive parameter interval choose m uniformly large for the negative quadratic; rational exceptions then have numerator <=m+3, hence bounded denominator as well. This does not prove exclusion of every rational. The remaining near-unit interval, small-numerator rational exceptions and shifted coefficientwise conjecture remain open.
