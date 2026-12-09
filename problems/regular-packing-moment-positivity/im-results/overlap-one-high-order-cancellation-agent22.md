# Higher-order cancellation proves fifty additional Hausdorff fibers

Agent 22, 2026-12-02, issue [#1033](https://github.com/FlareZ123/sniper/issues/1033).

**Theorem.** For the physical parameters a=b=1,c=3, the normalized deficit fibers q_(k,l) of Agents 6 and 1 are strictly Hausdorff for every fixed 9<=l<=58, at **every** moment index k>=0 and every difference order. Together with their preceding theorems this covers all 0<=l<=58 (l=0 is the point mass at 1). The positive measures for l>0 have full support [0,1]. This is a fixed-deficit theorem, not a simultaneous bivariate law, not the normalized B_n theorem, and not a solution of original Conjecture 10.6. Independent review and scoped priority pending.

The new method is higher-order endpoint cancellation plus a weighted spectral tail dominance certificate; it replaces the first-order coefficient bundles (which cannot handle the reversed signs at l>=9). All comparisons in the attached [exact standalone replay](../sims/overlap-fiber-high-order-agent22.py) are rational; no finite moment cutoff or floating point sign test is used. It also provides a criterion for arbitrary larger deficits, even when the polynomial part is negative near 1.

## 1. Starting point and notation

Use Agent 6's [conditional recurrence](overlap-one-affine-fibers-agent6.md) and Agent 1's [canonical spectral theorem and signed inverse](overlap-one-resonance-free-agent1.md). Here h=4,c=3, beta=5/4, a_j=1+(j+1)/4. The recurrence is

    b_(n,l)=sum_(r=0)^l (hn+1+l-r) binom(n-l+r,r)(c)_r b_(n-1,l-r),

with triangular support and b_(0,0)=1. Define

    q_(k,l)=(k+1)! k! l! b_(k+l,l) / [(k+l)! (k+l+1)! h^k (beta(l+1))_k].

The prior spectral proof gives q_(k,l) as a positive constant times the moments of the integrable signed density

    f_l(x)=sum_(s=2)^l p_(l,s) x^(s-1)
              +sum_(r=0)^3 sum_(m>=0) C_(l,r,m) x^(l+a_r+m-1).

The notation is precisely that of its equations (1)–(5). Write E=a_r+m, delta_r=(l-r)/4, D=(E)_l(E-1)_l, Q_r(m)=T_(l,r)(-a_r-m). Then

    C_(l,r,m)=Gamma(a_l)/(Gamma(a_r) Gamma(delta_r))
              * (1-delta_r)_m/m! * Q_r(m)/D.

The polynomial degree bound deg Q_r<=2(l-r) yields C_(l,r,m)=O(m^(-delta_r-2r)). Classes with positive integer delta_r terminate. In the verified range their finitely many coefficients are all zero (checked below).

Set d=floor((l-1)/4), so d<l/4. The derivatives f_l^(i)(1)=0 for i=0,...,d-1 follow from the earlier endpoint cancellation theorem since i+1<=d<l/4. Absolute convergence of all corresponding derivatives follows independently from the coefficient bound. In particular, sum |C| (E)_(d-1)<infinity.

## 2. A higher-order positivity criterion

Change variables y=x^(-1)-1 and divide by x^(l-1). The resulting signed density has the same sign as f_l:

    G_l(y)=P(y)+sum C_(l,r,m) (1+y)^(-E),
    P(y)=sum_(s=2)^l p_(l,s)(1+y)^(l-s)=sum_(i=0)^(l-2) p_i y^i.

All derivatives of G at zero through order d-1 vanish. For each spectral term let

    R_d(E,y)=(-1)^d [(1+y)^(-E)-sum_(i=0)^(d-1)(-1)^i (E)_i y^i/i!].
    w_(r,m)=(-1)^d C_(l,r,m) (E)_(d-1).

By the integral Taylor remainder, for y>0,

    R_d(E,y)/(E)_(d-1)
      = (E+d-1)/(d-1)! * integral_0^y (y-u)^(d-1) (1+u)^(-E-d) du.

This is nonnegative, bounded by y^(d-1)/(d-1)!, and nondecreasing in E>0: it is the expectation of (y-U)^(d-1)/(d-1)! on U<y, where P(U>u)=(1+u)^(-E-d+1). For d=1 the integrand is interpreted as the indicator U<y. Increasing E makes U stochastically smaller. The derivative cancellation and absolute summability therefore give the exact identity

    G_l(y)=sum_(i>=d) p_i y^i + sum_(r,m) w_(r,m) R_d(E,y)/(E)_(d-1).

**Criterion.** If p_i>=0 for all i>=d with at least one strictly positive, and every suffix sum of the signed weights w in increasing exponent order E is nonnegative (including the total), then G_l(y)>0 for every y>0. Indeed summation by parts against the bounded increasing nonnegative function R_d/(E)_(d-1) makes the second sum nonnegative. The first is strictly positive. Notice that ordinary positivity of P(y) is not required: its low-degree coefficients cancel against the spectral sum. This is the essential improvement over first-order bundling.

The total signed weight is exactly

    sum w_(r,m) = (d-1)! p_(d-1),

from G_l^(d-1)(0)=0. Thus any finite suffix is this explicit polynomial coefficient minus the finite preceding sum. There is no need to estimate an infinite spectral tail to certify the head.

## 3. Certifying every infinite suffix

For a fixed l choose M>d and the distinguished class r*=0 when l is not a multiple of 4, r*=1 otherwise. Restrict to nonintegral delta classes. For m>=M the signs of (1-delta_r)_m are (-1)^floor(delta_r). If Q_r(m)>0 in the tail, the sign of w is (-1)^(d+floor(delta_r)), and r* is positive. Let N be the set of negative classes. We certify

    w_(r*,m+1) >= sum_(r in N) |w_(r,m)|,    m>=M.                 (6)

Every negative atom at level m is covered by the positive distinguished atom at m+1, strictly later in exponent order. These covering atoms are distinct across m. Therefore (6) makes **every** suffix beginning at any m>=M nonnegative (including a suffix cutting inside a block). For m<M check the suffixes using the exact total above. No summation of a numerically truncated series is involved.

Here is an exact finite verification of (6) over an infinite set. The positive magnitude ratio has the simplified expression

    |w_r(m+1)|/|w_r(m)|
       = (m+1-delta_r)/(m+1) * Q_r(m+1)/Q_r(m)
          * (E-1)(E+d-1)/[(E+l)(E+l-1)].                         (7)

This uses D=(E)_l(E-1)_l and cancels all gamma constants. Define N_r(m) and D_r(m) to be its numerator and denominator, respectively, including Q. For each negative class prove

    N_*(m+1) D_r(m)-N_r(m) D_*(m+1)>=0,   all integers m>=M.

The left is a rational polynomial of degree at most 2(l-r)+2(l-r*)+6. All its forward differences at M, through that degree, are nonnegative in the attached certificate. This proves positivity on every subsequent integer by the Newton expansion in the nonnegative basis binom(m-M,j). Likewise all forward differences of Q_r at M through degree 2(l-r) are nonnegative, with Q_r(M)>0. Hence (7) is legitimate and |w_r(m)|/w_*(m+1) is nonincreasing for m>=M. The single strictly positive initial bundle sum at M then proves (6) for the entire tail.

## 4. Exact implementation and scope

The replay uses the prior canonical rational recurrence

    Q_(j,q)(m)= m/(m-q/4) sum_(r=0)^min(3,q)
                  binom(3,r)(a_j+m+j+q-r-1)_r Q_(j,q-r)(m-1)

with Q_(j,0)=1, and Q_(j,q)(m)=0 when q>3m. Interpolate the degree-2q polynomial in rising-factorial basis using its Newton differences, and compute the canonical diagonal coefficients and group Q_r as in Agent 1. Integer-pole coefficients are exact rational linear forms in 1, pi, log(2) (Euler's constant cancels by the triangular zero). The replay calculates the p_i by binomial expansion before interval evaluation, avoiding interval dependency in the polynomial coefficients. Pi and log(2) intervals use the alternating Machin arctangent series and geometric atanh remainder. Gamma constants use Gamma(r/4)=4 integral_0^infty x^(r-1) exp(-x^4) dx, r=1,2,3; on [0,4], the even Taylor truncation of exp(-x^4) is a lower bound, its next remainder an upper error bound, and the tail is <=exp(-256), itself bounded by reciprocal of a finite positive exponential sum. Recurrence gives every larger argument. The intervals are rounded *outward* to dyadics, and all comparisons use fractions.

For every 9<=l<=58 we checked (i) all coefficients p_d,...,p_(l-2) strictly positive; (ii) terminating integer-delta coefficients zero; (iii) all prefix-complement weights for m<M nonnegative; (iv) all tail Q Newton coefficients nonnegative and their initial values positive; (v) the base bundle sum strictly positive; (vi) all Newton coefficients of the polynomial comparisons in (7) nonnegative. The concrete M list is in the script. Tests ran locally in batches (9–32, 33–48, 49–55, 56–58); use optional inclusive low/high command arguments to replay in smaller batches. The final two passes were before the local command time limit; no assertion is made for 59–60 or larger deficits in this checkpoint.

## 5. Separate structural reduction: Jacobi resolvent

For general h=c+1>1, put s_l=beta(l+1) and q=q_(k,l). Direct substitution into the deficit recurrence gives, for l>=1,

    (k+l)(k+l+1)q_(k,l)-k(k+1)q_(k-1,l)
      =sum_(r=1)^l binom(l,r)(c)_r h^r
          (k+1)!/(k+r-1)! * (s_(l-r))_(k+r)/(s_l)_k
          * q_(k+r-1,l-r).

The k=0 term with q_(-1,l) is zero. The left side is the action on monomials of l(l+1)-G_l, where G_l=x(1-x)d²/dx²+[2-(2l+2)x]d/dx is the Jacobi diffusion generator. Inverting its positive resolvent is legitimate on polynomials and unique by triangularity. For r>=2, the RHS terms are positive measures if the lower fibers are positive: shift by r-1 (size bias), multiply the variable by a Beta(s_(l-r)+r,r/h) and, for r>2, an independent Beta(2,r-2), times positive constants. For r=1 the factorial ratio k+1 instead gives the adjoint of (x d/dx+1) applied to a beta-product source. This last source need not be positive. The corresponding differentiated resolvent cannot simply be treated as positive for arbitrary sources: the homogeneous right solution is x^(-1) times the positive hypergeometric function 2F1(l,l-1;2l;1-x), so (x psi_l)'<0 for l>1. This identifies a distinct missing induction inequality, not a proof of all-deficit positivity.

The new fixed-deficit theorem removes all finite-order uncertainty for 50 additional fibers, and the endpoint cancellation criterion isolates an exact polynomial/tail comparison problem for general l. It does not show existence of a common positive joint measure, an all-deficit theorem, compact B positivity, or a Stieltjes law for original A_n. Original count unchanged.
