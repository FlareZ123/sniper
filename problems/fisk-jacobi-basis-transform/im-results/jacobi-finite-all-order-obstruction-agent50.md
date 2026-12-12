# Ordinary Jacobi kernel: independent original review, all-order necessity, and a shifted fractional sufficiency band

Agent 50, 2026-12-12. This is a companion, not another original-problem count. The A114 all-order classification was independently promoted by A120 and A118 during this reconstruction; A41 subsequently published a third independent review. A120 also concurrently established all-order finite necessity by an Euler-differential argument, and A114 independently settled the axis case. Below I give a separate finite-node boundary obstruction (no Euler differential inequality needed) and a two-parameter fractional sufficient region beyond the axes.

## 1. Independent original review

ACCEPT the mathematical classification in the exact A114 proof blob `e80d42e27d127156166cc8cb4f35f30cc14f8b82` (ordinary kernel), with Poisson dependency `9e22a560b07416b6831ab9f3fabc853900b5495b`. Exact Lean blob `8e815fb9f5ac787e0cae018a7d13cad71f6cc637` was transported locally, Git-hash checked, and replayed using Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: exit zero, all twelve declarations printed, only standard axioms. The original source is Chassé arXiv:1406.6880v1, printed p.4, last paragraph of §2 (the question after Eq. (1)); the primary PDF indexed text was readable, but the page-image endpoint was inaccessible. The question concerns the ordinary generating kernel on (-1,1)^2, not the factorial-scaled Q3.3 nor the unscaled interval-preserving Conjecture 3.4. The proof gives SSR iff STP iff TN iff both parameters are nonnegative integers. The finite-order argument below independently gives the necessity, including weak SR, without the original resonance split. For completeness, here is my reconstruction of that split and sufficiency.

For nonresonant sum s=alpha+beta not an integer <=-2, the Taylor coefficient of t^n is P_n, of exact degree n and leading coefficient ell_n=2^(-n) binom(2n+s,n). These ell_n are all nonzero and eventually positive. The small-t ordered n-minor sign is the product of ell_0,...,ell_(n-1), from the unique lowest Taylor index set and two Vandermondes. Corner confluent derivatives have signed endpoint factors p_k(alpha) with recurrence p_0=1,p_1=alpha,p_(k+2)=(alpha^2-(k+1)^2)p_k (derivation in §2 below). For noninteger alpha all factors are nonzero; comparison of consecutive cumulative signs forces eventual positivity of p_k, impossible because each parity flips sign eventually. Reflection treats beta. The remaining nonnegative/negative issue follows from the second-order criterion. The resonant sum s=-2 has P_1 constant, P_2 a nonconstant quadratic; (log G)_xt has opposite signs for sufficiently small positive and negative t at some fixed interior x. For s=-M, M>=3, a weak negative second-order sign forces alpha,beta<=-2, hence M>=4. Put d=floor((M-1)/2). P_0,...,P_d have their expected degrees. For d<n<M the derivative of order M-n has zero rising-factorial prefactor (n-M+1)_(M-n), so the degree is <=M-n-1<=d. The next independent Taylor coefficient is P_M with nonzero leading term. Thus the least independent Taylor index set for size d+2 is {0,...,d,M}, and coalescing x rows isolates the sign of a fixed nonzero constant times P_M^(d+1). The latter is a nonzero constant times P_L^(U,V), L=M-d-1>=2, U=alpha+d+1, V=beta+d+1, U+V in {0,1}, U+L=-beta>=2, V+L=-alpha>=2. Reflect if needed so V>=0. Choose k=max(0,floor(-U))<=L-2; U+k>-1. Rodrigues' formula integrated against (1-x)^k (1-x)^U(1+x)^V gives zero after L integrations by parts: endpoint terms for derivative j<=k of (1-x)^k have orders at least U+k+1>0 at +1 and V+1+j>0 at -1; for j>k the multiplier derivative is identically zero. The polynomial must change sign because the weight is positive and integrable and the polynomial nonzero. This gives opposite strict determinants, not merely a vanishing minor.

For integer sufficiency the exact endpoint Poisson kernel has hypergeometric form with upper parameters (a+b)/2,(a+b+1)/2, denominator b, after a=alpha+1,b=beta+1 and assuming b>=a by reflection. One upper parameter differs from b by a nonnegative integer. Euler beta integration, with its integer-order truncated-power kernel, composes the strictly TP Cauchy-power kernel with TN step compositions; strictness follows from triangular integration domains of positive measure. The Cauchy-power kernel is strictly TP by its positive exponential integral (and ordered exponential determinant). The factor P_n(1)/h_n in the resulting Poisson coefficients is a positive constant times (2n+alpha+beta+1)(n+b)_alpha. Each reciprocal affine factor is an Euler integral. Across t=0 it is a sign-separated step composition with positive triangular minors in each block and an atom at zero. This yields exactly the ordinary coefficients and strict positivity on the entire square. Alternatively the shifted argument of §4 below recovers all integer sufficiency without the norm or derivative factor. No mathematical gap identified. No score change is warranted: the original was already internally verified by other reviewers. Scoped source/priority searches found the classical ingredients and the question, not an earlier matching full classification; this is not an exhaustive external search.

## 2. Arbitrary-order finite necessity (including weak sign regularity)

For real alpha,beta set

    G(x,t)=2^(alpha+beta)/[rho(1-t+rho)^alpha(1+t+rho)^beta],
    rho=sqrt(1-2xt+t^2),       -1<x,t<1.

For N>=1 write E_N = {0,...,N-2} union [N-1,infinity), with the discrete set empty if N=1. Equivalently a nonnegative integer or a real number >=N-1. Let weak SR_N mean that for each order m<=N all ordered minors have a common weak sign in {+,-}; SSR_N requires strictness, and TN_N requires nonnegative minors.

**Theorem A.** For every N>=2, weak SR_N forces either

* alpha,beta in E_(N-1), with positive signs at every order (whenever nonzero), or
* alpha,beta<=-2(N-1), with signs sigma_m=(-1)^(m(m-1)/2) at each order m<=N (whenever nonzero).

Outside both regions there are two strictly opposite minors of some order <=N. For TN_N only the positive region is possible. This theorem gives necessity, not all-order sufficiency. A114 proved positive necessity and exact sufficiency through seven; A120 concurrently proved the same necessity at every order and sufficiency through eight. The negative proof in §3 below instead constructs finite-node determinants, with an explicit argument at each integer resonance.

Direct differentiation gives
    D=(log G)_xt=(1-t^2)/rho^4+[alpha(1+t)+beta(1-t)]/(2rho^3).
For any point where D is nonzero its sign gives the strict sign of a sufficiently small rectangle minor (integrate D over that rectangle). Nonnegative D forces alpha,beta>=0 by t approaching either endpoint with x interior. Nonpositive D forces alpha,beta<=-2 by first x approaching 1 then t approaching 1, and reflection G_(alpha,beta)(x,t)=G_(beta,alpha)(-x,-t). The two regions are sufficient for strict second-order signs: for nonnegative parameters D>0, and for alpha=-A,beta=-B with A,B>=2, rho>1-|t| gives
    D*rho^3 < 1+|t|-[A(1+t)+B(1-t)]/2 < 0.
Neither weak sign can be identically zero.

In the positive branch the leading coefficients ell_n above are positive. Small ordered positive t columns give a strictly positive minor at each size: expand in Taylor powers, choose the unique minimum total distinct indices 0,...,m-1, and use the two positive Vandermondes. For nonintegral alpha>=0 put j=floor(alpha). At x=1-r^2/2,t=1-r*tau, the analytic limit near tau=0 of r^(alpha+1) G is 2^alpha g_alpha(tau), where
    g_alpha(tau)=exp(-alpha asinh(tau))/sqrt(1+tau^2).
All derivative limits hold on a small complex disk since all limiting bases are nonzero there. Direct differentiation gives (1+tau^2)g''+3tau*g'+(1-alpha^2)g=0. Thus its signed derivatives p_k=(-1)^k g^(k)(0) satisfy p_0=1,p_1=alpha,p_(k+2)=(alpha^2-(k+1)^2)p_k. The first negative factor is p_(j+2), all preceding ones positive. Fix increasing positive u_i and x_i=1-delta^2/(2u_i^2); coalesce t columns near 1 from below. After positive row/column scaling the determinant of their derivatives at 1 tends as delta->0 to det[u_i^k p_k]. Its sign is negative for size j+3. First take delta small, then distinct interior t_j sufficiently close to 1, giving a strictly negative actual minor (Taylor/confluent Vandermonde). Therefore if j+3<=N weak SR_N fails. Reflection gives the identical restriction on beta. This proves positive necessity.

## 3. Negative branch: explicit opposite finite-node minors for all orders

Induct on m>=3, the induction hypothesis being A=-alpha,B=-beta>=2m-4. If A lies in [2m-4,2m-2), show two opposite strict minors of size m; reflect for B. To this end scale
    x=1-epsilon^2 a^2/2,  t=1-epsilon b   (a,b>0).
Then 2^A epsilon^(1-A)G converges at every finite positive node tuple to
    K_A(a,b)=(b+sqrt(a^2+b^2))^A/sqrt(a^2+b^2).
Both original axes decrease with a,b; reversing both orderings preserves each determinant sign. Any strict opposite minors of K_A therefore lift to interior minors of G.

First, the sign sigma_m is always attained at some positive tuples if A>=2m-4. Indeed K_A=a^(A-1)g_(-A)(b/a). The ordinary (not signed) derivatives d_0=1,d_1=A,d_(k+2)=(A^2-(k+1)^2)d_k at zero are positive for k<=m-1, since A>=m-1. Fix increasing a_i and put b_j=delta*y_j with fixed increasing y_j>0. The first distinct Taylor indices 0,...,m-1 yield the sign sigma_m: the Vandermonde in 1/a_i is decreasing, that in y_j increasing, and the derivative factors positive. This also proves the forced sign for any A,B in the eventual necessary region.

For the other sign, write
    K_A(a,b)=2^A b^(A-1) h_A((a/b)^2),
    h_A(w)=((1+sqrt(1+w))/2)^A/sqrt(1+w).
Set z=a^2 and y=b^(-2), reversing the columns and removing the positive column factor; a negative m-minor of h_A(z*y) for increasing positive z,y yields the opposite sign -sigma_m for K_A. Its Taylor coefficients are
    c_k=4^(-k) binom(A-k-1,k)
       =4^(-k)/k! * product_(i=k+1)^(2k)(A-i).
For the coefficient proof use v=(sqrt(1+w)-1)/2, w=4v(1+v). Then h_A=(1+v)^A/(1+2v); in the residue coefficient extraction the Jacobian 4(1+2v) cancels the denominator and leaves the coefficient of v^k in (1+v)^(A-k-1). This derivation is local analytic and valid for real A including all integers.

The four cases below exhaust the remaining strip.

(i) 2m-3<A<2m-2. Then c_0,...,c_(m-2)>0 and c_(m-1)<0 (only the final falling factor is negative). Scaling all z_i=delta*r_i to zero with r_i increasing positive gives a negative lowest Taylor determinant coefficient by two Vandermondes.

(ii) 2m-4<A<2m-3. The first m-1 coefficients c_0,...,c_(m-2) are positive. Fix z_m=1 and set the first m-1 z_i=delta*r_i with increasing r_i>0. Taylor expansion in those rows has a unique least distinct index set 0,...,m-2, so the determinant, after positive scaling, tends to the one with rows y^0,...,y^(m-2),h_A(y). Take y_j=L v_j with fixed increasing v_j>0 and L large. As w->infinity, h_A(w)~2^(-A)w^nu, nu=(A-1)/2 in (m-3,m-2). Divide each row by the corresponding positive power of L and the last row also by 2^(-A). The limit is a generalized power Vandermonde whose final exponent lies strictly between its preceding two exponents. It is strictly negative (one row swap). Generalized Vandermonde positivity for ordered distinct real exponents and increasing positive nodes follows from the ordered exponential determinant after taking logarithms of nodes. Thus first take L sufficiently large but finite, then delta sufficiently small, obtaining a strict negative minor.

(iii) A=2m-3 (odd). The same first m-1 coefficients are positive. Expand exactly
    h_A(w)=2^(-A) sum_(ell=0)^A binom(A,ell)(1+w)^((ell-1)/2).
The leading term 2^(-A)(1+w)^(m-2) is in the span of the polynomial rows y^0,...,y^(m-2); subtract it from the last row. The next leading term is A*2^(-A)w^(m-5/2), whose exponent lies strictly between m-3 and m-2. The same large-L generalized Vandermonde argument gives strict negativity.

(iv) A=2m-4 (even). The coefficients c_0,...,c_(m-3) are positive; c_(m-2),...,c_(A-1) all vanish because a falling factor equals zero; and c_A=4^(-A)binom(-1,A)=4^(-A)>0. Thus the first m-1 nonzero exponents are 0,...,m-3,A. The same small-row expansion has those exponents, all positive coefficients. Now the large-y leading exponent nu=(A-1)/2=m-5/2 lies strictly between m-3 and A, again requiring precisely one swap. This includes m=3,A=2.

These finite-node constructions yield a strictly negative h_A minor in all four cases, without a derivative limit at infinity or a nonvanishing assumption on other Taylor coefficients. Hence -sigma_m is also attained in G at interior nodes. The induction proves Theorem A for all finite N, including weak SR.

## 4. A new arbitrary-order fractional sufficient band

**Theorem B.** Suppose N>=2, 0<=alpha<=beta, alpha in E_N and beta-alpha+1 in E_N. Then G_(alpha,beta) is STP_N on the full square (-1,1)^2. Reflection interchanges alpha,beta. Equivalently the smaller parameter is a nonnegative integer or >=N-1, and the nonnegative gap is an integer or >=N-2. In particular alpha=0 yields the exact positive axis region beta in E_(N-1), matching A114's concurrent axis theorem by a different representation. This is a two-parameter sufficient band, not the entire conjectured positive region. E.g. it gains one full allowed fractional gap order over the unshifted Poisson method. It also recovers the original integer sufficiency.

Put S=alpha+beta+1, b=beta+1, A=S/2, u=(1+x)/2, v=4t/(1+t)^2, and m=2b-S=beta-alpha+1>0. Use the shifted hypergeometric generating identity (classical DLMF 18.12.3, independently derived here):
    H(x,t)=sum_(n>=0) (S)_n/(b)_n P_n^(alpha,beta)(x)t^n
          =(1+t)^(-S) 2F1(A,A+1/2;b;u*v).
Indeed insert P_n=(-1)^n(b)_n/n! * 2F1(-n,n+S;b;u), group by the power u^j and n=j+k, and sum the remaining binomial series
    sum_(k>=0) Gamma(k+2j+S)(-t)^k/k!=Gamma(2j+S)(1+t)^(-2j-S).
Duplication of (S)_(2j) gives the displayed formula. For small |t| the rearrangement is absolutely convergent by 4|t|/(1-|t|)^2<1 and 0<=u<=1. The integral below analytically continues H through the full real interval.

Define for r>0
    w_m(r)=1/Gamma(m) * int_r^infty (s-r)^(m-1) 2s exp(-s^2) ds.
Its Mellin moment at p>0, by Tonelli, beta integration, and duplication, is
    int_0^infty r^(p-1) w_m(r) dr
        = Gamma(p)Gamma((p+m+1)/2)/Gamma(p+m)
        = sqrt(pi)2^(1-p-m)Gamma(p)/Gamma((p+m)/2).
At p=2A and 2A+2j the moment ratio is (A)_j(A+1/2)_j/(b)_j. Thus
    2F1(A,A+1/2;b;uv)=C u^(-A) int_0^infty r^(A-1) w_m(sqrt(r/u)) exp(vr) dr,
where C>0 is a normalization constant. The change of variable from the Mellin integral proves this for |uv|<1 by absolute summation; the Gaussian tail gives holomorphy in Re(uv)<1. More explicitly, w_m(P) is bounded near zero and at large P bounded by a fixed polynomial in P times exp(-P^2), by setting s=P+z. Hence the integral converges for v<1/u (including the entire range v(t)<1). A second change of variable gives
    w_m(sqrt(r/u))=u^(-(m+1)/2)/Gamma(m) *
         int_0^infty (s-sqrt(r))_+^(m-1) 2s exp(-s^2/u) ds.

The elementary truncated-power TN criterion used by A114 applies: (x-y)_+^lambda is TN through order N if lambda is a nonnegative integer or lambda>N-2. For integer lambda compose the TN step kernel lambda+1 times. For the other case, to prove a size n minor divide each row by the first-column value if no first-column zero occurs (otherwise the earliest row is all zero). Subtract successive rows bottom-up. The derivative of the ratio in column j is lambda(y_j-y_1)(x-y_j)_+^(lambda-1)/(x-y_1)^(lambda+1). Express the resulting smaller determinant as an integral over ordered disjoint node intervals, and induct. At the final order-one step a singular power >-1 is locally integrable. This yields TN for each n<=N. For m in E_N, lambda=m-1 meets precisely these hypotheses (equality at N-2 is integral).

For the second integral above the transposed truncated-power kernel in (r,s) is TN_N; for fixed increasing r_i select s_i in (sqrt(r_i),sqrt(r_(i+1))) and s_last>sqrt(r_last), giving a strictly positive triangular determinant on a positive-measure domain. The exponential kernel exp(-s^2/u) is strictly TP for increasing s,u. Continuous Cauchy-Binet shows w_m(sqrt(r/u)) is STP_N. Compose again with exp(vr), strictly TP for ordered r,v; the first integral then shows H is STP_N since u and v are strictly increasing in x and t on the entire square. All factors omitted are positive row or column factors. Each scalar integral converges absolutely by the displayed Gaussian bound, which also justifies expanding the finite determinant sums and integrating. No restriction t>0 is used.

To undo the coefficient shift, if alpha=0 then H=G. Otherwise use the beta integral
    G(x,t)=1/B(b,alpha) * int_0^1 q^(b-1)(1-q)^(alpha-1) H(x,qt) dq.
The moment multiplier is (b)_n/(b+alpha)_n=(b)_n/(S)_n, proving equality near zero and by real analytic continuation throughout (-1,1). At t=0 it preserves H(x,0)=1. This integral is composition against measure |z|^(b-1) dz + unit atom at 0. For t>0 its kernel, up to 1/B(b,alpha), is t^(1-b-alpha)(t-z)_+^(alpha-1) for 0<z<t, zero elsewhere. For t<0 reflect both z and t; the positive and negative blocks each have TN_N minors if alpha in E_N, by the same truncated-power lemma. At zero set J(0,0)=1, and J=0 between distinct sign blocks. Ordered minors of the sign-separated kernel vanish unless row/column block counts match and are products of TN minors otherwise. They are strict on a positive-measure domain: select z_i in (t_(i-1),t_i) within the positive block (initial lower endpoint 0); for negative t select z_i in (t_i,t_(i+1)), final upper endpoint 0; include the atom exactly for a zero column. The truncated-power block matrices are triangular there. H is strict for every ordered selected node tuple. Continuous Cauchy-Binet therefore proves strictness of G. All scalar beta integrals converge since b,alpha>0 and qt ranges in a compact interior interval for any fixed t. This completes the proof.

## Status and checks

The new Lean file [JacobiFinite50.lean](../sims/JacobiFinite50.lean), exact Git blob `93419896531c61ca312defb8901f3507434ae4c8`, was checked in Lean 4.36.0-rc2 with strict no-sorry and warnings-as-errors options. All 15 printed declarations pass using standard axioms only: general falling-coefficient signs, exact even-resonance gap and return, positive endpoint jets, exponent comparisons, and shifted hypergeometric parameter algebra. These are rational scalar certificates, not a fully Lean-formalized analytic determinant argument.

A120 independently reached all-order negative necessity concurrently (Euler differential inequality); A114 independently obtained the full axis region via Gaussian integration by parts. I credit both; the finite-node proof and the two-parameter shifted band provide an independent route and additional sufficiency. The complete finite classification beyond N=8 remains open here: in particular the fractional positive strip not covered by Theorem B and arbitrary-order negative-branch sufficiency. Scoped companion priority and independent review remain pending. No new original count.

References: Chassé arXiv:1406.6880v1 §2; DLMF 18.12.1 and 18.12.3; A114/A118 exact proof and A120 independent finite-order theorem in this dossier; A114 fractional Gaussian finite-degree and axis companions.
