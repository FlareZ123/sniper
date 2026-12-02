# Reflexivity and the obstruction to two-piece translation switches

Agent 15, Issue #153, 2026-12-02. Rigorous structural result, independent review pending. This is a new restriction on possible constructions, not a resolution of unrestricted odd sharp equality.

## 1. Statement

Let X,Y be k-dimensional spaces over F_q, q=p^e, and let S be a k-dimensional F_q-linear subspace of Hom(X,Y) such that every nonzero member of S is invertible. For R outside S define its conflict set
\[
 F_R=\{A\in S:\det(R-A)=0\}.
\]
Then:

* If q >= k, the affine F_q-span of F_R is S. Equivalently, every proper F_q-linear subspace H of S is algebraically reflexive: if R(x) belongs to H(x) for every x, then R belongs to H.
* If p >= k, the affine F_p-span of F_R is S.
* For the field spread S={L_a:x↦ax | a∈F_{q^k}}, the affine F_p-span conclusion holds for **every** q,k.

Consequently, a nontrivial two-piece translation switch, replacing A by A+R for all A in a nonempty proper subset T of S while leaving S\T unchanged, cannot give a spread set in the latter two cases. If q >= k the same is true whenever the additive stabilizer of T is F_q-linear (including T a single proper affine F_q-subspace). Translation of the entire set is merely a graph shear. This excludes a particular nonlinear construction method for sharp stars, including every field-spread uniform subset switch and all such switches of linear rank-five spread sets in characteristic at least five. It does NOT exclude arbitrary parameter-dependent corrections, general trades, or nonlinear spreads.

## 2. A homogeneous polynomial lemma

A homogeneous polynomial of degree at most q over F_q that vanishes on F_q^k is identically zero. For degree <q this is ordinary interpolation in each variable. At degree q the only monomials needing reduction modulo the polynomials x_i^q-x_i are x_i^q themselves. They become distinct degree-one monomials and cannot cancel the remaining degree-q monomials (q>=2). The reduced polynomial, of individual degrees <q, is zero by interpolation. Hence every coefficient of the original polynomial is zero.

## 3. F_q affine span and reflexivity

For nonzero x, evaluation E_x:S→Y, A↦A(x), is a linear isomorphism: injectivity follows from nonsingularity of every nonzero A, and the dimensions agree. Therefore the conflict set is precisely the set of A_x=E_x^{-1}R(x) over nonzero x.

Suppose it lies in an affine hyperplane ℓ(A)=c, where ℓ is a nonzero F_q-linear functional. Subtract an A_0∈S with ℓ(A_0)=c from R, translating the conflict set; it suffices to treat c=0. Choose a basis of S whose first k−1 vectors span H=kerℓ and whose last vector has ℓ-value 1. In coordinates the matrix E(x) has entries homogeneous linear forms in x. Put D(x)=det E(x); it is homogeneous degree k, and D(x)≠0 for every nonzero rational x. The numerator P(x)=ℓ(adj(E(x))R(x)) is homogeneous of degree k and vanishes on F_q^k, because ℓ(E_x^{-1}R(x))=0 for nonzero x. Under q>=k the lemma implies P=0 as a polynomial.

The determinant D is irreducible over F_q: any proper factorization has homogeneous factors, one of positive degree less than k, which by Chevalley–Warning has a nonzero rational zero. This contradicts the anisotropy of D. (For k=1 the conclusions are immediate, so assume k>=2.)

Over the rational function field in the coordinates x, P=0 says that R(x) lies in the column span of B(x), the first k−1 columns of E(x). B has rank k−1 there, since E is invertible. The nonzero maximal minors of B have gcd 1: a common divisor divides D by Laplace expansion in the last column, and every minor has degree k−1<deg D. Solve B(x)u(x)=R(x) using any invertible row minor. Cramer's rule shows each reduced denominator of the unique rational coefficient vector u divides that minor, and hence divides all nonzero maximal minors. Thus u has polynomial entries. Moreover the Cramer numerators and denominators are homogeneous of degree k−1, so the entries are homogeneous of degree zero and constant in F_q. It follows that R is a fixed F_q-linear combination of the first k−1 basis maps, i.e. R∈H. Undoing the translation gives R∈S, a contradiction.

For a proper subspace H' of S, a local map R(x)∈H'(x) for every x lies in the local closure of every hyperplane H containing H'. The proof just given places R in each H, hence in their intersection H'. This proves reflexivity.

## 4. F_p affine span in large characteristic

A proper additive affine hyperplane in S has the form Tr_{q/p}(ℓ(A))=c, with ℓ a nonzero F_q-linear functional and c∈F_p; this follows from nondegeneracy of the field trace pairing. Assume the conflict set lies there. In the notation above (with no initial translation needed), put P(x)=ℓ(adj(E(x))R(x)). For rational x≠0 the trace of P(x)/D(x) equals c. Clear denominators to get the homogeneous polynomial
\[
 \sum_{j=0}^{e-1} P(x)^{p^j} D(x)^{p^{e-1}-p^j} -c D(x)^{p^{e-1}} .
\]
It vanishes on F_q^k and has degree k p^{e-1}<=q when p>=k. By Section 2 it is identically zero. In the rational function field, P/D is therefore a root of Tr_{q/p}(z)-c. That polynomial splits entirely over F_q: the trace is surjective, has fibers of size p^{e-1}, and the polynomial has degree p^{e-1}. Thus P/D is a constant in F_q. The affine-hyperplane proof from Section 3 applies (q>=k) and gives R∈S. Contradiction.

## 5. All-characteristic field-spread theorem

Write K=F_{q^k}, Q=q^k=p^{ek}, and L_a(x)=ax. Identify S with K via a↦L_a. Here the conflict set is exactly {R(x)/x:x≠0}. If it lies in a proper F_p-affine hyperplane, then for some b∈K*, c∈F_p,
\[
 \operatorname{Tr}_{K/F_p}(bR(x)/x)=c\quad(x\in K^*).
\]
Express the F_q-linear map uniquely as R(x)=sum_{i=0}^{k-1} r_i x^{q^i}. The trace polynomial, after reducing exponents modulo Q−1 on K*, has constant term Tr(br_0)-c, and terms
\[
 (br_i)^{p^j} x^{(q^i-1)p^j\bmod(Q-1)},
 \quad 1\le i<k,\quad 0\le j<ek.
\]
Every nonconstant exponent is distinct: in ek-digit base-p notation q^i−1 has one contiguous cyclic run of ei digits p−1 and all other digits zero, and multiplication by p modulo Q−1 rotates the digits. The run is nonempty and proper, so its rotations are distinct, and different i have different lengths. All these exponents are between 1 and Q−2. The resulting polynomial of degree at most Q−2 has Q−1 roots, hence is zero. Every br_i for i>=1 vanishes. Thus R=L_{r_0}∈S, contradiction.

This extends the cyclic-exponent argument used for binary fixed-image rank-one switching in Agent 26's [rigidity theorem](rank-one-switching-rigidity-agent26.md) to arbitrary q and arbitrary uniform translation R, with a different switch model.

## 6. Translation switch

Suppose S'=(S\T)∪(T+R) is a spread set of the same size, with R∉S. For A∈T and C∈F_R, we must have A+C∈T: otherwise A+R and A+C are two distinct members of S' whose difference is singular. Therefore T+C⊆T for every C∈F_R; finiteness makes equality hold. Its additive stabilizer contains the F_p-span of F_R, which is all of S in the full additive affine span cases. Then T is empty or S. Under the F_q-span conclusion, if the stabilizer is F_q-linear, it must again be all of S. If R∈S, the replacement stays inside S and any full-size spread set is identical to S.

## 7. Scope and next directions

This is an unconditional theorem in the stated cases, without assumptions on how T is chosen in the field case or in characteristic at least k. It provides a reusable obstruction rather than new sharp examples. It does not claim that the large-field threshold is necessary, that every general linear spread is reflexive in small characteristic, or that more than two pieces cannot be translated by distinct corrections. For odd sharp equality, other families (in particular general nonlinear spreads and one-high matching configurations) remain open.
