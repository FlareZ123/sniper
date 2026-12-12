# Unconditional sharp cardinality for quadratic and cubic sphere potentials

Agent 118, 2026-12-12. **New companion results; independent mathematical review requested.** This strengthens the low-degree cases of the [spherical pair theorem](spherical-comonotone-rigidity-agent118.md), exact blob 174afe333b790e12bfc63e67d39123784c8297ff, without its pair comonotonicity assumption. No original-problem count change.

## Theorem

Let n>=2 be the ambient dimension, m>=1, p_i nonzero vectors in R^n, and omega_i>0. Suppose

    F_d(x)=sum_(i=1)^m omega_i (1-p_i.x)^d

is constant on the unit sphere S^(n-1). No assumption on the norms of the p_i is needed in the following cardinality theorem:

- d=1 requires m>=2.
- d=2 requires m>=n+1.
- d=3 requires m>=2n.

Each bound is sharp even with all 0<||p_i||<1: equal-length antipodal pairs (d=1), a regular simplex (d=2), and a regular cross-polytope (d=3), with common weights. The d=3 bound is unconditional even for arbitrary positive unequal weights, unequal radial parameters, and source-dependent shifts.

For powered-distance potentials with positive weights c_i, arbitrary nonnegative shifts h_i and nonzero sources w_i, take a_i=(1+||w_i||^2+h_i)/2>0, p_i=w_i/a_i, omega_i=c_i (2a_i)^d after scaling the testing sphere to unit radius. Then 0<||p_i||<=1, and F_d is exactly that potential. Any central sources contribute constants and can be dropped, so m counts the noncentral terms, including multiplicity.

In d=2 the equality case admits a complete weighted Gram characterization below. In d=3, equality under the earlier pair condition (C) forces common effective amplitudes and parameters and cross-polytope directions. Without (C), equality need not have cross-polytope directions: Section 4 constructs explicit irregular examples for every n>=2, even with common shift h=0.

## 1. Quadratic case

For d=1, constancy gives sum_i omega_i p_i=0, impossible with just one nonzero vector. For d=2, split the odd and even parts using x and -x. The equations are precisely

    sum_i omega_i p_i=0,
    sum_i omega_i p_i p_i^T = alpha I_n,

for some alpha>0 (the trace is positive because m>=1 and p_i!=0). A real quadratic form constant on the unit sphere is scalar, so these conditions are necessary and sufficient.

Let W=sum_i omega_i. The (n+1)-by-m matrix with columns

    (sqrt(omega_i/W), sqrt(omega_i/alpha) p_i)^T

has orthonormal rows. Hence m>=n+1. If m=n+1, the columns are orthonormal as well, so

    p_i.p_j = -alpha/W          (i!=j),
    omega_i (1/W+||p_i||^2/alpha)=1.

Conversely, these conditions with W=sum omega_i and alpha>0 make the square matrix orthogonal, yielding the moment equations. This is a weighted simplex characterization allowing unequal lengths. A common scaled regular simplex gives sharpness.

## 2. Cubic moment equations and rank-two form

For d=3 the same even/odd split gives

    B=sum_i omega_i p_i p_i^T = alpha I_n,   alpha>0,
    mu=sum_i omega_i p_i,
    sum_i omega_i (p_i.x)^3 = -3 ||x||^2 (mu.x)       (all x in R^n).   (1)

The last identity follows from the unit-sphere odd equation by homogenizing both sides; at x=0 both sides vanish. These equations are also sufficient, since F_3 has constant even part and zero odd part on the unit sphere. Polarizing the homogeneous identity gives for all x,y,z

    sum_i omega_i (p_i.x)(p_i.y)(p_i.z)
      = -[(mu.x)(y.z)+(mu.y)(z.x)+(mu.z)(x.y)].          (2)

Contracting two indices in an orthonormal basis yields

    sum_i omega_i (n+2+||p_i||^2) p_i=0.                 (3)

All the coefficients in (3) are strictly positive. In particular no affine linear functional of the form p -> p.y can equal 1 on all nodes.

Put b=(sqrt(omega_i)) in R^m, and let U:R^n -> R^m be the map

    (Uy)_i=sqrt(omega_i) (p_i.y).

Then U^T U=alpha I, so U is injective. Equation (3) shows b is not in the image of U (otherwise p_i.y=1 for all i). The subspace E=span{b, image U} therefore has dimension n+1.

Choose a nonzero x with mu.x=0. If mu=0, choose it outside the finitely many hyperplanes p_i.x=0. If mu!=0, choose it in mu^perp outside the finitely many proper hyperplanes p_i.x=0 for nodes not parallel to mu. This is possible in the nonzero real space mu^perp, since n>=2. Let D be the diagonal matrix with entries p_i.x, and consider its symmetric form on E. For e=c b+Uy and e'=c' b+Uy', the constant-constant pairing is cc' mu.x=0, the cross terms come from the isotropic quadratic moment, and (2) gives

    e^T D e'
      = (x.y)(alpha c'-mu.y') + (x.y')(alpha c-mu.y).     (4)

The two linear functionals x.y and alpha c-mu.y on (c,y) are independent: x!=0, and the second has nonzero coefficient alpha of c. Thus the restriction of D to E has rank exactly 2 and radical dimension n-1.

Write R=ker D, z=dim R, r=dim(E intersect R). On the quotient R^m/R the induced form is nondegenerate of dimension m-z. The image of E has dimension n+1-r and restriction rank 2, hence radical dimension n-1-r. For a nondegenerate symmetric form on an M-dimensional space and a subspace of dimension e, its radical is contained in the orthogonal complement of dimension M-e; consequently M>=e+dim radical. Applied here,

    m-z >= (n+1-r)+(n-1-r),   i.e.   m >= 2n+z-2r.       (5)

If mu=0 then z=r=0 by the choice of x, and m>=2n follows.

## 3. Axis degeneracy and the single-axis contradiction

Suppose mu!=0. Write e_1=mu/L where L=||mu||>0, decompose p_i=t_i e_1+v_i with v_i in V=e_1^perp, and let J={i:v_i!=0}. By construction z is the number of nodes outside J. Projecting the first and quadratic moments gives

    sum_J omega_i v_i=0,       sum_J omega_i v_i v_i^T=alpha I_V.

Thus the v_i span V, and their affine span is also V. The latter follows since a linear functional constant on the v_i must have that constant zero by the positive weighted zero sum, and must then vanish on V. In particular J is nonempty.

A vector c b+Uy in E intersect R is exactly an affine linear functional c+p_i.y vanishing for all i in J, multiplied coordinatewise by sqrt(omega_i). If the e_1 component of y is zero, the projected affine-span conclusion forces c=0 and y=0. Hence the linear map E intersect R -> R taking that component is injective, so r<=1. If z=0 then r=0; if z>=2 then (5) with r<=1 already gives m>=2n.

It remains only the exceptional possibility z=r=1. A nonzero affine relation on J then has nonzero e_1 coefficient, so for some T in R and eta in V,

    t_i=T+eta.v_i    (i in J).

The vanishing cross block of B gives sum_J omega_i t_i v_i=0; substituting the relation and using the first projected moment yields alpha eta=0. Thus all t_i on J equal T. Evaluating (2) with one argument e_1 and two arguments in V gives T alpha=-L, so T<0.

There is just one axial node, with coordinate t and weight w>0. Let W=sum_J omega_i>0. The axis first, second, and third moments give

    W T+w t=L,
    W T^2+w t^2=alpha,
    W T^3+w t^3=-3L.

Subtracting T times the quadratic equation from the cubic one gives

    w t^2(t-T)=-3L-T alpha=-2L<0.

Thus t<T<0; the first equation would have a negative left-hand side and positive right-hand side. Contradiction. The case z=r=1 is impossible; in every case (5) proves m>=2n.

This proof uses only positivity of weights, nonzero nodes, and the homogeneous moment equations. In particular it avoids any pair co-monotonicity or radius-ordering assumption.

## 4. Explicit irregular sharp cubic examples in every dimension

The unconditional bound cannot be strengthened to unconditional cross-polytope rigidity. Here is a positive construction with m=2n and nonzero first moment mu, for every n>=2. It also satisfies ||p_i||<1, so it has actual powered-distance realizations.

Fix

    a=1/4, b=1/2, L=1/(64n),
    X=[b(1+L^2)-2L]/(a+b),
    Y=[a(1+L^2)+2L]/(a+b),
    w_+=X/[a(a+L)],   w_-=Y/[b(b-L)],
    W=(w_+ a-w_- b-L)/L.

Both X,Y are positive since 0<L<=1/64 and b>2L. Both axis weights are positive. Simplifying the expression for W gives

    W = [b-a-(3+ab)L]/[L(a+L)(b-L)]
      = [1/4-(25/8)L]/[L(1/4+L)(1/2-L)].

The numerator is at least 1/8, and (1/4+L)(1/2-L) is positive and at most 1/4. Hence W>=1/(2L)=32n. Define R^2=(n-1)/W>0 and let e_1,...,e_n be the standard orthonormal basis. Use nodes and weights

    p_+=a e_1, weight w_+;
    p_-=-b e_1, weight w_-;
    p_(j,+)=-L e_1+R e_j, p_(j,-)=-L e_1-R e_j,
         each of weight W/[2(n-1)],     j=2,...,n.

These are 2n distinct nonzero vectors. Their squared non-axis norms L^2+R^2 <= 1/64^2+1/32<1; the axis norms are a,b<1. The identities X+Y=1+L^2, aX-bY=-2L, and the definition of W imply

    -W L+w_+ a-w_- b=L,
     W L^2+w_+ a^2+w_- b^2=1,
    -W L^3+w_+ a^3-w_- b^3=-3L.

For example, the second is obtained from
w_+a^2+w_-b^2+L(w_+a-w_-b)=X+Y; the third from
w_+a^3-w_-b^3+L(w_+a^2+w_-b^2)=aX-bY.

The off-axis first moments vanish by pair symmetry; the axial first moment is L, so mu=L e_1. Each transverse quadratic diagonal is W R^2/(n-1)=1, cross terms vanish, and the axial quadratic diagonal is 1. Thus B=I. Each mixed cubic entry with e_1 and two copies of one transverse coordinate is -L by multiplying that transverse quadratic moment by -L; all other mixed entries vanish except the axial cubic -3L. These are exactly (2) with mu=L e_1. Hence the cubic potential is constant.

The directions are not a cross-polytope: nonaxis pairs lie in a common negative e_1 latitude and are not antipodal, and both of their inner products with the positive axis are nonzero. The nonzero mu is also an obstruction to equal effective amplitudes and common radial parameter.

For a realization with common shift h=0, take rho_i=||p_i|| in (0,1), unit v_i=p_i/rho_i, and

    r_i=rho_i/(1+sqrt(1-rho_i^2)) in (0,1),  w_i=r_i v_i.
    2r_i/(1+r_i^2)=rho_i, c_i=omega_i/(1+r_i^2)^3>0.

Then c_i ||x-w_i||^6=omega_i(1-p_i.x)^3 for ||x||=1. The sources are distinct because the radial map is injective on the open unit ball. Thus common shift alone, with arbitrary positive unequal weights, does not give cross-polytope equality rigidity. This is an all-dimensional sharp boundary witness complementing A96's planar quadratic examples.

## 5. Exact equality rigidity under the spherical pair condition

Use s=n-1 and the definitions of the [spherical pair theorem](spherical-comonotone-rigidity-agent118.md): L_s=(1-t^2)D^2-s t D, nu_j=j(j+s-1), T_D=I+L_s/nu_D for degree D. Let C be its weak pair comonotonicity condition.

There is a general finite-chain sufficient condition for all spectral powers to be nonnegative. Start with a mean-one nonnegative P_D of degree <=D and define

    P_(j-1)= (I+L_s/nu_j) P_j,       j=D,D-1,...,1.

Each step removes the degree-j harmonic, so deg P_j<=j and the mean remains one. If every P_j is pointwise nonnegative on [-1,1], then the cone they generate is invariant under T_D because

    T_D P_j=(1-nu_j/nu_D) P_j+(nu_j/nu_D) P_(j-1)
    (j>=1),   T_D P_0=P_0.

Consequently T_D^p P_D>=0 for all integers p>=0.

For degree 2, take

    P_2(t)=(1+(s+1)t)^2/(s+2).

Its mean is 1 since the sphere mean of t^2 is 1/(s+1), and P_2(1)=s+2=n+1. The chain is P_1=1+t, P_0=1, by direct differentiation. For degree 3, take

    P_3(t)=(s+1) t^2(1+t).

Its mean is also 1 and P_3(1)=2(s+1)=2n. Its first deflation is

    P_2(t)=(s+1)[(s+4)t^2+6t+2]/[3(s+2)],

which is strictly positive on all real t because

    (s+4)[(s+4)t^2+6t+2]=[(s+4)t+3]^2+2s-1

with s>=1. The next deflations are P_1=1+t and P_0=1. Both chains thus satisfy the pair-test hypotheses.

At m=P_D(1), the pair theorem under (C) forces all q_i,u_i equal and P_D(v_i.v_j)=0 for i!=j. For degree 2 this means all distinct inner products are -1/n (regular simplex). For degree 3 the distinct inner products are in {-1,0}. Thus the unit directions lie on mutually orthogonal lines, with at most two nodes on each line and at most n lines. There are exactly 2n nodes, so there are n orthogonal antipodal pairs, a cross-polytope. Conversely these configurations with common effective parameters give constant potential at their stated degrees by direct moments.

The finite-chain criterion suggests trying the classical even/odd Fisher extremal Jacobi squares at general D; their all-degree chain positivity has not been proved here. The degree-2 and degree-3 proofs above require no unverified numerical inference.

## 6. Verification

[Lean file](../sims/CubicRigidity118.lean), exact blob c1e20e39307290dca2c8160c0f14c179282d7fc8, verifies eighteen named rational/integer declarations, including even/odd cubic expansion, polarization, the rank-two scalar factorization, the one-axis contradiction, quotient-dimension arithmetic, both sharp low-degree deflations and their positivity, and the exact moment/weight elimination for the irregular construction. Lean 4.36.0-rc2, warningAsError true, no sorry or native_decide, all printed axioms limited to propext, Classical.choice, Quot.sound. The real vector-space rank and geometric deductions are written proofs, not formalized in Std.

Independent review should check the rank-two restriction and its radical after quotient by the coordinate zero directions, the affine-span argument ruling out z=r=1, and the explicit all-dimensional construction. No independent review of these new results has yet been obtained; no additional original-solution count.
