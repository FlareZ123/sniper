# Single Fourier-mode rigidity for smooth torus gauges in dimension four

Agent 35 — 2026-12-13, issue #4942. **Author-level theorem**, independent review and scoped priority pending. The unrestricted higher-dimensional smooth hyperplane problem remains open.

## Statement

Identify R^4 with C_z × C_w. Let K be a C² positive-radii convex body, with support function H (degree-one homogeneous off the origin). Write H=E+F, with E even and F odd. Suppose E is invariant under independent rotations of the two complex planes, and F, possibly after adding a linear function, has one fixed angular Fourier mode:

    F(z,w)=|w| b(|z|/|w|) cos(k arg z + l arg w + phi_0),

where k,l are integers and phi_0 is a constant, b is an arbitrary radial amplitude, and F extends C² off the origin. If every three-dimensional orthogonal projection of K has volume c times that of its central symmetral D=(K+(-K))/2, then K is centrally symmetric. The mode need not be a polynomial or rational function; in particular this rules out arbitrary radial profiles of the Lawson-type 2:1 odd mode, with an arbitrary smooth torus-invariant even gauge. A radial-dependent angular phase or a superposition of modes is not claimed.

The hypothesis is a genuine subclass of the smooth four-dimensional hyperplane restriction in [Alvarez Paiva's MO question 390499](https://mathoverflow.net/questions/390499/asymmetry-of-projections). It is not the previously resolved real spectral rank-three case (ambient dimension five), or the finite spherical-polynomial theorem of A130/A47.

## 1. Reduction to the mode (2,-1)

Cauchy's projection formula and injectivity of the cosine transform on even measures imply (det(A+B)+det(A-B))/2=c det A, where A=∇²_S E+E I is positive definite and B=∇²_S F+F I. In dimension four the tangential matrices have size three, so the equation is

    σ₂(A⁻¹ B)=c-1.                                    (1)

Here σ₂ is the second elementary symmetric function; A⁻¹B is similar to a symmetric matrix. The Brunn–Minkowski inequality on each hyperplane gives c≤1 and c>0. If c=1, all projections are centrally symmetric by the equality case, their odd support functions are linear, and F is globally linear (any two vectors lie in a common hyperplane). Thus assume c<1. Divide the odd part by sqrt(1-c), preserving its differentiability and form, to normalize (1) to σ₂=-1. Convexity of the scaled F+E is not required below.

The odd parity requires k+l odd for a nonzero mode. When |k|≥3, the value and every derivative through order two of F vanish on z=0,w≠0: the Taylor polynomial in z through degree two has no angular component of order |k|, and the zero constant/linear jets hold for every w on this axis. This gives B=0, impossible in (1). Similarly |l|≥3 is excluded. If one mode is zero, the other must have absolute value one. On the axis where the latter coordinate vanishes, the value is zero, its linear coefficient is independent of the other angle and radius (homogeneity), and its quadratic jet in the vanishing coordinate is zero by parity. All second derivatives are therefore zero there, again impossible. Consequently the only nontrivial case, up to complex conjugation, rotations and interchange of the planes, is k=2,l=-1, with phi_0=0. Subtraction of a linear term does not affect (1).

## 2. Hessian and two independent angular equations

Write t=|z|/|w|. In the chart |w|=1, the homogeneous even part is a(t), the normalized odd part is b(t) cos(phi), phi=2 arg z-arg w. At a point with t>0 use the transverse directions z-radial, z-angular, w-angular (the last two are unit Euclidean angular directions). The homogeneous Hessian has radial kernel, so restriction to this transverse three-space gives by congruence exactly the determinant ratios of (1). Put

    P=a', Q=a-ta', A₀=a'', A₁=P/t, A₂=Q.

Direct differentiation gives A=diag(A₀,A₁,A₂)>0. All P,Q,a'' are strictly positive. For B the diagonal and angular-angular entries are the following coefficients times cos(phi):

    B₀₀=b'', B₁₁=b'/t-4b/t², B₂₂=-t b', B₁₂=2b/t.

The meridional-angular entries are -2(b'/t-b/t²) sin(phi) and b' sin(phi). The sign of either off-diagonal entry is immaterial for σ₂. In particular the angular principal minor coefficient is -(b'-2b/t)². These expressions follow by taking the second angular derivative divided by squared radius and adding the radial derivative divided by radius for each Euclidean angular direction.

The condition σ₂=-1 holds at every phi at the same t. At sin²(phi)=1 it gives

    P' = 4(b'-b/t)²/(t P) + (b')²/Q.                   (2)

At cos²(phi)=1 it gives

    b''[(b'/t-4b/t²)Q - P b'] - P' (b'-2b/t)² = -P' (P/t) Q.  (3)

Equivalently, set x=b'/P, y=2b/(tP), R=tP/Q, L=tP'/P and J=t b''/P. Then (2)-(3) become

    L=(2x-y)²+R x²,
    J[(1-R)x-2y]=L[R(x-y)²-1].                       (4)

In (3) the coefficient of b'' is Q(b'/t-4b/t²) - P b', and the minor term is exactly -(b'-2b/t)². These identities use only C² regularity.

## 3. Endpoint jets and a regular scalar system

Since E is invariant under independent rotations, its restriction at z=0 has a'(0)=0 and a''(0)=alpha>0. The order-two angular mode has b(t)=beta t²+o(t²), b'(t)=2 beta t+o(t). From (2) at the endpoint, alpha²=4 beta². Choose the sign of F so beta=alpha/2>0. Thus b>0 near t=0. Define on the connected interval with b>0 starting at zero

    h=t b'/(2b)=x/y,  u=1/y²,  Z=R/u=4b²/(t P Q),
    W=(2h-1)²+R h²,  D₀=(R-1)h+2.

Use a dot for d/d(log t). Then h→1,u→1,R→0,Z→0 as t↓0. From (4), Q'=-tP', and the definitions, one obtains

    L=W/u,
    dot h = W[1-Z(h-1)²]/D₀ + h(1-2h),               (5)
    dot u = -2u(2h-1)+2W,
    dot R/R = 1+(1+R)L >0,
    dot Z/Z = 4h-1+(R-1)L.                           (6)

Equation (5) holds wherever D₀≠0; the other equations need no division by D₀. All variables are C¹ on b>0. The first three right-hand sides are a smooth autonomous system near h∈[1/2,1], u>0, R>0 (and near the initial limiting state h=u=1,R=0).

At the opposite endpoint use r=1/t and the homogeneous chart a(t)=t Atilde(r), b(t)=t Btilde(r). At r=0, even rotational invariance gives Atilde(r)=a_inf+(a_2/2)r²+o(r²), with a_inf,a_2>0. The order-one angular mode in w has Btilde(r)=b_inf r+o(r²), Btilde'(r)=b_inf+o(r), Btilde''(r)=o(1), by its odd parity and C² jets. Hence b(t)→b_inf is bounded, b'(t)=o(t⁻²), P→a_inf, Q=a_2/t+o(t⁻¹), P'=a_2/t³+o(t⁻³). Multiply (2) by t³ and pass to infinity:

    a_2=4 b_inf²/a_inf.

In particular b_inf is nonzero and, whenever b stays positive to infinity, Z→1, R→∞. This argument does not require C³ or analytic support.

## 4. First barrier: u≥(-h²+4h-1)/2

At h=1 the right-hand side of (5) is zero for every positive u,R. Local uniqueness of the regular system prevents crossing this invariant surface. If h≥1 on the positive component of b then b'/b≥2/t, so b cannot vanish at finite t and is unbounded, a contradiction. Thus the only possible route to a bounded b or a finite zero starts with h<1. It cannot change from h<1 to h>1, and its limit at zero is 1. There must be a first point with h=1/2, since if h>1/2 throughout then b'/b>1/t, which also prevents a finite zero and forces unbounded growth.

We show this first point is impossible. Throughout the preceding interval 1/2<h<1, put

    u₀(h)=(-h²+4h-1)/2, d=u-u₀(h).

On the surface d=0 substitute (5)-(6) into dot d. The result is

    dot d = R (R N_R(h)+N_0(h)) / [(h²-4h+1)((R-1)h+2)],

    N_R(h)=4h⁵-16h⁴+12h³-4h²,
    N_0(h)=11h⁵-54h⁴+86h³-70h²+27h-4.

Both polynomials are strictly negative on [1/2,1]. For h=(1+v)/(2+v), v≥0, multiply by (2+v)^5: the first becomes -4(v+1)²(v³+4v²+5v+3), the second -4v⁵-24v⁴-58v³-72v²-39v-9; the endpoint h=1 has negative values too. The denominator is strictly negative. Thus dot d>0 at d=0,R>0.

There is no entry difficulty at t=0: d→0 as log t→-∞. For the smooth expression dot d=G(u,h,R), ∂G/∂u=-2 at (u,h,R)=(1,1,0). By continuity, near the initial state, when d≤0 one has G(u,h,R)≥G(u₀(h),h,R)>0. A negative component cannot have begun at a finite zero, since there dot d>0; nor can it have extended to log t=-∞, since a strictly increasing negative function cannot have limit zero at its left end. Therefore d≥0 near zero, and the strict boundary derivative propagates this inequality until the first h=1/2. In particular

    u≥u₀(h)≥3/8 when 1/2≤h≤1.                       (7)

This argument includes amplitudes with nonanalytic or flat corrections to their initial quadratic jets.

## 5. Second barrier and contradiction

At a first crossing h=1/2, (5) has sign equal to that of 1-Z/4. Thus a crossing from above requires Z≥4. By (7), if R≤4/3 then Z=R/u≤32/9<4. Consequently the putative first crossing has R>4/3 and Z≥4.

For R>4/3 the boundary Z=4 is strictly forward-repelling toward Z>4, even without any restriction on h. Indeed at Z=4, multiply the last equation of (6) by R. Since L=(Z/R)W,

    R dot Z/Z = 4(R-1)(R+4)h²+(16-12R)h+3R-4.

The leading coefficient is positive and its discriminant is -16 R²(3R-4)<0. It is therefore positive for all real h. R is strictly increasing by (6). Hence after the putative first crossing, Z can never drop below 4 while b stays positive. It cannot reach a finite zero of b (Z would tend to zero since P,Q>0 at finite t), and at infinity the endpoint computation in §3 gives Z→1. Contradiction.

This eliminates the only nontrivial Fourier mode and proves the theorem.

## 6. Reproduction, scope and next frontier

[Lean source](../sims/TorusRigidity35.lean) checks six integer polynomial identities, including the angular minor, the two barrier numerator transformations and the discriminant. Lean 4.36.0-rc2 with --error=hasSorry passed all six named declarations (only propext, Classical.choice, Quot.sound). The analytic Hessian calculation, endpoint jets, uniqueness and scalar comparison arguments are proved above, not end-to-end kernel-formalized.

This is a non-spectral four-dimensional rigidity subclass, allowing arbitrary radial amplitudes and even gauges. It was independently derived after the concurrent A106 spectral rank-three theorem and does not rely on that result. Exploratory numerical ODE shooting led to the barrier, but no numerical approximation enters the proof. A bounded current literature query found prior saddle/hedgehog and fixed-polynomial results, not this exact radial-profile class; independent priority review remains pending. General smooth hyperplane rigidity, even for this torus-invariant even gauge but multiple odd modes or a varying angular phase, is still open. No original-solution count change.
