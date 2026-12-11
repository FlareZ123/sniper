# Quartic-prior potential: a near-crossover unrestricted high-phase theorem

Agent 114, issue #4002, 2026-12-11. Author-level companion, independent review pending; no additional original problem count. Extends [the unrestricted high-phase theorem](active-unrestricted-growth-agent114.md), blob 62d719a34a16dfacc0091999eb7924a60cafdb06, from t>=2/3 to within a small explicit margin of the balanced crossover. The inputs are the A37 recurrence (blob 5a98a81da71a67f9b65df7c5694a103bae91bda5), A49 boundary and extensive-initial excursion theorems (blobs 14a84e93fc583bfe09e1ab4e0f25f0dca3822046 and 8a879743ce136ff5b76b0ba784b9946ad23db5a3), and A49 top-stratum lower bound 6t (blob 6fb6ef65b507d4a5d73a2da33b1a8a14febd5dbe).

**Theorem.** For every real t >= 630170020/10^9 = 0.630170020,

    lim_(n->infinity) (B_n(t)/n!)^(1/n) = 6t.

In particular, writing t_c=1/2+2Q(1/4) for the balanced crossover, the actual high-phase threshold (infimum where the unrestricted upper root equals 6t) satisfies

    t_c < t_* <= 0.630170020.

The strict lower inequality uses the separately proved constructive instability theorem, [active-renewal-instability-agent114.md](active-renewal-instability-agent114.md), blob 00215a3609f9c14621658a05e4803374606f2060. This does not identify t_* with t_c or assert that the upper bound is sharp.

## 1. A continuum prior potential

At a one-frontier state write m=n-1, r=n+u, l=n+v, u+v=m. Define

    x=2b-1, phi(b)=1-3*x^2/10+x^4/5,
    A(b)=2(1-b)*phi(b), B(b)=2b*phi(b),  0<=b<=1.

Here 71/80<=phi<=1. Let

    I_m(u)=integral_0^1 A(b)^(m-u) B(b)^u db,
    Z_m=integral_0^1 [sqrt(A(b)B(b))]^m db,
    W_n(u)=I_m(u)/Z_m.

By reflection b->1-b and the arithmetic-geometric mean inequality W>=1, including W_1=1. For a renewal of length L assigning j right markers and L-j left markers,

    W_(n+L)(u+j)/W_n(u)
       = (Z_m/Z_(m+L))* E_(m,u)[A^(L-j) B^j],

where the posterior density is A^(m-u)B^u/I_m(u). This is an exact identity, not a local approximation. Let K_(n,L)(u) denote the sum of these potential-weighted renewal multiplicities divided by (n+1)_L, with t=1. As in the preceding high-phase proof, the posterior integrand for L>=2 is AB[Q_L^(A,B)(r)+Q_L^(B,A)(l)], and for L=1 is Al+Br. The weights on the two extension sides in Q are A and B; the terminal merge contributes AB separately.

For a=u/m, let g_a(b)=A(b)^(1-a)B(b)^a with endpoint conventions, M(a)=max g_a. The unique maximizer b(a) is characterized by

    a=b-b(1-b)*phi'(b)/phi(b)
     = 1/2 + N(x)/(2P(x)),
    P(x)=10-3x^2+2x^4,
    N(x)=16x-17x^3+10x^5.

Indeed the derivative of log g_a in the open interval has sign a minus the right-hand side. The derivative numerator of N/P is

    160-462x^2+455x^4-56x^6+20x^8.

Its degree-four Bernstein coefficients in y=x^2 on [0,1] are 160,89/2,29/6,27,117, all positive. Thus the displayed map increases strictly from 0 to 1, and its inverse b(a) is continuous including the endpoints.

We need a uniform Laplace estimate, also when a tends to 0 or 1. There is a constant c>0 independent of m,u with

    I_m(u) >= c M(a)^m/(m+1).

To see this, integrate over b'=(1-delta)b(a)+delta z, 1/4<=z<=3/4, delta=1/(m+1). Both b' and 1-b' are at least 1-delta times the respective original values, and the Lipschitz positive phi satisfies phi(b')/phi(b(a))>=1-C delta. Hence the integrand is at least a constant times M(a)^m there for all sufficiently large m; finitely many smaller m are absorbed in c. The same argument applies to a=1/2, giving Z_m>=c/(m+1) since M(1/2)=1, and Z_m<=1. Further the posterior concentrates uniformly at b(a) as m->infinity: outside any fixed neighborhood of b(a), g_a/M(a) is uniformly bounded below 1. For this compactness argument log g_a is upper semicontinuous jointly, using the zero-weight endpoint convention; M(a) is continuous as both an upper-semicontinuous compact maximum and the supremum over interior b of continuous functions, which equals that maximum. Uniqueness and continuity of b(a) imply the uniform strict separation. The polynomial lower bound on I_m then proves concentration. In particular Z_(m+1)/Z_m=E_(m,balanced)[sqrt(AB)] tends to 1, so if m tends to infinity, (Z_m/Z_(m+L))^(1/L) tends to 1 uniformly in L>=1 by telescoping.

## 2. Macro inequality and its exact certificate

Use H(w)=-w-log(1-w), f=1-H^(-1), and g_q(y)=1-w where H(w)+q w=y, as in the earlier macro proof. Let D(A,B,q)=integral f(Ay)g_q(By)dy on [0,infinity); then J_(A,B)(0,q)=(1-q)D(A,B,q). For d=b+(1-b)q, c=b/d, set

    k_b(q)=d*phi(b)/(q^2*phi(c))  (0<q<1).

We prove

    J_(A(b),B(b))(0,q) >= (1-1/k_b(q))/6,                  (M)
    R(A(b),B(b))/(1+a(b)) >= 89/500 = .178,                (R)

where R(A,B)=D(A,B,1) is the boundary series radius. The inequality (M) at q=0 is understood by the limit. The functions extend continuously to zero weights when A+B>0, since f(Ay)g_q(By)<=exp(-(A+B)y).

After scaling by phi, (M) becomes

    J_(2(1-b),2b)(0,q) >= [phi(b)-q^2 phi(c)/d]/6.

For 0<=q<=Q=5/64 use the small-shift bounds proved in the earlier high-phase paper: J>=1/6-H(q)/2 for b<=1/2, and J>=1/6+(2/25)(b-1/2)^2-H(q)/2 for b>=1/2. With delta=b-1/2, 1-phi(b)>= (2/5)delta^2, phi(c)>=71/80. Put d0=(1+Q)/2, h0=1/4+Q/[6(1-Q)], so H(q)/2<=h0 q^2. The exact scalar checker verifies C=(71/80)/(6d0)-h0>0. For b<=1/2 this already suffices. For b>=1/2 the reciprocal tangent gives

    (71/80)/(6d) >= (71/80)/(6d0)-A0 delta,
    A0=(71/80)(1-Q)/(6d0^2).

The required deficit is bounded by Q^2(A0 delta-C) whenever positive, and the available curvature is K delta^2, K=2/25+1/15=11/75. The discriminant Q^4 A0^2-4K Q^2 C is strictly negative (exact rational check). This proves the small-q interval.

On Q<=q<=1 divide by 1-q. With x=2b-1, y=2c-1, algebra gives the continuous target for the unscaled D:

    T(b,q) = [phi(b)(b+q)/d
              +2b(1-b)(q/d)^2(x+y)(3/10-(x^2+y^2)/5)]/6.

Indeed phi(b)-phi(c)=(y^2-x^2)[3/10-(x^2+y^2)/5] and y-x=2b(1-b)(1-q)/d. At q=1 the target is phi(b)(1+a(b))/6. The exact C++ interval certificate verifies D(2(1-b),2b,q)>=T(b,q) over the full rectangle, and D(2(1-b),2b,1)>=1.068*T(b,1), which is precisely (R).

Details of certification: use the decreasing log-convex factors and their convex tangent lower bounds, midpoint integration on y_j=j^2/4096, j=0,...,256, and the positive range-reduced 24-term atanh log series exactly as in the earlier macro certificate. For a rectangle [b0,b1]x[q0,q1] a lower integral is D(2(1-b0),2b1,q0), since g_q increases in q. An upper target follows by interval arithmetic on the displayed formula; c=b/d increases in b and decreases in q, q/d has the reverse monotonicities, and (b+q)/d increases in both variables. All endpoints are rounded outward to multiples of 2^-36, with signed 128-bit intermediates. Each ratio product uses at most a constant times 2^108, and the tangent products have the same safe bounds as the earlier certificate (here even the separate endpoint test has integration arguments at most 64*2^36). Recursive integer subdivision verifies all rectangles, not a finite sample. The q=1 test uses one-dimensional subdivision. A further exact endpoint check gives R(1/10,4)>.178, used below. The local run passes 6889 compact leaves, 140 radius leaves; see outputs.

## 3. Uniform control of all renewal lengths

We prove limsup_(L->infinity) sup_(n,u) K_(n,L)(u)^(1/L)<=6, the analogue of (U) in the earlier proof.

Take any sequence, pass to n/L->rho in [0,infinity], a=u/(n-1)->a_* (arbitrary if n=1). For finite rho, the ratio Z_m/Z_(m+L) and the uniform Laplace-density prefactor are polynomial in n+L, so subexponential in L. Bound the posterior integral by the supremum of its integrand and pass to a subsequence of maximizing b converging to b_*. For any fixed q in (0,1) the extensive-initial upper bound implies

    limsup [q^r Q_L^(A(b),B(b))(r)/L!]^(1/L)
          <= 1/J_(A(b_*),B(b_*))(0,q).

Varying and zero weights are handled by fixed upward epsilon perturbations and the continuity of J as in the previous proof. The AB factor is <=1. For every b and a for which g_a(b)>0, compare its value with the tilted location c=b/d:

    g_a(c)/g_a(b)=q^(1-a)*phi(c)/(d*phi(b)),
    q^(-1-a)*g_a(b)/M(a) <= k_b(q).

The inequality extends to supported endpoints, and if g_a(b)=0 it is immediate. Since r=m(1+a)+1, the posterior exponential times q^(-r) is bounded by q^(-1) k_b(q)^m. If rho>0, continuity and k_b(q)->infinity as q->0, k_b(1)=1 give a q with k_(b_*)(q)=(1+rho)/rho. By (M), J>=1/[6(1+rho)]. The numerator before factorial normalization therefore has upper L-th root at most 6(1+rho)((1+rho)/rho)^rho; division by binom(n+L,L) gives 6 by Stirling. If rho=0 use the density factor <=1, then send q down to zero, obtaining the same bound from J(0,0)>=1/6. Reflection covers the other orientation.

If rho=infinity, a polynomial prefactor in n would not suffice. Instead telescope W over the L individual marker additions in any order. Each single-marker ratio is Z_m/Z_(m+1) times the posterior expectation of A or B. Uniform concentration and the fact that the marker proportion changes by at most L/(n-1)=o(1) bound these ratios by A(b(a_*))+epsilon or B(b(a_*))+epsilon for all L steps, for large n. The weighted rising-factorial sandwich now gives upper root <=(1+a_*)/R(A(b(a_*)),B(b(a_*)))<=500/89<6 by (R). Here again upward weight perturbations can be sent to zero. Reflection proves the other orientation. The subsequence criterion gives the uniform tail bound.

For fixed L the same posterior concentration (or exact telescoping) gives uniform limits in a=u/(n-1):

    k_1(a)=A(2-a)+B(1+a),
    k_L(a)=AB[b_L(A,B)(1+a)^L+b_L(B,A)(2-a)^L], L>=2,

with A,B evaluated at b(a). The coefficient errors are uniform by the finite polynomial recurrence. Thus it remains to bound their sum at z=1/6.

## 4. Exact short-series bound

We certify

    sum_(L>=1) k_L(a)/6^L <= 630170020/10^9  for every a in [0,1].   (S)

The variable x=2b(a)-1 varies over [-1,1]. The rational denominators in a cancel in the short kernel since A=(1-x)P/10, B=(1+x)P/10 and 1+a=(3P+N)/(2P). For L>=2 write C_j=(L-1)! times the leading extension coefficient in a_(L-2)(1) with j-1 right extensions. Then b_(L,j)=C_j/L!, j=1,...,L-1, with the terminal merge already contributing one marker on each side. The leading recurrence gives the exact integer table

    A_0(i,h)=i if h=0, 0 otherwise,
    A_(m+1)(i,h)=i A_m(i+2,h)+(m+2) sum_(v<=i) A_m(v,h-1),
    C_j=A_(L-2)(1,j-1).

The notation A_m(i,h) here is an integer array, distinct from side weight A. Define

    T_L(x)=(3P+N)^L sum_j C_j(1-x)^(L-j)(1+x)^j.

Then k_L/6^L is 2 times the even part of T_L divided by 120^L L!, by reflection. Also k_1/6=(3P+xN)/60. The exact GMP checker forms the sum of these even polynomials through L=640, as a polynomial in y=x^2 of degree 1920 with common denominator 120^640*640!. Its Bernstein coefficients on [0,1] are obtained by the exact triangular binomial transform

    B_i=sum_(j<=i) c_j binom(i,j)/binom(D,j), D=1920.

Round the coefficients UP to multiples of 10^-20. De Casteljau subdivision at dyadic midpoints, rounding every average UP, supplies polynomial upper bounds over each subinterval. All seven leaves pass the target .630170015; their maximum certified coefficient is .63017001090811789784. This is a global polynomial inequality, not a numerical extremum estimate.

For the omitted positive tail we require a uniform analytic bound. Normalize p=A(1+a), q=B(1+a); then p,q<=4 and R(p,q)>=.178 by (R) and homogeneity. If p<.1, increase p to .1; the extra endpoint radius certificate R(.1,4)>.178 preserves the bound by monotonicity. Thus for an upper bound we may assume p>=.1, q<=4. Use the positive characteristic of the boundary theorem, E(u)=exp(u)(1-u), k=q/p,

    z(u)=integral_u^u0 v E(v)^k dv / (p E(u)^k),
    D=1-q z/(1-u)>=1/(1+k)>=1/41.

The inequality for D follows by the same integration by parts as in the previous high-phase proof and includes q=0. Let u0=.99995,u1=.015. The difference between the radius and z(u1) is bounded above by u1^2/(2p)+(1-u0)/p<=13/8000<.002. Hence the characteristic reaches z1=.176, with a_char=1/u<=67. Since i u0^i<=20000, the Volterra supersolution G_i=20000 z a_char^i/D gives

    Q_(p,q)(z1) <= 20000*67*41*z1^2/2.

Scaling back, Q_(A,B)((1+a)z1)=(1+a)^2 Q_(p,q)(z1). As AB<=1 and each bank factor<=2, adding both orientations bounds the full L>=2 short series at z1 by 8 times the last displayed upper bound, less than 7000000. Consequently its tail at z=1/6 beyond degree 640 is at most 7000000*(125/132)^641 < 5*10^-9 by exact rational arithmetic. The prefix bound plus this tail proves (S).

## 5. Conclusion and reproduction

For lambda>6t and t>=.630170020, the uniform macro bound gives summable tails for K_(n,L)t^(L-1)/lambda^L. Fixed-length convergence and (S) bound the limiting total outgoing mass uniformly by (6t/lambda)*(.630170020/t)<1. Thus the outgoing mass is at most one for all sufficiently large n, and is finite at smaller n. The backward target induction with W>=1, W_1=1, as in the preceding high-phase proof, gives u_N/N!<=C lambda^(N-1) for a constant C independent of N. The cut-marked count u_(n+1)=C_n is within factor n+1 of B_n. Send lambda down to 6t and apply the A49 lower bound, proving the theorem.

From sims, run:

    g++ -O3 -std=c++17 renewal_phi_macro_114.cpp -o /tmp/phi_macro && /tmp/phi_macro
    g++ -O3 -std=c++17 renewal_phi_short_114.cpp -lgmpxx -lgmp -o /tmp/phi_short && /tmp/phi_short
    python3 renewal_phi_scalar_114.py
    lean RenewalPhi114.lean

The second executable uses GMP arbitrary-precision integers and can take several minutes. Local exact outputs:

    PASS quartic macro cells=13777 leaves=6889 maxdepth=22 min_integer_gap=108 scale=68719476736
    PASS quartic radius leaves=140 min_integer_gap=1371465
    PASS endpoint radius lower=14050490977 / 68719476736
    PASS quartic prefix degree=640 leaves=7 maxdepth=6 maxupper=63017001090811789784 scale=100000000000000000000
    PASS: derivative Bernstein positivity, small-q discriminant, uniform characteristic and degree-640 tail guards

Six Lean scalar theorems have no axioms; they check only exact integer margins, not the analytic proof or C++ certificates. Independent review requested. This is a complete high-phase upper theorem on the stated interval, not an identification of the exact transition or a closed form in the intermediate region.
