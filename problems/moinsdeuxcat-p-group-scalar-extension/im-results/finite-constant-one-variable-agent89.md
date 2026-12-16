# Positive single-field exact scalar extension on F2(t)^perf

Agent 89, 2026-12-13. Author-level new companion; independent review and external priority pending. No new original-problem count. This resolves the prime-two, prime-constant instance of the finite-constant one-variable case left open by [Agent 6](rational-field-obstruction-agent6.md).

## Theorem

Let K be the perfect closure of F2(t), with its natural additive group and the action of its entire field automorphism group. There exists a functor from finite 2-groups to groups preserving all short exact sequences, together with a coherent action of Aut(K/F2) by natural automorphisms, whose value on C2 identifies equivariantly with K^+.

In fact the additive group K admits an Aut(K/F2)-invariant Boolean ring structure (not the field multiplication). The construction is an equivariant additive-module isomorphism with the ring of locally constant F2-valued functions on a full two-sided symbolic shift. This does not give naturality for non-surjective field self-embeddings or across fields, and does not contradict the verified negative bifunctor theorem. It also does not assert existence of a finite-field recovery natural in embeddings of the prime field.

## 1. The automorphism group

Put G=PGL_2(F2)=S3, acting by Möbius transformations, and let z be the absolute Frobenius x->x² on K, an automorphism since K is perfect. These actions commute. Every automorphism of K sends t to an element f(t)^{2^{-n}} for a nonconstant rational function f over F2. Equality of the perfect closures of F2(t) and F2(f(t)) is equivalent to the finite extension between them being purely inseparable. Write f=g(t)^{2^j} with g separable as a rational function (derivative nonzero); the separable degree is deg(g). Thus deg(g)=1 and g is Möbius. Consequently Aut(K/F2)=G x <z>, where <z> is infinite cyclic; their intersection is trivial since nonzero Frobenius powers have nontrivial purely inseparable degree, or inverse powers do not lie in F2(t).

Set S=F2[z,z^{-1}], the Laurent-polynomial ring, a PID. We compare modules over S[G].

## 2. Frobenius modules of rational perfect closures

For any rational coordinate v, the additive S-module F2(v)^perf is
    F2 (with z acting as 1) direct sum S^{(N)},
with countably infinite free rank.

Here is an explicit proof. Over the algebraic closure of F2, partial fractions express any rational function uniquely as a constant, polynomial monomials of positive degree, and principal terms a_(alpha,n)/(v-alpha)^n for finite poles alpha and positive orders n, finitely many nonzero. Rationality over F2 means that the polynomial coefficients and constant belong to F2 and the principal coefficients form Galois-equivariant tuples: a_(alpha²,n)=a_(alpha,n)². For each orbit of a pole of degree d, the coefficient space at a fixed order n is the additive F_(2^d). Frobenius of the rational function doubles all positive polynomial degrees and all pole orders and squares all principal coefficients, preserving the pole orbit. For each positive odd degree or order, choose an F2-basis of its coefficient space. Forward Frobenius iterates of these choices, together with 1, form an F2-basis of F2(v): the order or degree has a unique factorization as odd times a power of two, and coefficient squaring is bijective. Passing to the perfect closure adds the negative iterates and no new relations, since every finite relation can be raised to a common Frobenius power. This proves the claimed decomposition, including its countably infinite rank.

In particular the z^n-fixed space for every nonzero n is precisely F2. The same fact follows from the absence of algebraic constants beyond F2 in a purely inseparable extension of F2(v).

## 3. The Boolean module

Let X=G^Z with the product topology (G finite discrete). Let R be the ring of locally constant F2-valued functions on X, with pointwise operations. Compactness makes each such function a cylinder function, depending on a finite set of coordinates. Let G act diagonally by left translation on X, inducing the inverse-pullback action on R; let z shift the coordinate functions so that a function of position 0 becomes the corresponding function of position 1. These actions commute and are ring automorphisms.

Choose a basis of the six-dimensional F2-space of functions G->F2 consisting of 1 and five other functions. Tensor bases on finite coordinate sets, compatible under adjoining a constant factor, give a basis of R indexed by finitely supported nonempty labelings of Z by those five functions, together with 1. Every nonempty finite support has an infinite shift orbit. Therefore, as an S-module,
    R = F2 direct sum S^{(N)}.
The z^n-fixed space for every nonzero n is exactly the constants.

The target is to show K and R are isomorphic as S[G]-modules, not as fields or rings.

## 4. The two blocks of F2[S3]

Write rho for a 3-cycle, tau for an involution, with tau rho tau=rho^{-1}. The central idempotent e=1+rho+rho² has eF2[G] isomorphic to F2[C2] (basis e,e tau). Its complementary central block (1-e)F2[G] is M2(F2).

For the latter assertion use the natural two-dimensional representation of GL2(F2)=S3 with rho and tau represented by
    Rho = [[0,1],[1,1]], Tau = [[0,1],[1,0]].
Their relation is the stated dihedral relation. I+Rho+Rho²=0, so e acts as zero. The matrices I,Rho,Tau,Rho Tau are linearly independent (indeed they span the four matrix units), so the image is all M2(F2). The complementary block has dimension four, giving the isomorphism. The same block decomposition after extending scalars to S is S[C2] and M2(S).

We compare the modules in these two blocks separately.

## 5. The defect-zero block

The complementary modules (1-e)K and (1-e)R have no S-torsion (the only torsion of either entire module is the constant line, annihilated by 1-e). They are free over S: each injects into the free quotient of the respective entire module by constants, and a submodule of a free module over a PID is free, even in infinite rank.

Both complementary modules have countably infinite S-rank. For K take closed finite poles of arbitrarily large degree d coprime to three. A degree-d closed pole cannot be stabilized by rho: rho would permute its roots commuting with the transitive d-cycle of arithmetic Frobenius, hence act as a power of that cycle, whose order divides both d and 3. This would fix each of d>2 roots, impossible for a nonidentity Möbius transformation. Infinitely many such poles exist by irreducible polynomials over finite fields. Choose one pole P from each of infinitely many disjoint rho-orbits of closed poles, and a rational function f_P with pole just P, for example 1/P(t). Then (1-e)f_P=rho f_P+rho² f_P has nonzero poles at two distinct closed points, and no poles from another selected orbit. For fixed P its distinct z-iterates have distinct pole orders (in a common perfect-root field raise a finite linear combination to a high Frobenius power). Thus these elements are S-linearly independent.

For R, choose any nonzero v in the complementary block of the one-coordinate function space F2^G (the regular G-module), hence v is nonconstant. For d>=2 put
    h_d(x)=v(x_0) 1_{x_1=x_(d+1)}.
The equality factor is G-invariant, hence h_d belongs to (1-e)R. In the tensor basis the equality factor has a nonzero two-coordinate component: for three distinct letters A,B,C the mixed difference at (A,A),(A,C),(B,A),(B,C) is 1, whereas every sum of separate one-coordinate functions has mixed difference zero. Therefore h_d has a nonzero three-coordinate component at support {0,1,d+1}. These support shapes for different d are distinct even modulo translation. In a finite S-linear relation, nonzero three-coordinate terms cannot be canceled by the lower-support terms, by other d, or by other shifts of the same d. Hence infinite S-rank.

Now any module M over M2(S) is isomorphic to S^2 tensor_S E_11 M via matrix units. The multiplicity module E_11 M is a direct summand as S-module, hence free, of countably infinite rank for each of the two modules just considered (since M is two copies of that multiplicity module). Choose an S-basis isomorphism of their multiplicity modules. This gives
    (1-e)K isomorphic to (1-e)R over S[G].

## 6. The principal block as a self-extension

The e-blocks are K_0=K^{<rho>} and R_0=R^{<rho>}; only the involution tau acts nontrivially in this block. Write L=K^G and B=R^G.

By the fixed-field theorem for finite automorphism groups and Lüroth's theorem, F2(t)^{<rho>} is a rational function field in one coordinate over F2. Taking perfect closures commutes with these fixed fields, because fixed elements can be raised to a common Frobenius power and purely inseparable roots are unique. Tau acts nontrivially on the rational fixed field and is an involution. Every involution in PGL2(F2) is conjugate to translation; choose a rational coordinate v with tau(v)=v+1. Put u=v²+v. Then
    K_0=F2(v)^perf, L=F2(u)^perf.
The second equality follows first on rational fields from the degree-two separable map v->v²+v and then by perfect closure.

Put D=tau-1. On K_0, D has kernel L and image L, since for l in L, D(l v)=l. Thus K_0 is a short exact self-extension of L as S-module with D identifying its quotient with L. Choose v itself as the lift of 1 under D; (z-1)v=u.

On R_0, use b(x) equal to the sign of x_0 (0 for even permutations, 1 for odd). Then b is rho-invariant and tau(b)=b+1. For f in B, D(f b)=f. Hence the same self-extension holds, now of B, with lift b of 1 and
    c=(z-1)b in B.

The invariant B contains constants and B/F2 embeds into the free S-module R/F2, so B/F2 is free and the quotient sequence splits over S. It has countably infinite rank: equality functions 1_{x_0=x_d}, d>=1, are invariant and have nonzero two-coordinate components of different support widths, proving S-independence even modulo constants. Consequently both L and B have S-module structure F2 direct sum S^{(N)}.

Two distinguished classes must be compared:
    u notin (z-1)L+F2,
    c notin (z-1)B+F2.
For the first, suppose y²+y=u+d for y in F2(u)^perf and d in F2. Raise to a sufficiently high Frobenius power to get Y in F2(u) with Y²+Y=u^{2^n}+d. Subtract the Artin-Schreier expression of sum_(i=0)^(n-1)u^{2^i} (empty if n=0), reducing to a rational solution Y'²+Y'=u+d. This is impossible at infinity: a pole of Y' of positive integer order gives an even pole order on the left, while no pole gives no pole; the right has pole order one.

For the second, if c=(z-1)y+d with y in B and d constant, then w=b+y satisfies (z-1)w=d. Apply z+1 to obtain z²w=w, so w is constant by Section 3. But tau(w)=w+1, contradiction.

## 7. Matching the principal extensions

Because L and B are both F2 direct sum a countably generated free S-module, there is an S-isomorphism f:L->B taking 1 to 1 and satisfying
    f(u)=c mod (z-1)B.
Indeed reduce modulo z-1. The two distinguished vectors have nonzero image in the quotient by the constant line. Choose bases of the free parts and use a finite invertible F2-linear change of basis to send one nonzero finite-support vector to the other (lift the same matrix over S). If the two constant coordinates differ, modify the image of one free basis vector by adding 1; this is an invertible S-linear triangular adjustment. This proves the asserted congruence without requiring u or c themselves to be unimodular vectors over S.

For each free S-basis vector l_j of L choose an arbitrary lift v_j in K_0 under D, and a lift b_j in R_0 of f(l_j). Choose y in B with f(u)-c=(z-1)y, and send v to b+y. Send the kernel L by f, and extend S-linearly on the lifts v_j and v.

This defines an isomorphism of self-extensions. Explicitly K_0 is generated over S by L, the v_j, and v, with exactly the relation (z-1)v=u besides the internal relations of L: projecting any relation via D gives the zero coefficients on the free basis and a multiple of z-1 on the lift of 1; substituting the displayed relation reduces it to L. The same presentation holds in R_0 with f(l_j), b_j, b+y and f(u). The map commutes with D, hence tau, and with rho which acts trivially. Thus
    eK isomorphic to eR over S[G].

Combine Sections 5 and 7 to obtain an equivariant additive isomorphism K^+ -> R^+. Transport pointwise multiplication of R to K. It is Boolean, since every function has square equal to itself, and invariant under the entire field automorphism group.

## 8. Exact functor

For any finite 2-group P define F(P) to be the group of locally constant maps X->P, with pointwise multiplication. A homomorphism of finite groups acts by postcomposition. A short exact sequence stays exact: kernels and injections are checked pointwise, and a locally constant map to the quotient lifts by choosing one preimage for each of its finitely many values and using the same clopen fibers. The G and z actions on X induce commuting natural automorphisms of all F(P), hence the full Aut(K/F2) action. F(C2)=R^+, which is identified with K^+ using the constructed equivariant isomorphism. This proves the theorem.

The construction uses no prescribed multiplication of the field K, and no naturality for noninvertible embeddings. Indeed the earlier A85 obstruction for self-embeddings of F_(p²)(t)^perf has strictly stronger naturality than the present theorem, and A6's negative cases require infinitely many constant translations or a second variable.

## 9. Supporting evidence and frontier

Five named strict Lean checks in ../sims/FiniteConstantScalar89.lean, using Lean 4.36.0-rc2: all sixteen matrix span cases and independence, the mixed-difference witness, an abstract fixed-point obstruction, and exact-extension injectivity. Two are axiom-free; the others use only standard Lean axioms. The group/module/field and topology arguments are mathematical, not fully Lean formalized.

This is a new positive resolution for the exceptional K=F2(t)^perf under automorphism-only naturality. It does not settle finite constants of larger size or other primes. The proof suggests studying the cyclic-defect blocks of PGL2(F_q) over Laurent-polynomial rings and their principal self-extension classes. A finite-constant field with more automorphisms need not have the same module decomposition. Independent review and external priority remain pending.
