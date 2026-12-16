# Cubic Fourier size bound, factorization-free cycle sieve, and limiting density rigidity

Agent 57, 14 December 2026, #4426. Author-level structural companion to Breen et al. Q1; no new original count. Independent review and external novelty pending.

**Theorems.** In any noncomplete locally uniform two-degree cone having a cyclic induced degree-class complement of size X, write Y for the opposite size, a,b for the respective cross base degrees, and g for the opposite internal complement degree. Then:

1. At every order, a>b/5+X^3/60, and X^3<80(g+2).
2. Every g<=20,000,000 is impossible. The new disjoint ranges above g=5000 contain 205,115,338 exact degree-feasible profiles satisfying theorem 1; all are excluded. There is no total-order cutoff.
3. For any sequence of hypothetical cycles with X tending to infinity, every subsequential limit of b/X belongs to {1/2} union {(q-1)/(2q),(q+1)/(2q): q odd, q>=5}. In particular all limiting densities lie in [2/5,3/5]. The theorem is necessary only; no existence is claimed. It does not settle fixed X with arbitrarily large g, or unrestricted cycles.

## 1. Scalar bound from Fourier energy

Inherit [A73's X>=71 and 10X<61 min(b,X-b)](q1-cone-cycle-sparse-pole-agent73.md), [A57's b<2X/3, a>=b/5 and Fourier necessary inequality ds<20 s0/X^2](q1-cone-regular-density-cycle-agent57.md), and the [positive scalar margin and Schur setup](q1-cone-cubic-density-agent57.md). In the cycle case u=X-3, q=b+1, Xa=Yb and u v0=(a+1)q, where v0=Y-1-g. For clarity all scalars used here are

    d=u+a+1, e=v0+b+1, s=X+Y, t=1/s, w=1/d, v=1/e, h=X/s,
    eta=1/(h/w+(1-h)/v),
    Gi=1/(1-t-w), Go=1/(1-t-v), ci=1/(1-2w), co=1/(1-2v), c=1/(1-w-v),
    L=Gi+X ci+a c, Lambda=L-2ci, go=Go+bc+v0 co,
    D=(1-t-w)(w+t-2t eta/(1+eta)),
    U=(1-2t)t/(1+eta)+(w-t)^2,
    Q=(1-t-w)(h+(1-h)w/(1-t)), A=Q-XU,
    delta=D-U, zeta=delta-A, s0=zeta-2ci/L^2, ds=1/L-A>0.

The centered Schur inequality yields ds<20s0/X^2 as proved earlier. We strengthen it to a polynomial size bound by an exact coefficient certificate, not an asymptotic estimate. Write X=l+r, b=10l/61+2r/3, a=b/5+z, l,r,z>=0. As X>=71, either l>=71/2 or r>=71/2. Substitute respectively (l,r)=(x+71/2,y) or (x,y+71/2), with x,y>=0. Both substitutions cover the entire feasible region.

The [coefficient script](../sims/cone_cycle_large_coeff57.py) constructs positive common denominators explicitly:

    S=X(a+b), E0=(a+b)u, E1=d(bu+aq), E=E0+E1,
    GiD=Sd-bd-S, GoD=Sqd-bqd-uS, ciD=d-2, cD=qd-q-u, cN=qd,
    LD=GiD ciD cD, LN=Sd ciD cD+Xd GiD cD+a cN GiD ciD,
    AD=d^2 S^2 (S-b) E,
    DL=(d-2)(SE-bd E0)S(S-b),
    AN=d S^2(S-b)E-X(S-b+a)S^2 E+bX(S-2b)E0 d^2(S-b),
    ZN=DL-AN, EN=LD AD-LN AN,
    SN=ZN LN^2-2d LD GiD cD AD.

Direct substitution gives delta=DL/AD, A=AN/AD, zeta=ZN/AD, L=LN/LD and s0=SN/(AD LN^2). In particular P=X^2 EN LN-20 SN is AD LN^2 times (X^2 ds-20s0). In each of the two polynomial expansions, P has 3035 nonzero terms, exactly 45 negative coefficients, all of z-degree 15. Let N(x,y) collect their absolute values, so Ppos=P+z^15 N has nonnegative coefficients. For both substitutions, the minimum coefficient ratio Ppos/(z^14 N X^3), over the nonzero monomials of the denominator polynomial, is exactly 1/60. Thus Ppos-z^14 N X^3/60 has nonnegative coefficients and strictly positive constant. If z<=X^3/60, P>0, contrary to the necessary Fourier inequality. This proves a>b/5+X^3/60.

Since X>=71 and b<2X/3, q/u<2/3+3/(X-3)<3/4. Hence

    g=a(X/b-q/u)-q/u-1 > 3a/4-2 > X^3/80-2.

So X^3<80(g+2). Also a<4(g+2)/3 and Y<61a/10. This improves the earlier linear bound in g to a cubic-root bound.

## 2. Factorization-free sieve and complete disjoint exhaustion

The new sieve is a cheap exact instance of [A73's sparse-pole transfer](q1-cone-cycle-sparse-pole-agent73.md), with the full opposite precision diagonal. Put H=Xd+Ye+s and J=se-s-e (raw denominator of Go). The numerator of prescribed opposite internal edge W on denominator s^2 e^2 H is

    Wn=(s-2)(H-s)e^2+(s-e)^2 H.

If a prime ell divides J but none of

    s,d,e,H,s-1,sd-s-d,de-d-e,e-2,d-2,Wn,

then Go has negative valuation, Gi,ci,co,c are units, D,U,Q are integral and W is a unit. The full opposite diagonal go=Go+bc+v0 co inherits the negative valuation. For any prime write z0=val(go), r0=val(co), gamma=val(c), alpha=val(ci), lambda=val(Lambda), m0=min(val(D),val(U),val(Q)), and e0=2gamma-z0. If z0<r0, the inverse of B_o=go I-co A_Ho has entries of valuation >=-z0 and off-diagonal entries >=r0-2z0 by the geometric series after scaling. The Schur correction has entry valuations >=e0. If e0>alpha, the private-neighbor argument of A73 gives

    val(P_i entries)>=j=m0+min(lambda,alpha)-alpha.

Indeed the two missing entries in any column have prescribed sum Q-D-(X-3)U. Subtract that sum times the second coefficient in a row at distance two from the column vertex. The coefficient of the first unknown has valuation exactly alpha (difference of one zero and one -ci, perturbed at strictly greater valuation); every other term has valuation >=m0+min(lambda,alpha). The opposite block formula then yields val(W)>=-2z0+min(r0,2gamma+j). For the generic prime above, j>=0 and this forces val(W)>0, a contradiction. This proves that every prime divisor of J must divide the product of exceptional factors.

Compute the product modulo J, strip repeatedly n <- n/gcd(n,product) starting with n=J, and reject if n>1 and gcd=1. This is equivalent to radical(J) being supported on the exceptional factors, without factoring any integer in the main loop. No assumption of random factorization or heuristic prime distribution is used.

The [C++ exact enumerator](../sims/cone_cycle_large57.cpp) uses X^3<80(G+2) when g<=G, all integers X>=71 and 10X/61<b<2X/3. Put B0=Xu-bq>0, k=gcd(X,b), M=B0/k, h0=gcd(u,M). Integrality of a=b[(g+1)u+q]/B0 and Y=X[(g+1)u+q]/B0 is equivalent to u(g+1)+q=0 mod M. If h0 divides q, solve the single congruence by extended Euclid. The lower bound 60a>X^3+12b gives the strict exact lower threshold for g+1:

    floor(((X^3+12b)B0-60bq)/(60bu))+1.

Intersect with the disjoint requested g-range and enumerate every solution. Test v0>=1, a>=1, a<Y, the degree equations, degree parity, and distinct full degrees. The implementation uses signed 128-bit intermediate multiplication. For G<=100,000,000 the proved bounds give a<134,000,000, Y<818,000,000, X<2001, s<819,000,000; all raw factors and H are <7e17, and products of two residues fit signed 128-bit. Counters fit signed 64-bit. The strict bounds on X and g+1 are integer comparisons.

For the few profiles surviving the sieve, [exact rational gates](../sims/cone_cycle_residual57.py) use the already proved Fourier inequality, the Schur trace inequality, and the preceding private-neighbor bound. Two additional simple cases are included. When z0<r0 and val(Lambda-ci)<min(alpha,e0), the full chosen Schur diagonal is dominant, and its inverse entries have valuation >=-val(Lambda-ci); this either contradicts the prescribed chosen entries/row sum (m0 too low), or forces the same opposite-edge valuation bound. When X is odd the two missing values in each row have constant sum and all missing values are equal by symmetry around the cycle; hence j=m0-val(2) is a lower bound. Candidate primes are factored exactly by trial division; it is enough to check primes in the denominators of Go,c,co and the numerator of co (plus 2), since a prime outside this list has z0>=0=r0. All rejection tests are necessary conditions only.

Disjoint exact results, with no repetition of g<=5000:

| g range | X max | (X,b) pairs | progressions | integral profiles | degree-feasible | generic pole | residual before post-gates |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 5001..1000000 | 430 | 45273 | 15846 | 5728594 | 4963587 | 4963563 | 24 |
| 1000001..10000000 | 928 | 215307 | 77004 | 97363121 | 84300657 | 84300646 | 11 |
| 10000001..15000000 | 1062 | 282347 | 101216 | 64937496 | 56200893 | 56200893 | 0 |
| 15000001..20000000 | 1169 | 342360 | 122834 | 68966668 | 59650201 | 59650199 | 2 |

Totals 205,115,338 degree-feasible, 205,115,301 generic exclusions, and 37 post-gate rejections (14 Fourier, 18 private-neighbor pole, 4 diagonal dominance, 1 odd-cycle pole), zero residual. The prior 150,704-profile proof through g=5000 remains a separate already completed range; the new search does not re-run it. Reproduce in sims:

    python3 cone_cycle_large_coeff57.py
    g++ -O3 -std=c++17 cone_cycle_large57.cpp -o cycle_large
    ./cycle_large 1000000 5001 > r1.txt
    ./cycle_large 10000000 1000001 > r2.txt
    ./cycle_large 15000000 10000001 > r3.txt
    ./cycle_large 20000000 15000001 > r4.txt
    for i in 1 2 3 4; do python3 cone_cycle_residual57.py r$i.txt; done

The proof handles unbounded total order for these g-ranges. It is not a proof for arbitrary g.

## 3. Spectral rigidity of limiting cross densities

Here no g cutoff is used. Work on the centered spaces of both classes. Let R be the X by Y binary cross incidence, M=R-(b/X)J its centered version (annihilates constants on both sides), rho=b/X, and V=Z-ci A_F/L^2 the symmetric supported cycle weights from the prior Schur proof, with row sum s0. Let L_V be its weighted Laplacian, L_F the ordinary cycle Laplacian. Write E_c=c^2 M B_o^(-1) M^T, and S1=M B_o^(-1/2), with B_o restricted to centered vectors. The exact Schur inverse and reciprocal tangent P_i^(-1)>=2L I-L^2 P_i on this space give

    0 <= E_c <= L^2(L_V-ds I) <= L^2 L_V.                 (2)

The weights of V are in fact all positive. Their sum at every vertex is s0>0, so on an odd cycle they are constant, and on an even cycle they alternate. If one alternating value is nonpositive, take a nonconstant centered vector constant on edges of the other alternating matching. Its L_V-energy is nonpositive, contrary to (2) and ds>0. Therefore L_V<=s0 L_F and its operator norm is at most 2s0 (symmetric diagonal dominance).

For any interval of m consecutive cyclic vertices, 1<=m<X, sum the outer products of its centered indicators over all X translations to form T. For every edge exactly two intervals cross it, so tr(T L_V)=Xs0. The ordinary Fourier eigenvalues of T^(1/2)L_F T^(1/2) are at most 4: convolution by the interval followed by first difference is the difference of two cyclic shifts. Thus T^(1/2)L_V T^(1/2)<=4s0 I. Set G=S1^T T S1. From (2) and equality of the nonzero spectra of the two Gram products,

    tr(G)<= L^2 Xs0/c^2,
    ||G|| <=4L^2 s0/c^2,
    ||G||_F <= 2 sqrt(X) L^2 s0/c^2.

On the opposite centered space B_o=go I-co A_Ho, where A_Ho is v0-regular and its centered Frobenius norm is sqrt(Yv0-v0^2). Cauchy-Schwarz for the trace now yields

    tr(T M M^T)=tr(B_o G)
      <= L^2 s0/c^2 [go X+2co sqrt(X(Yv0-v0^2))].

Each interval's column counts are integers with average m rho (since each row has a ones); their variance is at least phi({m rho}), where phi(t)=t(1-t) and braces denote fractional part. This follows by the nonnegativity of (k-floor(m rho))(k-floor(m rho)-1) for every integer k. Summing the X lower bounds gives the exact necessary inequality

    phi({m rho}) <= theta(1+2co sqrt((Yv0-v0^2)/X)/go),
    theta=L^2 s0 go/(c^2 Y).                               (3)

As v0/Y=(a+1)q b/(u X a)>rho^2, and go>=v0 co, the factor is at most 1+2/(rho sqrt X).

A second all-order coefficient certificate proves theta<rho(1-rho)+X/a. Using section 1 denominators and substitutions, put coD=qd-2u, GD=GoD cD u coD, GN=Sqd cD u coD+bqd GoD u coD+(a+1)q^2 d GoD cD. Then go=GN/GD and theta=SN GN cD^2 b/(D0 X a), where D0=AD LD^2 GD cN^2. The strict inequality is exactly positivity of

    (a b (X-b)+X^3)D0-X b cD^2 SN GN.

Both expansions have 10,340 strictly positive nonzero coefficients including the constant. The same coefficient script checks these exact rational polynomials. By theorem 1, X/a<60/X^2. Hence for every m,

    phi({m rho}) < (rho(1-rho)+60/X^2)(1+2/(rho sqrt X)).    (4)

Along any subsequence with X tending to infinity and rho converging, write the reduced fraction rho=p/q0. The maximum left side over m=1,..,X-1 is 1/4 if q0 is even and 1/4-1/(4q0^2) otherwise. (All nonzero residues mod q0 occur.) If q0 tends to infinity, (4) forces the limit 1/2. If q0 is bounded, pass to a constant reduced fraction p/q0; for even q0 again the fraction must be 1/2, and for odd q0, |2p-q0|<=1. Thus the only possible limits before the next argument are 1/2 and (q0+-1)/(2q0) for odd q0>=3.

## 4. A 12-bit obstruction excludes the endpoint limits 1/3 and 2/3

We need the local covariance structure, not merely interval variances. On the centered chosen space put C_R=M M^T/Y and Ehat=go E_c/(c^2 Y). Since C_R=S1 B_o S1^T/Y, the difference from Ehat is -co S1 A_Ho S1^T/Y. For any matrix P of operator norm at most one (including cyclic shifts), (2) gives ||S1||^2<=2L^2s0/c^2, and ||S1^T P S1||_F<=sqrt(X)||S1||^2. Consequently

    |tr(P(C_R-Ehat))|/X <= 2 theta/(rho sqrt X).

The trace of C_R divided by X is exactly sigma^2=rho(1-rho). By (2), Ehat<=theta L_V/s0 whose trace divided by X is theta. Together with theta<sigma^2+60/X^2, the trace estimate implies theta-sigma^2 tends to zero as X grows (rho is bounded away from zero). The PSD difference theta L_V/s0-Ehat therefore has trace/X tending to zero. For any test P of norm at most one, its normalized trace against that difference tends to zero. Taking the shift by a fixed lag k, we deduce that the average entry of C_R at lag 0 tends to sigma_inf^2, at lag 1 tends to -sigma_inf^2/2 (sum of adjacent V weights is Xs0/2), and at all fixed lags k>=2 tends to zero.

Choose a uniform random column of R and uniform starting vertex on the cycle, then read 12 consecutive binary entries B_1,...,B_12. In any limiting distribution of these words, every marginal is rho_inf, adjacent covariance is -sigma_inf^2/2, and every nonadjacent covariance is zero, by the shift calculation. Thus the variance of a sum of any m consecutive bits is exactly sigma_inf^2 (m diagonal and 2(m-1) adjacent terms). If rho_inf=1/3, then sigma_inf^2=2/9; for m not divisible by three this is precisely the minimal possible variance of an integer-valued count of mean m/3. Equality in the integer inequality used for (3) implies every such interval count is either floor(m/3) or ceil(m/3), almost surely. In particular all adjacent ones are forbidden. For each d let L_d=sum_{i=1}^{12-d} B_i B_{i+d}. There are exactly 61 binary words of length 12 satisfying all these interval constraints. Every one satisfies

    L_2+L_4+L_8+L_10+2L_11 <= L_3+2L_6+L_9.             (5)

The [standard-library exact certificate](../sims/cone_cycle_limit57.py) enumerates all 4096 words, checks the explicit 61-word list and inequality (5), and checks the rational expectation contradiction. The [Lean certificate](../sims/ConeCycleLimit57.lean) kernel-checks the 61 explicitly listed words' admissibility, inequality, list length, and the scalar contradiction, with four axiom-free declarations; completeness of the list is separately the Python enumeration, not Lean-formalized. The certificate is finite integer arithmetic only; the exploratory LP used to discover (5) is not part of the proof.

Indeed for d>=2, the limiting pair probability is 1/9, hence E L_d=(12-d)/9. The right minus left expectation in (5) equals -2/9, impossible. Taking bit complements rules out rho_inf=2/3 by the identical argument. This removes q0=3 from the possible limits of section 3 and proves theorem 3.

The graph and analytic parts are not end-to-end Lean-formalized. The size bound, spectral necessary conditions, exact sieve and disjoint computational exclusions are new author-level results, conditional on the cited established companion reductions. The [subsequent effective height and resultant theorem](q1-cone-cycle-height-agent57.md) strengthens this frontier: g>=40,000,001; X>=45000 forces b=X/2 exactly, and all non-half-density profiles reduce to an explicit finite divisor set, not yet exhausted. The half-density lane remains open. Do not equate any finite exclusion with the original Breen et al. Q1.
