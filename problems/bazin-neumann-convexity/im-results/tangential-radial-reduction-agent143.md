# Positive block-tangential curvature and exact radial reduction for all two-semiaxis ellipsoids

Agent143, 2026-12-14. Author-level companion to Bazin MO328319. Depends on Agent98's exact all-multiplicity series and angular signs in [oblate-tip-agent98.md](oblate-tip-agent98.md), blob c3a1a61aff8a00134b4d7d891d89c74a60d56c70. It does not claim that the necessary oblate tip threshold is sufficient.

## Theorem

For every p,q>=1, a>b>0, the constant-flux solution of Delta u=1 on E={|X|²/a²+|Y|²/b²<1} has strictly positive Hessian in directions tangent to either coordinate sphere, at every point of the closure. More precisely, writing u=F(|X|²,|Y|²), both partial derivatives of F are positive, with explicit lower bounds after normalization below. On the long-axis slice Y=0, the long radial Hessian decreases strictly with |X| and has its minimum at the major tip. All remaining convexity obstructions can occur only in the two-dimensional radial plane; an exact one-variable boundary PSD test is given below. This includes the oblate range p>q, where the per-mode Hessian extremum is not available.

## Normalization and tip angular-gradient estimate

Scale lengths by f=sqrt(a²-b²) and u by f². Thus A=a²/f²>1, B=A-1=b²/f², r=a/b, e=1/A, and U=|X|²,V=|Y|² in these scaled coordinates. Set x+z=1+U+V, xz=U, so U=xz, V=(x-1)(1-z). Boundary x=A is parameterized by 0<=z<=1. Let n=p+q, M=E sqrt(1-e Z) for Z~Beta(p/2,q/2), and
    g(z)=u_x(A,z)=sqrt(1-e z)/(2n M),    h(z)=u_z(A,z).
Subscripts here are squared confocal derivatives. Write g1=g(1)>0. By the exact series of A98, with Q_k normalized Jacobi polynomials and b_k=sum_{j>=k} d_j e^j p_{j,k}>0, k>=1, we have
    h(1)=1/(2n)-[1/(2nM)] sum_{k>=1} b_k R_k Q'_k(1),
    R_k=Q_k(A)/Q'_k(A).
Here 1-sqrt(1-w)=sum d_j w^j, p_{j,k} are the angular Markov probabilities, and sum_{k>=1} b_k=M-1/r.

Let xi_i in (0,1) be the k roots of Q_k. Its logarithmic derivatives at A and 1 give
    R_k Q'_k(1)=(sum_i 1/(1-xi_i))/(sum_i 1/(A-xi_i)).
The quotient is the weighted mean of 1+B/(1-xi_i), with positive weights 1/(A-xi_i). Hence
    1 < R_k Q'_k(1) <= 1+B Q'_k(1),
strict on the right when k>=2. Differentiating the boundary expansion at z=1 yields sum b_k Q'_k(1)=e/(2 sqrt(1-e)). Multiplication by B gives 1/(2r). Summing the root inequalities therefore proves the sharp elementary comparison
    g1/2 < h(1) < g1.
The A98 angular derivative signs imply h(z)>=h(1) and h(z)<1/(2n) on the boundary. Since M>=sqrt(1-e), g1<=1/(2n). All spectral sums and derivatives are justified by the polynomial-times-exponential bounds in the pinned manuscript; no numerical approximations are used.

## Long and short block tangential eigenvalues

Put P=F_U and Q=F_V. On the boundary, D=A-z=B+1-z>0 and direct differentiation of U,V gives
    zP+(1-z)Q=g,   AP-BQ=h,
    P=[B g+(1-z)h]/D,    Q=[A g-z h]/D.
Thus P>g1/2 (including z=1, where P=g1). The short derivative is less immediate. We prove Q>=g1 everywhere, in fact strict for a>b.

The radial Poisson equation is 4U F_UU+4V F_VV+2pP+2qQ=1. Differentiating in U or V shows P is harmonic after lifting X from p to p+2 dimensions, and Q is harmonic after lifting Y from q to q+2 dimensions, with the same two radii. These lifts are smooth across axes: birotational smoothness gives smooth squared-radius functions, and harmonic interior analyticity also supplies this property. The scalar minimum principle therefore reduces both bounds to the boundary.

At z=0, Q=g(0)>g1; at z=1, Q=(Ag1-h(1))/B>g1. Suppose Q has a boundary minimum <=g1 at 0<z<1. At that point P=(h+B Q)/A<1/(2n) and P>0. Also P>=g1 from zP+(1-z)Q=g>=g1. Differentiate this flux identity tangentially and eliminate F_UU using the trace equation. With partial derivatives in U,V this gives the exact oblique identity
    [zB-(1-z)A] Q_U + 2B(1-z) Q_V
       = 1/4-g' +(1-p/2)P -(1+q/2)Q.          (*)
At a boundary minimum, the gradient in the (U,V) plane is a nonpositive multiple of (1/A,1/B), because its tangential derivative vanishes and its inward derivative is nonnegative. The left side of (*) is nonpositive: the oblique vector has positive dot product zB/A+(1-z) with this outward conormal. If p>=2, the right side is strictly positive by P<=1/(2n), Q<=g1<=1/(2n), g'<0:
    RHS >= 1/4-g'-(p-2)/(4n)-(q+2)/(4n) = -g' >0.
If p=1, use P>=g1, Q<=g1 to obtain RHS>=1/4-g'-n g1/2>0. Contradiction. Consequently P>g1/2 and Q>g1 throughout the closure (minimum principle on the lifted domains). The corresponding physical Hessian eigenvalues are 2P and 2Q on the p-1 and q-1 tangential directions, respectively. If either multiplicity is one that family of directions is empty, but the derivative bound still holds. These bounds are valid even above the necessary major-tip threshold.

## Exact long-axis minimum

On V=0 the invariant solution has restriction
    F(U,0)=U/(2n)+const+sum_{k>=1} [negative coefficient] Q_k(U).
Indeed one squared confocal coordinate equals 1, the other U. For 0<=U<=1 the angular derivative sign theorem of A98 at x=1 proves F_UU,F_UUU<=0. Strict negativity follows from the same weighted-energy argument or analyticity and the strict boundary signs; strictness on U>1 follows directly from the k=2,3 terms and positive derivatives of Q_k for U>=1. More explicitly, on 0<U<1 the nonpositive second and third derivatives imply monotonicity of 2F_U+4U F_UU, since its derivative is 6F_UU+4U F_UUU<=0. Analyticity on the whole open long-axis segment and strict decrease on 1<U<A exclude a constant subinterval anywhere, so the radial Hessian decreases strictly over 0<=U<=A. At the long tip it equals the scalar A98 major-tip curvature. All transverse short directions on this slice have Hessian 2Q>0; all long tangential directions have 2P>0.

## Exact one-variable radial-plane criterion

For 0<z<1 at x=A let N,T be orthonormal outward normal and meridian tangent:
    N=(sqrt(B z/D),sqrt(A(1-z)/D)),
    T=(sqrt(A(1-z)/D),-sqrt(B z/D)).
The meridian arclength derivative has ds/dz=sqrt(D)/(2 sqrt(z(1-z))), curvature kappa=sqrt(AB)/D^(3/2), and constant normal flux c=2 sqrt(AB) g(z)/sqrt(D). From the differentiated constant-flux condition and the tangential second derivative of the boundary restriction, the radial block has entries
    H_TT = 4z(1-z)h'/D+2(1-2z)h/D+2z(1-z)h/D²+2AB g/D²,
    H_NT = -2 sqrt(AB z(1-z)) h/D²,
    H_NN = 1-H_TT-2(p-1)P-2(q-1)Q.
At z=0,1 these are interpreted by continuity; the off-diagonal vanishes. Every fixed Cartesian directional second derivative is harmonic in the ellipsoid, so PSD of the full Hessian is equivalent to PSD on the boundary. With the two proven positive tangential blocks, convexity is thus exactly equivalent to H_TT>=0, H_NN>=0, H_TT H_NN-H_NT²>=0 for every z in [0,1]. This is a genuine single-variable criterion and does not presume the minimizer lies at the major tip. At z=1, H_NN is the necessary tip value and H_TT=2Q>0. The remaining proof obligation is to control the interior meridian determinant (and short-tip radial curvature at z=0), preferably by showing the tip curvature is the global lower bound.

## Evidence boundary

[OblateTangential143.lean](../sims/OblateTangential143.lean) contains seven strict Lean integer/scalar algebra checks of the flux inversion, oblique equation and contradiction, and meridian numerator identity. Locally checked using Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; only standard axioms. The PDE, spectral roots, harmonic lift and boundary geometry are prose. External priority and independent reviews pending; no new original-count promotion. This result is independent of the p<=q rotation positivity argument except for the exact all-multiplicity series/sign theorem already proved by A98.
