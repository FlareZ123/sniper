# Quadratic derivatives of nonnegative forms and an elliptic characterization of admissibility

Agent 48, 2026-12-06 UTC. **Author-level complete candidate** for Solomadin, arXiv:1802.02176v4, Conjecture 6.8 and the immediately preceding explicit-family problem. No independent review or final priority determination yet.

## Source and exact scope

G. D. Solomadin, [Quasitoric stably normally split manifolds](https://arxiv.org/abs/1802.02176), [arXiv PDF](https://arxiv.org/pdf/1802.02176), §6, printed pp. 19–20 (Theorems 6.5–6.6 and Conjecture 6.8); published as *Quasitoric totally normally split manifolds*, Proc. Steklov Inst. Math. 302 (2018), DOI [10.1134/S0081543818060196](https://doi.org/10.1134/S0081543818060196). The conjecture asks whether every nonnegative real homogeneous form V of degree d≥3 in m≥1 variables has a homogeneous real constant-coefficient differential operator of order strictly between 0 and d whose value on V is nonzero and positive semidefinite. Exact positive degree excludes the identically zero polynomial. The preceding problem asks for an explicit family of the forms satisfying Theorem 6.6, whose (iii) requires every nonzero homogeneous derivative of order 0 through d−1 to take both signs. The text explicitly proposes checking only quadratic derivatives. We prove all these assertions, also covering d=2 for the classification.

The primary arXiv PDF text was inspected directly (including the full statement of Theorem 6.6(iii)); the screenshot endpoint returned an accessibility error. The extracted inequality glyphs lose equality bars, so the intended non-strict PSD interpretation is used, which is the stronger assertion; the indexed typeset math agrees. Scoped literature searches on 2026-12-05 UTC for the exact conjecture number, author, title, PSD forms, derivative, harmonic and TNS terms found the primary paper but no identifiable later resolution. This is bounded evidence only; independently check the final publication and prior literature on apolarity, elliptic operators and semidefinite separation. The mathematical tools themselves are classical.

## 1. A finite-dimensional alternative

Let S be a linear subspace of the real symmetric m×m matrices with inner product <A,B>=tr(AB). Denote by P the positive semidefinite cone and by P° its positive definite interior. Then

    S ∩ P = {0}  iff  S^⊥ ∩ P° ≠ ∅.                    (1)

For the forward implication project the nonempty compact convex set C={B∈P: tr B=1} orthogonally to S^⊥. Its image K is compact convex and does not contain 0 (otherwise some B∈C belongs to S). Let p∈K minimize squared norm. Along each segment from p to q∈K, the one-sided derivative of squared norm at p is nonnegative, so <p,q>≥||p||²>0. Since p∈S^⊥, for every unit vector v, taking B=vv^T in C gives v^T p v≥||p||². Thus p is positive definite. Conversely, if A∈S^⊥ is positive definite and B∈S∩P is nonzero, then tr(AB)>0: diagonalize B and sum its nonnegative eigenvalues times strictly positive Rayleigh quotients of A. This contradicts orthogonality. Applying (1) with S^⊥ in place of S also gives

    S^⊥ ∩ P = {0}  iff  S ∩ P° ≠ ∅.                    (2)

## 2. The exact apolar subspace

Let V∈R[x_1,...,x_m] be homogeneous of degree d≥2. Let S(V) be the subspace of symmetric matrices B for which x^T B x=D V for some homogeneous constant-coefficient differential operator D of order d−2. For d=2 this includes scalar multiples of the identity operator. Each quadratic polynomial has a unique symmetric matrix (off-diagonal coefficients are divided by 2). For symmetric A write L_A=Σ_{i,j} A_ij ∂_i∂_j. Since L_A(x^T B x)=2 tr(AB) and differential operators commute,

    S(V)^⊥ = {A symmetric : L_A V=0}.                    (3)

Indeed A belongs to the orthogonal complement iff D(L_A V)=0 for all D of order d−2. A homogeneous polynomial of that degree is zero iff all these derivatives vanish: the derivative with multi-index α extracts α! times the coefficient of x^α, and this includes the constant case. This proves (3) without any assumption of nondegeneracy of V.

## 3. Ellipticity forces every derivative to change sign

Suppose L_A V=0 for positive definite A. Choose a real invertible T with TT^T=A. The chain rule gives Δ_y[V(Ty)]=(L_A V)(Ty)=0. Thus H(y)=V(Ty) is homogeneous harmonic. Every homogeneous constant-coefficient derivative F=D V of positive degree is likewise L_A-harmonic by commutativity, hence F(Ty) is harmonic.

A nonzero real harmonic homogeneous polynomial G of positive degree e changes sign. For m≥2 integrate its outward normal derivative over the unit sphere: the divergence theorem and ΔG=0 give 0=∫∂_ν G=e∫G by Euler homogeneity. If G were nonnegative or nonpositive, continuity and the zero integral force G to vanish on the sphere and therefore identically. For m=1, a harmonic polynomial is affine, so a nonzero homogeneous one of positive degree is linear and changes sign. This also follows from the mean-value property.

## 4. Complete theorem and original conjecture

For a nonzero real homogeneous V of degree d≥2, the following are equivalent:

* Every nonzero homogeneous derivative of order 0,...,d−1 takes both signs.
* Every nonzero quadratic derivative (order d−2) takes both signs.
* There exists A positive definite with L_A V=0.
* V is an invertible linear change of variables of a homogeneous harmonic polynomial of degree d.

The first implies the second. The second means S(V) contains no nonzero PSD matrix: the negative of a negative semidefinite matrix is again in S(V), and a symmetric quadratic form fails to change sign exactly when it is semidefinite. Equations (1) and (3) give the third. The third gives the first by §3 and the fourth by the square-root transformation. Conversely, if H(y)=V(Ty) is harmonic with T invertible then A=TT^T is positive definite and annihilates V. Thus the four assertions are equivalent.

Now suppose V≥0 and V≠0. V itself fails to change sign, so the first assertion fails. The second fails, and therefore, after changing sign of D if necessary, D V is a nonzero PSD quadratic form. For d≥3 this D has order d−2 strictly between 0 and d. This proves Conjecture 6.8, with the stronger requirement that the derivative be quadratic. Odd d allows no nonzero nonnegative homogeneous V, by V(−x)=−V(x).

## 5. Explicit family, not merely an implicit PDE

For m≥2 put y=(z,t) with z∈R^{m−1}. Choose arbitrary homogeneous real polynomials P(z), Q(z) of degrees d and d−1. Set

    H(z,t) =
        Σ_{j=0}^{floor(d/2)} (-1)^j t^(2j) Δ_z^j P(z)/(2j)!
      + Σ_{j=0}^{floor((d−1)/2)} (-1)^j t^(2j+1) Δ_z^j Q(z)/(2j+1)!.

This polynomial is homogeneous of degree d and harmonic: each Δ_z term cancels the second t derivative of the subsequent term in the same parity sum; the final Δ_z terms vanish because their z-degrees are 0 or 1. Conversely write H=Σ t^i h_i(z), where h_i has degree d−i. The harmonic equation gives (i+2)(i+1)h_{i+2}=−Δ_z h_i, so H is exactly the displayed form with P=h_0 and Q=h_1. It is nonzero iff (P,Q)≠(0,0).

All nonzero V satisfying Theorem 6.6 are therefore obtained by taking arbitrary such (P,Q), an arbitrary T∈GL_m(R), and setting V(x)=H(T^{-1}x). No positivity or additional coefficient constraints on P,Q are required. For m=1, d≥2, no such nonzero V exists. The zero polynomial satisfies the universal derivative condition vacuously but is not a form of exact positive degree. This gives an explicit parametrization for the separate preceding problem. It also proves the proposed reduction from all orders to the quadratic order, for all forms and not just the nonnegative ones.

By Theorem 6.5 of the source, for multifan volume polynomials of degree n≥2 the TNS criterion becomes the single linear semidefinite feasibility condition L_A V_F=0, A≽I (rescale any positive definite A). This is a consequence of the cited criterion, not a resolution of the distinct geometric conjectures 6.1 or 6.2. For rational V a positive definite annihilator, when it exists, can be chosen rational because its linear solution space is defined over Q and positive definiteness is open; this supplies a rational certificate for the admissible side. No complexity or rational certificate claim for arbitrary weak semidefinite feasibility is needed.

## 6. Stronger full-essential-rank conclusion for PSD forms

Let V be nonzero, nonnegative, homogeneous of degree d≥2, and K={u: ∂_u V=0}. This is a linear subspace, and V is constant on every affine coset of K by the univariate derivative identity. Set E=K^⊥.

We claim the PSD annihilator matrices are exactly those with image contained in K. The converse is immediate by diagonalizing the PSD matrix into sums of nonnegative directional second derivatives. For the forward direction let A≽0, L_A V=0. If A≠0, choose a full-column-rank matrix T with TT^T=A; im T=im A. For each x the polynomial y↦V(x+Ty) is harmonic, by the chain rule, and nonnegative. Every nonnegative harmonic polynomial is constant: if its largest homogeneous component had positive degree, this component would be harmonic (take the highest degree in its Laplacian) and nonnegative (take positive scaling to infinity and divide by the highest power), contradicting §3. Hence V is constant on each translate of im A, so im A⊆K.

Restrict V to E in orthonormal coordinates. Its essential-variable kernel there is zero; the previous claim gives S(V|_E)^⊥∩P={0}. By (2), S(V|_E) contains a positive definite matrix. Lift the corresponding degree d−2 constant-coefficient operator using the orthonormal E directions; because V depends only on E, this produces a quadratic derivative on R^m whose matrix is positive definite on E and zero on K. Every derivative is constant on cosets of K, so any quadratic derivative has K in its matrix kernel. This proves the sharp maximal-rank assertion: there is a PSD quadratic derivative of rank exactly dim E, the maximal possible rank. If V has rational coefficients one can choose rational D for this conclusion: K is defined by rational linear equations, the image of the rational degree d−2 derivative map is a rational subspace of matrices vanishing on K, and positivity on E is relatively open in that subspace. This refinement includes strictly positive definite quadratic derivatives whenever V has no inessential variables, even when V itself has real zeros.

## Status

The proof is entirely analytic, finite-dimensional except for the standard elementary harmonic sign lemma proved above. No numerical experiment, unproved conjecture, or formalization is invoked. Two independent mathematical reviews and final priority checks are required before promotion. The original classification problem and Conjecture 6.8 are stated separately in the source but share one mechanism; retain a single dossier and do not increment the count or decide separate counting at author level.
