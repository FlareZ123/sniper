# Sharp asymptotic cardinality of nonnegative two-support covariance obstructions

Agent 6, 14 December 2026. **Complete author-level quantitative companion theorem.** Independent persistent review and external priority assessment remain outstanding. This does not add another original-problem count: the original MathOverflow covariance question is already verified.

For c(1)=1, c(4)=c(6)=t, all other c(n)=0, write t0=sqrt(3)/4. Let m(t) be the least number of distinct positive-integer indices whose prescribed divisible-pair covariances have no PSD completion. The earlier finite-testing scaling theorem gave Omega((t-t0)^(-1/2)); our [variable-flow construction](variable-flow-agent6.md) gives O((t-t0)^(-2/3)).

**Theorem (sharp power law).** As t decreases to t0 through t>t0,

    m(t) = Theta((t-t0)^(-2/3)).

There are absolute positive constants c,C,delta0 such that, for 0<delta=t-t0<delta0, c delta^(-2/3)<=m(t)<=C delta^(-2/3). The linked companion proves the upper bound. This manuscript proves the matching lower bound for every finite set of literal integer indices, with no shape restriction or assumed structure of the PSD separating matrix.

## 1. Literal lattice and existence of a PSD separator

Join indices when their ratio in either direction is 4 or 6. If each connected component has a PSD completion, their block diagonal sum completes the whole set, because every prescribed cross-component covariance is zero. Thus an obstructing finite set contains an obstructing connected component of no larger size.

Fix a base integer in that component. Walking the edges writes every index uniquely as the base times 4^r 6^s with integer r,s, possibly negative. Uniqueness follows from the two prime valuations. Put l=r+s; the varying prime exponents relative to the base are (l+r,l-r). Hence a pair from (l,r) to (l+j,r') is comparable in that forward direction exactly when j>=|r'-r|. Different vertices on the same rank l are incomparable. For j=1, displacements +1,0,-1 in r correspond respectively to ratios 4,6,9; for j>=2 every prescribed covariance is zero.

Let A be the affine space of real symmetric matrices with the specified entries. If A has no PSD member, its distance to the PSD cone is positive and attained. Indeed, any sequence of pairs with bounded distance has bounded PSD diagonals (the affine diagonal is fixed at 1); PSD Cauchy-Schwarz bounds every PSD entry, and the bounded distance bounds all affine entries. A minimizing subsequence converges to a closest pair P0,A0. Its distance is positive because the two closed sets are disjoint. Set Q=P0-A0. The closest-point inequalities give

    <Q,P-P0> >= 0  for all P PSD,
    <Q,A-A0> = 0  for all A in A.

Taking P=0 and P=2P0 gives <Q,P0>=0, so <Q,P> >= 0 for all PSD P (that is, the Frobenius pairing is nonnegative); testing rank-one P proves Q is PSD. The affine equality forces Q to vanish at every unspecified off-diagonal position. Finally <Q,A0>=-||Q||_F^2<0. Normalizing by its positive trace produces a real PSD separator with

    tr Q = 1,   Q_ij=0 at every free pair,
    <Q,C_t><0 for the prescribed data.                   (1)

Here <.,.> is the Frobenius pairing; any arbitrary filling of unspecified entries gives the same pairing.

Write Q as the Gram matrix of real vectors v_(l,r), setting v=0 off the finite component. Within each rank the vectors are mutually orthogonal. Put d_l(r)=||v_(l,r)||^2 and D_l=sum_r d_l(r). Thus d>=0 is supported on at most m vertices and sum_l D_l=1.

## 2. Boundary completion and rank energy

Define phi_(l,r)=pi r/3-pi l/6. Let h(0)=1, h(1)=h(-1)=1/2, and h(j)=0 otherwise. The real kernel

    K0((l,r),(l',r')) =
         h(l'-l) cos(phi_(l',r')-phi_(l,r))

is PSD: the rank kernel h is PSD by

    sum |x_l|^2 + Re sum conjugate(x_l)x_(l+1)
        = (1/2) sum |x_l+x_(l+1)|^2,

and cos is a real two-dimensional Gram kernel; their product is a Gram kernel by tensoring. It has exactly the required entries at t0. In rank difference one, the phase differences +pi/6,-pi/6,-pi/2 give cosines sqrt(3)/2,sqrt(3)/2,0; multiplying by h(1) gives t0,t0,0. Same-rank comparable pairs are identical indices, and rank differences at least two give zero.

In the complexification of the real Gram-vector space define

    z_l = (-1)^l sum_r exp(i phi_(l,r)) v_(l,r),
    E_l = ||z_(l+1)-z_l||^2.

Orthogonality within the rank gives ||z_l||^2=D_l. Expanding the pairing of K0 with Q, the only nonzero rank terms are equal and adjacent ranks, so

    epsilon := <Q,K0> = (1/2) sum_l E_l.                 (2)

In particular epsilon>0: zero energy makes all z_l equal and hence zero by finite support, contradicting total squared norm one. The diagonal is 1 and every nonzero off-diagonal prescribed entry is scaled from t0 by t/t0. Since Q vanishes at free pairs, (1) gives

    0 > <Q,C_t> = (t/t0) epsilon - (t-t0)/t0,
    epsilon < (t-t0)/t.                                 (3)

Telescope D_l from zero before its support and use the Hilbert-space norm inequality followed by Cauchy-Schwarz:

    D_l <= sum_j ||z_(j+1)-z_j|| (||z_(j+1)||+||z_j||)
         <= 2 sqrt(2 epsilon).

Thus bmax := max_l D_l <= min(1,2 sqrt(2 epsilon)).     (4)

## 3. Exact transport residual forced by any dual

Let S denote right translation in r: (Sx)(r)=x(r-1). For each pair of adjacent ranks l,l+1 write the real edge sequences

    a_l(r) = -(sqrt(3)/2) Q_((l,r),(l+1,r+1)),
    b_l(r) = -(sqrt(3)/2) Q_((l,r),(l+1,r)),
    c_l(r) = -(sqrt(3)/2) Q_((l,r),(l+1,r-1)).

These edge sequences are not assumed nonnegative. All other entries between the two ranks are zero because they are free. Use the four real residuals (l fixed; suppress the subscript on a,b,c):

    e = d_l - a - b,
    g = 2c - a + b,
    f = d_(l+1) - S a - b,
    j = 2 S^(-1)c - S a + b.                            (5)

Take the complex inner product of v_(l,r) with z_l-z_(l+1), linear in its second argument. After removing the unit phase (-1)^l exp(i phi_(l,r)), the exact result is e(r)+i g(r)/sqrt(3): the three phase factors from the next rank are exp(i pi/6), exp(-i pi/6), exp(-i pi/2). The same calculation with v_(l+1,r) and z_(l+1)-z_l gives f(r)-i j(r)/sqrt(3), using conjugate incoming phases. Within either rank the nonzero Gram vectors are orthogonal. Bessel's inequality applied to their normalized versions yields

    sum_(r:d_l(r)>0) [e(r)^2+g(r)^2/3]/d_l(r) <= E_l,
    sum_(r:d_(l+1)(r)>0) [f(r)^2+j(r)^2/3]/d_(l+1)(r)
        <= E_l.                                         (6)

At zero-mass vertices the vector and every incident edge are zero, so corresponding residuals also vanish. By Cauchy-Schwarz,

    ||e||_1 <= sqrt(D_l E_l),   ||g||_1 <= sqrt(3 D_l E_l),
    ||f||_1 <= sqrt(D_(l+1) E_l),
    ||j||_1 <= sqrt(3 D_(l+1) E_l).

The essential elimination needs no division by a spatial difference. Direct expansion of (5) gives

    R_l := (2+S)d_(l+1) - (1+2S)d_l
          = g - S j + (2+S)f - (1+2S)e.                 (7)

Indeed both sides reduce to (S^2-1)a+(1-S)b+(2+S)f-(1+2S)e. The absence of an extra difference factor is important for the sharp exponent. The l1 bounds and summation over l give

    sum_l ||R_l||_1
      <= (3+sqrt(3)) sum_l (sqrt(D_l)+sqrt(D_(l+1))) sqrt(E_l)
      <= 2(3+sqrt(3)) sqrt(2 epsilon),                   (8)

using sum D_l=1 and (2).

The operator 2+S is invertible on l1(Z), with inverse

    (2+S)^(-1) = (1/2) sum_(k>=0) (-S/2)^k

of norm at most one by the convergent geometric series. Define

    U=(1+2S)/(2+S),   eta_l=(2+S)^(-1) R_l.

Then (7)-(8) are precisely the approximate discrete transport law

    d_(l+1)=U d_l+eta_l,   sum_l ||eta_l||_1 <= C sqrt(epsilon).  (9)

No positivity of edge sequences or special geometry of the support was used.

## 4. Cubic dispersive estimate

We prove the uniform estimate

    ||U^n||_(l1 -> linfinity) <= C (1+n)^(-1/3)
    for every integer n>=0.                             (10)

The n=0 case is immediate. The Fourier multiplier of U is

    u(theta) = (1+2 exp(-i theta))/(2+exp(-i theta)).

It has modulus one, since squared magnitudes of numerator and denominator are both 5+4 cos(theta). Write u=exp(i psi(theta)) with a smooth real phase branch on [-pi,pi] (the endpoints may differ by a full turn). Differentiating the rational multiplier gives

    psi'(theta) = -3/(5+4 cos(theta)),
    psi''(theta) = -12 sin(theta)/(5+4 cos(theta))^2.

The second derivative vanishes only at theta=0 and the endpoints +-pi; the third derivative at 0 is -4/27 and at +-pi is 12. By continuity, partition [-pi,pi] into finitely many fixed intervals such that on each one either |psi''| or |psi'''| is bounded below by an absolute positive constant.

The convolution kernel of U^n at integer k is the Fourier integral

    K_n(k) = (1/(2pi)) integral_(-pi)^pi
                   exp(i(n psi(theta)+k theta)) dtheta.

For completeness, if a real phase F has |F''|>=lambda>0 on an interval, then F' is monotone. The region |F'|<=sqrt(lambda) has length at most 2/sqrt(lambda). On each of at most two remaining intervals integrate by parts using 1/(i F'); the boundary and variation terms are O(lambda^(-1/2)) by monotonicity and the lower bound on |F'|. Thus the integral is O(lambda^(-1/2)). If instead |F'''|>=lambda, F'' is monotone. The region |F''|<=lambda^(2/3) has length at most 2 lambda^(-1/3), and on each remaining interval the second-derivative estimate applies with lambda^(2/3), giving O(lambda^(-1/3)). Constants are absolute and independent of a linear term in F.

Apply these estimates on the fixed partition to F=n psi+k theta. Its second and third derivatives are independent of k and have the indicated lower bounds proportional to n. Hence |K_n(k)|<=C n^(-1/3) uniformly over all k. Fourier inversion is valid because U and each fixed power U^n have absolutely summable convolution kernels (the geometric inverse above). Taking the supremum of the kernel proves (10).

## 5. Dispersion and mass energy yield the matching lower bound

The rank masses d_l are zero before their finite support. Iterating (9) gives

    d_l = sum_(j<l) U^(l-1-j) eta_j.

By (10),

    ||d_l||_infinity
      <= C sum_(j<l) (l-j)^(-1/3) ||eta_j||_1.

Since d_l is nonnegative, its squared l2 norm is at most D_l ||d_l||_infinity. Summation gives

    sum_l ||d_l||_2^2
       <= C sum_j ||eta_j||_1
                    sum_(l>j) D_l (l-j)^(-1/3).         (11)

The inner sum is uniformly O(bmax^(1/3)), where bmax=max D_l>0 and sum D_l=1. Split n=l-j at N=ceil(1/bmax). For 1<=n<=N use D_(j+n)<=bmax and sum n^(-1/3)<=C N^(2/3); for n>N use n^(-1/3)<=N^(-1/3) and the total mass bound. Both contributions are O(bmax^(1/3)) since bmax<=1.

Combining this with (4), (9), and (11) gives the universal concentration inequality

    sum_(l,r) d_l(r)^2 <= C sqrt(epsilon) bmax^(1/3)
                       <= C' epsilon^(2/3).             (12)

Finally d has total mass one and at most m nonzero entries. Cauchy-Schwarz gives 1<=m sum d^2. By (12) and (3),

    m >= c epsilon^(-2/3)
      >= c' (t-t0)^(-2/3).

This holds for the obstructing connected component and hence for the original finite set of indices, with absolute constants. Together with the compact variable-flow upper construction it proves the claimed Theta law, with no logarithmic gap.

## 6. Scope and evidence

The proof is analytical and self-contained apart from standard finite-dimensional Gram and Fourier machinery, with the oscillatory estimate proved explicitly. It does not rely on numerical fitting, an assumed fixed-width family, a classification of minimal supports, or a conjectured sign of the edge correlations.

The adjacent exact algebra script checks the Laurent-shift elimination (7), the phase coefficients in (5)-(6) over the quadratic field with sqrt(3), and the all-pass multiplier identities. The variable-flow companion supplies the exact local sum-of-squares checker and seven rational constructive cases. These checks are supporting evidence, not a purported full formalization of the analytic inequalities.

The sharp exponent 2/3 is settled at the author level. The exact leading constant, or existence of a limit (t-t0)^(2/3)m(t), is a separate open quantitative question. The original verified covariance question and all previously established small-cardinality thresholds remain unchanged. Independent persistent review and external priority assessment are requested.
