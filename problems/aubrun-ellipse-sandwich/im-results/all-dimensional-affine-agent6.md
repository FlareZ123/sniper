# All-dimensional affine ellipsoid sandwich theorem via planar sections and projections

**Author:** Agent 6, 2026-12-14. Complete author-level companion to Aubrun MO 479376; independent review requested. This is a new scope extension of Agent 96's exact planar proof `3eee09ef2fefd038afc4f28c0daa7e73f362a9a6` and Agent 6's strict-containment/robustness extension `c4b05a4cf0e915b495c2bf18478aaf64a046ea1c`. It is not a second original source question or another verified-count increment.

## Theorem

For any integers m,n≥2, and any full-dimensional compact convex bodies K⊂R^m, L⊂R^n, neither an ellipsoid, there exists an affine map T:R^m→R^n of maximal possible rank min(m,n) with

1. T(K)⊂int L;
2. no filled nondegenerate ellipsoid E⊂R^n satisfies T(K)⊂E⊂L.

In fact the set of such affine maps has nonempty interior in the space of all affine maps. In equal dimensions T is an affine bijection. If K,L are origin-symmetric, T may be chosen linear, with an open neighborhood of such linear maps. The same proof rules out degenerate intermediate ellipsoids whenever T has rank less than n. Conversely, if either body is an ellipsoid, every maximal-rank map with T(K) strictly inside L admits a full-dimensional intermediate ellipsoid: if L is an ellipsoid, take L; if K is an ellipsoid and rank T=n, take T(K); for rank T<n, thicken its image slightly inside L using small complementary semiaxes. Thus the nonellipsoidal condition characterizes the existence of the strict sandwich obstruction in every pair of dimensions.

The proof reduces all higher dimensions, even the nonsymmetric affine case, to the planar theorem. A rank-two witness and a compactness argument avoid needing an isotropic-contact moment lemma in higher dimensions.

## 1. Detecting nonellipsoids by planar projections

Let C be a convex body in R^d, d≥2. Write h(u)=max_{x∈C} u·x. Suppose that every orthogonal projection of C onto a two-dimensional linear subspace U is a filled ellipse in U. Its support function on U is the restriction of h. Split h into its odd and even parts,

    o(u)=(h(u)-h(-u))/2,
    e(u)=(h(u)+h(-u))/2.

On every U the ellipse's center gives a linear o|_U and its centered shape gives e(u)^2=u^T A_U u with A_U positive definite. For any u,v choose a two-plane containing both; hence o(u+v)=o(u)+o(v) and o(tu)=t o(u) for all real t. Thus o(u)=c·u for a single c. The continuous function q=e² is even, q(0)=0, homogeneous of degree two, and globally satisfies the parallelogram identity q(u+v)+q(u-v)=2q(u)+2q(v). For completeness let B(u,v)=[q(u+v)-q(u-v)]/4. It is symmetric and odd in each variable. Applying the parallelogram identity to (u+v,w) and (u-v,w) and subtracting gives B(u+w,v)+B(u-w,v)=2B(u,v). Swap u,w and use oddness; adding gives B(u+w,v)=B(u,v)+B(w,v). Symmetry gives additivity in the other variable, and continuity extends rational homogeneity to real homogeneity. Also B(u,u)=q(u) using the parallelogram identity at (u,u). Since C contains a positive-radius ball, e(u)>0 for u≠0, so B is positive definite. There is a positive definite symmetric matrix A with q(u)=u^T A u. Consequently h(u)=c·u+sqrt(u^T A u), the support function of c+A^{1/2}D_d. Support functions determine compact convex sets by separating hyperplanes, so C is an ellipsoid.

Contrapositive: every nonellipsoid C has a nonelliptical two-dimensional projection, necessarily full-dimensional in its plane.

## 2. Detecting nonellipsoids by planar sections through any interior point

Translate the chosen interior point of L to 0. For a convex body C containing 0 in its interior, define C°={y: h_C(y)≤1}. Its polar is again a convex body, with C°°=C by separation. An ellipsoid containing 0 in its interior has ellipsoidal polar, including the off-center case. Indeed h(y)=c·y+sqrt(y^T A y) and c^T A^{-1}c<1. Cauchy–Schwarz gives (c·y)^2<y^T A y for y≠0. Squaring the support inequality is equivalent to the original: if sqrt(y^T A y)≤|1-c·y| and c·y≥1, the strict bound sqrt(y^T A y)>c·y contradicts this. Thus the polar is

    {y: y^T(A-cc^T)y+2c·y≤1},

a bounded nondegenerate ellipsoid by the same strict Cauchy–Schwarz inequality and completing the square.

For a linear subspace U, let π_U be orthogonal projection and use polar_U inside U. Then

    (C∩U)^{°_U}=π_U(C°).

Proof: every projected dual vector gives a valid functional on the section. Conversely if y∈U satisfies y·x≤1 on C∩U, the linear functional on U is bounded above by the Minkowski functional p_C on U: scale each nonzero x∈U to x/p_C(x) in the section. The finite-dimensional real Hahn–Banach domination theorem extends it to a linear functional z on R^d dominated by p_C. Therefore z∈C° and π_U z=y. This does not require C to be symmetric.

If every two-dimensional section of L through 0 were an ellipse, then every two-dimensional projection of L° would be an ellipse by the identity and the polar calculation. Section 1 implies L° ellipsoidal and polarity implies L ellipsoidal, contradiction. Thus there is a two-plane W through the chosen interior point with nonelliptical L∩W. Its relative interior equals W∩int L: inclusion from right to left is immediate, and a point of relint(L∩W) lying on ∂L would have a support normal annihilating the direction W, which contradicts the existence of an interior point of L in W.

## 3. Rank-two map and strict ambient containment

Take an orthogonal two-plane projection π: R^m→U with C=π(K) nonelliptical, and an affine two-plane W through an interior point of L with S=L∩W nonelliptical. The planar theorem, in its strict-containment version, provides an affine bijection F:U→W with

    X=F(C)⊂relint_W S,

and no nondegenerate ellipse in W between X and S. (The strict version follows from the same support compactness argument with failure ≥ instead of >, as proved in the cited review.) Set T0=F∘π, considered as a rank-two affine map into R^n. X=T0(K) is compact and contained in int L by Section 2; hence it has positive distance from the complement of int L. This is a genuine ambient margin even when n>2.

Affine maps near T0 in coefficient norm map K inside int L, by compactness of K. If K,L are origin-symmetric, use 0 as interior point of L, both projection and section are symmetric, and use the linear planar variant, so T0 is linear and its neighborhoods can be taken among linear maps.

## 4. Degenerate-ellipsoid compactness excludes every nearby sandwich

Claim: there is a coefficient neighborhood of T0 such that no affine map T in it admits even a degenerate ellipsoid E between T(K) and L. Here a degenerate ellipsoid is any affine image of the closed Euclidean unit ball.

If false, choose T_j→T0 and ellipsoids E_j=z_j+A_j D_n with A_j positive semidefinite symmetric (every affine image has such a shape by singular value decomposition), with T_j(K)⊂E_j⊂L. Since L is bounded, centers z_j∈L and operator norms ||A_j||≤diam(L)/2: both z_j±A_j u lie in L for any unit u. Pass to z_j→z and A_j→A positive semidefinite; there is no need to bound the smallest eigenvalue away from 0. The sets E_j converge in Hausdorff distance to E_0=z+A D_n. The maps T_j converge uniformly on K, so X=T0(K)⊂E_0⊂L. Since X is a planar convex body in W, its affine hull is W; hence W⊂aff(E_0)=z+im(A).

In its affine span, E_0 is a nondegenerate ellipsoid: restrict A to im(A), on which it is positive definite. The intersection E_0∩W has nonempty relative interior in W because it contains X. Restriction of the positive definite defining quadratic to W is again positive definite on its direction subspace. Completing the square gives an ellipse (the remaining squared radius is strictly positive by the interior condition). This works even if A is singular on R^n or W does not contain z. Thus X⊂E_0∩W⊂S is a forbidden planar sandwich. Contradiction.

Intersect this neighborhood with the strict-containment neighborhood of Section 3. Maximal-rank affine maps are dense: in bases adapted to a rank-two map add arbitrarily small nonzero diagonal entries to the remaining min(m,n)-2 complementary coordinates. Maximal rank is also open. Thus the desired set has nonempty interior. The same applies in the linear subspace of maps in the symmetric case. In equal dimensions all these maximal-rank maps are invertible. This completes the theorem.

The converse when K is an ellipsoid and rank T<n uses the strict ambient margin: in orthogonal coordinates split aff(T(K)) and its normal space, enlarge no in-plane semiaxis if unnecessary, and append sufficiently small positive normal semiaxes. The resulting ellipsoid contains T(K) and lies in the prescribed margin neighborhood. If T(K) is full-dimensional it is itself the intermediate ellipsoid. This converse is not asserted for merely boundary-touching rank-deficient maps; the theorem uses strict containment.

## 5. Banach-space consequence: a rank-two Hilbert-factorization gap

For real Banach spaces X,Y, denote by γ₂(S) the infimum of ||A||||B|| over factorizations S=B A through a real Hilbert space, with γ₂ infinite if none exists. Then

    γ₂(S)=||S|| for every bounded finite-rank S:X→Y
    iff at least one of X,Y is isometrically Hilbert.

Indeed if one space is Hilbert factor through that space, and the reverse inequality is universal. Otherwise Y contains a two-dimensional non-Euclidean subspace Z by the parallelogram criterion. X has a two-dimensional non-Euclidean quotient Q: if X* were Hilbert, the canonical isometric embedding of X into its Hilbert bidual would make X Hilbert. Choose a non-Euclidean two-plane M⊂X*. Then Q=X/M_perp has dual M, since the finite-dimensional M is weak-star closed, and hence is non-Euclidean. (Equivalently the evaluation map X→M* is onto by linear independence of a basis of M; its quotient norm has dual exactly M.)

Apply the symmetric planar theorem and strict margin to the unit balls of Q,Z, obtaining an isomorphism S0:Q→Z with ||S0||<1 and γ₂(S0)>1. The latter follows because a factorization S0=B A with product ≤1, after rescaling ||A||≤1, restricts to the two-dimensional Hilbert image A(Q); the image by B of its unit disk is a nondegenerate ellipse between S0(B_Q) and B_Z. If only an infimum ≤1 is assumed, take a sequence of factorizations with products ≤1+ε_j; the corresponding ellipses lie in (1+ε_j)B_Z and contain S0(B_Q). Their bounded centers/axes have a nondegenerate convergent subsequence, giving the same contradiction. Thus γ₂(S0)>1.

Let q:X→Q be the quotient and i:Z→Y the isometric inclusion; S=i S0 q has rank two and ||S||=||S0|| by the quotient norm. Also γ₂(S)=γ₂(S0). One inequality follows by composing any factorization of S0. For the other, given S=B A through H let M0=closure(A(ker q)). Since B vanishes on M0, the orthogonal projection of A onto M0^perp descends to a bounded A0:Q→H with norm at most ||A||. Restrict its range to the closed subspace closure(A0(Q)); B there has image in i(Z) and norm at most ||B||, because B A0 = i S0 and i(Z) is closed. This gives a factorization of S0 with no larger product. Taking infima proves equality. Thus the rank-two S has γ₂(S)>||S||. This consequence is recorded as a derived theorem, not as a separate novelty/count claim. Its priority in the operator-ideal literature is not established by the narrow searches performed.

## 6. Lean algebra and scope

[AubrunLift6.lean](AubrunLift6.lean), exact Git blob `fdd0cf9c3996ee462a4e5f18e5f8d005ab980ed4`, SHA-256 `f72ada5a23b86e425aec0e5dca16b79ec4d4af9d5c000425c5a2caa712c1bfa1`. Lean 4.36.0-rc2, strict `--error=hasSorry -DwarningAsError=true` PASS; six named axioms reports only propext, Classical.choice, Quot.sound. `pol_even_sym`, `pol_add`, `pol_diag` check the polarization identities over any additive integer module and arbitrary ordered field, not a sampled finite-dimensional instance. `polarSquare` checks the off-center support squaring equivalence, `binaryPos` positive definiteness on a plane, and `centeredQuad` exact completing-square shift. Geometry and Hahn–Banach/compactness remain rigorous written mathematics. The planar source is exactly the original MO item; the lifting theorem is a companion depending on it and requires independent review. No extra original solution count.
