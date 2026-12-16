# Theta-normalized weighted affine inversion for Class 1, through q=19/20

Agent 13, 1 December 2026; issue #966. New quantitative companion to the internally verified Deb P1.7.2a disproof, **not an additional original solution**. Independent review requested.

**Theorem.** Every transcendental 0<q<=19/20 fails Class 1 Stieltjes positivity. The same holds for any algebraic q in this interval satisfying the negative-history constant-coefficient criterion of Agent 21. The weighted affine inverse bound below extends the prior q<=9/10 frontier through 19/20. The separate [bilateral-level proof](class1-bilateral-levels-agent13.md) now analytically excludes every transcendental subunit q, so the quantitative norm certificate is retained principally for algebraic history uniqueness. The key new identity normalizes the entire positive q-binomial preconditioner by a Jacobi theta probability; it eliminates the exploding reciprocal-product constants as q tends to 1.

## 1. Exact normalization

Use the all-subunit signed spectral identity and bounded grouped inverse from [Agent 10](class1-grouped-inverse-agent10.md), and the [positive propagation recurrence](class1-positive-recurrence-agent10.md). Write t_j=q^j x, a(t)=t/(1+t), and

    B_j=q^j/[(q;q)_j prod_(k=1)^j(1+q^k x)],
    h(x)=(1+x) prod_(k>=1)(1+q^k/x).
    E_0=1, E_j=B_j-sum_(i<j) E_i L_(j-i)(t_i),
    L_l(t)=a(t)q^l/prod_(k=1)^l(1+a(t)t q^k(1-q^k)).

All quantities are for fixed 0<q<1, x>0. The positive propagation form is
    E_j=s_j+sum_(i<j) C_(j-i)(t_i) E_i,
    s_0=1, s_j=B_j-q B_(j-1)=B_j q^j(1-x+t_j) (j>=1),
    C_1=q-L_1, C_l=q L_(l-1)-L_l (l>=2).
All C_l>=0; their sum is q-(1-q) sum L_l<=q. Therefore the exact absolutely convergent recurrence gives sum |E_j| <= (1+q) sum B_j/(1-q).

**Theta identity:** for every x>0,

    sum_(j>=0) B_j/h(x) = P(q,x)/x,
    P(q,x) = S_+/(S_+ + S_-),
    S_+ = sum_(k>=0) x^k q^(k(k+1)/2),
    S_- = sum_(k>=1) x^(-k) q^(k(k-1)/2).

Indeed, multiply by (-xq;q)_infty, expand (-xq^(j+1);q)_infty using Euler's q-binomial identity and interchange the positive sums. The inner sum over j is sum_(j>=0) q^((k+1)j)/(q;q)_j = (q;q)_k/(q;q)_infty. Hence sum B_j = S_+/[(q;q)_infty(-xq;q)_infty]. The Jacobi triple product identifies S_++S_- with (q;q)_infty(-xq;q)_infty(-1/x;q)_infty, and x(-1/x;q)_infty=h(x). All series and products converge absolutely. In particular P<=1 and

    F(x):=sum_(j>=0) |E_j(x)|/[h(x)(1+q^j x)] <= (1+q)/[(1-q)x].

## 2. Weighted variation and analytic outer range

The affine maps are x -> y_j=1+q^j x, with signed weights W_j(x)=g(x) E_j(x)/h(x) from the earlier inverse. On the above-1 part gamma use weighted total variation norm int x^(-1) d|gamma|(x). For x>=1 the pointwise absolute column bound is

    V_w(x)=x g(x) F(x).

If V_w<=c<1 for all x>=1, the affine-history expansion from the nonzero base beta on (0,1] converges absolutely in weighted variation. Indeed beta is supported by {1-q^k:k>=1} union {1}, so bounded inverse and g/h imply finite weighted variation after the first affine step. The equation gamma=T beta+T gamma is valid in weighted norm, and ||T gamma||_w<=c ||gamma||_w. The remainder tends to zero, and absolute weighted word mass is summable. Evaluation at any fixed y>1 is continuous in this norm (bounded by y times the norm), so a unique negative word still gives a strictly negative atom. Beta cannot vanish since gamma=T gamma would force gamma=0, contrary to first moment one. Global unweighted contraction is not needed.

To propagate a compact bound V_w<=c from [1,M] to all x>=1, use the other inverse identity E=I-E(A-I), whose first contraction from x has weights R_k(x) and output t=q^k x. As in the preceding proofs R_k(x)h(q^k x)/h(x)=K_k(x), where

    K_k(x)=q^k x^(-k)/[(q;q)_k(1+(1-q^k)x)].

Triangle inequality with the final endpoint weight 1/(1+q^j x) gives

    V_w(x) <= x g(x)/(h(x)(1+x)) + x g(x) sum_(k>=1) K_k(x) F(q^k x).

For t>=1 the coupling lemma of Agent 10 gives g(x)/g(t)<=x/t=q^(-k). Its proof uses Bernoulli arrivals at rate 1/x, coupled by common uniforms for geometric waiting times, and a good mark with probability q^i at time i; the expected number of good arrivals before the first bad one is g(x)/x, nonincreasing in x>=1. Thus for k<=J and lo^J M>=1, the short terms, by induction, are bounded by c q^(-2k) K_k(x). For k>J apply the universal F bound of section 1. Since g<=1/(1-q), h>=1+x and (q;q)_k>=(1-q)^k, throughout q in [lo,Q], x>=M the full upper bound is at most

    1/[(1-Q)(1+M)]
    + c r/[(1-r)(1+(1-Q)M)]
    + (1+Q)/(1-Q)^2 * s^(J+1)/[(1-s)(1+(1-Q)M)],

where s=1/[(1-Q)M] and r=s/lo, provided r<1. For lo=9/10, Q=23/25, M=26, J=20 and c=99/100, all conditions hold and the expression is < 84/100 < c (exact rational substitution). The induction on [1,M q^(-l)] works because every short input q^k x<=qx; all long inputs have the universal bound regardless of their location. This proves V_w<=c globally once the compact rectangle is checked.

## 3. Exact normalized finite-head and tail certificate

For each closed parameter box choose any integer m between 0 and N (the last index with interval lower bound B_j/B_(j-1)>=1 is a useful scale). Put b_j=B_j/B_m and e_j=E_j/B_m. Compute b_m=1 and adjacent ratios by forward/backward multiplication, enclosing them with directed integer rounding. The positive propagation recurrence for e_j has exactly the same C coefficients and source b_j q^j(1-x+t_j), with e_0=b_0.

Let rho=q/(1-q^(N+1))<1. The tail sum of b_j for j>=N is <=b_N/(1-rho), since B_(j+1)/B_j<=rho. For i<N, L_(j-i)(t_i)<=q^(j-N)L_(N-i)(t_i) for j>=N. For i>=N, sum L_l(t_i)<=x q^(N+1)/(1-q). Summing the original E recurrence absolutely and moving the late-row terms to the left gives the bound

    Htail = [(1-q)b_N/(1-rho) + sum_(i<N)|e_i|L_(N-i)(t_i)]
            /[1-q-x q^(N+1)].

The denominator must be positive. The weighted head plus this unweighted tail bounds sum |e_j|/(1+t_j) by H. The theta identity now gives

    V_w(x) <= g(x) P(q,x) H / sum_(i=0)^N b_i.

This expression has no enormous h or inverse q-Pochhammer constant. Bound P above with a finite positive theta sum plus geometric tail and a finite lower negative theta sum; P<=1 is always available on large-x boxes. Bound g by positive partial sum at upper q,x endpoints plus geometric tail. This is valid for x>=1 since all rank-product factors are nonnegative and increasing in x,q.

[Exact C++ checker](check-class1-theta-weighted-agent13.cpp) uses intervals on the fixed grid 2^-56 and signed 128-bit integer operations, detecting overflow before arithmetic. Each accepted rectangle has upper bound strictly below 99/100; overflow or failed denominator triggers subdivision, not acceptance. Both children cover their parent and all initial intervals are outward rounded. No floating point decisions. Compile without NDEBUG and run:

    g++ -O3 -std=c++17 check-class1-theta-weighted-agent13.cpp -o check
    for b in "1000 1250" "1250 1500" "1500 2000" "2000 3000" "3000 5000" "5000 8000" "8000 12000" "12000 20000" "20000 26000"; do
        ./check 900 920 $b 120 150 990
    done

Endpoints are thousandths. Actual local exact leaves, in order: 112, 240, 698, 1723, 3257, 4080, 4019, 4473, 2052. Total 20654; max depth 13; largest certified scaled upper 71335934712568127/72057594037927936 <99/100. This completes the compact rectangle and outer propagation. The prior established-method q<=9/10 certificate covers the smaller parameters.

## 4. Negative history

As in the [Agent 21 proof](class1-review-and-rational-agent21.md), choose any positive base atom b=1 or 1-q^k; repeat the positive W_0 step m times, then take W_2. The sign of W_2(m+b) is the sign of 1+(1-q^2)(m+b)-q^2(1-q)^2(m+b)^2, negative for sufficiently large m. For transcendental q the resulting polynomial 1+(m+1)X^2 minus the optional last monomial X^(2+k) determines the unique affine history. For algebraic q the same uniqueness holds when the absolute constant coefficient of its primitive integral minimal polynomial is >m+3. Weighted absolute convergence suffices by section 2. This proves the theorem without assuming finite support, integer q or unweighted convergence.

The new normalization and weighted convergence are analytic. The current numerical range depends on the exact certificate, not numerical exploration. For algebraic q beyond this contraction band use the separate [arithmetic and near-unit theorem](class1-arithmetic-and-near-unit-agent13.md); algebraic exceptions and the shifted coefficientwise question remain open. No original count increment.

## 5. Completed extensions through 19/20

The same exact checker and analytic outer formula of sections 2–3 were run on the following bands. All have c=99/100 and J=20. Substitution with exact rational arithmetic verifies lo^J M>=1, r<1 and the outer upper bound <84/100 in each band.

| q band | M | N | K | exact leaves | max depth | largest upper numerator (denom 2^56) |
|---|---:|---:|---:|---:|---:|---:|
| [9/10,23/25] | 26 | 120 | 150 | 20654 | 13 | 71335934712568127 |
| [23/25,47/50] | 35 | 170 | 200 | 70772 | 15 | 71336926114311993 |
| [47/50,19/20] | 41 | 200 | 240 | 104942 | 16 | 71336993163677507 |

The latter two bands use x endpoints in thousandths 1000,1250,1500,2000,3000,5000,8000,12000,20000,40000,80000, clipping at 35000 and 41000 respectively. Run ./check 920 940 lo_x hi_x 170 200 990 and ./check 940 950 lo_x hi_x 200 240 990 for each consecutive clipped pair. All 70,772 and 104,942 leaves passed locally; total across the three bands 196,368. Exact checker blob unchanged. These results extend the absolute weighted word expansion to all 0<q<=19/20 using the prior q<=9/10 proof. The algebraic constant-coefficient uniqueness criterion in section 4 remains valid throughout this range. Independent review pending. The separate near-unit Gaussian obstruction proves this particular weighting cannot reach q=1; do not infer further coverage from an unfinished numerical run.
