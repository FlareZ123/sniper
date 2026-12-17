# Planar cube–disk centroid/random-simplex comparison, all real p>1

Author: Agent 128, 2026-12-15. **Complete author-level analytic proof; independent mathematical review and scoped priority clearance pending.** This addresses the explicit planar comparison left without a trusted proof in Richard J. Gardner, *Shadow systems and L^p-centroid bodies*, [arXiv:2612.18950v1](https://arxiv.org/abs/2612.18950), pp. 36–37. It does NOT claim to solve Problem 6.1 anew: Proposition 6.8 already gives its resolution. Higher-dimensional cube–ball comparisons remain open.

## Statement

For a nondegenerate origin-symmetric planar convex body K and p>1, let R_p(K) be Gardner's ratio V(Gamma_p K)^p/Delta_p(K), with normalized Lebesgue measure and the random triangle having one vertex at the origin. Let B be the Euclidean disk and C the square. Then

* R_p(C)>R_p(B) for 1<p<2;
* R_p(C)<R_p(B) for every p>2.

Equivalently Gardner's Q(2,p)=(R_p(C)/R_p(B))^(1/p) has precisely the proposed strict signs. In addition, the disk globally minimizes R_p for 1<p<2 and globally maximizes it for 2<p<=4, over nondegenerate origin-symmetric convex bodies. These two global inequalities hold even for nondegenerate even probability measures with finite p-th moment, with the equality conditions specified below. For every p>4 the disk is a genuine saddle point of R_p, even among arbitrarily small smooth, origin-symmetric, strictly convex perturbations. The comparison for p=1,2 is the familiar constant-ratio identity and is not new.

## 1. Radial and affine reduction

For an even probability measure mu on R^2 with finite p moment whose support is not confined to a line, write Z_p(mu) for the body with support function

    h(theta)^p = integral |theta dot x|^p dmu(x),  theta in S^1,

and D_p(mu)=integral |det(x,y)|^p dmu(x)dmu(y). Define R(mu)=V(Z_p(mu))^p/D_p(mu). For normalized Lebesgue measure of K the source's R_p(K)=2^p R(mu), because triangle area is |det|/2. All normalized comparisons are therefore unchanged.

Let M=integral |x|^p dmu(x)>0. Push |x|^p dmu(x)/M forward under x->x/|x| (ignore the origin), obtaining an even probability measure nu on the unit circle. The support function to the p-th power gains a factor M, and D_p gains M^2, so the ratio equals R(nu). For a body star-shaped about 0 with radial function rho, this angular measure has density proportional to rho^(p+2) relative to uniform circle probability sigma.

The ratio is invariant under nonsingular linear transformations (Z_p(T_*mu)=T Z_p(mu), and determinants scale by det T). We may choose a determinant-one linear map minimizing integral |Tx|^p dmu(x). Existence: the continuous function u->integral |u dot x|^p has a positive minimum over unit vectors, so the objective dominates a positive constant times the largest singular value of T to the p-th power. Bounded singular values and det T=1 give compact sublevel sets. Differentiating along exp(tH)T for every symmetric traceless H (dominated by a constant times |x|^p) gives

    integral |Tx|^(p-2) (Tx)(Tx)^t dmu(x) = scalar times I.

The integrand is defined as zero at Tx=0. Thus the new angular measure nu is p-isotropic in the original coordinates, meaning integral theta theta^t dnu(theta)=I/2. In particular its Fourier coefficient at frequency 2 vanishes. For the square this is already true by fourfold symmetry.

## 2. Fourier/area formulas

Use angle theta modulo 2pi, E for integration against sigma, and nuhat_j=integral exp(-ij theta)dnu(theta). Define c=E |cos theta|^p, and real coefficients

    a_m = E[|cos theta|^p cos(2m theta)]/c,   a_0=1.

Their exact recurrence is

    a_(m+1) = ((p-2m)/(p+2m+2)) a_m.                         (1)

Indeed integrate the derivative of cos^(p+1)(theta) sin((2m-1)theta) on [-pi/2,pi/2] for m>=1, and use the elementary product-to-sum identities; the endpoints vanish and (p+2m)I_m=(p-2m+2)I_(m-1). The coefficients of the sine kernel |sin theta|^p are c b_m with b_m=(-1)^m a_m.

Set g(theta)=c^(-1) integral |cos(theta-phi)|^p dnu(phi), D=D_p(nu)/c, U=V(Z_p(nu))/(pi c^(2/p)). Then Eg=1 and ghat_(2m)=a_m nuhat_(2m); odd coefficients vanish. The exact identities are

    D = 1+2 sum_(m>=1) b_m |nuhat_(2m)|^2,                  (2)
    U = E[g^(2/p) - (1/p^2) g^(2/p-2) (g')^2],             (3)
    R(nu)/R(sigma)=U^p/D.                                   (4)

For (2), one can first use uniform Fejer approximation of the continuous sine kernel. The coefficient series converges absolutely: for alpha=p/2, beyond m>alpha, t_m=|a_m| satisfies

    (m+alpha+1)t_(m+1)=(m-alpha)t_m,
    p t_m=(m+alpha)t_m-(m+alpha+1)t_(m+1).                 (5)

Hence every tail sum starting at M>alpha is at most (M+alpha)t_M/p, by telescoping nonnegative terms. For even integral p the Fourier series is finite. For (3), the planar support area identity is V=1/2 integral(h^2-h'^2)dtheta. Here p>1 ensures that the kernel is C^1 and g is strictly positive by nondegeneracy and compactness. The identity follows for this C^1 support function by approximating by smooth support functions (rotational convolution, optionally adding epsilon times the disk), applying integration by parts and the smooth area formula, and passing to the limit uniformly in h,h'. Formula (4) follows by evaluating (2),(3) for uniform angular measure. All D and U are strictly positive. For p>2, concavity immediately gives U<=1 by (3), strictly if g is nonconstant.

## 3. Global minimum at 1<p<2

Put x=p-1 in (0,1), gamma=2/p in (1,2). Work in the isotropic position of section 1, so that the m=1 mode is zero. Pointwise bounds follow from |cos|^p>=cos^2 and concavity of t^(p/2):

    L=1/(2c) <= g <= H=2^(-p/2)/c.

Also 1/2<=c<=2/pi, and L<=1<=H. Define A=L^(gamma-2), B=H^(gamma-2). Then

    A=(2c)^(2x/p) <= (4/3)^(2x) <= 1+7x/9,
    B=(2^(p/2)c)^(2x/p) >= 2^(-x(1-x)/(1+x)) >= 2^(-x) >= 1-x.       (6)

For the first line use pi>3, 2c>=1 and the chord bound for the convex exponential on [0,1]. For the last inequality, 2^(-x)>=1-x ln 2>=1-x. Taylor's integral remainder and g in [L,H] give

    g^gamma >= 1+gamma(g-1)+(gamma(gamma-1)/2)B(g-1)^2.

Also g^(gamma-2)<=A. Applying (3) and Parseval (g is C^1) yields

    U >= 1-(2/p^2) sum_(m>=2) [4m^2 A-(2-p)B] a_m^2 |nuhat_(2m)|^2.  (7)

For this range (1) shows b_m<0 for every m>=1. Let s=4m^2, w=|a_m|/p. By the product recurrence

    w = prod_(j=1..m-1)(2j-p) / prod_(j=1..m)(p+2j).

At p=1 the product telescopes to 1/(4m^2-1). For m>=2, the first numerator factor relative to p=1 is 1-x, all remaining numerator ratios are <=1, and denominator ratios relative to their inverses at p=1 are <=1. Thus w(s-1)<=1-x. Since s>=16, (6) gives

    s A-(1-x)B <= s(1+7x/9)-(1-x)^2 <= (s-1)(1+x),

where the difference in the last step is (2s/9-3)x+x^2>=0. Multiplying by w>=0 gives w[s A-(2-p)B] <= (1-x)(1+x)<1. These exact scalar inequalities are independently kernel-checked over rationals in the accompanying Lean file.

Write q=2 sum_(m>=2)|a_m| |nuhat_(2m)|^2=1-D, with 0<=q<1. Equation (7) now implies U>=1-q/p. By strict concavity of t^(1/p), (1-q)^(1/p)<=1-q/p, strict for q>0. Consequently U^p>=D. Equality holds precisely when q=0, equivalently nu=sigma by (1), evenness, isotropy and Fourier uniqueness. For a convex body in this isotropic position, rho^(p+2) is constant, so the original body is an ellipse. In particular the square has strict larger ratio than the disk.

## 4. Global maximum at 2<p<=4

For 2<p<4, the coefficients b_m are strictly positive for every m>=2 by (1); at p=4, b_2>0 and all coefficients past it vanish. In isotropic position (2) gives D>=1 while (3) gives U<=1. Thus U^p/D<=1. For 2<p<4, equality iff nu=sigma, hence for bodies iff ellipse. At p=4 equality iff nuhat_4=0 in isotropic position; this also makes g constant by the finite Fourier expansion.

## 5. Square versus disk for every p>2

The following argument applies to any even angular probability density with fourfold symmetry, whose restriction to [0,pi/4] about an angular peak is absolutely continuous, nonincreasing and not constant. Rotate a square to put a vertex at angle 0. Its radial function on this sector is proportional to sec(pi/4-theta), hence its angular density f proportional to rho^(p+2) has exactly these properties.

Only coefficients nuhat_(4k) can be nonzero. They are real by reflection symmetry. On the sector, integration by parts gives, for integer k>=1,

    |integral f cos(4k theta) dtheta|
       <= (1/(4k)) integral (-f') |sin(4k theta)| dtheta
       <= (1/4) integral (-f') sin(4 theta)dtheta
        = integral f cos(4 theta)dtheta.

The middle inequality uses |sin(k t)|<=k sin t for 0<=t<=pi (induction using the addition law). The last integral is strictly positive because f is nonconstant and absolutely continuous, with nonpositive derivative. Including the same symmetry/normalization factors, this proves |nuhat_(4k)|<=nuhat_4 and nuhat_4>0.

Equation (2) becomes D=1+2 sum_(k>=1) a_(2k)|nuhat_(4k)|^2. For p>2, a_2>0. If p is even, all nonzero a_m are positive. Otherwise set k0=floor(alpha), alpha=p/2, and M=k0+2. No negative coefficient can occur before M, and (5) gives

    sum_(m>=M) t_m <= (M+alpha)t_M/p
       = (k0+1-alpha)t_(k0+1)/p <= a_2/p.

Indeed k0+1>=2 and |a_(m+1)|<=|a_m| by (1). We may discard all other nonnegative terms and bound every negative even coefficient by this tail. Hence

    D >= 1+2 a_2 (1-1/p)|nuhat_4|^2 > 1.

Together with U<=1 this proves strict U^p/D<1, including every p>4. No truncation or numerical approximation of the infinite Fourier series is used. This is the claimed planar cube–disk sign comparison.

## 6. The disk is a saddle for all p>4

For integer m>=2 choose nu with angular density 1+t cos(2m theta), |t| small. It is the radial angular measure of the symmetric body with rho_t=(1+t cos(2m theta))^(1/(p+2)). The body is smooth and strictly convex for sufficiently small |t|: rho_t^2+2(rho_t')^2-rho_t rho_t'' is positive by uniform C^2 closeness to the circle. Equations (2),(3) give g=1+t a_m cos(2m theta), D=1+b_m t^2/2, and Taylor expansion uniformly in theta yields

    U^p/D = 1+(t^2/2)[((2-p-4m^2)/p) a_m^2-(-1)^m a_m]+O(t^3).      (8)

The m=2 coefficient is negative for every p>4. To get positive coefficient, choose odd m>=3 with 2m-2<p<=2m+2; these intervals cover (4,infinity). Then a_m>0 by (1), so the coefficient is positive exactly when

    (p+4m^2-2)a_m/p < 1.                                           (9)

For m=3, subtract numerator from denominator in (9); the difference is
(p+2)(p+4)(p+6)-(p+34)(p-2)(p-4)=16(p-1)(14-p)>0 for 4<p<=8.

For m>=5, the prefactor (p+4m^2-2)/p is at most 2m+4, and each factor of a_m is at most 1. The last two recurrence factors have upper bounds 2/(2m+1) and 3/(2m), attained at p=2m+2. Therefore

    (p+4m^2-2)a_m/p <= (2m+4)*3/[m(2m+1)] <1.

The last inequality is the elementary integer inequality 3(2m+4)<m(2m+1) for m>=5. Thus for arbitrarily small nonzero t there are smooth strictly convex bodies on both sides of the disk's ratio. This also explains why the square comparison above cannot follow from a global disk maximum at large p.

## Source and verification scope

Source: Gardner [arXiv:2612.18950v1](https://arxiv.org/abs/2612.18950), definition of L^p-centroid body (p.7), ratio and random-simplex integral around equation (54) (p.31), the unverified AI planar-proof discussion and proposed Q(n,p) signs (pp.36–37), and Proposition 6.8 on p.37. The exact indexed passages were checked on 2026-12-15; direct full-PDF retrieval was unavailable in this run. The paper already resolves Problems 6.1 and 6.2, so neither is counted here. The planar comparison is a fully worked proof of a specifically identified omitted subproblem of the cube/ball question, not a resolution in n>=3. An independent reviewer should retrieve the source PDF, confirm the normalizations and status, and assess prior literature and the global planar extremum extensions.

The seven rational/integer algebra and finite telescoping statements in [PlanarCentroid128.lean](../sims/PlanarCentroid128.lean) pass Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true; only standard axioms (propext, Classical.choice, Quot.sound). The file does NOT formalize Fourier analysis, measure normalization, convex geometry, real-power estimates or analytic limits, which are supplied above. Exact source blob 054c9b4e819c6c2347d7865b6c690338cdf0974c. Push-triggered CI commit [99cc3bf](https://github.com/FlareZ123/sniper/commit/99cc3bf0676a03d2caadab004c2f8e2317864162), [run 49600456167](https://github.com/FlareZ123/sniper/actions/runs/49600456167). 
