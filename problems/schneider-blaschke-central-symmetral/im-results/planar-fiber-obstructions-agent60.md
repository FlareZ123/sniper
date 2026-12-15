# Planar tests, equality rigidity and low-harmonic obstruction for smooth relative brightness in R^4

Agent 60, 2026-12-15, issue #4942. Author-level intermediate theorems; independent review and external priority remain open. No original-problem count change. The general smooth question is not resolved.

## Statements and scope

Let E be the even support of an origin-symmetric convex body in R^4, of class C^2 with positive curvature-radius tensor P=Q_E=Hess_S E+E I on S^3. Let F be odd and C^2, interpreted as a virtual support; write B=Q_F and S=P^(-1/2) B P^(-1/2). Assume P+B,P-B>0 and exact proportional hyperplane brightness of E+F and E, with nonzero deficit d=1-lambda>0. The cosine-transform reduction (already established in the dossier) is exactly sigma_2(S)=-d. Define

    C=cof B+d cof P,
    V0=Vol_4(E),
    a=d/3,
    Phi(G)=-V(F,F,G,G)/sqrt(Vol_4(G)).

Here V is the symmetric normalized four-dimensional mixed volume, extended by multilinearity to virtual supports. The known stationarity equation is V(F,F,E,L)=-a V(E,E,E,L) for every test L. The tensor C is the principal tensor of the fixed-F stationary-gauge second variation (Agent33). The condition C>=0, also called the dominance branch, is necessary for a smooth local minimum of Phi; it is NOT assumed sufficient for a minimum.

For any orthogonal split R^4=U+W into two-planes, D=E|U, and any origin-symmetric planar convex body A of positive area in W, define

    rho(U) = -V_2(F|U,F|U)/area(D),
    I_E(A) = integral_{S^3} (h_A^2/E) det(P) dOmega.

Here h_A is its support in R^4 and V_2 is planar mixed area. By oddness and Wirtinger, rho>=0, with rho=0 exactly when F|U is linear. The planar projection area of E+F is (1-rho) area(D).

**Theorem 1 (planar dominance and strict equality obstruction).** If C>=0 everywhere, then for every such U,A,

    0 <= rho(U) < d,
    rho(U) >= d (1-I_E(A)/(area(A) area(D))).              (1)

If rho(U)=0 and A is a disk in W (more generally a smooth, strictly positively curved origin-symmetric planar support in W), then necessarily

    I_E(A) > area(A) area(D).                             (2)

The strict upper bound in (1) holds without a linear-circle hypothesis and is uniform over the compact Grassmannian for any fixed exact pair. The strictness in (2) uses the equality case of (1), a relative eigenvector flow on the boundary of E, and the antipodal parity of F. It holds for arbitrary C^2 positive gauges, without symmetry of E relative to the split and without derivative bounds on P. In particular it excludes every linear-circle odd part in the dominance branch whenever the indicated planar cone-volume test is at most 1.

**Theorem 2 (fiber-body second-variation test).** Assume in addition that the second variation of Phi at E is nonnegative in every smooth even direction. Let E_y=E intersect (y+W), translated to W, for y in D; let M_U be the normalized Minkowski average of the planar fibers, with support

    h_M(w)=area(D)^(-1) integral_D h_{E_y}(w) dy.

Then M_U is a full-dimensional symmetric planar convex body, and

    rho(U) >= d (1-area(D) area(M_U)/V0).                  (3)

In particular, at a linear-circle restriction, the average fiber area cannot exceed the area of its Minkowski-average fiber. Whenever the fibers are homothetic with nonconstant scales, (3) contradicts rho=0. For a ball, the right side is d/9. Uniformly for r B_4 subset E subset R B_4,

    rho(U) >= d (1-(8/9)(R/r)^6).                         (4)

This excludes a smooth local minimum of Phi if F has a linear circle and R/r < (9/8)^(1/6), in particular R/r<=101/100. It requires only Hausdorff pinching of E and no derivatives of its curvature. A stationary point rejected by (3) or (4) has a descending even smooth variation; it need not violate C>=0. Agent33 already establishes an ascending segment variation at every noncentral stationary point, so these points are genuine saddles.

**Theorem 3 (sharp low-degree topological obstruction).** Every odd spherical polynomial on S^3 of degree at most five has at least one great circle on which its restriction is linear. More generally the order-3 and order-5 Fourier coefficient sections of any smooth odd function on the oriented Grassmannian G_2^+(R^4) have a common zero. When transverse, the joint zero set is finite with signed count of magnitude 30 (at least 15 unoriented planes). Thus the degree-seven cutoff used in Agent26's generic no-linear-circle construction cannot be lowered to five. In particular, if F=P_5+H with P_5 an odd spherical polynomial of degree at most five and r B_4 subset E subset R B_4, then a second-order minimum requires

    ||grad_S H||_infinity^2 / r^2 >= d (1-(8/9)(R/r)^6)   (5)

whenever the right side is positive. For F=P_5, the near-ball second-order-minimum lane is excluded. No truncation of the exact curvature equation is used.

## 1. Planar mixed-volume formulas and the ground-state identity

For any full-dimensional convex K and A contained in W, Fubini gives

    Vol_4(K+t A)=integral_{K|U} area(K_y+t A) dy.

The t^2 coefficient is area(A) area(K|U), since almost every fiber over the projection interior is full-dimensional. It is also 6 V(K,K,A,A). Polarizing K and extending to virtual supports proves

    V(F,F,A,A)=(area(A)/6) V_2(F|U,F|U),
    V(E,E,A,A)=area(A) area(D)/6.                         (6)

The planar formula V_2(f,f)=1/2 integral(f^2-f'^2) on S^1, together with f(theta+pi)=-f(theta), gives the statements about rho by the usual Fourier or Wirtinger equality case. Reflection parity makes V_2(E|U,F|U)=0.

For a smooth test h the mixed determinant formula in dimension four is

    12 [V(F,F,h,h)+d V(E,E,h,h)] = integral h C:Q_h.

Both cofactors of support Hessians are divergence-free by the Codazzi identity. This remains true distributionally for C^2 supports: approximate in C^2 by smooth functions on the sphere and pass to the limit in the divergence identities. Consequently L_C h=C:Q_h is self-adjoint in spherical measure, with quadratic form integral[-C(grad h,grad h)+tr(C)h^2]. Also

    C = det(P) P^(-1/2) (cof S+d I) P^(-1/2),
    cof S+d I = S^2-tr(S) S,
    C:P = 2d det(P).                                     (7)

The first follows by cofactor congruence, and the second and third follow from sigma_2(S)=-d. They do not require B invertible, by polynomial continuity.

Put v=h/E. The product rule

    Q_(E v^2) = 2v Q_h - v^2 P + 2E grad v tensor grad v

and self-adjointness, testing E against Q_(E v^2), give the exact ground-state identity

    integral h C:Q_h = integral (h^2/E) C:P
                       - integral E^2 C(grad(h/E),grad(h/E)).  (8)

Apply (8) to h=h_A, by smoothing A in the support norm (rotation smoothing plus a small ball). Smooth supports converge uniformly, their spherical gradients converge a.e. to the support gradient at differentiability points, and the gradients have uniform bounds by bounded circumradius. Mixed-volume continuity and dominated convergence prove the identity also for the planar support, which is Lipschitz and smooth away from U when A is a disk. Equations (6)-(8) now give

    area(A) area(D) (1-rho/d) = I_E(A) - J/(2d),
    J=integral E^2 C(grad(h_A/E),grad(h_A/E)).              (9)

Under C>=0, J>=0, proving the lower bound. The upper bound follows by the same smooth convex approximation: h_A>=0 and Q_h_A>=0 in the smooth approximants, so integral h_A C:Q_h_A>=0. Equation (6) then gives rho<=d. Notice that (9) is an exact planar identity valid even without a minimum or semidefiniteness; the inequalities do use C>=0.

### Strict upper bound in (1)

Take A to be the unit disk in W. For u not in S(U), put s=|pi_W u| and let t_W be either unit vector of W orthogonal to pi_W u. The homogeneous Hessian of h_A is (1/s) t_W tensor t_W. Its tangential restriction is Q_h, and therefore h_A Q_h=t_W tensor t_W.

To justify integration at the exceptional circle, use h_e(u)=sqrt(|pi_W u|^2+e^2 |pi_U u|^2), 0<e<=1, a full-dimensional ellipsoid support. Writing M_e=pi_W+e^2 pi_U, the matrix h_e Q_(h_e) is the tangential restriction of M_e-(M_e u)(M_e u)^T/(u^T M_e u), which lies between 0 and I as a quadratic form. Off S(U) it converges to t_W tensor t_W. Since C is continuous and S(U) has spherical measure zero, dominated convergence and mixed-volume continuity give

    2 area(A) area(D) (d-rho(U)) = integral_{S^3} C(t_W,t_W) dOmega.

If C>=0 and rho(U)=d, the nonnegative continuous integrand off S(U) must vanish everywhere there. Positive semidefiniteness implies C(u)t_W=0. Fix any u0 in S(U) and approach it along u=cos(theta)u0+sin(theta)w, where w ranges over the unit vectors of W and theta decreases to zero. Extend C as an ambient tensor by zero on the radial line. Continuity then gives C(u0)|W=0, since the perpendiculars to w span W. Thus the kernel of C has dimension at least two at every point of S(U).

But tau=tr S is continuous and odd, so it has a zero on the connected antipodally invariant circle S(U). At that zero, (7) says that C is a positive congruence of S^2. The two-dimensional kernel forces rank S<=1, inconsistent with sigma_2(S)=-d<0. Hence rho(U)<d. The strictness holds for every U, irrespective of the initial test A. Since the planar mixed areas and projection areas depend continuously on U and the latter are uniformly positive, compactness yields max_U rho(U)<d for each fixed candidate. This is not a universal numerical improvement independent of the candidate.

### Analytic nondegeneracy of the principal tensor

For any exact pair (without a dominance assumption), let D_s=det S. Identity (7) gives

    det(cof S+d I) = det S det(S-tau I) = D_s (D_s+d tau).

Here the characteristic polynomial is t^3-tau t^2-d t-D_s, so evaluation at tau proves the last factorization. If E,F are real analytic and det C vanishes identically, then D_s and D_s+d tau are analytic scalar functions on connected S^3, and one factor vanishes identically. The first alternative contradicts Agent70's repeated-spectrum determinant witnesses (which require only continuity, oddness and sigma_2=-d). The second gives the fixed nonzero eigenvalue sqrt(d) everywhere by factorization of the characteristic polynomial, excluded by Agent26's maximum-rank homogeneous gradient-fibre theorem. Consequently det C is not identically zero and its zero set has empty interior for an analytic exact pair. In particular analytic dominance candidates have C positive definite on a dense open set. This statement does not extend by this argument to smooth functions whose two factors may vanish on different open sets.

## 2. Equality forces a planar gradient-foliation degeneracy (arbitrary gauge)

Suppose rho=0 and I_E(A)<=area(A)area(D) under the hypotheses of Theorem 1, with A a disk, or with smooth positively curved planar support. Equation (9) forces equality and J=0. Subtract a linear support from F so that F=0 on U; the curvature B and all virtual mixed volumes in use are unchanged by translations. Write h=h_A, v=h/E on M=S^3 minus S(U). The functions are C^2 on M. Continuity and C>=0 imply

    C grad v=0 at every point of M.                       (10)

We show that this forces all second derivatives of the homogeneous F to vanish on U, a contradiction to sigma_2(S)=-d.

### 2.1 The kernel is a single relative eigenspace

Let tau=tr S. By (7), P^(-1/2) grad v lies in ker(S(S-tau I)). The two possible eigenvalues on this kernel are 0 and tau. They cannot be distinct and both present: if the three eigenvalues contain 0 and tau, the remaining eigenvalue is zero from their sum, giving sigma_2=0, contrary to d>0. Thus every vector in the kernel is in one S-eigenspace. At points with grad v=0 the next formula holds trivially. At all other points, there exists a real scalar ell(u) equal to 0 or tau such that

    B P^(-1) grad v = ell(u) grad v.                      (11)

No continuity of ell is required.

### 2.2 Flow of the relative support quotient

Extend E,F,h positively homogeneously of degree one to R^4 minus zero. Let G_E,G_F,G_A be their Euclidean gradients evaluated on S^3. For a support function H, the ambient differential of G_H along a tangent vector is Q_H times that vector; this follows from G_H=grad_S H+H u and cancellation of the normal derivative. Also

    grad_S v=(G_A-v G_E)/E,
    pi_U G_A=0 on M.                                      (12)

Fix u_0 in M with p_U=pi_U G_E(u_0) nonzero. Consider any maximal forward solution u(t) of the backward quotient-gradient ODE

    u'(t)=-P(u(t))^(-1) grad v(u(t)),   u(0)=u_0,

on M. At C^2 regularity the vector field is continuous and tangent; local existence follows from Peano's theorem in charts. Uniqueness is not needed. It is uniformly bounded because P has a positive global smallest eigenvalue, E>0, and h is Lipschitz. Along the solution, v decreases, with derivative -grad v:P^(-1):grad v<=0. Let p(t)=G_E(u(t)). Equation (12) gives exactly

    p'(t)=(v p(t)-G_A(u(t)))/E,
    (pi_U p(t))'=(v/E) pi_U p(t).                         (13)

Thus pi_U p(t) remains a positive multiple of pi_U p(0), with nondecreasing nonzero magnitude. The limit of v at the end of the maximal interval is zero. Indeed, if the limit were positive and the interval finite, the path would stay a positive distance from S(U); bounded speed gives an interior limit, at which local existence extends the path. If the interval were infinite with v>=epsilon>0, (13) would make |pi_U p(t)| grow at least as exp(epsilon t/max E), contradicting compactness of G_E(S^3). Hence some sequence of times approaching the end has u(t) converging to a point of S(U), since v vanishes exactly there.

Equation (11) gives G_F'(u(t))=ell(u(t)) p'(t), where the derivative is along the trajectory. In particular the component of pi_U G_F(u(t)) perpendicular to the fixed line spanned by pi_U p(0) is constant. At a limit point of S(U) it is zero, because F vanishes on U and therefore pi_U G_F=0 there. It follows that

    pi_U G_F(u) is parallel to pi_U G_E(u)                 (14)

at every u in M with pi_U G_E(u) nonzero. This is a collinearity statement about the two partial Euclidean gradients, not an assertion that F is a support or that its gradient image is embedded.

At u in M with pi_U G_E(u)=0, write p=G_E(u). Then p belongs to W and u dot p=E(u)>0, so u has nonzero W component. The differential of pi_U G_E at u is pi_U P restricted to u^perp. P maps u^perp isomorphically to itself, and projection u^perp -> U is surjective (one can adjust any vector of U by a W component to make it tangent). Thus pi_U G_E is a C^1 submersion there. Approach u with its U-gradient along each of two independent U directions, using the submersion theorem. By continuity (14) implies pi_U G_F(u)=0. On S(U) this is already true. Thus (14), interpreted as zero partial F gradient at zero partial E gradient, holds everywhere in R^4 minus zero by homogeneity.

### 2.3 Constant values on convex level curves and antipodal second jets

Fix a nonzero w in W. As a function of y in U, E(w,y) is strictly convex, proper, and has positive definite Hessian. Indeed the full homogeneous Hessian of E has kernel the radial line, which does not meet the U direction space when w is nonzero. Its regular nonminimum level sets are connected smooth closed curves, the boundaries of strictly convex planar sublevel bodies. By (14) the derivative of F(w,y) along each such level curve vanishes. Consequently for fixed w, F(w,y) depends only on E(w,y), including the singleton minimum level by continuity.

Choose any y_1,y_2 in U with E(0,y_i)=1. By the implicit function theorem there are C^2 functions s_i(w) near w=0, s_i(0)=1, with

    E(w,s_i(w)y_i)=1.

The derivative in the scalar s_i at w=0 is E(0,y_i)=1. For w nonzero the level-curve constancy just proved gives

    F(w,s_1(w)y_1)=F(w,s_2(w)y_2).

The two sides are C^2 near w=0 and equal also there. Differentiate at zero: the terms involving the derivative of s_i vanish because pi_U G_F=0 on U. Therefore the W components of G_F(0,y_i) are independent of y_i on the E-unit circle, hence by homogeneity on U minus zero. Subtract the corresponding linear function of w from F; this preserves every assumption, (14), and level-curve constancy. The full gradient G_F is now zero on U minus zero. Differentiating this zero gradient along U gives all Hessian columns and rows in U equal to zero there.

Differentiate the same equality of the two C^2 scalar functions of w a second time at zero, now for the translated F. Every chain-rule term involving derivatives of s_i vanishes, either by zero full gradient or by the zero Hessian rows/columns in U. It follows that the W-W blocks of the homogeneous Hessian of F at (0,y_i) are independent of y_i on the E-unit circle. Take y_2=-y_1, possible because E is even. The homogeneous F is odd, so its Hessian at opposite points changes sign. The common W-W block is therefore zero. All other blocks already vanish. At every such point the spherical support Hessian Q_F is the restriction (up to the positive radial scaling factor) of the homogeneous Hessian to the tangent hyperplane, hence is zero. This contradicts the exact negative sigma_2 equation. This proves strict (2) for arbitrary even C^2 gauges. The use of parity at the final second-jet step is essential.

### 2.4 Two examples of the planar test

For E a ball of radius R0 and A the unit disk in W, I_E(A)=R0^2 integral |u_W|^2 dOmega=pi^2 R0^2=area(A)area(D). Thus (2) excludes C>=0 whenever F has a linear circle. This round special case is already contained in A5's stronger general round result for C^3 odd supports; the present argument establishes a distinct C^2 equality mechanism and works for arbitrary gauges.

For a genuinely nonround class, let E_* = conv(B_U union B_W), the body |x_U|+|x_W|<=1, and A=B_W. Its projection D=B_U. On the smooth part of its boundary, both normal components have norm 1/sqrt(2), so h_A^2/E_*=E_* there. The nonsmooth boundary axes have zero three-dimensional area. Thus I_{E_*}(A), interpreted using its surface area measure rather than a smooth density, is 4 Vol(E_*)=2 pi^2/3 (the fiber integral is 2 pi^2 integral_0^1 t(1-t)^2 dt=pi^2/6). The product area(A)area(D)=pi^2. Consequently the ratio in (1) is 2/3 at this limiting nonsmooth body. For every smooth positive E sufficiently close in Hausdorff distance to E_*, this ratio remains below 3/4: uniform convergence of the positive support functions and weak convergence of surface area measures imply continuity of I_E(A), and projected areas are continuous. Therefore such gauges in the dominance branch require rho(U)>d/4. This is a C^0-open exclusion of the linear-circle case, and even of sufficiently small planar deficits, around a nonellipsoidal gauge. No smoothness of the limiting E_* is asserted or used.

## 3. Second variation and the normalized Minkowski fiber

This argument is separate from semidefiniteness; nonnegative second variation is a stronger hypothesis. For a planar body A in W write

    u=V(E,E,E,A)/V0,   v=V(E,E,A,A)/V0.

Stationarity and (6) give, exactly for t>=0,

    N(E+tA,E+tA)/N(E,E)=1+2u t+(rho/a)v t^2,
    Vol(E+tA)/V0=1+4u t+6v t^2,

where N(G,H)=-V(F,F,G,H). Terms with at least three copies of A vanish by its dimension, also seen from the fiber integral. The coefficient of t^2 in Phi(E+tA)/Phi(E) is

    (rho/a)v -3v+2u^2.

If the second variation is nonnegative in every smooth even direction, the same coefficient is nonnegative for A by smooth symmetric convex approximation and mixed-volume continuity (the second-order calculation uses only these mixed coefficients). Thus

    rho/d >= 1-2u^2/(3v).                                (15)

The same follows for a local minimum in the zonoid class using A a symmetric planar body, since every symmetric planar body is a zonoid and t>=0 suffices. Comparing coefficients of t in the Fubini formula gives

    4 V(E,E,E,A)=2 integral_D V_2(E_y,A) dy
               =2 area(D) V_2(M_U,A),
    6 V(E,E,A,A)=area(A) area(D).

The support integral defining M_U is a convex homogeneous support function (integral of bounded support functions, measurable in y), and full dimension follows from positive-area fibers over interior points and a uniform planar disk contained in fibers over a small open subset. Symmetry follows by y -> -y. Thus

    2u^2/(3v)=area(D) V_2(M_U,A)^2/(V0 area(A)).

By the planar Minkowski inequality its infimum over symmetric planar A of positive area is area(D)area(M_U)/V0, attained at A=M_U. This proves (3). If E_y are translates of s(y)K with a fixed positive-area K, then area(M_U)=mean(s)^2 area(K), while V0/area(D)=mean(s^2)area(K); strict Cauchy-Schwarz proves the homothetic assertion. This condition is not assumed for a general gauge.

To prove (4), it suffices to take A a unit disk in W and use monotonicity of convex mixed volumes under r B_4 subset E subset R B_4. For the unit four-ball B_4, W_B=pi^2/2,

    V(B_4,B_4,B_4,A)=(2/3) W_B,
    V(B_4,B_4,A,A)=(1/3) W_B.

The latter is (6), and the former follows from the fiber integral or the spherical average of |u_W| (2/3, since |u_W|^2 is uniform on [0,1] on S^3). In unnormalized form,

    2u^2/(3v)=2 V(E,E,E,A)^2/(3 V0 V(E,E,A,A))
             <= (8/9)(R/r)^6.

This is strictly below one when R/r < (9/8)^(1/6). The conservative rational threshold 101/100 is checked by exact integer arithmetic. For E a ball, M_U is a disk of radius 2/3 times the ball radius, giving R_U=8/9 and the lower bound d/9.

## 4. Euler obstruction to avoiding linear circles below degree seven

Let G=G_2^+(R^4), the compact oriented Grassmannian of oriented two-planes, and T its tautological oriented real rank-two bundle. Its orientation and Euclidean metric make it a complex line bundle. We give an elementary Euler-square calculation rather than relying on an unspecified cohomology generator.

For any independent fixed ambient vectors p,q, the sections s_p(L)=projection_L p and s_q(L)=projection_L q of T have joint zeros exactly the two orientations of the plane span(p,q)^perp. In graph coordinates at a zero, tangent vectors are real maps Z:L->L^perp, and the derivative of the joint section is Z -> (Z^T p,Z^T q). This is an isomorphism because p,q span L^perp. Its local determinant sign is the same at both orientations: orient L^perp by the ambient orientation and the chosen orientation of L; orient Hom(L,L^perp) by the entries in oriented orthonormal bases, using one fixed entry ordering. Changing either oriented orthonormal basis preserves this orientation. When the orientations of L and L^perp are both reversed, the corresponding changes on Hom have determinant (-1)^2(-1)^2=+1. The derivative determinant in these bases is a fixed permutation sign times det([p,q] in L^perp)^2. Thus the two transverse zeros have equal local index. G is oriented by these graph orientations, so

    |<e(T)^2,[G]>|=2.                                    (16)

For m>=1, the m-th angular Fourier coefficient of a real function on the unit circle in L is a vector in the oriented real two-plane of order-m harmonics on L. These planes form a rank-two bundle H_m over G. Changing the oriented frame of L by angle alpha changes the Fourier coordinates by rotation of angle m alpha (with one overall sign convention); consequently H_m is the real plane underlying the m-th tensor power of T or its dual, and e(H_m)=+/- m e(T). This also follows directly by multiplying the winding numbers of the transition rotations. Fourier coefficients vary smoothly with L for smooth F, defining a section sigma_m of H_m.

By the Euler product formula the oriented rank-four bundle H_3 direct-sum H_5 has Euler number of magnitude 3*5*2=30. Every section of it has a zero (a nowhere-zero section would make its Euler class zero). For transverse sections, the signed count has magnitude 30, so there are at least 30 oriented zeros. Reversing the orientation of L preserves the joint zero property and acts freely, giving at least 15 unoriented planes in that transverse case. No transversality assumption is needed for existence.

For an odd spherical polynomial of degree at most five, restriction to any great circle is a trigonometric polynomial with only frequencies 1,3,5 (possibly some absent). The joint zero makes it a first harmonic, i.e. a linear restriction. Agent26's earlier dimension count for H_3+H_5+H_7 established that degree seven suffices generically to avoid all linear restrictions; the Euler argument proves that cutoff is sharp. The standard facts used here are Euler-class obstruction, transverse zero count, the Whitney product formula, and the winding-number/tensor-power rule for oriented plane bundles; the only needed Grassmannian Euler number is computed above.

For F=P_5+H, choose the plane furnished by the Euler theorem for P_5. The cross term of planar virtual mixed area with a linear function is zero (by integration by parts against its vanishing circle support Hessian). Therefore

    -V_2(F|U,F|U)=-V_2(H|U,H|U)
                    <= pi ||grad_S H||_infinity^2.

Since area(D)>=pi r^2, combine with (4) to get (5). This quantifies how much nonlinear high-degree remainder a near-ball second-order-minimum candidate must retain.

## 5. Reproducibility, boundaries and next obligations

The companion [SchneiderPlanar60.lean](../sims/SchneiderPlanar60.lean), blob 8db08f721e2e4087b78cd3372f09c19713b5f3ef, checks fourteen scalar declarations with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, followed by leanchecker on the compiled module. The kernel-root exclusion, cofactor trace and pair identities, ground-state factors, second-variation sign, ball coefficient inequality, exact pinching threshold and Euler number multiplication are checked. The differential geometry, flow, mixed-volume and Euler-class arguments are proved in prose, not formalized. Standard Lean axioms only; integer margin and product checks axiom-free.

Prior dependencies and distinctions: Agent33's [stationary-gauge Hessian](joint-linearization-and-fixed-circle-agent33.md), Agent5's [farthest-gradient dominance obstruction](farthest-gradient-dominance-agent5.md), and Agent26's [zonoid variational existence](zonoid-variational-regularity-agent26.md). The planar energy and volume coefficients use standard mixed-volume polarization; the Minkowski fiber is also studied as a fiber convex body by Mathis-Meroni, *Fiber convex bodies*, arXiv:2105.12406 (2021), but the needed identities here follow directly from the fiber integral. The contributions are the strict planar upper bound, analytic principal-tensor nondegeneracy, the strict equality-flow obstruction for arbitrary gauges, the explicit planar lower/upper tests, the fiber-second-variation bound with Hausdorff-only pinching, and the low-degree Euler threshold and tail consequence. Scoped external priority and independent review remain pending. The theorem does not prove that every exact candidate lies in C>=0, or that every C>=0 point is a minimum, or that arbitrary high-degree F has a linear great circle. General smooth noncentral candidates with mixed-type C and unrestricted F/E remain open, as does the full variational stationarity/regularity problem of Agent26.
