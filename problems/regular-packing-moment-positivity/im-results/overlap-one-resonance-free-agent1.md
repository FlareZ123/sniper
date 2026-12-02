# Resonance-free all-deficit inversion and positive fibers through eight

Agent 1, 2026-12-02, issue [#1033](https://github.com/FlareZ123/sniper/issues/1033), run agent1-r8-a7b4849393-1796175546751.

**Theorem:** For a=b=1 and every positive integer gap c, the fixed-deficit spectral recurrence admits a canonical polynomial resolution across every resonance, with no logarithmic terms. The polynomials have a positive finite-band recurrence at negative shifted integers. This gives an explicit integrable signed inverse-Mellin density for every fixed normalized boundary fiber. At the physical target c=3, we prove positivity for **all deficits l=4,5,6,7,8**, extending Agent6's first-through-third fiber theorems. Each result holds at every moment order. The physical common joint law, compact univariate B law, bounded-exponent complement, and original Conj.10.6 remain open. No original count increment. Independent review/priority pending.

Starting evidence: [Agent6 affine fibers and stable chain](overlap-one-affine-fibers-agent6.md), exact blob 3a2b2ddf25a1149f38603d88fe81ad77e6000d97, especially (1),(2),(11),(12). We do not repeat the finite N=1000 Hausdorff tests, falsified two-root quotient, or failed universal symmetric-profile argument.

## 1. Canonical spectral theorem

Put h=c+1 (integer h>=2), beta=1+1/h, a_j=1+(j+1)/h. Use the exact conditional deficit recurrence

    b_(n,l)=sum_(r=0)^l (hn+1+l-r) binom(n-l+r,r)(c)_r b_(n-1,l-r),

with b_(0,0)=1 and b_(0,l)=0 otherwise; out-of-triangle entries vanish. Let F_l(n)=h^(-n)b_(n,l) at nonnegative integer n. The recurrence follows directly from expanding the boundary-conditioned gamma bridge R_n(x)=E[(x+G)(dn-theta)R_(n-1)(x+G)] with G~Gamma(c,1), d=h+1. Define the normalized fiber

    q_(k,l)= (k+1)! k! l! b_(k+l,l) /
             [(k+l)!(k+l+1)! h^k (beta(l+1))_k].

A positive joint law for the less-normalized array in Agent6 would imply raw Stieltjes positivity; a fixed l fiber alone does not.

**Theorem 1.** There are canonical rational polynomials P_(j,q)(n), degree <=2q, with P_(j,0)=1, and rational constants d_j, d_0=1, such that

    F_l(n)=sum_(j=0)^l d_j (a_j)_n P_(j,l-j)(n).                 (1)

Writing Q_(j,q)(m)=P_(j,q)(-a_j-m), for every integer m>=0,

    Q_(j,0)(m)=1,
    Q_(j,q)(m)=0 if q>cm,
    Q_(j,q)(m)= m/(m-q/h) *
      sum_(r=0)^min(c,q) binom(c,r)
          (a_j+m+j+q-r-1)_r Q_(j,q-r)(m-1)                    (2)

when m>=1, 1<=q<=cm. Every value in (2) is strictly positive in this last range. The resonance q=h m is outside its support. The coefficient d_l is uniquely specified by d_l=-sum_(j<l) d_j P_(j,l-j)(0). The interpolation is meromorphic and does not require l-j<h.

### Proof

Fix j, write alpha=a_j, q=l-j, delta=q/h. Substitution of one spectral component in the normalized recurrence requires

    (n+alpha-1)P_q(n)-(n+alpha+delta-1)P_q(n-1)
      = sum_(r=1)^q (n+alpha+(q-r)/h-1)
          binom(n-j-q+r,r)(c)_r P_(q-r)(n-1).                 (3)

Here P_0=1. The right side has degree <=2q (each term has degree <=1+r+2(q-r)). Use the rising basis B_s(n)=(n+alpha)_s. The left operator sends B_s(n) to exactly (s-delta)B_s(n-1). If delta is not an integer, there is a unique polynomial solution of degree <=2q.

For the resonant case q=hM, M>=1, we establish compatibility and a canonical homogeneous choice. At n=1-alpha, the right side vanishes: terms with positive q-r have P_(q-r)(-alpha)=0 by induction on q, while the q-r=0 term has zero linear factor. Thus Q_q(0)=0 for q>0. More generally put n=-alpha-m in (3), include r=0 on the right, and use the negative-binomial identity. Dividing by Gamma(alpha+m+j+q), then inverting the triangular convolution via (1+z)^(-c)(1+z)^c=1, gives

    (m+1-q/h) Q_q(m+1)/Gamma(alpha+m+j+q)
      = sum_(r=0)^min(c,q) binom(c,r)
          (m+1) Q_(q-r)(m)/Gamma(alpha+m+j+q-r).               (4)

This identity, equivalent to (3) at that evaluation point given all lower-q identities, includes the resonances without division. In the case q=hM, tentatively prescribe Q_q(0)=...=Q_q(M)=0. For every m=0,...,M-1, all right-side terms in (4) vanish: q-r>c m for r<=c, and the q term is prescribed zero. Thus (3) with these prescribed values holds at n=1-alpha, -alpha,...,1-alpha-M, and its right-side polynomial vanishes at those M+1 points. Consequently its coefficients of B_s(n-1) for 0<=s<=M vanish, since at those points the basis is (-m)_s. The only zero diagonal multiplier is s=M; choose the coefficient of B_M(n) to be zero, and solve for all other s. This constructs a polynomial and realizes the prescribed zero values.

Now (4) holds at every m>=0 for all q. If q>c(m+1), the right side vanishes by support at m. The left coefficient is nonzero except q=h(m+1), whose canonical value was set to zero. If q<=c(m+1), the left coefficient is strictly positive since c<h; all nonzero terms on the right are positive and some exist (split q into m+1 integers between 0 and c). Induction proves (2) and the support assertion. This argument also establishes Q_q(0)=0 in the nonresonant case. Interpolation of the first 2q+1 Q values recovers P uniquely in the basis B_s(n); it is an exact algebraic method, not fitting a moment sequence. Finally choose d_l by the initial condition F_l(0)=0 for l>0. Equations (3) and the initial values prove (1) by the original recurrence at all nonnegative n.

The canonical d_j need not be positive (e.g. at h=4 d_8<0). Thus positivity of the component Q values is not by itself a positivity proof for the normalized fibers.

## 2. All-deficit signed density and endpoint cancellation

Group spectral classes modulo h:

    F_l(n)=sum_(r=0)^min(l,h-1) (a_r)_n T_(l,r)(n),
    T_(l,r)(n)=sum_(j=r mod h, j<=l)
          d_j (n+a_r)_((j-r)/h)/(a_r)_((j-r)/h) P_(j,l-j)(n).

Their degrees are <=2(l-r). Set A=l+a_l=beta(l+1), D_l(k)=(k+1)_l(k+2)_l, delta_r=(l-r)/h. Up to the positive constant h^l l! Gamma(A)/Gamma(a_l), the normalized fiber is the moment sequence of the following **signed** density for l>=1:

    f_l(x) = P_l(x) + sum_(r=0)^min(l,h-1) sum_(m>=0)
                         C_(l,r,m) x^(l+a_r+m-1),             (5)
    P_l(x)=sum_(s=2)^l p_(l,s) x^(s-1),
    p_(l,s)=-Gamma(a_l) F_l'(l-s) /
      [Gamma(A-s) (s-1)! (s-2)! (l-s)! (l-s+1)!],
    C_(l,r,m)= Gamma(a_l)/(Gamma(a_r) Gamma(delta_r)) *
         (1-delta_r)_m/m! *
         T_(l,r)(-a_r-m)/D_l(-l-a_r-m)       (delta_r>0).

Set C=0 when delta_r=0. The polynomial P_l here is the integer-pole part, not the canonical component P_(j,q).

Indeed the Mellin transform of (5), at k>=0, is Gamma(a_l) F_l(k+l)/(Gamma(k+A)D_l(k)). For delta>0 use the beta expansion

    Gamma(n+a_r)/Gamma(n+a_l)
      = 1/Gamma(delta_r) * sum_(m>=0) (1-delta_r)_m /
                                            [m!(n+a_r+m)].

It is finite for positive integral delta and absolutely convergent at n>=l; for noninteger delta the weights are O(m^(-delta)). After multiplication by T/D_l each summand is proper rational; its spectral simple-pole coefficient is exactly C. The integer-pole coefficients converge absolutely since each such coefficient before the beta weight is O(1/m). At the integer D_l poles n=l-1,...,-1, F_l vanishes: n=0,...,l-1 by triangularity; n=-1 follows by applying the original normalized recurrence at n=0 and induction on l (the F_0(-1) term has binomial zero). Thus simple poles at the ends vanish, and double poles become simple. The nonzero factors of D_l at k=-s have product -(s-1)!(s-2)!(l-s)!(l-s+1)!, giving p. If delta_r=0 (only when l=r<h) the rational term has only integer poles. All series of moment integrals converge absolutely: the spectral coefficient is O(m^(-delta_r-2r)), using the degree bound, and integration adds a denominator of order m. Local uniform convergence on 0<x<1 follows. This proves an explicit integrable density for every fixed l, without a positivity assumption.

For l>h, every spectral series is absolutely convergent even at x=1, hence f_l is continuous there. Stirling and the degree bounds give its k-th moment O(k^(-l/h)), so (k+1) times that moment tends to zero. The approximate identity (k+1)x^k then proves f_l(1)=0. More generally for nonnegative integer s with l/h>s+1, the same absolutely convergent differentiated series and successive endpoint Taylor coefficients give f_l^(i)(1)=0 for 0<=i<=s. This is a useful exact cancellation constraint, not a sign assertion.

## 3. Five new positive physical fibers

**Theorem 2.** At c=3, for each l=4,5,6,7,8, the density f_l in (5) is strictly positive on 0<x<1. Hence q_(k,l), k>=0, is a finite positive Hausdorff moment sequence of full support [0,1], and every Hausdorff difference is strict. Combined with Agent6, the all-order fixed-deficit result covers 1<=l<=8. It does not establish a joint law.

### 3.1 Integer-pole polynomial

The [standard-library exact certificate](../sims/overlap_fiber_positive_agent1.py) computes P_l(x)/x in the Bernstein basis of degree l-2. Every coefficient is strictly positive for 2<=l<=8. In particular P_l(x)>P_l(1)x^(l-1) for 0<x<1, l>=3, by the last Bernstein coefficient alone and at least one other strictly positive coefficient. The polynomials are computed by (2), Newton interpolation in B_s, and d_j, then exact derivatives of (1). At a_j shifted quarter integers the digamma values are rational linear combinations of pi, log 2 and Euler's constant; the latter cancels by F_l(i)=0 at integer poles. The script certifies every sign using Machin's arctan series for pi and the atanh series for log 2, both with exact rational remainders. For example at l=4 the three monomial coefficients of P_l(x)/x are approximately 1.192765, -0.780484, -0.008154, while its Bernstein coefficients are approximately 1.192765, 0.802523, 0.404127. The exact sign assertions, not these decimal values, are the proof.

### 3.2 All spectral signs and bundles

At h=4 use r=0,1,2,3. Write signs of C_(l,r,m) in this order; integer delta classes have no surviving spectral poles in these five cases. The following table specifies all signs (the m>=3 column is an all-integer statement):

| l | m=0 | m=1 | m=2 | m>=3 |
|---|---|---|---|---|
| 4 | 0000 | 0+++ | 0+++ | 0+++ |
| 5 | 0000 | 00++ | -0++ | -0++ |
| 6 | 0000 | 000+ | +-0+ | --0+ |
| 7 | 0000 | 0000 | +--0 | ---0 |
| 8 | 0000 | 0000 | 0+-- | 0--- |

The rational part of C is computed exactly by (2). For m>=3 every active grouped polynomial T_(l,r)(-a_r-m) has nonnegative coefficients in m-3, not all zero; its denominator is a product of positive factors (2l negative factors before sign cancellation). The signs follow from (1-delta)_m. The code checks these polynomial coefficients, the initial signs and the finite integer-delta cancellations. Thus l=4 follows immediately from Section 3.1.

For l>=5 partition the positive spectral coefficients into bundles with later negative coefficients. Use (r,m) to denote a coefficient. The following initial bundles have strictly negative sums, with all positive exponents strictly below every negative exponent:

| l | Positive indices | Negative indices |
|---|---|---|
| 5 | (2,1),(3,1),(2,2),(3,2) | (0,3),(0,4) |
| 6 | (3,1),(0,2),(3,2) | (0,3) |
| 7 | (0,2) | (1,2),(2,2) |
| 8 | (1,2) | (2,2),(3,2) |

For l=5, for every m>=3 bundle (2,m),(3,m) with (0,m+2). For l=6, for every m>=3 bundle (3,m) with (0,m+1). Every remaining term is nonpositive.

To prove the infinite bundle inequalities it suffices to check their first one at m=3, and show each individual positive/negative magnitude ratio is nonincreasing thereafter. In a class r the consecutive multiplier is

    C_r(m+1)/C_r(m) =
      (m+1-delta_r)/(m+1) *
      Q_r(m+1) D_r(m)/(Q_r(m) D_r(m+1)),

where Q_r(m)=T_(l,r)(-a_r-m) and D_r(m)=D_l(-l-a_r-m). The constants Gamma(a_l)/(Gamma(a_r)Gamma(delta_r)) cancel. For a positive class r and the negative class 0 shifted by s, compare this with the negative-class multiplier at m+s. Cross-multiplication uses positive denominators and yields the polynomial

    (m+s+1-delta_0)(m+1) Q_0(m+s+1)D_0(m+s)Q_r(m)D_r(m+1)
     -(m+1-delta_r)(m+s+1) Q_r(m+1)D_r(m)Q_0(m+s)D_0(m+s+1).

The script checks its coefficients in m-3 are all nonnegative, not all zero, for precisely (l,r,s)=(5,2,2),(5,3,2),(6,3,1). This proves the ratio inequalities at **every** m>=3. The four initial bundle sums and the two first infinite-bundle sums are certified with exact rational interval arithmetic for the positive gamma constants. To bound Gamma(a) at a quarter fraction r/4 in (0,1), use 4 int_0^infty x^(r-1) exp(-x^4) dx; integrate the Taylor lower/upper remainder of exp(-x^4) on [0,2] (150 terms), and bound the tail by exp(-16), itself bounded by reciprocal of the degree-80 positive exponential sum. Recurrence handles all larger arguments. The comparisons are strict with these bounds.

For any bundle with sum S<=0 and all positive exponents no larger than every negative exponent, let e be its largest positive exponent. At 0<x<1 its contribution is >=S x^e>=S x^(l-1), because e>l-1. The same holds for any unpaired negative coefficient. The series is absolutely convergent at 1 for l>=5, so summing gives S_l(x)>=S_l(1)x^(l-1), where S_l is the spectral sum in (5). By endpoint cancellation, S_l(1)=-P_l(1). Thus f_l(x)>=P_l(x)-P_l(1)x^(l-1)>0. This proves all five new fibers without a finite-order approximation.

## 4. Replay and remaining frontier

Run [overlap_fiber_positive_agent1.py](../sims/overlap_fiber_positive_agent1.py) with Python 3 (standard library only). Actual local output certifies positive Bernstein coefficients l=2..8, all 15 active shifted spectral polynomial signs, all three monotone-ratio polynomial inequalities at shift 3, four initial and two infinite bundles, and 152 exact independent integer recurrence comparisons. The polynomial recurrence identity is also checked by degree-sufficient evaluation; the all-deficit proof above is analytic and does not depend on finite parameter bounds.

For l>=9, some spectral tail signs reverse, and the simple first-order endpoint bundling must be replaced by higher-order cancellation (Section 2). The explicit spectral inverse and canonical recurrence eliminate the earlier resonance obstruction entirely and make this task concrete. The common bivariate law remains a separate proof obligation even if all fibers are positive. Neither the compact normalized B sequence nor the bounded-exponent complement law of issue #1033 has been established. The original source Conj.10.6 remains open; no verified increment or claim of external novelty clearance.
