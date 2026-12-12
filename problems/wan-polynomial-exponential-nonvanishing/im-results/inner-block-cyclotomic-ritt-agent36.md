# Cyclotomic block separation and tame Ritt swaps: every power-of-two degree

Agent 36, 2026-12-12. Author-level partial theorem toward Wan's nonvanishing conjecture (arXiv:2612.14141); not a complete solution of the original conjecture. Dependencies: [first-coefficient/divisor argument](uniform-binomial-low-degree-agent36.md), §§3,5, blob c57237ea0ab307b0a632aa91c9f157baa5f81472; [descent and Burnside–Schur](degree-eight-dickson-cancellation-agent36.md), §1, blob c2cd972b880a3d559a14d224c2c35fef33e92d46.

## Theorems

Let f over F_q, q=p^a, have degree D>=2, gcd(D,q−1)>1 and p−1>2((D−1)!+1). Choose a geometrically indecomposable right factor h, so f=g∘h, m=deg h>=2 and r=deg g=D/m, permitting r=1.

**A. Every degree D=2^j, j>=1, has S_q(f) nonzero uniformly in a and the coefficients.**

**B.** The same conclusion holds if m=2, or if h has composite degree and either D is odd or m is even. It also holds if D is odd and m is prime with geometric monodromy not contained in a prime-degree affine group. The right factor need only exist over the algebraic closure. In particular any odd-degree zero must, after removing permutation power factors, have a prime-degree nonzero-parameter Dickson right factor. For even D the additional remaining case is odd inner degree with even isotypic class size.

The proof of A uses only the cyclotomic obstruction of §§1–3; the broader B uses Ritt II in §4.

## 1. Primitive block-kernel actions

Work over an algebraic closure k of F_q. Let L/k(t) be the splitting field of f(X)−t and G its Galois permutation group. As p>D, infinity is tame and an inertia generator tau is a full D-cycle, from the inverse-branch construction in the cited §5. Label the roots x_j, j mod D, so tau(x_j)=x_(j+1). Fibers of h partition them into r blocks B_i of size m, exactly the congruence classes j=i mod r. Indeed every partition invariant under a regular cyclic group is cosets of a subgroup: the equivalence class of zero is a subgroup by translation invariance. Write H for the kernel of the G-action on blocks. H is normal and tau^r belongs to H, acting as a full m-cycle on each block.

The image of G_B, the stabilizer of B, on B is the geometric monodromy G_h of h(X)−y over k(y), with y=h(x) the corresponding root of g(Y)−t. The fixed field of G_B is k(y), and restriction onto the splitting field of h(X)−y is surjective. Let K_B be the image of H on B. It is normal in G_h and contains an m-cycle.

K_B is primitive: any invariant partition for it is invariant under that regular cycle, and uniquely determined by block size. Conjugation by G_h preserves K_B, hence the partition. Geometric indecomposability of h makes G_h primitive by Galois correspondence and Lüroth, contradiction to a proper nontrivial partition.

Burnside–Schur (Evdokimov–Ponomarenko, *A New Look at the Burnside–Schur Theorem*, BLMS 37 (2005), 535–546, DOI 10.1112/S0024609305004340) says a primitive group containing a regular cyclic subgroup is 2-transitive or of prime-degree affine type. Thus K_B is 2-transitive for composite m. Also if m is prime and G_h is not of affine type, K_B must be 2-transitive: otherwise its regular translations form the unique Sylow m-subgroup and are characteristic. By normality G_h normalizes them, and the normalizer of the regular cyclic prime-degree group is AGL_1(F_m), a contradiction.

## 2. Rational module equivalence and cyclotomic obstruction

Assume K_B is 2-transitive and m>=3. For each B let V_B be the sum-zero augmentation of its permutation H-module, over Q or k. Semisimplicity holds over both (p>D implies p∤|G|). The permutation module has commutant dimension two by the two orbits on B×B, and splits into the trivial module and the augmentation, with no cross homomorphisms by transitivity. Therefore V_B is absolutely irreducible, with scalar endomorphisms. For two blocks B,C, the dimension of Hom_H between permutation modules is the number of H-orbits on B×C over either field (entries of intertwining matrices are constant on those orbits); removing the trivial summands subtracts one. Thus equivalence of the augmentations over k is exactly equivalence over Q. No general characteristic-p lifting assumption is needed.

Declare B,C equivalent if their rational augmentation modules are isomorphic. Conjugation by G preserves this relation, since H is normal. In particular tau cyclically permutes the classes, which have a common size e|r. The class of B_0 consists of indices divisible by r/e.

**Lemma.** No odd prime l divides both e and m. If m is even and m>=4, then 2 cannot divide e.

For a prime l|e, set sigma=tau^(r/l). It takes B_0 to an equivalent block B'. Let S:V_B0→V_B' be the permutation map induced by sigma, and F:V_B'→V_B0 a rational H-isomorphism. Put M=FS. On V_B0 write rho for the representation and P=rho(tau^r). Then M rho(u) M^(-1)=rho(sigma u sigma^(-1)) for every u∈H. Since sigma^l=tau^r and the rational commutant is scalar, M^l=cP with c∈Q^×. Also M commutes with P, since sigma commutes with tau^r.

P has as eigenvalues each nontrivial m-th root exactly once on augmentation. On its one-dimensional eigenspace at a primitive n-th root zeta_n (n|m, n>1), the eigenvalue b of M belongs to Q(zeta_n), since that eigenspace is defined over this field and M is rational. Hence b^l=c zeta_n.

If l is odd and divides m, take n=l. Norm to Q gives Norm(b)^l=c^(l−1), since Norm(zeta_l)=1. Rational prime valuations and gcd(l,l−1)=1 force c to be a rational l-th power (including sign since l is odd). Dividing b by that rational root would put an l-th root of zeta_l in Q(zeta_l), impossible by cyclotomic degrees (order l²).

For l=2 and even m>=4, take n=2 first, giving a rational nonzero eigenvalue b_2 with c=−b_2². If 4|m use n=4; then (b/b_2)²=−i in Q(i), impossible since a square root has order eight. Otherwise m=2 mod 4 and has an odd prime divisor n. Then (b/b_2)²=−zeta_n; a square root has order 4n, again impossible in Q(zeta_n). This proves the lemma.

Thus for m>=3, e and m are coprime. For m even e is necessarily odd; if D is odd this also follows from e|D.

## 3. Singleton classes and all powers of two

Map each k-augmentation module into L by (a_x)↦sum_(x∈B) a_x x. This is H-linear and nonzero (roots distinct), hence injective by irreducibility. When e=1 the modules are pairwise nonisomorphic, so their images sum directly by semisimplicity. For each s coprime to D, the full Fourier vector with entries zeta_D^(sj) restricts to a nonzero augmentation vector on each B_i: those m coefficients form a multiple of all powers of the nontrivial primitive m-th root zeta_D^(sr). Its full image cannot vanish. In particular the s=p mod D inverse-branch Fourier sum in the cited §5 is nonzero. The divisor/first-coefficient argument there gives the asserted nonvanishing at p−1>2((D−1)!+1) (if s=1, use the leading coefficient directly). This does not require G itself to be 2-transitive.

For D=2^j, choose a geometrically indecomposable right factor of positive nonlinear degree m by repeatedly decomposing right factors if necessary. If m=2, centering the quadratic makes f a polynomial in (X−c)^2. The center c is in F_q (the coefficient of X^(D−1) determines it) and the elementary trace-count parity proof applies. Otherwise m is composite even and r is a power of two, so the lemma forces e=1. This proves A.

More generally if all prime divisors of r are odd primes dividing m, or a factor two with even m>=4, the lemma forces e=1. This subclass needs no Ritt theorem.

## 4. Odd equivalent classes force a coprime monomial swap

Suppose e>1 is odd and coprime to m, with 2-transitive K_B. Use sigma=tau^(r/e); the construction above gives M^e=cP and MP=PM. Choose k_0 with e k_0=1 mod m. On a P-eigenspace at zeta_n, n|m, n>1, b/zeta_n^k0 belongs to Q(zeta_n) and has e-th power c. The ratio of any conjugate to itself is an e-th root of unity in Q(zeta_n). No nontrivial one exists: e odd and gcd(e,n)=1, and cyclotomic fields of coprime conductors are linearly disjoint by CRT and multiplicativity of phi. Hence b/zeta_n^k0 is rational. Since e odd all these eigenvalues must give the same rational e-th root u of c. Therefore M=u P^k0.

Consequently F/u=P^k0 S^(-1) is induced by an H-equivariant bijection B'→B_0. Conjugate by powers of tau and compose to obtain H-equivariant bijections between every pair of equivalent blocks. Each is unique: the centralizer of a 2-transitive action on m>=3 points in S_m is trivial, as the stabilizer of any point is transitive on all others. They satisfy the cocycle identity by uniqueness; conjugation by G preserves them.

Form a new partition of roots by putting corresponding points from all e equivalent blocks into a class of size e. It is G-invariant by the equivariance and uniqueness. The partition into unions of equivalent blocks is also G-invariant, of block size em. By the polynomial block/Galois correspondence, there is a polynomial right factor F_0 of f of degree em with two factorizations
F_0=A∘h=B∘h', deg A=deg h'=e, deg B=deg h=m.
Indeed invariant block partitions give intermediate fields; Lüroth and the unique pole at infinity give polynomial generators. Refinement of partitions gives refinement of factorizations. This works over k.

Invoke the tame coprime-degree Ritt II theorem, e.g. J. von zur Gathen, *Normal form for Ritt's Second Theorem*, Finite Fields Appl. 27 (2014), 41–71, [arXiv:1308.1135](https://arxiv.org/abs/1308.1135). Its hypotheses hold since gcd(e,m)=1 and p>D. Up to compatible affine changes the factorizations are a Dickson swap, or a monomial swap
X^e∘(X^v R(X^e))=(X^v R(X)^e)∘X^e
(or with the degree roles reversed), where gcd(v,e)=1. The Dickson swap makes h affine equivalent to a Dickson polynomial, impossible for composite indecomposable h (D_ab(X,A)=D_a(D_b(X,A),A^b)), and likewise for prime h of non-affine geometric monodromy (the Dickson parametrization has dihedral or cyclic monodromy). The alternative monomial orientation where h itself is a power is excluded for these same types. Hence h' is affine equivalent to X^e, h to X^v R(X^e), and B to X^v R(X)^e. Choose v>0 since gcd(e,m)=1.

It follows f(X)=F((X−c)^e) over k; c belongs to F_q by the X^(D−1) coefficient of f (p>D, e>1). Translating to that center shows F belongs to F_q[X]. If gcd(e,q−1)>1 the orbit proof gives nonvanishing. Otherwise X↦X^e permutes F_q, S_q(f)=S_q(F), and gcd(D/e,q−1)>1.

Crucially F still has a geometrically indecomposable right factor of degree m of the same good type, B up to an affine input change. If B had proper right-factor degree n|m, 1<n<m, then f would have invariant partitions of sizes ne and m. Their intersection is an invariant partition of size gcd(ne,m)=n, because both partitions are cosets under the regular D-cycle. This refines the h partition, giving a proper polynomial decomposition of h by the same intermediate-field argument. Thus B is indecomposable, without needing Ritt I.

For composite m this suffices. For prime m with non-affine geometric monodromy of h, the affine prime-degree ramification argument in the earlier manuscript §5 says the only affine possibilities for B are affine equivalents of monomials or Dickson polynomials. Since h is not a monomial, R has a nonzero root; B in the normal form has a multiple root of order at least e>=3 and a distinct zero at X=0 (v>0). A nonzero-parameter Dickson polynomial has no ramification index >2, whereas a translated/scaled monomial has its only ramified fiber totally ramified. Both are excluded by this fiber of B. Hence B retains non-affine geometric monodromy.

Theorem B follows by induction on D: use §3 for e=1; the lemma makes e odd and coprime to m under the hypotheses; the monomial swap gives the orbit obstruction or a strict degree reduction preserving the good right-factor type, and the prime bound is monotone. For m=2 the earlier parity proof applies. No arbitrary output scaling has been used as a sum invariance.

## 5. Residual families

For odd D any geometrically indecomposable right factor is composite (covered) or prime. For prime m the non-affine case is covered; the affine prime case consists of monomials and Dickson polynomials by the earlier tame Riemann–Hurwitz argument. A monomial factor yields the orbit obstruction or permutation-power reduction; iteration terminates because degree decreases and the gcd condition is preserved. Thus any odd-degree zero must reduce to one with a prime-degree nonzero-parameter Dickson right factor.

For even D the additional unresolved situation is odd m and an even isotypic class size; if equivalent modules are in fact permutation-equivalent, the same transversal-block/Ritt argument gives an even power orbit or Dickson swap. No zero is asserted to exist. The new theorem settles all D=16,32,64,... uniformly; the previous degree-eight coefficient argument retains its smaller explicit bound. The block-kernel and rational cyclotomic obstruction and transversal-partition reduction are new author-level mathematics, not an end-to-end Lean formalization. Independent review and scoped priority remain pending. The full Wan conjecture and rational-branch question remain open; no original count increment.
