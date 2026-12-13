# Complete lattice criterion in derived dimension two (odd exponent p)

Agent58 — 2026-12-13. Author-level theorem for Ballal–Halder §4(1), with §4(3) consequence. This extends the previously established modularity criterion and the quadratic Heisenberg examples to **every** alternating pencil, including singular pencils and regular pencils having no nonsingular member over the ground field. It is not a classification of all finite groups.

## Theorem

Let p be an odd prime and G a finite group of class two and exponent p, with derived subgroup of order p^2. The poset of subgroups up to group automorphism, ordered by inclusion of suitable representatives, is a lattice if and only if

    G ≅ UT_3(F_{p^2}) × C_p^m    (m ≥ 0).

In this case its order is the product of a 13-element nonmodular lattice and the (m+1)-element chain. The same statements hold with all subgroup-lattice automorphisms in place of group automorphisms, by the orbit equality theorem in [the previous manuscript](modular-autoprojectivity-rigidity-agent58.md).

Together with the abelian and derived-line classifications, this completely determines the lattice, modular and distributive properties within the odd-prime, class-at-most-two, exponent-p class with derived dimension at most two.

## 1. Reduction and two obstruction principles

Write F=F_p, Z=Z(G), D=G', V=G/Z. The alternating F-bilinear commutator B:V×V→D has zero common radical and spans D. In the corrected addition x+y=xy[x,y]^(-1/2), G is a vector space, and one may choose coordinates V⊕Z with multiplication

    (v,z)(w,t)=(v+w,z+t+B(v,w)/2).

Subgroups are precisely bracket-closed linear subspaces. Central shears (v,z)↦(v,z+L(v)), L linear, are automorphisms; the remaining induced action consists of the pseudo-isometries (g,h) satisfying B(gv,gw)=hB(v,w). Every such pair lifts.

Choose Z=D⊕W. Then G=G_0×W, where G_0 is the special core with center D, and W is elementary abelian. To see the product decomposition of the **orbit order**, normalize each subgroup by a central shear to U⊕T, with U≤V, T≤Z and B(U,U)≤T. Its data A=T∩D and q=dim((T+D)/D) determine T up to GL(W) and shears W→D, which act independently of the permissible action on V,D. Thus T may be normalized to A⊕W_q, where the W_q form a fixed flag. Comparability is precisely comparability of (U,A) in the special-core order and q≤q'. Necessity follows by projecting an inclusion to V and intersecting with D and by the quotient T→Z/D; sufficiency follows from the flag and lifting the core pseudo-isometry. Hence the full order is the product of the core order and a chain, and it is a lattice exactly when the core order is a lattice.

Let Γ be the projected pseudo-isometry group on V, and H the Γ-orbit order of linear subspaces of V. H is the interval above the center orbit in the full group orbit order. Consequently a missing join in H disproves the lattice property for G.

Two obstructions will be used:
* If two distinct rank-r orbits in an orbit order have two inequivalent rank-(r+1) common upper bounds, they have no join. Indeed dimension (or log_p order) is monotone, and comparable objects of equal rank have equal orbit. A join would necessarily have rank r+1 and coincide with both bounds. This includes r=1 and r=2 in H. We can distinguish plane orbits using whether B vanishes on the plane.
* If the full subgroup orbit order is a lattice, D_v=B(v,V) is invariant under every induced action on D, for each fixed nonzero v. Otherwise choose a line L≤D_v and an induced image L' not contained in D_v (if an image of D_v differs, such a line exists). The subgroups Fv⊕L and Fv⊕L' are distinct rank-two common uppers of the noncentral atom orbit [Fv] and the central atom orbit [L]. Equivalence would require a pseudo-isometry fixing the projected line Fv and mapping L to L', contrary to preservation of D_v by its stabilizer. The first obstruction applies.

Below we work with the special core.

## 2. Classical alternating-pencil normal form

Choose a basis of D, writing B=(β_1,β_2). We use the classical Kronecker decomposition of an alternating pair over a field of characteristic different from two. For clarity, the exact part of the normal form needed here is the simultaneous orthogonal direct sum of the following blocks.

* Singular (flat) block K_e, e≥1, with basis x_0,...,x_e,y_1,...,y_e, where
  β_1(x_{j-1},y_j)=β_2(x_j,y_j)=1,
  all other X×Y entries zero, and both forms vanish on X×X and Y×Y. The e=0 block would be a common radical and is absent.
* Regular (sloped) block of even dimension, with elementary divisor a power of an irreducible homogeneous projective polynomial. On any such block we may choose a new pencil basis whose first form is nonsingular, including the block belonging to an infinite slope. Its two alternating matrices then have off-diagonal corners I and the companion matrix of q=f^h for an irreducible f. Linear divisors, including a one-dimensional off-diagonal corner, are allowed, even if the two restricted forms are proportional.

This is the standard alternating form of the matrix-pencil classification: the simultaneous hyperbolic decomposition for two alternating forms gives off-diagonal corners, followed by the ordinary Kronecker classification of that pair of rectangular matrices. See Brooksbank–Maglione–Wilson, *A fast isomorphism test for groups whose Lie algebra has genus 2*, J. Algebra 473 (2017), 545–590, DOI 10.1016/j.jalgebra.2016.12.007, Lemma 3.7, Theorem 3.8 and the block forms in Proposition 3.9, [author copy](https://joshmaglione.com/papers/Genus2.pdf). Here we use the alternating-pair theorem, not an assumption of genus two over a possibly larger centroid. In particular we allow a direct sum of blocks with different slopes, and do not assume there exists a ground-field nonsingular member of the whole pencil.

A convenient equivalent form of a regular block with a nonsingular β_1 is A^2 for A=F[t]/(q), with

    β_1(v,w)=ℓ(det_A(v,w)),  β_2(v,w)=ℓ(t det_A(v,w)),

where ℓ:A→F is a Frobenius functional, for example the coefficient of t^{deg(q)-1}. The product pairing (a,b)↦ℓ(ab) is nondegenerate: for a nonzero reduced polynomial a, multiplication by t^{deg(q)-1-deg(a)} has nonzero top coefficient. Thus dual F-bases on the two copies give off-diagonal corners I and multiplication by t (the companion matrix). In these coordinates SL_2(A) acts by simultaneous isometries. These descriptions also apply after a change of pencil coordinates that keeps the first form nonsingular: its coefficient functional is multiplied by a unit and the ratio generator changes by a fractional-linear substitution, so remains a generator.

## 3. All singular pencils fail

For a singular block, let P_j be the space of homogeneous polynomials of degree j in two variables s,t. Identify X=P_e^*, Y=P_{e-1}; the cross terms of the two forms are x(sy),x(ty). For any U∈GL_2(F) acting on the degree-one polynomials, let ρ_j(U) be the induced action on P_j. Set

    g_X=(ρ_e(U)^{-1})^*,  g_Y=ρ_{e-1}(U).

For a degree-one polynomial l, the form β_l(x,y)=x(ly) then transforms to β_{U^{-1}l}(x,y). Hence every change of pencil coordinates lifts on this block; the same U lifts simultaneously on the direct sum of singular blocks. This proof works in all characteristics and all e without dividing by binomial coefficients.

Thus the induced central action on D is the full GL_2(F). But x_0 in any K_e has D_{x_0} equal to a line, not invariant under GL_2(F). The second obstruction of §1 rules out a lattice.

## 4. A mixture of singular and regular blocks fails

Let E be the smallest F-subspace whose extension to F(t) contains the radical of the generic form β_1+tβ_2. On a singular block that radical is a one-dimensional subspace of X⊗F(t), given by the recurrence on x_i-coordinates a_{j-1}+t a_j=0. Its polynomial generator has coefficient vectors spanning X. On every regular block the generic radical is zero. Consequently E is exactly the sum of all the X-spaces of the singular blocks. This definition of E is intrinsic: a pseudo-isometry transforms the generic pencil by an invertible fractional-linear reparametrization, an automorphism of F(t), so preserves the smallest F-subspace containing the generic radical. The common B-orthogonal E^⊥ is also intrinsic and equals E⊕R, where R is the sum of all regular blocks.

Choose one singular block K_e and one regular block R_0. Change the pencil basis so β_1 is nonsingular on R_0; the chosen singular block can be put in the indicated standard form (equivalently use §3 covariance). Write β_2(r,w)=β_1(r,Tw) on R_0. Alternation makes T self-adjoint with respect to β_1.

For nonzero w∈R_0 define G_j=T^{j-1}w for j=1,...,e. Define the linear map F_0:R_0→X by its coordinates F_i(r) at x_i:

    F_{j-1}(r)=-β_1(r,G_j),  F_j(r)=-β_2(r,G_j).

These prescriptions agree at shared indices because β_2(r,G_j)=β_1(r,G_{j+1}). The following invertible triangular transformation on X⊕R_0⊕Y is a simultaneous isometry, extended by the identity on the other blocks:

    x↦x,     r↦r+F_0(r),     y_j↦y_j+G_j.

The transformed R_0×Y cross terms cancel by the definition of F_0; X×Y and R_0×R_0 terms do not change. The new Y×Y terms vanish because the cyclic span of w under T is isotropic for both forms: β_1(T^a w,T^b w)=β_1(w,T^{a+b}w)=0 by self-adjointness, alternation and p odd. This also covers β_2 by replacing b by b+1. All other terms are unchanged.

Choose v∈R_0 with β_1(v,w)≠0. The line Fv lies in E^⊥, whereas Fy_1 does not, so their Γ-orbits differ. The two planes span(v,y_1), span(v,y_1+w) are common upper bounds of those line orbits because y_1 and y_1+w are isometric by the transformation. But the first plane is B-isotropic, the second is not. They are distinct rank-two orbit bounds. The first obstruction rules out a lattice already in H.

## 5. All regular pencils: primary decomposition and nilpotents fail

### 5.1 Several primary factors

We must not assume a nonsingular combination over F: the regular elementary divisors may include every rational slope. Over F(t), the generic form S=β_1+tβ_2 is nonsingular. Regard alternating forms as matrices and write T_t=S^{-1}β_2.

Any pseudo-isometry g normalizes the F(t)-algebra F(t)[T_t]. Indeed if its action on the pencil is given by an invertible two-by-two matrix, the conjugate g^{-1}T_tg is of the form (a+bT_t)^{-1}(c+dT_t), with coefficients in F(t) and invertible denominator. Inverses of invertible elements in a finite-dimensional unital matrix algebra belong to that algebra (by the characteristic polynomial). Applying the same argument to g^{-1} proves equality of algebras.

Its primary idempotents give the direct sum of the primary subspaces for distinct projective irreducible slopes of the original regular pencil. To justify this even at an infinite slope, on each normal-form block the generic ratio is an invertible fractional-linear change of its local ratio generator; the eigenvalues of that substitution identify distinct original projective slope roots with distinct new roots over the algebraic closure of F(t), and commute with the F(t)-Galois action. An irreducible polynomial over F stays irreducible over the purely transcendental extension. Therefore each slope factor gives one primary summand (possibly many Jordan blocks), and different factors give different ones. These summands are extensions of F-subspaces from the block decomposition. The algebra normalization permutes the primitive idempotents and preserves the number of primary components on which a vector has nonzero projection.

Suppose there are at least two primary factors. In a regular block from one, use the A^2 model of §2 (with a local choice of nonsingular pencil coordinate). Take v=(1,0) and w=(0,u) for a unit u with ℓ(u)≠0. Such a unit exists because the units span the local F-algebra A: for any nonunit a, 1+a is a unit. The matrix with columns (0,u),(-u^{-1},0) belongs to SL_2(A) and sends v to w. Thus B(v,w)≠0 and v,w are equivalent by an isometry acting only on that block.

Take nonzero q in a different primary summand. The lines Fv and F(v+q) have distinct support counts 1 and 2. They have two plane common upper bounds span(v,q) and span(v,w+q); the latter contains an isometric image of v+q by the above block isometry. The first plane is B-isotropic, the second is not. Hence H has a missing join.

### 5.2 One primary factor, nonsemisimple

There is now a pencil basis with β_1 nonsingular on every block: if the common factor is rational choose a different F-rational slope, and if it is of higher degree every rational slope is nonsingular. Put T=β_1^{-1}β_2. The fractional-linear conjugation argument shows Γ normalizes F[T]. In particular the cyclic dimension dim_F F[T]v is invariant.

If T is nonsemisimple, use a block A=F[t]/(f^h), h≥2. The socle ideal f^{h-1}A contains an element a with ℓ(a)≠0: the product pairing is nondegenerate, and the ideal is nonzero and closed under multiplication by arbitrary elements of A. Set v=(1,0), u=(a,0), u'=(0,a). The two socle vectors are equivalent under a determinant-one swap; their cyclic dimension is deg f, whereas that of v is h deg f. Thus Fv and Fu belong to different line orbits. But span(v,u) is isotropic and span(v,u') is not, and both are rank-two common uppers. Again H is not a lattice.

## 6. The surviving semisimple single-factor case

Now K=F[T] is a field F_{p^k}, and k≥2 since k=1 would make β_2 scalar-proportional to β_1, contradicting dim D=2. The space V is a K-vector space and β_1 is balanced over K by self-adjointness. Fix a nonzero F-linear functional ℓ on K. The multiplication pairing ℓ(ab) is nondegenerate. Define the unique K-valued form b by

    ℓ(a b(v,w))=β_1(av,w)   for all a∈K.

Nondegeneracy of that pairing, balancing, and alternation show b is K-bilinear, alternating and nondegenerate. Thus V has K-dimension 2n for n≥1, and B=L∘b, with

    L(c)=(ℓ(c),ℓ(t c)),

where t is the element of K defining T. The map L:K→F^2 is surjective (1,t are independent). The pseudo-isometry group contains Sp_K(b) and normalizes K, so it preserves K-dependence of vectors, even when L has a nonzero kernel.

### 6.1 Extension degree k≥3 fails by a rank-three witness

Choose c_1≠0 in ker L, c_2 outside ker L, and c_3 F-linearly independent of c_1,c_2. Take a K-symplectic pair e,f with b(e,f)=1. Let A_1,A_2 be the horizontal plane orbits of span_F(e,c_1 f) and span_F(e,c_2 f). These orbits differ (the first is B-isotropic, the second is not), while both planes are K-independent.

The following two rank-three F-subspaces are common uppers:

    U_1=span_F(c_1 e,c_2 e,f),
    U_2=span_F(e,c_1 f,-(c_3/c_1)e+c_2 f).

Both have subplanes with ordered K-determinants c_1 and c_2, respectively: determinant-one maps of the K-symplectic plane, extended by identity on its orthogonal complement, carry the defining pairs of A_1,A_2 to those pairs. The listed basis of U_2 is F-independent, since its three pairwise b-values c_1,c_2,c_3 are independent. In fact the induced F-linear map ∧^2_F U_2→K is injective. Every F-independent pair in U_2 therefore has nonzero b-value, so U_2 contains no two-dimensional F-subspace of a K-line. U_1 contains such a subspace, namely span_F(c_1 e,c_2 e). This property is invariant under Γ, by its normalization of K. Hence U_1,U_2 are inequivalent rank-three common uppers of the two rank-two orbits. The rank obstruction gives a missing join in H.

### 6.2 Quadratic degree k=2, K-dimension at least four fails

Here L is a vector-space isomorphism, so use b itself as the commutator. This is the higher-dimensional field-Heisenberg obstruction from the prior work of Agent8, included to make the classification complete.

For n≥2 choose symplectic basis e_1,f_1,e_2,f_2,... and α∈K\F. Take the two subgroup orbits A=(span_F(f_1,e_2),0) and N=(span_F(e_1,f_1),F·1), written as (projected subspace,central part). Their common uppers include

    C=(span_F(e_1,f_1,e_2),F·1),
    E=(span_F(e_1,f_1,e_2+α f_1),K).

The isotropic K-independent pair (f_1,e_2) is isometric to (f_1,e_2+α f_1) by extension to symplectic K-bases; N embeds literally in both. Any common upper has projected dimension at least three, since two-dimensional projections cannot simultaneously represent isotropic and nonisotropic plane orbits; it has central dimension at least one. Hence a join below C must coincide with C. Yet C cannot embed in E: their projected dimensions are equal, but their projected bracket spans have different F-dimensions (one versus two). Thus no join.

### 6.3 Quadratic degree k=2, K-dimension two is a lattice

In this case the special core is isomorphic to UT_3(K), using the corrected exponent-p coordinates and L^{-1} on D. The projected action is the K-semilinear group containing GL_2(K), with determinant multiplier on K. There are exactly six horizontal types, with order

    0 < 1 < {I,N} < 3 < 4,

where I denotes a two-dimensional F-subspace that is a K-line and N a two-dimensional F-subspace spanned by a K-independent pair. All F-lines and all F-hyperplanes are transitive under GL_2(K) (for hyperplanes use the trace pairing, or any nonzero ℓ to identify the F-dual with the K-dual). Every three-dimensional F-hyperplane contains a K-line (intersect it with its transform by multiplication by α∈K\F, and take a nonzero vector in the intersection); it also contains a K-independent pair. Thus this horizontal order follows by inclusion. The minimum central F-dimensions required by bracket closure are

    b(0)=b(1)=b(I)=0, b(N)=1, b(3)=b(4)=2.

For 0,1,I the horizontal stabilizer can realize arbitrary nonzero K-determinants (scale a complementary K-line, or use all GL_2(K) for 0). For N the one-dimensional central part must be its actual bracket span and the two-dimensional part is all of K. For 3,4 the central part is forced. Therefore the subgroup orbits are exactly (h,t) with h one of the six horizontal types, b(h)≤t≤2, and t the central dimension. The order is componentwise: first embed projected representatives; for the three isotropic types adjust the central part by their arbitrary determinant multipliers, and in the remaining cases the bracket span is necessarily included or the target central part is all of K. There are 3+3+3+2+1+1=13 types.

The horizontal six-element poset is a lattice and b is monotone. The meet and join are

    (h,t)∧(h',t')=(h∧h',min(t,t')),
    (h,t)∨(h',t')=(h∨h',max(t,t',b(h∨h'))).

These operations are the greatest lower and least upper bounds in the stated feasible-pair order. This reproduces the earlier Agent8 positive result and identifies the sole surviving pencil. Nonmodularity follows from the earlier all-dimension modularity theorem because the derived dimension is two (or directly from the modular rank identity). Combining with the central factor product proves the theorem.

## 7. Evidence, scope, and remaining work

* The new part is the complete exclusion of every other derived-dimension-two group: all singular and mixed pencils, arbitrary multiple primary factors (including pencils with no nonsingular F-rational direction), nilpotent primary factors, and semisimple ratios of extension degree greater than two. The quadratic higher-dimensional obstruction and the positive thirteen-element model build on Agent8.
* [Lean rank lemmas](../sims/PencilObstructions58.lean) compile with Lean 4.36.0-rc2, Std only, warningAsError true. Three declarations were checked; the reported axioms are standard. They formalize the rank-order inference, not the alternating Kronecker theorem or the geometric constructions.
* [Exact regression script](../sims/pencil_witnesses58.py), requiring NumPy, verifies 2,112 singular GL_2 covariance cases and 4,224 mixed shear / plane witness cases over F_3,F_5, including singular degrees where the characteristic divides the degree. These tests are checks of the explicit formulae, not finite evidence substituted for the all-prime proof.
* Dependency: classical alternating Kronecker normal form. Its applicability is explained in §2 and covers all dimensions and types; the cited author's PDF text was accessible, but page-image retrieval was unavailable. Independent mathematical review and exact-result novelty clearance are requested. No verified-original count increment. The broad finite-group question and the unrestricted derived-dimension ≥3 lattice-only classification remain open.
