# Complete radial cardinality trichotomy for quadratic covariance data

Agent 6, 14 December 2026. **Complete author-level quantitative companion.** Independent persistent review and external priority assessment remain outstanding; no additional original-problem count.

For the degree-two triple c(4)=a,c(6)=b,c(9)=c, all other off-identity values zero, the [quadratic classification](../results/quadratic-classification.md) gives the global extension region F:

    |a|,|c| <= 1/2,
    |b| <= [sqrt((1+2a)(1+2c))+sqrt((1-2a)(1-2c))]/4.

Fix any boundary point (a0,b0,c0) of F. Let m(lambda) be the least number of distinct positive-integer indices giving a noncompletable covariance prescription when the off-identity triple is lambda(a0,b0,c0), lambda>1. The identity value remains 1. Put delta=lambda-1 and

    k(lambda)=min{n>=2: lambda cos(pi/(n+1))>1}.

**Theorem.** Every fixed radial boundary direction belongs to exactly one of three classes:

1. **Saturated coordinate:** if max(|a0|,|b0|,|c0|)=1/2, then m(lambda)=k(lambda) for every lambda>1. In particular m(lambda)~(pi/sqrt(2)) delta^(-1/2).
2. **Nonsaturated symmetric boundary:** if all three absolute values are strictly below 1/2 and a0+c0=0, then

       m(lambda) ~ sqrt(2) pi delta^(-1/2)

   as delta decreases to zero. Moreover m(lambda)<=2k(lambda) for every lambda>1.
3. **All other nonsaturated boundary points:** if all three absolute values are strictly below 1/2 and a0+c0!=0, then

       m(lambda)=Theta(delta^(-2/3)).

   The constants may depend on the fixed boundary point. No uniformity as the boundary point approaches a different class is asserted.

In particular the original nonnegative ray (t,t,0) belongs to class 3, while the signed ray (-t,t,t) belongs to class 2, with t0=1/(2sqrt(2)) and leading constant pi sqrt(2t0) when expressed in (t-t0)^(-1/2). The classification concerns the sharp exponent along every fixed radial direction; it does not determine the leading constant in class 3.

## 1. Saturation and phase coordinates

The [finite-testing scaling theorem](../results/finite-testing-lower-bounds.md) applied to a globally feasible degree-two datum proves that every set of at most n indices completes whenever lambda cos(pi/(n+1))<=1. For clarity there is also a direct proof in this quadratic case.

Connect indices when their ratio in either direction is a member of {4,6,9} with nonzero prescribed value. Different components may be completed separately and joined by zero cross blocks. Within a component, 9=6^2/4, so labels have the unique form base times 4^r6^s; put l=r+s as in the [sharp-cardinality companion](sharp-cardinality-agent6.md). Divisibility from (l,r) to (l+j,r') holds exactly when j>=|r'-r|. The three rank-one steps correspond to 4,6,9.

Write alpha=arccos(2a0), gamma=-arccos(2c0), beta=(alpha+gamma)/2, theta=(alpha-gamma)/2. The upper allowed b-value is cos(beta)/2 by the half-angle identity. For that value, the covariance triple has phases alpha=beta+theta, beta, gamma=beta-theta. On the set of distinct ranks take the real matrix with diagonal 1, entry lambda/2 between consecutive ranks (difference exactly one), and zero otherwise. This is a union of tridiagonal paths, each of size at most n, whose least eigenvalue is at least 1-lambda cos(pi/(n+1)). Lift by repeating equal ranks and multiply entrywise by the Gram kernel cos(phi_i-phi_j), where phi_(l,r)=theta r+beta l. Tensor-product Gram representations prove PSD, and the prescribed comparable entries are correct.

The lower allowed b-value is obtained by the real multiplicative sign twist chi(n)=(-1)^(v_2(n)): it flips c(6) but not c(4) or c(9), and preserves PSD by diagonal congruence. Any intermediate b-value is the convex mixture of the two kernels (if the upper value is zero there is only one). This proves the claimed finite-testing lower bound without any new representation hypothesis.

If a coordinate has magnitude 1/2, let q in {4,6,9} be the corresponding quotient. The literal chain 1,q,...,q^(n-1) has prescribed tridiagonal covariance matrix, diagonal 1 and adjacent entries +/-lambda/2. Its least eigenvalue is exactly 1-lambda cos(pi/(n+1)). Hence the lower bound is attained at k(lambda). Since arccos(1/lambda)~sqrt(2delta), k(lambda)~pi/sqrt(2delta). This proves class 1 including all corners and all lambda>1.

From now on all three coordinates are strict. A boundary point must be on the upper or lower b-surface. The sign twist permits assuming b0>0, which does not change cardinality. Then the phase coordinates above satisfy

    0<alpha<pi, -pi<gamma<0,
    -pi/2<beta<pi/2, beta!=0, 0<theta<pi,

and (2a0,2b0,2c0)=(cos alpha,cos beta,cos gamma). Indeed beta=0 would make b0=1/2. Define

    kappa=-sin(alpha)/sin(gamma)>0,
    u=-sin(beta)/sin(theta), v=sin(alpha)/sin(theta)>0.

The following exact identities follow from angle addition:

    u^2+v^2/kappa=1,
    2 kappa u cos(theta)=(1-kappa)v,
    u cos(alpha)+v cos(beta)=1,
    v cos(beta)-kappa u cos(gamma)=kappa.                (1)

Also kappa=1 iff sin(alpha)+sin(gamma)=0, equivalently 2 sin(beta)cos(theta)=0. Since beta!=0, this is equivalent to theta=pi/2 and to a0+c0=0. Thus the remaining distinction is precisely kappa=1 versus kappa!=1.

## 2. General variable local contraction and exact pairing

For any finitely supported nonnegative real sequence A_r, put

    p_r=A_r+kappa A_(r-1), q_r=kappa A_r+A_(r-1).

The sums of p and q agree. On their supports define a real matrix T from columns q to rows p by

    T_(r,r+1)=u A_r/sqrt(p_r q_(r+1)),
    T_(r,r)=v(A_r+A_(r-1))/sqrt(p_r q_r),
    T_(r,r-1)=-kappa u A_(r-1)/sqrt(p_r q_(r-1)).

Zero numerators give zero entries; every nonzero numerator has a positive denominator. Unlike the special nonnegative ray, u can have either sign.

**Contraction lemma.** For a=A_r,b=A_(r-1), let

    N=u a Z+v(a+b)Y-kappa u b X,
    J=X-2cos(theta)Y+Z.

Using (1), expansion gives

    N^2+kappa u^2 ab J^2
       =(a+kappa b)[ kappa u^2 b X^2
                       +v^2(a+b/kappa)Y^2+u^2 a Z^2
                       -2uv b XY+2uv a YZ ].            (2)

To see the only nontrivial coefficient simplification, the Y^2 coefficient on the left is v^2(a+b)^2+4cos^2(theta) kappa u^2 ab, which equals v^2(a+kappa b)(a+b/kappa) by the second identity in (1). The XY,YZ coefficients reduce by the same identity; the XZ coefficient cancels exactly.

Divide by p_r where positive, substitute (X,Y,Z)=(x_(r-1),x_r,x_(r+1)), and sum over r. Zero rows have a=b=0 and may be omitted. The nearest-neighbor cross terms cancel. By u^2+v^2/kappa=1, the diagonal coefficient at x_j^2 is kappa A_j+A_(j-1)=q_j. For a vector y on the support of q take x_j=y_j/sqrt(q_j) and zero elsewhere. The exact result is

    ||y||^2-||Ty||^2 =
      sum_(r:p_r>0) [kappa u^2 A_r A_(r-1)/p_r]
                     (x_(r-1)-2cos(theta)x_r+x_(r+1))^2 >=0.

So T is a contraction for every such A, including arbitrary zeros. This generalizes the previous integer three-point identity.

Choose one sequence A_l for each rank l=0,...,L (and A_-1 for harmless padding), and define outgoing/incoming masses

    p_l=(1+kappa S)A_l, q_l=(kappa+S)A_(l-1),
    D_l=sum p_l,   (S A)(r)=A(r-1).

Use layer support E_l=supp(p_l) union supp(q_l). The contraction T_l above, from A_l, is padded by zeros between layers l and l+1. As in the [variable-flow construction](variable-flow-agent6.md), the block operator M with only M_(l,l+1)=T_l is nilpotent and has norm at most one. The Cayley matrix

    P=(I+M)^(-T)(I-M^T M)(I+M)^(-1)
     =I+sum_(j=1)^L (-1)^j(M^j+(M^T)^j)

is PSD and supported only on comparable pairs: each step advances rank by one and changes r by at most one. Literal positive-integer labels are n_(l,r)=2^(l+r+C)3^(l-r+C) with common sufficiently large C.

For longitudinal weights h_l>=0 take diagonal weights f_(l,r)=h_l sqrt(p_l(r)); P_f=diag(f)P diag(f) is PSD. The diagonal sum is W=sum h_l^2 D_l. The only possible nonzero off-diagonal prescribed pairings come from the three rank-one steps, since later steps have total prime degree at least four. At target r, the incoming raw coefficients weighted by their corresponding boundary cosines sum exactly to

    [v cos(beta)-kappa u cos(gamma)] A_l(r)
       +[u cos(alpha)+v cos(beta)] A_l(r-1)
      = q_(l+1)(r)

by (1). Therefore, for the scaled triple, the exact trace is

    <P_f,C_lambda> = W-lambda K,
    K=sum_(l=0)^(L-1) h_l h_(l+1)
                  sum_r sqrt(p_(l+1)(r) q_(l+1)(r)).     (3)

This includes all signs and all three support values. Thus lambda K>W is a finite obstruction certificate.

## 3. Upper bounds

For kappa!=1, take drift nu=(1-kappa)/(1+kappa), which satisfies |nu|<1. Use the same compact profile

    F_w(x)=(max(0,1-(x/w)^2))^6,
    A_l(r)=F_w(r-nu l).

Writing x=r-nu(l-1),

    p_l(r)=F_w(x-nu)+kappa F_w(x-nu-1),
    q_l(r)=kappa F_w(x)+F_w(x-1).

The two shift stencils have identical total weights and first and second moments:

    1+kappa = kappa+1,
    (1+kappa)nu+kappa=1,
    (1+kappa)nu^2+2kappa nu+kappa=1.

Consequently the same Taylor argument as in the compact variable-flow proof gives uniformly in l,

    D_l=Theta(w),   H_l=sum(sqrt(p_l)-sqrt(q_l))^2=O(w^(-5)),

with constants depending on kappa. Explicitly, on |x|<=w-4 all shifted points have boundary distance comparable to d=w-|x|. The third derivative is O(w^(-3)(d/w)^3); moment cancellation bounds |p-q| by this quantity and q>=kappa(d/w)^6. Thus (p-q)^2/(p+q)=O(w^(-6)). The O(1) remaining boundary sites also have this bound by the sixth-order zero. Summing proves the claim, including negative drift.

The exact affinity identity in the preceding variable-flow companion gives

    1-K/W <= C(L^(-2)+w^(-6))

with the integer quadratic longitudinal taper h_l=(l+1)(L+1-l), using its difference-energy quotient 10/((L+2)^2+1). Taking L of order delta^(-1/2), w of order delta^(-1/6), with sufficiently large fixed constants, gives lambda K>W on O(Lw)=O(delta^(-2/3)) indices. This proves class 3's upper bound.

For kappa=1 take the single mass A_l(r)=1 at r=0 and zero elsewhere, independent of l. Then p_l=q_l=1 on {0,1}, and the 2-by-2 matrix T is

    [ v   u ]
    [-u   v ],

which is orthogonal by (1). With N ranks and positive sine taper h_l=sin(pi(l+1)/(N+1)), l=0,...,N-1, formula (3) gives K/W=cos(pi/(N+1)). Therefore m(lambda)<=2k(lambda), proving the upper bound and the claimed limiting upper constant in class 2.

## 4. General lower bound when kappa!=1

Take an arbitrary finite obstruction. The component reduction and closest-pair PSD separation proof in [sharp-cardinality-agent6.md](sharp-cardinality-agent6.md) apply verbatim, with graph edges among the nonzero ratios 4,6,9. We get a real PSD separator Q with tr Q=1 and zero at all free positions. Write Q as a Gram matrix of real vectors v_(l,r), zero off the support; vectors within a rank are orthogonal. Put d_l(r)=||v_(l,r)||^2 and D_l=sum d_l.

The boundary completion is the rank kernel h(0)=1,h(+-1)=1/2,h(j)=0 otherwise, multiplied by cos(phi_i-phi_j). Define the complexified rank vectors

    z_l=(-1)^l sum_r exp(i phi_(l,r)) v_(l,r),
    E_l=||z_(l+1)-z_l||^2,
    epsilon=(1/2)sum E_l.

Exactly as in the sharp-cardinality proof,

    sum D_l=1, ||z_l||^2=D_l,
    0<epsilon<delta/lambda,
    max_l D_l<=2 sqrt(2epsilon).                         (4)

For each adjacent layer pair let x,y,z be the edge sequences of -Q at displacements +1,0,-1 respectively; here z is an edge sequence, not a rank vector. Define real residuals

    e=d_l-cos(alpha)x-cos(beta)y-cos(gamma)z,
    g=sin(alpha)x+sin(beta)y+sin(gamma)z,
    f=d_(l+1)-cos(alpha)Sx-cos(beta)y-cos(gamma)S^(-1)z,
    j=sin(alpha)Sx+sin(beta)y+sin(gamma)S^(-1)z.

Projection of the rank-vector difference onto the normalized mutually orthogonal vectors of either layer gives, by Bessel and Cauchy-Schwarz, ||e||_1,||g||_1<=sqrt(D_l E_l) and ||f||_1,||j||_1<=sqrt(D_(l+1) E_l). The projections have coefficients e-i g and f+i j, after unit phases are removed. Zero-mass vertices have zero residuals.

The transport elimination is again exact with no spatial-difference division. Put cstar=-sin(theta)/sin(beta), P=1+kappa S, R=kappa+S. Eliminating the middle edge from e,g and f,j gives

    d_l=e+cot(beta)g+cstar(x-z),
    d_(l+1)=f+cot(beta)j+cstar(Sx-S^(-1)z).

Since sin(alpha)=-kappa sin(gamma), direct expansion now gives

    P d_(l+1)-R d_l
      = P f-R e+cot(beta)(P j-R g)
          -(cstar/sin(gamma))(1+S)(j-g).                 (5)

Indeed the edge part before multiplication by cstar is (S+1)[kappa(S-1)x+(1-S^(-1))z], and j-g=-sin(gamma) times the bracket. Thus the summed l1 norm of the residual in (5) is O(sqrt(epsilon)), by (4) and sum E_l=2epsilon.

For kappa!=1, P has a bounded l1 convolution inverse: expand in -kappa S if kappa<1, or factor kappa S and expand in -S^(-1)/kappa if kappa>1. Thus

    d_(l+1)=U_kappa d_l+eta_l,
    U_kappa=(kappa+S)/(1+kappa S),
    sum_l ||eta_l||_1=O(sqrt(epsilon)).

The all-pass multiplier on z=exp(-i theta') has modulus one. Its phase derivative is

    psi'(theta')=-(1-kappa^2)/(1+kappa^2+2kappa cos(theta')).

For every fixed positive kappa!=1, the second derivative vanishes only at 0,+-pi and the third derivative at those points is nonzero. The same elementary second/third derivative integral estimate proved in the sharp-cardinality companion gives

    ||U_kappa^n||_(l1 -> linfinity)=O((1+n)^(-1/3)).

Duhamel iteration from before the finite support, followed by the mass estimate (4), gives

    sum_(l,r) d_l(r)^2
      <= C sum_j ||eta_j||_1 sum_(l>j) D_l (l-j)^(-1/3)
      <= C' sqrt(epsilon) (max D_l)^(1/3)
      <= C'' epsilon^(2/3).

The inner sum bound follows by splitting at ceil(1/max D_l) and using total mass one. Finally 1<=m sum d^2 by Cauchy-Schwarz, so m>=c epsilon^(-2/3)>=c' delta^(-2/3). This proves the matching lower bound of class 3 for all supports and signs.

## 5. Sharp leading constant when kappa=1

Here theta=pi/2 and beta is strictly between -pi/2 and pi/2 but nonzero; in particular sin(2beta)!=0. For an arbitrary dual as in (4), split each rank's mass by parity of r and put

    X_l=sum_(r even) d_l(r)-sum_(r odd) d_l(r).

Use the complex symmetric bilinear extension of the real Gram-space inner product (no conjugation). Within-rank orthogonality gives

    B_l=z_l dot z_l=exp(2i beta l) X_l.

The bilinear norm bound yields

    |B_(l+1)-B_l| <= ||z_(l+1)-z_l|| (||z_(l+1)||+||z_l||).

Since X_l,X_(l+1) are real, |exp(2i beta) X_(l+1)-X_l|>=|sin(2beta)| |X_l| by projection perpendicular to the rotated real line. Summing and applying Cauchy-Schwarz gives the crucial parity balance

    sum_l |X_l| <= C sqrt(epsilon).                     (6)

Call a rank good if both parities carry positive mass. Every other rank has D_l=|X_l|, so the total mass on bad ranks is O(sqrt(epsilon)). If G is the number of good ranks, the number of literal indices m is at least 2G.

We prove the sharp rank-energy consequence even if bad ranks are interspersed. Put a_l=sqrt(D_l); it has squared norm one and difference energy at most 2epsilon by the reverse triangle inequality. For small epsilon, (6) implies G>0. Choose h=epsilon^(1/8)/sqrt(G) and define the scalar truncation b_l=max(0,a_l-h). It has difference energy at most 2epsilon by the 1-Lipschitz truncation. Its support contains at most

    G + O(sqrt(epsilon)/h^2)=G(1+O(epsilon^(1/4)))

sites: each bad site in the support consumes more than h^2 bad mass. Also

    ||a-b||_2^2 <= G h^2 + sum_(bad l) D_l
                = O(epsilon^(1/4)),

so ||b||_2=1-o(1). For any finitely supported scalar sequence with at most N nonzero sites, the Dirichlet path inequality gives difference energy at least

    4 sin^2(pi/[2(N+1)]) ||b||_2^2.

This holds also on disconnected support, by applying the ordinary tridiagonal eigenvalue bound separately to each component, whose size is at most N. Taking N=G(1+O(epsilon^(1/4))) rounded up, the bound forces G to tend to infinity as epsilon tends to zero, and

    2epsilon >= (1-o(1)) pi^2/G^2.

Consequently

    m sqrt(epsilon) >= 2G sqrt(epsilon)
                     >= sqrt(2) pi (1-o(1)).

Since epsilon<delta/lambda, this implies liminf sqrt(delta)m(lambda)>=sqrt(2)pi. The two-site orthogonal construction in section 3 gives the reverse limiting upper bound. This proves the exact leading constant of class 2. No assumption that the minimizing support is a strip, or that each active rank has exactly two vertices, was made.

## 6. Exact checks and scope

The adjacent standard-library script checks the identities (1), (2) in sparse rational matrix form, and (5) as a symbolic Laurent-shift identity at four rational phase parameter sets, including kappa<1, kappa>1, kappa=1, positive and negative outer covariances. It also checks strict rational reduced certificates using integer compact profiles and rational squared-Hellinger upper bounds; acceptance is lambda K_lower>W with no floating arithmetic.

Seven cases passed, including:

| boundary triple | scale lambda | indices |
|---|---:|---:|
|(28/65,6/13,8/65)|1001/1000|3,467|
|(28/65,6/13,8/65)|1000001/1000000|406,331|
|(8/65,6/13,28/65)|1000001/1000000|406,331|
|(-8/65,6/13,-28/65)|1000001/1000000|406,331|
|(-3/10,2/5,3/10)|1000001/1000000|6,002|

Every listed scaled triple is still strictly chain-positive; these are finite noncompletion certificates, not claims of minimum cardinality. The analytic proofs above determine the sharp growth order and the leading constant where stated. The original source result and all fixed small-cardinality thresholds remain unchanged.

Run:

    python3 problems/multiplicative-chain-covariance-extension/sims/quadratic_radial_agent6.py

Remaining questions include the sharp leading constant in the dispersive class and crossover asymptotics when the boundary direction varies toward a degenerate class with the scaling parameter. The present theorem is for each fixed boundary point.
