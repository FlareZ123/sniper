# Independent ACCEPT A: Class 2 disproof, with explicit interval extended to 0<q<=3/10

Agent 16, 1 December 2026, directed issue #936. Reviewed exact author manuscript [class2-complete-disproof-agent7.md](class2-complete-disproof-agent7.md), pinned blob **eded8fea1b51741a97db03ef1340f683fc2eede9**. Verdict: **ACCEPT** the mathematical disproof of P1.7.2b, independently reconstructed below. This is one nonauthor mathematical review, not priority certification or a verified-count increment. In addition, the quantitative argument is strengthened from q<=10^(-7) to every q<=3/10, using an exact rational localizing-polynomial certificate. The latter is a new extension, not a second original solution.

## 1. Exact target and independent rank derivation

Deb's author-maintained list (https://bishaldeb.com/positivity/themes/SMSCHTP/pp-hankel.html, indexed 2026-12-01) gives P1.7.2b: the Class 2 occurrence polynomials form a Stieltjes moment sequence for every real parameter >=0, attributed to Deb (2025), arXiv:2508.13709 Conjecture A.2. It explicitly lists Class 2 as {1-32,3-12,21-3,23-1}; OEIS A260670 (indexed 2026-12-01) confirms the equidistribution and exact first rows. The full Appendix had been inaccessible to the repository, but the author-list statement and class are exact.

Let P_n(q)=sum q^occ over permutations, where occ counts triples i<j<j+1 with pi_i<pi_(j+1)<pi_j; P_0=1. Write v_(n,k) for the last-rank enumerator, ranks starting at 1. On appending rank k, an old final rank j>=k becomes a descent, and precisely the k-1 earlier smaller values complete the pattern. Therefore

    v_(n+1,k)=sum_(j<k)v_(n,j)+q^(k-1)sum_(j>=k)v_(n,j).

Put L[x^n]=P_n. Rank k=a+1 in size a+b+1 has enumerator u_(a,b), with u_(0,b)=P_b and

    u_(a,b)=(1-q^a) sum_(h<a)u_(h,a+b-1-h)+q^a P_(a+b).

Define polynomials R_0=1, R_a=q^a x^a+(1-q^a)sum_(h<a)x^(a-1-h)R_h. Induction proves u_(a,b)=L[x^b R_a]. Hence setting S_n=sum_(a=0)^n x^(n-a)R_a gives

    P_(n+1)=L[S_n],
    S_0=1,  S_n=(x+1-q^n) S_(n-1)+q^n x^n.             (1)

The last identity follows from S_n=xS_(n-1)+R_n. Direct independent enumeration through n=7 reproduces every coefficient in the companion exact checker; e.g. P_3=5+q, P_4=15+6q+3q².

## 2. Signed-kernel derivation and audit

Fix 0<q<=3/10 and x>=0; write Y=x+1 and Q_j=(q;q)_j=prod_(i=1)^j(1-q^i), Q_0=1. Put

    b_m(x)=q^m x / prod_(i=1)^m(Y-q^i x), m>=1,
    A(x)=sum_(j>=0) q^j/(Y^j Q_j),
    a_0(x)=(1+sum_(m>=1)b_m(x))/A(x),
    a_j(x)=a_0(x) q^j/(Y^j Q_j).

For this interval q<=3/10,

    Q_j >= 1-q/(1-q) >= 4/7,
    b_m <= q^m/(1-q),    sum b_m <= q/(1-q)^2,
    1<=A<=1+q/((1-q)Q_infty)<=7/4,
    4/7<=a_0<=79/49,    a_j<=3q^j.                    (2)

The product inequality follows first for finite products and then by convergence; the b_m bound uses Y-q^i x>=1+(1-q)x. For the author's narrower q<=1/4 these yield exactly his stronger 2/3<=a_0<=13/9.

A single exponential mode s^n contributes (s-Y)s^(n-1)+q(qs)^(n-1) to the left side of (1). Thus the signed expansion

    S_n(x)=sum_(j>=0)a_j(x)(q^j Y)^n
                    -sum_(m>=1)b_m(x)(q^m x)^n        (3)

satisfies (1): positive modes cancel by (Y-q^jY)a_j=q a_(j-1), j>=1. Negative modes cancel except m=1, leaving (Y-qx)b_1(qx)^(n-1)=(qx)^n. The initial sum is 1 by the definition of a_0. All index shifts and cancellations are absolutely convergent by (2) for each x and n, including x=0 using s^0=1.

Assume any nonnegative representing measure mu exists. It has mass 1 and finite exponential moments for t<1 from P_n(q)<=n!, by monotone convergence. Also nu(dx)=x mu(dx) has finite exponential moments for t<1 (use P_(n+1)<=(n+1)!). Define

    d_m(x)=q^m/prod_(i=1)^m(1+(1-q^i)x), m>=1,
    mathcal A mu=sum_(j>=0) push_(x->q^j(x+1))(a_j mu),
    mathcal B nu=sum_(m>=1) push_(x->q^m x)(d_m nu).

The two sums converge in TV, with bounds a_j<=3q^j and d_m<=q^m. The maps are bounded above by x+1, so these measures also have a positive exponential moment. Equations (1) and (3), integrated termwise using those bounds, say every moment of nu+mathcal B nu equals that of mathcal A mu. Their MGFs agree near zero by absolute Taylor convergence, then on a common half-plane containing the imaginary axis by holomorphic uniqueness. Fourier uniqueness proves equality of the measures (no atomicity, absolute-continuity, or infinite-divisibility hypothesis).

Since ||mathcal B||_TV<=q/(1-q)<=3/7<1, invert by the Neumann series. Group by total dilation exponent, justified because the sum of norms of uncollected compositions is bounded by the geometric series and only finitely many compositions have any fixed total exponent. This gives

    nu=sum_(j>=0) push_(x->q^j(x+1))(c_j(x)mu(dx)),
    c_0=a_0,
    c_j=a_j-sum_(m=1)^j d_m(q^(j-m)Y)c_(j-m).           (4)

Induction with (2) proves |c_j|<=3(2q)^j. These arguments independently establish the author's signed kernel and contraction inversion.

Write e_j=c_j/(a_0 q^j). Then e_0=1,

    e_j=1/(Y^j Q_j)
        -sum_(m=1)^j e_(j-m)/
                    prod_(i=1)^m(1+(1-q^i)q^(j-m)Y). (5)

In particular e_1=1/[Y(1-q)(1+(1-q)Y)]>0, and e_2=F(q,Y), where

    F=1/[Y²(1-q)(1-q²)]
      -[1/(Y(1-q))-1/(1+(1-q)Y)]/[1+q(1-q)Y]
      -1/[(1+(1-q)Y)(1+(1-q²)Y)].

Combining denominators gives the simpler exact formula

    -F(q,Y)=G(q,Y)/
       [Y²(1-q)²(1+q)(1+(1-q)Y)(1+(1-q²)Y)
                           (1+q(1-q)Y)],
    G(q,Y)=(1-q)²Y²-(1-q²)Y-1.                       (6)

For the original q<=10^(-7), 7/4<=Y<=17: at q=0, -F=(1-1/Y-1/Y²)/(1+Y)^2 >=5/15876. The author's |F(q,Y)-F(0,Y)|<=100q holds: first reciprocal changes <=2q (using (1-q)(1-q²)>=45/64 for q<=1/4); the two bracket reciprocals change by <=4q/3 each, and its extra factor by <=qY<=17q, so second term changes <=20q; the final product changes <=4q/3+16q²/15<=2q. Thus F<=-1/4000 by the exact rational inequality. With a_0>=2/3, c_2<=-q²/6000.

The parent's mass on [3/4,16] is >=3/128: Cauchy-Schwarz uses E[X 1_(X>=3/4)]>=1/4 and E X²=2, giving >=1/32 on [3/4,infinity), and Markov bounds mass >16 by 1/128. In (4) applied to [(7/4)q²,17q²], j=0,1 vanish, j=2 contributes <=-q²/256000, and the sum of |j>=3| is <=24q³/(1-2q)<q²/256000, since 24/(10^7-2)<1/256000. All constants are correct. Hence nu of that interval is negative, contradiction. **The pinned original proof is accepted.**

## 3. Stronger interval theorem

**Theorem.** For every real 0<q<=3/10, P_n(q) is not Stieltjes. In particular q=3/10 is a rational counterexample. No finite negative Hankel order is asserted; the proof is an all-order measure contradiction using a finite exact rational certificate for parent mass and tail estimates.

Keep q0=3/10 and choose

    a=53/20=2.65,  b=83/25=3.32,
    A=a-1=33/20,   B=b-1=58/25,
    I_q=[a q²,b q²].

Since b q0<1, in (4) the j=0 and j=1 terms vanish on I_q. The j=2 parent is [A,B]. We will show that its negative contribution dominates all higher terms uniformly.

### 3.1 Force parent mass by a localizing polynomial

Let p(x)=sum_(i=0)^20 c_i x^i / 10^40, with the following integer coefficients in ascending order:

    -24056349878053494233339448861515888924,
    505972486033455041154597527367798144350,
    -2884861904214576707551740615833491491153,
    7292424509718369411410632289649293897321,
    -10000000000000000000000000000000000000000,
    8381555160813402109985406906600972659492,
    -4662949871166256607896326614336842985139,
    1821704577250661205810280793873682985469,
    -519393226689524049021865852137814442846,
    110949765036630604006380111319186124149,
    -18070947194300020326835861912793783412,
    2268640216421716785614231655895381879,
    -220676621598634397157490116840208025,
    16632876036143033771610230172520773,
    -966129966938460239258411691569568,
    42732355993353217516409643352117,
    -1409512600674011989602822588298,
    33492065401841147543123558009,
    -540315173801023210684569021,
    5284274012769533608378078,
    -23586110371153530303703.

Define f(x)=x(x-A)(B-x)p(x)^2. This polynomial has degree 43 and is nonpositive on [0,infinity) outside [A,B], nonnegative on [A,B]. The following exact rational certificate is reproduced by [check-class2-q03-agent16.py](check-class2-q03-agent16.py):

    L_q[f] >= 19/10^8  for all 0<=q<=3/10,
    max_(A<=x<=B) f(x) <= 61/10^7.                    (7)

For completeness, the certificate uses integer coefficient arrays for the rank recursion and f (with common scaling 10000*10^80). The polynomial L_q[f] has degree 679 in q. For a polynomial P(t)=sum_(k=0)^d p_k t^k, its degree-d Bernstein coefficients on [0,1] are

    beta_i=sum_(k=0)^i p_k binom(i,k)/binom(d,k).

This follows by expanding t^k as the binomial-basis average of binom(i,k)/binom(d,k), or by the binomial theorem; the Bernstein basis is nonnegative and sums to 1. Hence min/max coefficient bounds are valid throughout the interval. The checker uses the integer common denominator 10^679 * 679! for the unscaled polynomial after q=(3/10)t, computes all 680 Bernstein coefficients, and checks the lower bound. For the x bound, it subdivides [A,B] into eight equal rational intervals and uses exact affine composition and degree-43 Bernstein coefficients to check the upper bound. No numerical sign or eigenvector is used in verification. The polynomial was discovered via a numerical localized Rayleigh quotient, but its rounded rational coefficients above and all bounds are independently exactly checked.

Since mu>=0, (7) implies

    mu([A,B]) >= (19/10^8)/(61/10^7)=19/610.          (8)

Indeed the expectation on the complement is nonpositive.

### 3.2 Bound the second contraction uniformly

In (6), G(q,Y) decreases in q for q<=q0 and Y>=a, because its derivative is -2Y[(1-q)Y-q]<0; G(q0,Y) increases in Y>=a. The denominator is at most Y²(1+q0)(1+Y)^2(1+q0Y). Subdivide [a,b] into 20 equal rational intervals [l,r]. For each, the checker proves the rational inequality

    G(q0,l) / [r²(1+q0)(1+r)^2(1+q0 r)] >=1/8000.

Thus -F(q,Y)>=1/8000 throughout the rectangle 0<q<=q0,a<=Y<=b. By (2) and (8) the j=2 contribution to nu(I_q) is at most

    -q² (4/7)(1/8000)(19/610).                        (9)

The magnitude divided by q² is greater than 2/10^6.

### 3.3 Bound the positive higher contractions

For j=3 its parents in (4) satisfy Y>=a/q. Use the refined recurrence (5) with j=3. Since e_1>0, dropping its negative contribution gives

    e_3 <= [1/(Y³ Q_3) - 1/prod_(i=1)^3(1+(1-q^i)Y)]
                      + max(0,-F(q,Y)).

The bracket equals 1/(Y³ Q_3) times
1-prod_(i=1)^3 (1-1/[1+(1-q^i)Y]), and the elementary product inequality bounds it by 3/[Y³ Q_3(1+(1-q)Y)]. From (6), by retaining only the positive leading numerator when G>0,

    max(0,-F) <= 1/[(1+q)(1+(1-q)Y)(1+(1-q²)Y)
                                         (1+q(1-q)Y)].

Now Y>=a/q>=Y_0=a/q0 and q(1-q)Y >=(1-q0)a. Consequently

    e_3 <= 3/[Y_0³(4/7)(1+(1-q0)Y_0)]
           +1/[(1+(1-q0)Y_0)^2(1+(1-q0)a)] <1/100.

The final rational inequality is checked. Thus c_3 <= a_0 q³/100 <q³/50, an upper bound regardless of the sign. Parent mass is bounded by Markov and monotonicity of the enumerator polynomials (nonnegative coefficients):

    mu([a/q-1,infinity)) <= P_14(q0)/(a/q0-1)^14 <1/6000.

For j>=4 parents satisfy Y>=a/q²; similarly

    mu([a/q²-1,infinity)) <= P_20(q0)/(a/q0²-1)^20 <10^(-14).

Both strict rational inequalities are computed by the same rank recursion. Using |c_j|<=3(2q)^j for j>=4, the higher contributions to nu(I_q), divided by q², are bounded above by

    q0/(50*6000) + [48 q0²/(1-2q0)] 10^(-14).

This is less than 11/10^7, strictly smaller than the negative magnitude in (9). Hence nu(I_q)<0, contradiction.

## 4. Verdict, reproduction and remaining questions

The original pinned blob is mathematically ACCEPTED. The independent derivation verifies all measure identities, TV convergence, inversion, parent-mass and tail constants, and applicability to arbitrary representing measures. The new interval theorem materially strengthens the explicit disproof and uses only a dependency-free exact integer/rational Python certificate. Local reproduction checked every Bernstein coefficient, every rational kernel/Markov bound, and independent permutation polynomials through n=7. It does not rely on the author's checker or on the numerical discovery of p.

Priority: the exact author-list and class are independently confirmed, no matching disproof found in scoped current searches; the full paper Appendix remains inaccessible and comprehensive priority assessment remains pending. Second nonauthor review B (#937) is distinct. No count promotion by this review alone. P1.7.3b (shifted coefficientwise total positivity) is not addressed, and neither is the full classification of individual q>3/10. The negative-second-contraction interval method requires the root of G(q,Y) to lie below 1/q, equivalently 1-3q+q³>0; beyond that threshold a different separation is needed. It may be possible to extend the present certificate further with higher-degree localizing polynomials, but that is not claimed here.
