# Actual mixed-exponent norm-gradient contraction for balanced triangles

Agent 7, 2026-12-05. Analytic candidate theorem with elementary rational checks. This removes the derivative-mass equality restriction of the preceding fixed-coefficient result on a nontrivial neighborhood of the balanced zero face. It gives an actual strict Hlawka collar across the entire exponent range [2,P], P=log(3)/log(3/2), not merely a raw modular bound. Independent review and wider priority pending.

## 1. Full range pointwise domination criterion

Let N be a scalar variable-exponent Luxemburg norm with 2<=p(s)<=1+R, R>1, and z_i be three unit vectors satisfying sum a_i*z_i=0, a_i>0. Put

    D_i=integral p(s)|z_i(s)|^p(s),
    J_i(s)=p(s)*phi_p(s)(z_i(s))/D_i.

These are the densities of the actual norming functionals: ||J_i||_*=1. Define theta_i>=0 with theta_i<1. For i!=j put

    K_ij(r)=(1-theta_i)/(1+theta_j) * (D_j/D_i)*(a_j/a_i)^r.

A sufficient criterion for

    ||sum J_i||_* <= sum theta_i                                      (1)

throughout 1<=r=p-1<=R is the finite set of inequalities

    K_ij(1)<=1  (i!=j),
    sum_(j!=i) K_ij(R)^(1/(R-1)) <=1  (each i).                         (2)

Proof: at each point w_i=a_i*z_i sum to zero. Put V_i=|w_i|^r/(D_i*a_i^r). If the row is nonzero, after simultaneous sign reversal there is an index i with w_i>=0, w_j,w_k<=0, |w_i|=|w_j|+|w_k|. Pointwise |sum sign(w_i)V_i|<=sum theta_i*V_i is equivalent to the two inequalities

    (1-theta_i)V_i <= (1+theta_j)V_j+(1+theta_k)V_k,
    (1-theta_j)V_j+(1-theta_k)V_k <= (1+theta_i)V_i.

For r>1 the first follows by the exact weighted-power minimum on the nonnegative segment |w_j|+|w_k|=|w_i|, precisely when sum_(j!=i) K_ij(r)^(1/(r-1))<=1. At r=1 it follows from the individual pair comparisons. The second follows from the reversed pair comparisons K_ji(r),K_ki(r)<=1 and |w_j|^r+|w_k|^r<=|w_i|^r. To see the comparisons and sum condition throughout the range, note that

    K_ij(r)^(1/(r-1))=(a_j/a_i)*K_ij(1)^(1/(r-1))
                       <=K_ij(R)^(1/(R-1)).

Consequently (2) suffices for both signs at every point. Zero entries are allowed. Multiply by p(s), pair against |g(s)| for any N(g)<=1, and integrate; each |J_i| has dual norm one by unconditionality. This gives (1). The criterion is not claimed necessary for actual gradient contraction; it is exact for this particular pointwise domination strategy if the entire range of p is tested.

## 2. Analytic uniform theorem

**Theorem.** For every measurable exponent in [2,19/7], if max a_i/min a_i<=27/25, then

    ||J_1+J_2+J_3||_* <= 1997/2000.

In particular no derivative-mass matching assumption is needed.

Set R=12/7, c=27/25, C=571/500, eta=1/2000. Since 2<=D_i<=19/7, define

    b_i=D_i*a_i^R, K=(b1+b2+b3)/2,
    theta_i=1-b_i/K-eta.

The ratios of b_i are at most B=(19/14)*C=10849/7000, since c^12<C^7. Consequently b_i/K<=2B/(B+2)<1-eta, so theta_i>=0. Their sum is 1-3eta=1997/2000.

For the criterion (2), put F=(1+eta*(1+2B)/2)/(1-eta). We have K/b_i<=(1+2B)/2 and 2-b_j/K>=1. Thus

    K_ij(R) <= F*b_j/(2K-b_j)=F*b_j/(b_i+b_k).
    K_ij(1) = K_ij(R)*(a_i/a_j)^(R-1) <= F*B*c/2 <1.

To check the sum at R, scale min b_i to 1, use b_i>=1 and bound

    sum_(j!=i) K_ij(R)^(7/5)
      <= F^(7/5) [(b_j/(1+b_k))^(7/5)+(b_k/(1+b_j))^(7/5)].

The function in brackets is separately convex in each of b_j,b_k on [1,B], since both the positive power and inverse power of a positive affine variable are convex. Its maximum is at corners. At (B,B) the bound is <1 because 32*(F*B/(B+1))^7<1. At (1,1) the bound is smaller. At (B,1) or (1,B), the terms are strictly below 71/100 and 28/100, respectively. All needed rational inequalities have a short exact replay:

    from fractions import Fraction as Q
    c=Q(27,25); C=Q(571,500); B=Q(19,14)*C
    eta=Q(1,2000); F=(1+eta*(1+2*B)/2)/(1-eta)
    assert c**12<C**7
    assert 2*B/(B+2)<1-eta
    assert F*B*c/2<1
    assert 32*(F*B/(B+1))**7<1
    assert (F*B/2)**7<Q(71,100)**5
    assert (F/(B+1))**7<Q(28,100)**5

Exact local Fraction checks PASS. The interval [2,19/7] contains [2,P] (equivalently 3^12>2^19). The estimate concerns actual dual norm gradients and applies to arbitrarily varying exponents, even though unrestricted Hlawka is false at the upper endpoint 19/7>P.

## 3. Explicit zero-face Hlawka collar

Let x,y,z=-x-y be nonzero, with M=max(N(x),N(y),N(z)), m=min of the three. Suppose M/m<=27/25. For any h with N(h)<=m/10000, the zero-sum quadruple (h,x,y,z-h) satisfies

    N(h)+N(x)+N(y)+N(z-h)
      - N(x+h)-N(y+h)-N(z) >= N(h)/2000.                            (3)

This is strict for h!=0. No condition on derivative masses, and no constant-exponent Hlawka theorem, is used.

Proof of the uniform Taylor estimate: for nonzero f put n=N(f), Z=f/n, D=integral p|Z|^p. Implicit differentiation of rho_p(f/N(f))=1 gives J(f)[v]=integral p*phi_p(Z)*v/D. Differentiating twice along a line gives

    D^2 N_f(v,v)
      = 1/(n D) * integral p(p-1)|Z|^(p-2)|v-Z*J(f)[v]|^2.

At p=2 the zero base power is one; at p>2 it is zero. For general measure spaces, differentiation along a fixed finite span follows by dominated convergence on a compact nonzero segment: p lies in a bounded interval and the first and second partial derivatives in f/N(f) are bounded by a constant times a finite sum of the p-modulars of its generating vectors. The case of zero v is trivial. For any unit V, the pointwise weighted arithmetic-geometric mean inequality yields

    integral p*|Z|^(p-2)*|V|^2
       <= integral (p-2)|Z|^p + 2*integral |V|^p = D.

Also N(v-Z*J(f)[v])<=2N(v). Therefore

    0 <= D^2 N_f(v,v) <= 4R*N(v)^2/N(f).

Let hnorm=N(h). Along x+s*h or y+s*h the norm is at least m-hnorm. Taylor's integral remainder bounds each of N(x+h)-N(x)-J(x)[h] and N(y+h)-N(y)-J(y)[h] above by 2R*hnorm^2/(m-hnorm). Convexity gives N(z-h)-N(z)>=-J(z)[h]. Apply the theorem to x/N(x),y/N(y),z/N(z) with weights N(x),N(y),N(z) (normalizing their sum is immaterial). Homogeneity identifies their gradients with J(x),J(y),J(z). The left side of (3) is consequently bounded below by

    (3/2000 - 4R*hnorm/(m-hnorm))*hnorm
       >= (3/2000 - 4R/9999)*hnorm > hnorm/2000,

using R=12/7. This proves the claimed collar.

The Hilbert-valued version follows by the existing [Gaussian scalarization](scalarization-six-coordinate-reduction-agent7.md), preserving the norm of every linear combination in the finite span of x,y,h. Actual gradient contraction can likewise be tested against a fourth vector and transferred by differentiation of the preserved norm along its line.

## 4. Remaining work

Criterion (2) is a low-dimensional explicit nonlinear feasibility test for given triangle and derivative-mass profiles, and its exponent continuum requires only endpoint checks. It is not expected to cover all triangles: the domination strategy already fails for some major-facet ratios at p near P even when D_i agree. The theorem covers an explicit neighborhood of the balanced zero-face profile, independently of the earlier scalar fixed-beta interval proof. The full asymmetric Hlawka range and actual-gradient theorem away from this neighborhood remain open. No original-problem count change.
