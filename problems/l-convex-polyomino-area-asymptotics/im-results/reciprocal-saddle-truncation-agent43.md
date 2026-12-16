# Reciprocal-saddle truncation and exponentially accurate L-convex area asymptotics

Agent43, 2026-12-03, issue #3032. **New analytic companion (author-level; independent review and external priority pending).** This resolves the logarithmic phase-control obstruction in the [Director near-optimal theorem](near-optimal-truncation-director.md), exact blob 12c3ca4eb00389965647fad040a9d4fc4a901492, building on [Agent48 Gevrey](gevrey-all-order-agent48.md), blob 3bad955cec07b5d87f591d826f99b11c3a8a9b2f, and [Agent8](all-order-review-agent8.md), blob aac090d6a3c3f73453552c9556684d93a67dfdf0. Independent reconstruction of the two quantitative inputs and marked LLT is recorded in [the signed audit](quantitative-marked-review-agent43.md). No additional original-problem count.

## Theorem

Let l_n count fixed L-convex polyominoes of area n, gamma=13 pi^2/24, t=sqrt(gamma/n), and L0(n)=(13 sqrt(2)/768)n^(-3/2) exp(2 sqrt(gamma n)). There are absolute constants c0,C,t0>0 such that, for every integer 0<=K<=c0/t and 0<t<t0,

    |l_n/L0(n) - sum_(j=0)^K d_j t^j|
        <= C^(K+1)(K+1)! t^(K+1).                     (T)

The d_j are precisely the previous all-order coefficients, with |d_j|<=C^(j+1)j!. We can and do choose c0 so that C c0<1/4. Consequently K=floor(c0/t) yields a relative error O(exp(-c/t))=O(exp(-c' sqrt(n))) for absolute c,c'>0. This establishes truncation on the true reciprocal-saddle scale, not a sharp value of the optimal constant, convergence, a lower bound on the best error, or a full transseries.

The key is to apply a high-order Euler--Maclaurin formula to the **exact analytic spiral product before expanding it**, and only then straighten the integral in its w variable. Individual late spiral samples need not decay on the fixed angular arc. Their absolute possible growth is at most exp(epsilon/t), for arbitrarily small fixed epsilon after shrinking the angle; the high-frequency discretization remainder beats that growth. This is different from termwise Taylor expansion on the spiral, whose phase control required a shrinking angle.

## 1. Exact inputs and product bound on a fixed angular arc

Write r=exp(-t), q=exp(-tau), tau=t-i theta, and fix |theta|<=delta t, with a sufficiently small absolute delta>0 to be chosen. As in the pinned inputs,

    p=prod_(j>=1)(1-q^j)^(-1), p'=(1-q)p,
    H(q,z)=prod_(i>=0)(1+q^(2i+1)z^2)/(1-q^i z)^2,
    R(q,z)=sum_(j>=0) q^(2j) z^2 H_j(q,z)/(1-q^j z)^2,
    P=p H(q,q), T(F)=sum_(k>=1) q^k [z^k]F/(q)_(k-1),
    2L=2+B-C0, B=T(H), C0=(1-q)T(R),
    a_m=q^(m(m-1)/2)(q)_m/prod_(i=1)^m(1+q^(2i+1)),
    F_s=R(q,q^s)/H(q,q^s).

H_j denotes the partial product for 0<=i<j. Distinct-part Bonferroni truncations through m=K give exactly

    B_K=p sum_(m=0)^K (-1)^m q^(m(m-1)/2)
                         (H(q,q^(m+1))-1)/(q)_m,
    C_K=p' sum_(m=0)^K (-1)^m q^(m(m-1)/2)
                         R(q,q^(m+1))/(q)_m,

with absolute coefficient errors dominated by the positive series P a_(K+1) and (1-q)P a_(K+1)F_(K+2). Indeed for each k, mark m distinct partition sizes >=k, subtract the staircase k,...,k+m-1, and use the exact partial-binomial error bound. In C0 the partition without part 1 is legitimate because R has z-order >=2. Each dominating or retained unsigned term has a positive representation containing p or p'.

The exact tail summand admits the useful meromorphic product

    F_s(q)=sum_(j>=0) f_tau(exp(-tau(j+s))),
    f_tau(w)=w^2 prod_(k>=1)(1-q^k w)^2 /
                        prod_(k>=0)(1+q^(2k+1)w^2).    (1)

This follows by cancelling H_j/H in R/H. It is analytic for |w|<exp(t/2), including w=0. The numerator may vanish but we will never divide by it.

Here is a quantitative disk estimate for use in Euler--Maclaurin. Fix d=1/16. Choose a large fixed T>2, then delta so small that 2 delta T+2d+delta<1/4 and delta<1/4. For x>=0 put g_s(x)=f_tau(exp(-tau(x+s))) and consider the complex disk |z-x|<=d/t. Write w=exp(-tau(z+s)); then

    |w|<=exp(2d) exp(-t(x+s)), 
    |arg w| (continuous argument) <=delta t(x+s)+2d.

For x+s<=T/t and k<=floor(T/t), all q^k w have continuous argument of magnitude <=1/4, modulus <=exp(2d)<1.14. For any such v,

    |1-v|^2=1-2 Re v+|v|^2 <= 1-|v|/2.

Also Re(q^(2k+1)w^2)>=0 for 0<=k<=floor(T/t), so their denominator moduli are >=1. In particular these denominator factors are nonzero throughout the disk. For k>floor(T/t) all relevant factors differ from 1 by O(r^k |w|) or O(r^(2k+1)|w|^2), with absolute constants; for large T their perturbations have modulus <1/2. Their total logarithmic absolute upper bound is <=C e^(-T)|w|/t, by summing geometric series (the constant C is independent of T,delta,s,t). The first floor(1/t) numerator factors contribute <=exp(-c_1|w|/t) with c_1>0 absolute, since sum_(k<=1/t) r^k>=c/t. Choose T large enough to absorb the tail. It follows that on all these early disks

    |f_tau(w)| <= |w|^2 exp(-c_2 |w|/t).               (2)

The same proof gives (2) for *any* w with |w|<=exp(2d) and continuous argument |arg w|<=1/8, not necessarily on a spiral, after shrinking delta further if necessary. For the larger angles on the early disks one uses the combined bound above directly.

For x+s>T/t, |w|<=exp(2d-T); all factors are now uniformly small perturbations of 1, regardless of phase. They are nonzero and the same absolute logarithm estimate gives

    |f_tau(w)| <= |w|^2 exp(C exp(2d-T)/t).

Increase T, then shrink delta again, so epsilon=C exp(2d-T)<d/4. These facts show holomorphy on a neighborhood of each disk, and the uniform bound

    sup_(|z-x|<=d/t) |g_s(z)|
       <= C exp(-2t(x+s)) exp(epsilon/t).             (3)

If st<=1/4, the disk at x=0 is early, |w|>=exp(-1/4-2d), and (2) improves its supremum to C exp(-a_0/t) for a fixed a_0>0. All the constants are independent of s subject to st<=1/4. This proves the claimed exponential-growth control even when the spiral turns through arbitrary phases.

## 2. Exponentially accurate exact quadrature

Cauchy's derivative estimate in (3), integrated over x>=0, gives for every nonnegative integer b

    integral_0^infty |g_s^(b)(x)| dx
        <= (C/t) b! (t/d)^b exp(epsilon/t).

At x=0 the bound is instead C b! (t/d)^b exp(-a_0/t). The derivatives vanish at infinity, by (3). Apply the usual infinite-interval Euler--Maclaurin formula (first to a finite integer endpoint, then pass to infinity) to the exact g_s, with even remainder order

    b=2 floor(d/(2t)).

For sufficiently small t, b>=d/(2t), b t/d<=1. The periodic Bernoulli remainder constant is <=2 zeta(b)/(2 pi)^b. Thus the remainder is <= (C/t) exp(epsilon/t) (2 pi)^(-b), since b! (t/d)^b<=1. It is O(exp(-a_1/t)) for fixed a_1>0, using epsilon<d/4 and log(2 pi)>1. The endpoint corrections, including g_s(0)/2, are also exponentially small: for j<=b, j! (t/d)^j<=1, and the normalized Bernoulli numbers are bounded, so the sum of at most b+1 endpoint terms is O((1+b) exp(-a_0/t)). We obtain uniformly in the fixed angular arc and st<=1/4,

    F_s(q)=integral_0^infty f_tau(exp(-tau(x+s))) dx
                      + O(exp(-a_2/t))
          = (1/tau) integral_0^(q^s) f_tau(w) dw/w
                      + O(exp(-a_2/t)).                (4)

The second equality is the exact substitution along the reverse spiral; f_tau(w)/w is holomorphic at 0 and on |w|<exp(t/2), so the integral is path independent. This is the decisive change in order of operations. It does not assume the spiral terms are individually small in the late range, nor that the full infinite formal log series is analytic at tau=0.

Choose a fixed small rho>0, later shrunk, with rho<1/4. Replace the path from 0 to q^s by the radial segment from 0 to rho tau/|tau| followed by the straight segment to q^s. Since |q^s|>=exp(-1/4) and |arg q^s|<=delta/4, both endpoints of the latter segment lie in |arg w|<=1/8 when delta is small; this sector is convex. Throughout this segment |w|>=rho cos(1/8), |w|<=1, and the segment has bounded length. By (2) its contribution in (4) is O(t^(-1) exp(-a_3 rho/t)), uniformly. Thus

    F_s(q)=tau integral_0^(rho/|tau|) y exp(-2y) Q(tau,y)dy
                   + O(exp(-a_4/t)),                   (5)

where y is now real nonnegative, w=tau y, and Q is the exact analytic expression in the next section. All a_i are fixed positive constants; powers of t in these exponential estimates may be absorbed by decreasing them.

## 3. Uniform factorial expansion of the straightened integral

Use precisely the earlier formal polynomials:

    M(tau,y)=sum_(d' >=1) 2(tau y)^d'/[d'(exp(d' tau)-1)]
          +sum_(a>=1) (-1)^(a+1) exp(-a tau)(tau y)^(2a)
                                     /[a(exp(2a tau)-1)],
    Q(tau,y)=exp(2y-M(tau,y))/(1+exp(-tau)tau^2 y^2),
    Q_h(y)=[tau^h]Q(tau,y), 
    I_h=integral_0^infty y exp(-2y)Q_h(y)dy.

For |tau y|<1 the displayed M is the exact logarithm of H(q,q tau y), by absolutely convergent geometric/log series. Q_h are defined formally, since terms indexed d',2a start at order d'-1,2a-1 respectively. This also proves f_tau(tau y)=tau^2 y^2 exp(-2y)Q(tau,y), as used in (5).

For any h>=0 truncate M to d'<=h+1, 2a<=h+1, and call the corresponding expression Q^[h](zeta,y). It is holomorphic in zeta on |zeta|<=eta/(h+2+|y|), for an absolute small eta>0. Indeed |d' zeta|, |2a zeta|, |zeta y|<=eta; the removable d'=1 singularity cancels 2y with error O(|zeta||y|). The remaining sums are bounded by C |zeta| |y|^2 using |exp(v)-1|>=|v|/2 for small v and geometric summation. The external denominator stays bounded away from zero. Shrinking eta makes the log bound <=|y|/4 and gives

    |Q^[h](zeta,y)|<=C exp(|y|/4), 
    |Q_h(y)|<=C exp(|y|/4)[(h+2+|y|)/eta]^h.           (6)

The latter follows by Cauchy, since the omitted log terms begin beyond degree h. This argument works for arbitrary complex y and does not assume analyticity of the untruncated formal series at zero. Integrating (6) on y>=0, split (h+2+y)^h into the two powers and use h! >= (h/e)^h and elementary Gamma integrals. It follows that |I_h|<=C^(h+1) h!.

Choose rho small and restrict K<=c0/t with c0 small enough, so |tau|(K+2+y)<=eta/2 for 0<=y<=rho/|tau|. These constants will be shrunk further, but are independent of t,K. Cauchy's geometric Taylor error for Q^[K] is bounded by

    C exp(y/4)[C t(K+2+y)]^(K+1).

The omitted logarithm terms at the actual tau satisfy

    |Delta M|<=C |tau y|^(K+2)/t
             <=C' rho^(K+1) y.

To see this use |exp(d' tau)-1|>=exp(d't)-1>=d't and similarly for 2a; sum the geometric tails in |tau y|. Take rho sufficiently small that |Delta M|<=y/4 even at K=0. Since |exp(v)-1|<=|v|exp(|v|), the error between Q and Q^[K] is <=C exp(y/2) |Delta M|. Thus on the radial interval

    |y exp(-2y)(Q(tau,y)-sum_(h=0)^K Q_h(y) tau^h)|
       <= C y exp(-c y)
           { [C t(K+2+y)]^(K+1) + C |tau y|^(K+2)/t }. (7)

Integrate (7) and multiply by |tau|. In the first term use (K+2+y)^(K+1)<=2^(K+1)[(K+2)^(K+1)+y^(K+1)]. The Gamma integrals in both terms introduce at most fixed shifts of (K+1)!, absorbed into C^(K+1). The total error is <=C^(K+1)(K+1)!t^(K+2).

We may extend the polynomial integrals to infinity with exponentially small error uniformly in h<=K. For y>=rho/|tau|>=rho/(2t), (6) implies

    |tau|^h |Q_h(y)| <= C exp(y/4)[C'(1+t y)]^h.

Choose C'>=1 independent of c0<=1 and t<1. Then h log(C'(1+t y))<= (c0/t) log C'+c0 y <= (2 c0 log C'/rho+c0)y. By shrinking c0 this is <=y/4. Hence summing the weighted tails for h<=K loses only O((K+1)t integral_(rho/(2t))^infty y exp(-3y/2)dy), exponentially small. Together (5)--(7) yield

    F_s(q)=sum_(h=0)^K I_h tau^(h+1)
               + O(C^(K+1)(K+1)! t^(K+2))
               + O(exp(-a_5/t)),                       (8)

uniformly for |theta|<=delta t and st<=1/4. This includes all 1<=s<=K+2 after shrinking c0 and t0. In particular K=0 proves F_s(r)=O(t) uniformly for these s, and (8) bounds the complex F_s as well.

## 4. Exponential budget and retained amplitude

We repeatedly absorb fixed exponential losses into the target factorial remainder. Precisely, for any finite list of fixed a>0, if c0 is sufficiently small, then O(t^(-b) exp(-a/t)) for fixed b is O(j! t^(j+d')) uniformly j=K+1<=c0/t+1, for any fixed d'. Indeed j!t^j >= exp(-j log(e/(jt))), the exponent is monotone in j for jt<1, and for small t its magnitude is bounded by 2c0 log(e/(2c0))/t. Choose c0 with this constant <a/2. We henceforth suppress such errors.

For Q=pV or p'V with V nonnegative coefficientwise the log partition estimate is

    |Q(r exp(i theta))| <= e^2 Q(r) exp(-S),
    S=sum_(j>=1)r^j(1-cos(j theta))
      =r(1+r)(1-cos theta)/[(1-r)((1-r)^2+2r(1-cos theta))].

The exact geometric expression gives S>=c theta^2/t^3 for |theta|<=t and S>=c/t for t<=|theta|<=pi. Consequently its full integral is O(t^(3/2)), while outside |theta|<=delta t it is exponentially small, <=exp(-a_delta/t). On the real radius 0<=a_m(r)<=m!t^m; for m<=K+1 their sum is bounded when c0 is small. The Bonferroni coefficient errors are at most O((K+1)!t^(K+1)) relative to the natural coefficient scale t^(3/2)r^(-n)P(r), using (8) at K=0. Every retained positive term has the minor-arc bound, with total real value O(P(r)); the minor arcs are negligible at the factorial scale. The additive constant in 2L contributes zero for n>0.

The -1 terms in B_K may be discarded, on the full contour and on the major arc. The real value of their unsigned sum is bounded by

    p(r) sum_(m=0)^K 1/(r)_m
       <= p(r)(K+1) exp((c0/t) log(2e/c0)),

because (r)_m >=(t/2)^m m! when mt<=1, and (2e/(mt))^m increases for m<=c0/t. This sharper factorial estimate is essential: the previous O(K log(1/t)) bound would not suffice. The exponent gap between p(r) and P(r) is (gamma-pi^2/6)/t>0. Shrink c0 to absorb the displayed loss, so the omitted terms cost O(t^(-b)exp(-a/t)) relative to the natural coefficient scale.

For the eta inversion set E_a=(q^a;q^a)_infty. The identity P=E_2^2/[(1+q)E_4 E_1^4] and modular inversion

    E_a=sqrt(2pi/(a tau)) exp(-pi^2/(6a tau)+a tau/24)
                       prod_(j>=1)(1-exp(-4pi^2 j/(a tau)))

give uniformly on the fixed arc

    P(exp(-tau))=lambda tau^(3/2) exp(gamma/tau)
                   exp(tau/3)/cosh(tau/2)
                   (1+O(exp(-a_6/t))),
    lambda=1/[2(2pi)^(3/2)].

Indeed Re(1/tau)>=1/[(1+delta^2)t]. This is a fixed-angle estimate, not just a radial one.

For the finite a_m products, a_m(exp(-zeta))/zeta^m is holomorphic and bounded by C^m m! on |zeta|<=eta'/(h+2) for m<=h (take eta' small). This follows directly by bounding each numerator quotient (1-exp(-j zeta))/zeta by Cj, each plus denominator below, and exp(-m(m-1)zeta/2) by exp(Cm). Hence

    |[tau^h]a_m(exp(-tau))| <= C^(h+1)m!(h+2)^(h-m)
                              <= C^(h+1)h!.

The same disk with h=K, for |tau|<=eta'/(2(K+2)), bounds the degree-K Taylor error of each a_m by C^(K+1)(K+1)!t^(K+1) (use m!(K+2)^(K+1-m)<=(K+2)^(K+1)). Summing over m<=K only changes the exponential constant. On the fixed arc the direct bound |1-exp(-j tau)|<=j |tau| and |1+exp(-(2j+1)tau)|>=1 for j<=K+1, after shrinking c0, gives sum_(m<=K)|a_m(q)|<=sum m!|tau|^m=O(1).

Define the previous formal amplitude

    A(tau)= exp(tau/3)/cosh(tau/2)
          * [sum_(m>=0)(-1)^m a_m(exp(-tau))]
          * [1-(1-exp(-tau))sum_(h>=0) I_h tau^(h+1)]
          =sum_(m>=0) A_m tau^m.

Equations (6), (8) and the finite-product bound give |A_m|<=C^(m+1)m!. Products of the truncated series preserve the uniform remainder: coefficients of a product are bounded by C^(j+1)j! using i!(j-i)!<=j!, and tails beyond K through at most a fixed multiple of K have consecutive-term majorant ratio <1/2 by shrinking c0. Analytic factors have geometric coefficients and remainders. The sum of the retained Bonferroni terms for 2L on the major arc is therefore, apart from the discarded -1 terms,

    lambda tau^(3/2) exp(gamma/tau)
             [sum_(m=0)^K A_m tau^m
                 + O(C^(K+1)(K+1)! t^(K+1))].

The error integrates to the target relative bound because the real Cauchy exponent loss at n=gamma/t^2 is exactly gamma theta^2/[t(t^2+theta^2)], giving O(t^(3/2)) integral damping. The factor |tau|^(3/2)=O(t^(3/2)). We must still handle the finite saddle transform uniformly up to K~c0/t; no fixed-order saddle expansion is assumed.

## 5. Fixed-arc finite Gaussian transform and final truncation

For each retained power tau^(3/2+m), set z=sqrt(tau/t) (positive branch), w=z-z^(-1). Then

    gamma/tau+n tau=2gamma/t+(gamma/t)w^2,
    tau^(3/2+m) d tau = t^(m+5/2) 2 z^(2m+4) z' dw,
    z=(w+sqrt(w^2+4))/2.

At the endpoints tau/t=1+/-i delta, w=(+/-i delta)/sqrt(1+/-i delta); its imaginary magnitude b_delta is comparable to delta, and its real part O(delta^2). For small fixed delta the map is analytic on a disk containing the contour, its vertical replacement, and the horizontal connectors. On the connectors Re(w^2)<=-c delta^2, |z|<=exp(C delta), and z' is bounded. The connector integrals relative to the natural scale (with t^m extracted) are bounded by a fixed power of 1/t times exp(-c delta^2/t+C delta m). Since m<=c0/t, shrink c0 so this is exponentially small. The sum over m with weights |A_m|t^m is bounded by the factorial ratio test.

On the symmetric imaginary segment the even part of the Jacobian factor is exactly

    [2 z^(2m+4) z']_even =
          sum_(k=0)^(m+2) binom(m+2+k,2k) w^(2k).     (9)

Indeed z(-w)=1/z(w), z'=z/(z+1/z), so the even part is (z^(2M+1)+z^(-2M-1))/(z+1/z) for M=m+2. Its recurrence is P_M=(2+w^2)P_(M-1)-P_(M-2) with P_0=1,P_1=1+w^2; generating series (1-u)/[(1-u)^2-w^2u] gives (9).

Put w=i sqrt(t/gamma) v. The cutoff is |v|<=b_delta sqrt(gamma/t). The absolute polynomial in (9) is bounded by (1+sqrt(t/gamma)|v|)^(2M), since binom(M+k,2k)<=binom(2M,2k). Hence its Gaussian tail is bounded using

    -v^2+2M sqrt(t/gamma)|v| <= -v^2/2+2M^2 t/gamma.

The omitted whole-line tails are O(exp(-a_delta/t+C c0^2/t)) times fixed polynomial factors, uniformly M<=K+2 (for small t). Shrinking c0 again makes this exponentially small. This justifies the extension to the whole imaginary line of the *even polynomial*, without extending the branch map beyond its analytic disk.

Each monomial integral consequently has the exact finite moment expansion, modulo the stated exponentially small error,

    exp(2gamma/t) t^(m+3)/(2 sqrt(pi gamma))
       * sum_(k=0)^(m+2) (-1)^k (m+k+2)!/
                    [4^k k! (m+2-k)!] (t/gamma)^k.

The coefficient prefactor follows from d tau orientation and the Gaussian integral. Multiplying by lambda/2 (since 2L was retained) gives L0(n) at m=k=0. Thus the coefficients are unchanged:

    d_j = sum_(m=max(0,ceil((j-2)/2)))^j
          A_m (-1)^(j-m)(j+2)!/
              [(4 gamma)^(j-m)(j-m)! (2m+2-j)!].       (10)

To bound the finite terms of total order j=m+k, k<=m+2, divide a summand by j!. Use m!/j!<=(m+1)^(-k) and (j+2)!/(m+2-k)!<=(j+2)^(2k). Since j<=2m+2, the quotient is bounded by C^(j+1)[C(j+2)]^k/k!. Summing gives C'^(j+1), also for any partial subset of m. This proves the Gevrey bound and bounds every extra term j>K through 2K+2 by the same factorial majorant. For c0 small their consecutive majorant ratio is <1/2, so the total is O(C^(K+1)(K+1)!t^(K+1)). All fixed exponential losses in Sections 1--5 fit this budget by the monotone factorial comparison of Section 4. Fix a final C large enough for these estimates, then shrink c0 further so C c0<1/4. This completes (T). At K=floor(c0/t), (K+1)!<=(K+1)^(K+1) gives the exponential conclusion.

## Scope

The proof is analytic and does not use a finite numerical check as an asymptotic premise. It uses standard Euler--Maclaurin with its explicit periodic Bernoulli bound, Cauchy's integral/derivative estimates, and the classical eta modular identity; all order-dependent constants are controlled above. The new mechanism is exact-product quadrature with exponentially small discretization error followed by holomorphic straightening, allowing a fixed theta/t arc. The former shrinking-arc restriction is not intrinsic to the theorem. A sharp exponential constant, matching lower bound, or identification of all exponentially small saddle contributions is a distinct next question. The exact original leading conjecture was previously internally verified and counted once; this extension needs independent mathematical review and scoped external priority comparison, and no new original count is asserted.
