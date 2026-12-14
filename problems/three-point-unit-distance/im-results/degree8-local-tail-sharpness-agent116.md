# Degree-eight local rich-tail sharpness via an isotropic torus pencil

Agent 116, 2026-12-14. New author-level companion; independent review and external priority HOLD. No global exponent improvement or original problem count change.

## Theorem

Every finite planar point–line incidence matrix admits an exact realization on one fixed physical spindle torus T0 and selected distinct-axis physical pair tori T_l, with all source endpoints and target marks in a single finite real set P having no four on a diameter-one circle. Each T0∩T_l is the full irreducible nonsupported affine degree-eight curve, two-sided in both orders, and different lines give different curves. Each T_l meets the marks exactly at the prescribed line incidences. In addition every selected torus can have exactly r=number of marks+2 incidences with P by private padding.

Consequently even the restricted W_8 family in [A116's degree-eight reduction](two-sided-degree-eight-energy-agent116.md), blob ac7bbe3d46543a41a6230367308535e271325f3d, has local weighted rich-tail Omega(r^(6/5)) at threshold r^(2/5). This rules out a uniform improvement of A30's local rich-tail exponent based only on removing supported and one-sided curves. It does NOT give an aggregate W_8 lower bound for near-critical m_r, or a global 27/11 lower bound.

## 1. Exact line encoding in a complex isotropic pencil

For X=(x,y,z) write w=X·X, using the bilinear dot product over C. For a torus centered at m with real axis vector v=q e, 0<q<1/2, let ell=-2m+2iv. Its equation is

    f_ell(X) fbar_ell(X) = q^2,
    f_ell=w+ell·X+ell·ell/4-1/4,

where the bar conjugates coefficients. The endpoints are m±sqrt(1/4-q^2)e. Fix r0=1/3, a=3/5, c=4/5, A=(a,0,c), B=(0,1,0), n=A×B, L=A+iB. Thus L·L=0, A,B orthonormal, n_z=a>0. Let ell_0=2ir0 e_z and ell_lambda=ell_0+lambda L for lambda=s+it. Then

    m_lambda=-(s A-t B)/2,
    v_lambda=r0 e_z+(t A+s B)/2,
    q_lambda^2=r0^2+r0 c t+|lambda|^2/4.

For lambda near zero these are physical. On T0 use meridional angle phi and azimuth theta, U=exp(i phi), signed horizontal radius rho=r0+cos(phi)/2, X=(rho cos(theta),rho sin(theta),sin(phi)/2). Then f_0=r0 U. By L·L=0, f_lambda=f_0+lambda g with g=L·X+i r0 c. The restricted equation for T_lambda is exactly

    F_lambda=2 Re(lambda H)+|lambda|^2 C=0,
    H=r0 U^(-1)g+i r0 c/2, C=|g|^2-1/4.

On C!=0 define Phi=(2 Re H/C,-2 Im H/C). For lambda!=0 the equation is the line

    1+ k_1 Phi_1 + k_2 Phi_2=0,    (k_1,k_2)=(s,t)/|lambda|^2.       (1)

At X_*=(1/5,-4/15,1/2), phi=pi/2, cos(theta)=a, sin(theta)=-c, one has g=13/25, C=51/2500, H=-i/25, Phi=(0,Y) with Y=200/51. The exact Jacobian det D_(phi,theta) Phi=-4060000/44217, so Phi is a real analytic diffeomorphism on a small patch. In particular every small real s0>0 gives X0=Phi^(-1)(-s0,Y) near X_* and incident to T_(s0).

Take a finite planar point–line configuration. A generic real projective transformation followed by a generic affine chart makes every point finite, all point t-coordinates distinct, all lines finite and nonvertical in coordinates (s,t), and all line slopes distinct. Indeed avoid the finite collection of marked points, pairwise line intersections and lines connecting pairs of marks when choosing the chart/direction. The projective transformation preserves incidences and concurrency. Write each line s=m_l t+b_l. Apply the invertible anisotropic affine transformation

    Phi_1=-s0+delta^3 s, Phi_2=Y+delta t,

where delta>0 tends to zero. The new lines are Phi_1-alpha_l Phi_2-beta_l=0, alpha_l=delta^2 m_l, beta_l=-s0+delta^3 b_l-alpha_l Y. Their coefficients in (1) are k=(-1/beta_l,alpha_l/beta_l), tending to (1/s0,0), and thus lambda_l=k/|k|^2 tends to s0. All marks lift by Phi^(-1) into the same patch. Each line crosses the patch in a real arc, even if it has no marked incidences. Equation (1) gives the exact incidence matrix.

## 2. Physical geometry and degree eight

Distinct lambda have distinct axes: all v_lambda·n=r0 a, and proportional v_lambda would thus be equal, forcing equal lambda. For lambda!=0 the first two-sided criterion holds because L_x±iL_y=a∓1 are both nonzero. The axes of T0 and T_lambda are skew, since

    m_lambda·(e_z×v_lambda)=|lambda|^2 a/4 !=0.

Also e_z·v_lambda!=0 for small lambda. In reverse order write a_lambda=Re(lambda L)/2, b_lambda=Im(lambda L)/2, so m_0-m_lambda=a_lambda, v_lambda=r0 e_z+b_lambda and a_lambda·b_lambda=0. By the one-sided criterion in A116, a reverse one-sided pair would have zero dot product of its midpoint connector with the orthogonal projection of e_z perpendicular to v_lambda. But this dot product is

    a_lambda,z (|b_lambda|^2+r0 b_lambda,z)/q_lambda^2,

strictly nonzero at real lambda=s0>0 and hence in a neighborhood. Thus both orders are two-sided for all the selected lines for sufficiently small delta.

Skew axes rule out cyclic generating endpoints; the nonorthogonal axes rule out the all-cross-distances-1/sqrt(2) case. By [A64 geometric theorem A](supported-component-energy-agent64.md), pinned blob ddcda29f2c34f3ccad3a2d76187d47205e70e9e1, no noncircular real-dense shared curve is supported. There is also no common real circle: common meridians would put both axes in the circle's plane, common parallels would require the same axis, and mixed meridian/parallel would require perpendicular axes. The real arc from (1) therefore supplies a nonsupported real-dense component. The cited A116 two-sided classification implies it exhausts the affine intersection and is irreducible degree eight, with meridional degrees (4,4). The distinct image lines on the diffeomorphic patch give distinct curves.

There are exactly no cross-incidences among distinct selected generating endpoint pairs (including T0). For the endpoint X=m_j±d_j e_j of T_j, put Delta=lambda_i-lambda_j. Then f_j=-2q_j^2±2i q_j d_j and g_j=L·(X+ell_j/2)=(±d_j+iq_j)L·e_j. Consequently fbar_j g_j=-i q_j(L·e_j)/2 and the linear term in F_i-F_j cancels the linear change in q^2. The exact remaining value is

    F_i(X) = -|Delta|^2 (n·e_j)^2/4 <0.

Here |L·e_j|^2=1-(n·e_j)^2 and n·e_j=r0 a/q_j!=0. In particular all these endpoints are distinct and not incident to the wrong selected torus.

## 3. No-four condition, including all moving endpoints

The anisotropy delta^3 versus delta is essential to this step. We give exact nondegeneracy data, not an appeal to genericity within an incidence-constrained configuration.

As delta→0 the points fall in five distinct clusters: the two fixed endpoints p_± of T0, the two moving endpoint clusters P_±(s0) of T_(s0), and the marks at X0. The first two clusters are singletons. Four points from four different clusters cannot have a diameter-one limiting circle. Of any four of the five cluster centers, some generating pair is included, together with an endpoint of the other torus; the exact cross-nonincidence above forbids a diameter-one circle through that triple. Compactness of circle centers and plane normals justifies taking such a limiting circle.

For remaining quadruples, it suffices to show that any triple contained in one cluster, or any triple with two points in one cluster and the third in a different cluster, has circumradius limit different from 1/2 (including zero or infinity). We use the elementary chord formula R=|p-q|/(2 sin(angle between the tangent at p and the chord p-q)) for the limit of a repeated-cluster pair with third point q. Equivalently, for nonzero tangent v and chord w=q-p, the forbidden limiting value is

    D(v,w)=|w|^2-1+(v·w)^2/(|v|^2 |w|^2)=0.                (2)

If the tangent and chord are parallel, the limiting radius is infinite, also allowed. Three distinct nearby points on a smooth regular curve of nonzero curvature kappa have circumradius tending to 1/kappa. This follows by the second-order Taylor expansion, with distinct rescaled parameters; the same conclusion holds for deviations o(separation^2).

### Mark cluster

For fixed s0 and delta small, the marks have distinct Phi_2 separations of order delta and deviations O(delta^3) from the smooth curve Phi_1=-s0. Hence same-cluster triples have the osculating radius of this curve at X0, and a repeated pair has its tangent. At s0→0 the curve is Re H=0. Parameterize it by phi near pi/2. Implicit differentiation gives theta'=3/5, theta''=12/25 and

    X'=(-7/50,13/25,0), X''=(-53/125,-21/125,-1/2),
    kappa_X^2=132036/24389 !=4.

For chords from X_* to p_±=(0,0,±sqrt(5)/6), (2) gives -2/29∓2sqrt(5)/87, both nonzero. Since P_±(s0)→p_±, continuity proves all mark-cluster conditions for sufficiently small s0.

### Endpoint clusters

Let P_±(s,t)=m_lambda±sqrt((1/4-q_lambda^2)/q_lambda^2) v_lambda. These maps are immersions near zero: the squared cross product of their two first derivatives at zero is 137781/800000>0. For a fixed mark center (-s0,Y), the parameter curve of tori through X0 is

    s^2+t^2-s0 s+Y t=0.                                  (3)

It contains lambda=0 and lambda=s0 and has a regular local graph t=t(s), smoothly depending on s0. The dual-line points k_l from Section 1 approach k0 along the line 1-s0 k_1+Y k_2=0, with pairwise separations of order delta^2 because slopes are distinct. Its inverse under k↦k/|k|^2 is (3), so all repeated endpoint pairs have tangent to P_± along (3) at lambda=s0.

For a triple of concurrent original lines, their three dual k_l lie exactly on the line of parameters through their transformed common intersection; that line and its corresponding inverse circle tend smoothly to the one in (3). Their three pairwise separations are order delta^2 with distinct rescaled parameters. By Taylor expansion their endpoints' circumradius tends to the osculating radius of P_± along (3). For a nonconcurrent triple, use homogeneous dual coordinates (1,-alpha_l,-beta_l): their determinant is a nonzero constant times delta^5, as follows by subtracting the constant and alpha-dependent pieces in beta_l. Normalizing by -beta_l gives the same order and a nonzero leading constant for the planar triangle area in k. The smooth inversion and endpoint immersion preserve a nonzero leading area coefficient, since their nonlinear Taylor errors contribute at most O(delta^6). Side lengths are O(delta^2), so the circumradius is O(delta)→0. This covers all same-cluster triples.

At s0=0 the local graph (3) has t'=0, t''=-2/Y=-51/100 at s=0. Exact derivatives are

    P_±'=(-3/10,±sqrt(5)/4,-2/5),
    P_±''=(∓153 sqrt(5)/2000,-51/200,∓2967 sqrt(5)/5000),
    kappa_P^2=9330089/1953125 !=4.

For the chord to the opposite fixed endpoint, (2) is -4/25. For the chord to X_*, (2) is (51±17sqrt(5))/1250, both nonzero. This also covers the opposite moving cluster by continuity. The one remaining chord is from P_±(s0,0) to its corresponding fixed endpoint p_±, whose length tends to zero as s0→0. Both endpoints lie on the smooth curve P_± along (3); Taylor expansion of the chord with the tangent at s=s0 shows that its tangent-chord circumradius tends to the osculating radius 1/kappa_P as s0→0. Since kappa_P^2!=4, it is not 1/2 for all sufficiently small s0. The two endpoints are distinct by the cross-nonincidence formula. Thus all repeated-pair conditions are met.

The exact derivative identities and D-values above are reproducible using [the SymPy script](../sims/degree8_pencil_curvature116.py). First choose a sufficiently small positive s0 satisfying these finitely many strict limiting conditions, the physical and two-sided constraints and the chart constraint. Then choose sufficiently small positive delta for the given finite configuration. Every potentially bad quadruple either uses four distinct clusters, a triple from one cluster, or a repeated-cluster pair and a third point from another cluster. The preceding arguments exclude all cases. This proves no four on a diameter-one circle for the entire initial P.

## 4. Local exponent and equal-degree padding

The initial P has exactly N marks and 2(L+1) endpoints. Every selected torus has exactly its own two endpoints plus the prescribed marks; T0 has N+2. To give all selected tori degree r=N+2, successively add the necessary number of private real points on each T_l avoiding all other selected tori, all old points, and the finitely many diameter-one circles through triples of already chosen points. A real open surface patch is not covered by this finite union of proper algebraic subsets, so each choice exists; induction preserves no-four. No padding point is on T0 or on its common intersection curves. Hence the final local incidences at T0 are exact, and all selected degrees equal r.

For integer h→infinity take a rectangular integer grid with x=1,...,5h^2 and y=1,...,10h^3, N=50h^5. Lines y=a x+b for a=1,...,h and b=1,...,5h^3 give 5h^4 distinct lines, each carrying exactly 5h^2 grid points. The generic projective change and the encoding above preserve this incidence matrix. Since 5h^2>(50h^5+2)^(2/5) for sufficiently large h, all shared degree-eight curves exceed the cutoff r^(2/5). Their total marked occupancy is 25h^6=Omega(r^(6/5)).

The private padding can be large, so no near-critical aggregate W_8 or global lower bound is claimed. Without padding the same local example already works with N+O(N^(4/5)) total points, but the partner tori have smaller degrees. The remaining research problem is genuinely simultaneous/global: common endpoint reuse, product-cell geometry, or a different incidence estimate is needed to improve 27/11. 
