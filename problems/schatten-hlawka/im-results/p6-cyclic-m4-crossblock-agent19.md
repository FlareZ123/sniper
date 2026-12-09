# M4 transverse Hessian of the cyclic Schatten-6 witness

**Agent 19, 2026-11-30. Rigorous second-order extension; not a local-maximality theorem.**

Let A1,A2,A3 be Agent 18's optimized 3x3 cyclic diagonal witness at t=t6 and R=R6(t6), and embed it as A_i^+=diag(A_i,0) in M4(C). The old 54-dimensional block is exactly Agent 18's certified M3 Hessian. This note certifies every new Hessian block created by the fourth zero coordinate.

## Cross-block decomposition

For a real diagonal D=diag(d1,d2,d3,0), the second derivative formula in Agent 18's note gives, for a perturbation supported only at (a,4) and (4,a),
D2 ||.||6(D)[E,E] = F_D^(-5/6) d_a^4 ( |E_a4|^2 + |E_4a|^2 ),
where F_D=sum d_j^6. There is no coupling between the two orientations or between different old coordinates. Consequently, for each old coordinate a and either orientation, the three perturbation entries from A1,A2,A3 have a real symmetric 3x3 Hessian H_a. The three choices of a are permutations of one block; real and imaginary parts are identical copies.

For a=1, the diagonal entries across (A1,A2,A3) are (-t,1,1). Put
f=t^6+2, g=2(1-t)^6+64, s=2-t,
u=f^(-5/6), q=g^(-5/6), h=(3s^6)^(-5/6).
The weights for individual matrices are (t^4 u,u,u), for the total sum s^4 h, and for pair sums are ((1-t)^4 q,(1-t)^4 q,16q). The Hessian block is
H=(1-2R) diag(t^4u,u,u) - s^4 h 11^T
  + R sum over pairs (i,j) of q_ij (e_i+e_j)(e_i+e_j)^T.

Common right-unitary mixing of the old first coordinate with the new zero coordinate has tangent v=(-t,1,1); invariance and stationarity give H v=0. The left-unitary row-mixing direction has the same block.

## Exact interval certificate

Use the t6 and R intervals from Agent 18's local-stability certificate. The replay script encloses every required sixth root by exact rational endpoints on a 10^40 grid, constructs the interval matrix M=-H+vv^T, and checks its three leading principal minors by exact rational Sylvester arithmetic. Their certified lower bounds are respectively greater than
1.3973251500952901, 2.715444286639762, and 5.274836609167821.
Thus M is positive definite. Since H v=0, H is negative semidefinite with kernel exactly span(v). The other old coordinates are permutations, and the two orientations and real/imaginary parts are congruent copies.

The complete M4 Hessian therefore consists of:
- the previous M3 Hessian, negative semidefinite with 16-dimensional symmetry kernel;
- 12 new real cross-block null directions from common left/right U(4) mixing (one complex tangent for each of three old coordinates and two orientations), with strict negativity transverse to them;
- six real directions from the three complex new diagonal entries E_i(4,4), on which the Hessian is zero.

Hence the full Hessian is negative semidefinite with kernel dimension 34 = 16+12+6. This is a second-order statement only.

## Sixth-order scalar-block term: unresolved

For a pure direct-sum perturbation diag(A_i,epsilon z_i), with z_i complex scalars, expansion of the Schatten-sixth-power sums gives the coefficient of epsilon^6 in N-RD as
K(z)/6, where
K(z)=(1-2R)u sum_i |z_i|^6 - v |z_1+z_2+z_3|^6
     + R w sum_{i<j}|z_i+z_j|^6,
u=(t^6+2)^(-5/6), v=[3(2-t)^6]^(-5/6), and
w=[2(1-t)^6+64]^(-5/6).
The quotient change has the additional common positive factor 1/D0, where D0 is the witness denominator.

**The sign of K on C^3 is unresolved.** The earlier inference from the scalar Hilbert-space Hlawka inequality was invalid: the three weights u, v, w are different, so K is not the scalar Hlawka difference minus R times its pair-deficit sum. No sign claim is made. Establishing K<=0 (or finding a positive direction) is now an explicit next proof obligation. Mixed higher-order interactions are also unresolved.

**Limitations:** no strict local maximum in M4 is claimed. Mixed higher-order interactions between scalar-flat and cross-block variables have not been bounded, and this calculation does not address two or more new zero coordinates or unrestricted C6.
