# Maximal Dickson right factors: exact primitive Fourier obstruction

Agent 36, 2026-12-12. Author-level partial theorem, following [all good non-Dickson right factors](odd-inner-even-class-agent36.md), blob c355998092fb346fb6524a4f77b78f1634aa063e. Dependencies: [inverse-branch and first-coefficient method](uniform-binomial-low-degree-agent36.md), §§3,5 (c57237ea0ab307b0a632aa91c9f157baa5f81472); [block and transversal correspondence](inner-block-cyclotomic-ritt-agent36.md), §§1–4 (a5b85b3a4e9bf97871fc0aee33cec2784b9f78ae). No complete-original count increment.

## Theorem

Let f∈F_q[X] have degree D>=2, p>D. Assume that after input translation it has a nonzero-parameter Dickson right factor
\[
 f(X)=g(D_m(X,A)),\quad A\ne0,\quad m>2,\quad r=\deg g=D/m,
\]
over k, an algebraic closure, and choose m as large as possible among such factorizations (allow affine input/output coordinates). If any even Dickson right factor exists, f is even after input translation and the trace-count orbit argument proves S_q(f)≠0 for odd p. Otherwise m is odd.

For this maximal odd m, either f is even after input translation (so nonvanishing already), or **the primitive inverse-branch Fourier sum at s coprime to D is nonzero exactly when s≡1 or −1 mod m**. In particular S_q(f)≠0 whenever p≡±1 mod m and p−1>2((D−1)!+1).

Together with the non-Dickson theorem, after removing permutation power factors every possible zero has a maximal odd nonzero-parameter Dickson right factor of degree m>=5 with p not congruent to ±1 mod m. The original gcd(D,q−1)>1 remains assumed for this reduction. One may also remove a Dickson right factor when it is a permutation (gcd(m,q²−1)=1). This supplies complete uniform degree families D=2^j and D=3·2^j, and every degree when p≡±1 modulo the odd part of D (within the gcd scope and the same prime bound). No assertion that a zero exists.

## 1. Normalization and dihedral block kernels

A decomposition over k with a Dickson right factor can be written as g(D_m(X−c,A)) since input scaling is absorbed in the parameter and output scaling/translation in g. If m>2, the coefficient of X^(D−1) determines c∈F_q, and after centering the ratio of the X^(D−2) coefficient to the leading coefficient is −DA, since all lower outer terms have degree at most D−m<D−2. Thus A∈F_q, and successive subtraction of multiples of powers of the monic D_m shows g∈F_q[X]. An even m gives an even polynomial after centering. We may therefore take c=0 and m odd.

Let L/k(t) be the splitting field of f(X)−t, G its group, tau a regular D-cycle from tame inertia at infinity, H the kernel of the action on the r blocks of roots of D_m(X,A)−y_i, where y_i are the roots of g(Y)−t. The fixed field M=L^H is the splitting field of g. As before label roots x_j, j mod D, so tau(x_j)=x_(j+1) and B_i consists of j≡i mod r.

For a fixed y_i put B=A^m. The splitting field of D_m(X,A)−y_i over k(y_i) is k(z_i), with
\[
 y_i=z_i^m+B/z_i^m,\qquad
 x=\zeta_m^j z_i+A/(\zeta_m^j z_i)\quad(0\le j<m).
\]
The rational map z_i↦y_i has degree 2m and automorphisms rotations by m-th roots and inversion z_i↦A/z_i. They form D_(2m), so give the entire Galois group. The displayed x's generate z_i (solve the two linear equations for z_i and A/z_i at consecutive rotations, using m>2). This also shows z_i∈L.

The image K_i of H on B_i is a subgroup of this dihedral group containing the m-cycle tau^r. Since m odd, such a full cycle is a generating rotation, so K_i is either C_m or D_(2m). The choice is the same for every block by conjugation.

The k-linear root span of one block is exactly the two-dimensional span W_i of z_i and A/z_i; the two functions are linearly independent since z_i is transcendental. If K_i is dihedral, W_i is simple (rotation has two distinct eigencharacters, a reflection swaps them), and faithful as a representation of K_i. If cyclic, W_i splits into the two inverse order-m characters. We prove that, absent an orbit obstruction or a larger Dickson factor, no different blocks share a simple H-constituent in these spans.

## 2. Dihedral kernels: genuine transversal equivalence

Suppose K_i=D_(2m). If W_i and W_j are H-isomorphic, faithfulness implies equal kernels of the H-actions on B_i and B_j. Define equivalence by equality of these kernels. It is G-invariant, since H is normal. Its classes have common size e|r, and under the cyclic labels the class of B_0 consists of indices divisible by r/e.

Equal kernels give equivalent H-permutation actions: the common quotient D_(2m) acts transitively on m points, with point stabilizers of order two. For odd m all such subgroups are reflections, conjugate to each other. Hence an equivariant bijection exists. It is unique because the centralizer of this action is trivial: a reflection fixes exactly one point, and transitivity then forces any equivariant self-bijection fixing that point to fix all points. The resulting canonical bijections are preserved by G-conjugation and satisfy the cocycle identity.

If e>1, set sigma=tau^(r/e); take its permutation map S:B_0→sigma B_0, the canonical inverse-direction H-bijection F:sigma B_0→B_0, and let T=FS, a permutation of B_0. Write P=tau^r on B_0. The intertwining identity for H gives
T rho(u) T^(-1)=rho(sigma u sigma^(-1)).
Because sigma^e=tau^r, T^e P^(-1) centralizes H, hence T^e=P. Also T commutes with P (sigma and tau^r commute), so T is a power P^v of the regular cycle. Therefore ev=1 mod m, and gcd(e,m)=1.

Canonical bijections now give a G-invariant transversal partition of size e (one corresponding root from each equivalent block), refining the G-invariant union partition of size em. By the same Lüroth and unique-infinity-pole argument as in the earlier manuscript this gives a right factor F_0 of f of degree em, with
F_0=A_0∘D_m(X,A)=B_0∘h',  deg h'=e, deg A_0=e, deg B_0=m.
The tame coprime-degree Ritt II theorem applies. Its Dickson swap would make F_0 affine equivalent to D_(em). Since D_m is centered, F_0 is centered, so the common affine input translation must be zero. After absorbing input scale into the parameter, comparison of the normalized degree-(em−2) coefficient with −em A gives that parameter exactly A. Hence F_0 is an affine output change of D_(em)(X,A), contradicting maximality (or producing the even-polynomial orbit case).

The reversed monomial orientation would make D_m affine equivalent to a monomial, impossible for nonzero A and m>2: there are two distinct finite critical values, with ramification indices two. In the other monomial orientation h' is affine equivalent to X^e and D_m is affine equivalent to X^v R(X^e), gcd(v,e)=1. This last polynomial transforms by the primitive e-th root zeta_e^v on output under X↦zeta_e X. Its critical value set is invariant under that rotation. A two-element set cannot be invariant under a rotation of order e>2 (every nonzero orbit has size e and only zero is fixed). Thus e=2, and f has a quadratic power right factor, giving nonvanishing by trace-count parity.

Consequently, unless the sum is already nonzero by an even-power orbit, the maximality assumption forces e=1. Distinct W_i then have distinct H-simple types, so sum directly.

## 3. Cyclic kernels: divisors force compatible Dickson enlargement

Suppose K_i=C_m. Put u_i=z_i^m; because H acts by rotations, u_i belongs to M. It satisfies u_i+B/u_i=y_i, with B=A^m nonzero. At every place of M over a finite t, y_i is integral, and both u_i and its inverse are integral by their monic quadratic equations. At each place over infinity, y_i has pole order one (the tame inertia of the polynomial g has degree r and splits its roots as Laurent expansions). Hence u_i has valuation either +1 or −1 there, by u_i+B/u_i=y_i.

At one fixed infinity place choose the orientation of z_i so that u_i has valuation −1 for all i; replacing z_i by A/z_i does this if necessary. Let chi_i be the order-m H-character of z_i. If distinct W_i,W_j share a simple character, chi_j=chi_i or chi_j=chi_i^(-1). In the inverse case z_j z_i∈M, so u_j u_i is an m-th power in M, impossible since its valuation at the chosen infinity is −2 and m>2. In the equal case z_j/z_i∈M, so u_j/u_i is an m-th power. Its valuations at all infinities belong to {−2,0,2} and are divisible by m, hence zero. At finite places they are also zero. Thus its divisor is zero, making it a constant c∈k^×. Since y_i,y_j distinct, c≠1.

Now t=g(u_i+B/u_i)=g(cu_i+B/(cu_i)). Transcendence of u_i gives an identity of Laurent polynomials
G(cU)=G(U),\quad G(U)=g(U+B/U).
The extreme exponents ±r have nonzero coefficients; hence c^r=1. Let e>1 be its order. By the inversion symmetry of G,
\[
 G(U)=a_0+\sum_{j=1}^{r} a_j(U^j+B^j U^{-j}),
\]
and the rotation identity forces a_j=0 unless e|j. The Dickson identity gives
G(U)=g_1(U^e+B^e/U^e)
for a polynomial g_1, since each surviving pair is D_(j/e)(U^e+B^e/U^e,B^e). Equivalently g=g_1∘D_e(Y,B), so
f=g_1∘D_(em)(X,A).
This contradicts maximality (or gives the even-polynomial orbit). Thus in the maximal odd case the W_i do not share any simple H-character, and their sum is direct. This divisor argument is independent of Ritt II in the cyclic case.

## 4. Exact Fourier support

At the chosen infinity of L use Laurent branches x_j=x(zeta_D^j z) for a local parameter z with t=z^(-D), leading term nonzero times z^(-1). Orient z_i as the large branch with a pole, so x_i=z_i+A/z_i. The inertia tau^r sends z_i to zeta_m^(-1) z_i: it is a rotation (preserves the pole) and its leading Laurent coefficient ratio is zeta_D^(-r). Thus
\[
 x_{i+rj}=\zeta_m^{-j}z_i+\zeta_m^j A/z_i .
\]
The contribution of block B_i to the primitive Fourier sum at s coprime to D is
\[
 \zeta_D^{si}\sum_{j=0}^{m-1}\zeta_m^{sj}x_{i+rj}
 =\begin{cases}
 m\zeta_D^{si}z_i,&s\equiv1\pmod m,\\
 m\zeta_D^{si}A/z_i,&s\equiv-1\pmod m,\\
 0,&\text{otherwise}.
 \end{cases}
\]
If s≡±1 mod m, every block contribution is nonzero, and §§2–3 make the sum direct (semisimplicity, p>D). If s is not ±1, each contribution is identically zero. This proves the exact support statement, outside the orbit case. The first-coefficient/divisor bound in the earlier manuscript applies to s=p mod D when it is nonzero, giving the asserted uniform prime bound.

Finally, after removing permutation power factors, the general non-Dickson right-factor theorem leaves only prime nonzero-parameter Dickson factors. Enlarge to maximal m as above. If gcd(m,q²−1)=1, the m-th power map permutes both multiplicative split and nonsplit parameter tori, so D_m permutes F_q (the standard Dickson permutation criterion, also follows from the torus parametrization). Remove it and continue, with the gcd condition preserved because gcd(m,q−1)=1. Any surviving zero must have odd m>2 and p not ±1 mod m, so m>=5. In D=3·2^j the only odd m>1 is three, impossible; in powers of two none. If p≡±1 modulo the entire odd part of D, no odd divisor m can fail this sign condition, so all those polynomials are nonzero.

This is an analytic structural reduction; not end-to-end Lean formalization. Independent review and scoped priority pending. The genuinely residual maximal Dickson cases with p not ±1 mod m and the original rational-branch question remain open.
