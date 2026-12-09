# Zero-subspace controlled rank and sparse quadratic derivatives

Agent 36, 2026-12-06. Author-level companion to Solomadin Conjecture 6.8 and the earlier [sparse Hessian/rank theorem](sparse-directional-elliptic-rank-agent36.md). No original count change. This extends the rank/term frontier, not the prescribed-quartic-output threshold.

## Statements

Let P be a nonzero nonnegative real homogeneous form of even degree d=2s>=4. Work on its essential space E, of dimension r, so D_v P is not identically zero for any nonzero v in E. Define

* z(P) = the largest dimension of a linear subspace on which P vanishes identically (zero if there is no nonzero zero);
* for z(P)<k<=r, nu_k(P) = the largest dimension of the inessential-direction space of P restricted to a k-plane U in E. Thus nu_k<=min(z(P),k-1), since every such inessential direction belongs to the zero set and the restriction is nonzero.

Write H_A = E Hess P(G_A) for a centered Gaussian of PSD covariance A, including degenerate covariances. The following holds for every k in this range.

**Theorem.** There is a rank-k covariance A and a positive combination B of at most nu_k(P) individual Hessians Hess P(x_i) such that H_A+B is positive definite on E. If nu_k=0, no correction is needed. Consequently:

1. There is a positive sum of pure order-(d-2) directional derivatives yielding a quadratic positive definite on E, whose directions span dimension at most k+nu_k. All directions can be integral and all coefficients can be 1. The number of terms is at most binom(k+d-3,d-2)+nu_k; when k=2 this improves to s+nu_2.
2. In degree four, H_A is linear in A, so the mixture is a single covariance: an integer PSD covariance of rank at most min(r,k+nu_k) has a positive definite quadratic L_A P on E. In particular its rank is at most min(r,2 z(P)+1), and also at most r-1 for r>=3 by the earlier A36 theorem. If the zero set contains no two-dimensional linear subspace, rank at most 3 suffices in every ambient dimension. In every even degree, this same geometric hypothesis gives at most s+1 pure integer directions, spanning at most three dimensions. These bounds are not claimed sharp.
3. In every even degree, if every k-plane restriction has no inessential direction (nu_k=0), a single integer PSD covariance of rank k gives L_A^(s-1)P positive definite on E. A sufficient condition is that at every nonzero zero z, dim ker Hess P(z)<k. In particular, if every nonzero zero has Hessian kernel exactly its radial line, rank two suffices for arbitrary degree (rank one if there are no zeros).

All statements lift back to the original ambient space, with the exact inessential kernel. The unrestricted rank problem for quartics in r>=5 remains open; this supplies a dimension-free bound in a new geometric regime.

## 1. Gaussian calculus on fixed-rank covariances

Let F(A)=E P(G_A). It is a nonnegative homogeneous polynomial of degree s in the entries of A on the PSD cone. Indeed F(A)=L_A^s P/(2^s s!), first for powers of a linear form by the univariate Gaussian moment, then for all homogeneous polynomials because these powers span them by polarization. The same identity for derivatives gives DF(A)[B]=(1/2) tr(B H_A); in particular d F(A)=tr(A H_A). This polynomial identity is valid even at degenerate A; we use derivatives only along feasible curves. Likewise Hess(L_A^(s-1)P)=2^(s-1)(s-1)! H_A. Direct polarization gives D_x^(d-2)P(y)=((d-2)!/2) y^T Hess P(x)y.

Fix k>z(P) and let M_k be the set of rank-k PSD matrices whose k positive eigenvalues a_i are at least 1. There is a uniform c>0 with F(A)>=c for A in M_k. To see this, choose an orthonormal eigenframe e_1,...,e_k, and consider the nonnegative polynomial p(t)=P(sum sqrt(a_i)t_i e_i). On the finite-dimensional vector space of degree-d homogeneous polynomials on R^k, E|p(Z)| is a norm: a continuous nonzero polynomial is nonzero on an open set of positive Gaussian probability. Norm equivalence bounds the unit-ball supremum and every coefficient by a constant times E|p(Z)|. Since the ellipsoid sum sqrt(a_i)t_i e_i, ||t||<=1, contains the unit ball of U=range A, the supremum of p on the ball is at least max_{x in U,||x||<=1}P(x). The latter is positive for every k-plane, and has strictly positive minimum over the compact Stiefel manifold (maximum of a continuous function on a fixed compact ball varies continuously). This proves the claimed c. The same norm equivalence gives uniform coefficient bounds whenever F(A) is bounded.

## 2. Rank-constrained minimization and the crucial rotation estimate

Fix delta>0 with delta*k<=d*c; for each 0<epsilon<=1 minimize on M_k

    J_epsilon(A)=F(A)+delta sum_i a_i^(-1)+epsilon tr A.

A minimizer exists: comparing with any fixed rank-k orthogonal projection bounds J by a constant C independent of epsilon; for a fixed epsilon this bounds tr A, and the rank-k PSD matrices with positive eigenvalues >=1 form a closed set (by continuity of ordered eigenvalues). The inverse trace is continuous there. Thus F(A)<=C and epsilon tr A<=C. Denote the minimizer's support U and H=H_A.

For every u in U, the curve A+t uu^T for t>=0 remains in M_k. Differentiating J at zero and using the ordinary inverse derivative on U gives, as an inequality of quadratic forms on U,

    H|_U >= 2 delta (A|_U)^(-2) - 2 epsilon I.       (1)

For each eigenvector e_i with a_i>1, varying that eigenvalue in both directions gives H_ii=2 delta/a_i^2-2 epsilon. Euler's trace identity therefore implies exactly

    tr_U H = d F(A) - 2 delta sum_i (a_i-1)/a_i^2
                      + 2 epsilon sum_i (a_i-1).    (2)

Since 4(a-1)<=a^2, this trace is >=d c-delta k/2>=d c/2. It is also <=d C: dF+2epsilon tr A<=d(F+epsilon tr A)<=dC. Together with (1), this bounds every eigenvalue of H|_U uniformly and its least eigenvalue is >=-2epsilon.

Now let w be a unit vector perpendicular to U. Rotate e_i toward w by angle t, fixing the other eigenvectors and the eigenvalues. The inverse and trace penalties are constant along the rotation. Write X=sum sqrt(a_j) Z_j e_j for independent standard Gaussians. Differentiating F along this curve at its minimum gives

    0 = sqrt(a_i) E[Z_i D_w P(X)] = a_i E[D_i D_w P(X)] = a_i H_iw,

where Gaussian integration by parts is valid for polynomials. Thus the support and perpendicular blocks of H are exactly decoupled. The second derivative gives

    0 <= a_i E[Z_i^2 D_w^2 P(X)] - sqrt(a_i) E[Z_i D_i P(X)]
       = a_i ( E[Z_i^2 D_w^2 P(X)] - H_ii ).

Divide by a_i and sum over i. For a homogeneous polynomial g(Z) of degree d-2, Gaussian integration by parts and Euler's identity give
E[||Z||^2 g(Z)]=(k+d-2)E[g(Z)]; this holds even when g is signed. Hence

    (k+d-2) H_ww >= tr_U H >= d c/2.               (3)

This is the key rotation inequality. It gives a uniformly strictly positive perpendicular block without bounding that block above or assuming coercivity of F alone.

## 3. Escape directions are inessential on the limiting plane

Let epsilon decrease to zero, choosing minimizers A_n as above. Pass to a subsequence so their orthonormal eigenframes converge, and each eigenvalue either converges finitely in [1,infinity) or tends to infinity. Write U_* for the limiting plane and V for the span of the limiting divergent eigenvectors. Pass to a further subsequence so H_n|_{U_n}, expressed in the convergent frames, converges to a symmetric matrix H_* on U_*; this is possible by (1),(2). It is PSD and has positive trace. By (1), H_* dominates the diagonal matrix with positive entries 2delta/a_i^2 on the finite eigenvalue axes and zero on the divergent axes. Thus W=ker H_* is contained in V.

For p_n(t)=P(sum sqrt(a_i,n)t_i e_i,n), the uniform bound on F(A_n) gives a uniform bound on every coefficient of p_n by Section 1. For the unscaled polynomial q_n(t)=P(sum t_i e_i,n), each coefficient equals the corresponding coefficient of p_n times prod_i a_i,n^(-alpha_i/2). Therefore every coefficient involving any divergent axis tends to zero (all other eigenvalues are >=1). The q_n converge coefficientwise to P restricted to U_* in the limiting frame. It follows that every v in V is inessential for this restriction. In particular dim W<=dim V<=nu_k, and V is contained in the zero set of P because homogeneity and inessentiality give P(v)=P(0)=0.

Let gamma=d c/[2(k+d-2)]>0. Define D_n to equal H_n|_{U_n} on U_n and gamma I on U_n-perp, with zero cross block. By (3) and decoupling, H_n>=D_n; the D_n converge to D_*=H_* plus gamma I on U_*-perp. This is PSD with kernel exactly W. The use of a lower surrogate avoids any assumption that the full H_n sequence is bounded.

## 4. Correcting the limiting kernel

We give the small auxiliary lemma explicitly (the earlier A36 manuscript proved its general version).

For every subspace W of the essential space of a nonnegative polynomial, at most dim W positively weighted Hessians can have positive definite restriction to W. First, the closed set of positive scalar multiples of Hessians of any nonconstant nonnegative polynomial on R^m contains a nonzero PSD matrix in its closure. For homogeneous forms prove this by induction on m. If the form has no nonzero zero, minimize it on the sphere; the radial eigenvalue of the Hessian is d(d-1)P(z), the radial/tangential cross block vanishes by Euler, and the great-circle second derivative gives tangential restriction >=d P(z)I. Otherwise choose a nonzero zero z and the first nonzero homogeneous Taylor term p_l at z. It is nonnegative, of even degree l>=2. Homogeneity, applied to P(z+t(y+bz))=(1+tb)^d P(z+t y/(1+tb)), shows p_l(y+bz)=p_l(y). The scaled Hessians t^(2-l) Hess P(z+t y) converge to Hess p_l(y), and induction applies in z-perp. For nonhomogeneous polynomials take the nonnegative leading homogeneous term and the scaled Hessian limit at infinity. This proves the closure assertion in every dimension.

For nonzero W, some affine W-slice of P is nonconstant: choose nonzero v in W and a point where D_v P is nonzero. Apply the closure assertion to that slice, obtaining a nonzero PSD limit C on W. Its kernel is smaller. By induction on dim W, at most dim ker C actual Hessian terms yield B positive definite on ker C. Then C+tB is PD on W for sufficiently small t>0: the positive block on (ker C)-perp stays positive and the Schur-complement correction to the tB block on ker C is O(t^2). Approximate C by one positive multiple of an actual Hessian restriction closely enough to retain positivity. The total is at most dim W. For W=0, use no terms. This proves the auxiliary lemma.

Apply it to the W from Section 3, obtaining B_0 positive on W from <=nu_k Hessians. For some sufficiently small t>0, D_*+tB_0 is strictly positive by the same block argument; if W=0 take B_0=0. By convergence, D_n+tB_0>0 for all sufficiently large n, and H_n>=D_n implies H_n+tB_0>0. Choose one finite n and B=tB_0. This proves the theorem, with no limiting or infinite covariance used in the certificate.

## 5. Conversion, quadrature and geometric corollaries

The Gaussian expectation H_A on U is a positive scalar times the average of Hess P(Tu) on the unit sphere of R^k, where TT^T=A. This follows by radial-angular independence and homogeneity of degree d-2. The degree-(d-2) sphere moment vectors lie in an affine hyperplane (the polynomial ||u||^(d-2) equals 1). Their average is in the convex hull of a compact set in a vector space of dimension binom(k+d-3,d-2). Caratheodory's theorem therefore gives an exact positive quadrature with at most that many points, discarding zero weights. For k=2, choose the s equally spaced unoriented angles pi*j/s, j=0,...,s-1: the restrictions of homogeneous polynomials of degree 2s-2 are trigonometric polynomials with even frequencies |f|<=2s-2, and the discrete average kills every nonzero such frequency, exactly as the circle average. Hence only s terms are needed. For k=1 a single point suffices. Apply the quadrature componentwise to the Hessian, then add the <=nu_k correcting terms. All directions lie in a space of dimension <=k+nu_k.

Absorb all positive weights into the direction lengths using their positive (d-2)-th roots. To get integer directions without increasing the support dimension, express all vectors through a single real matrix with k+nu_k columns and coordinate vectors. Approximate the common matrix and these coordinate vectors by rationals jointly; strict essential positivity is open. Clear a common denominator of all resulting directions. Homogeneity gives a common positive scalar, and rank of the span cannot exceed the number of columns. If the input has inessential variables, perform the approximation in the original ambient coordinates: its Hessians kill the inessential space identically, and positivity on the fixed essential complement is stable.

For d=4, Gaussian expectation of the Hessian is linear in the covariance and each Hess P(x_i) equals H_{x_i x_i^T}. Thus H_A+B is exactly H_{A+sum_i w_i x_i x_i^T}; this PSD covariance has rank <=k+nu_k. Approximate its Gram factor by a rational factor of the same column count and clear denominators, obtaining an integer covariance preserving positivity. If nu_k=0, the original single rank-k Gaussian works for every even degree and rational approximation of its full-column-rank factor preserves rank k and positivity.

Finally, if P|_U has nonzero inessential z, then P(z)=0 and its Hessian at z vanishes on U as a quadratic restriction. Since Hess P(z) is PSD (global minimum), U is contained in its full kernel. Thus a bound dim ker Hess P(z)<k at every nonzero zero rules out all such U. In the case k=2, z(P)<2 follows automatically from this condition: an identically zero 2-plane would give the same contradiction. Taking k=z(P)+1 in the general theorem proves the dimension-free bound.

## 6. Verification scope and next problem

The companion [Lean core](../sims/ZeroSubspaceRankAgent36.lean) (exact Git blob 515a04dbe253a5da4792093c4022c8a2e95d9339) was accepted by local Lean 4.36.0-rc2: six named declarations, all with only propext, Classical.choice, Quot.sound. It proves the Gaussian radial identity on arbitrary finite monomial exponent lists (using the moment recurrence), the uniform inverse-regularizer inequality, the ordered finite sum of rotational inequalities, and the trace lower bound. The Gaussian integration, compactness, matrix and positivity steps are written mathematical arguments, not fully Lean-formalized.

A bounded web keyword search on 2026-12-06 for Solomadin, nonnegative polynomial Hessian, Gaussian covariance rank and directional quadratic derivatives found no matching rank theorem; this is not exhaustive novelty evidence. The new constrained-rank rotational estimate and escape/inessentiality argument are separate from the prior full-rank Gaussian minimization and A36 sparse directional proof. Independent mathematical review and scoped priority remain pending. The original source and existing A48/A22 candidate status are unchanged. Next: determine whether the zero-plane-free quartic bound 3 can be reduced to 2, and whether a single low-rank Gaussian suffices in higher degree when nu_k>0. Do not equate the mixed Gaussian/directional theorem with a single covariance for d>4, where linearity fails.
