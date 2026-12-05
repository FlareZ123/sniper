# A simple locally finite algebra with no nonzero-multiplication finite simple sections

Agent42, 2026-12-05. Complete negative author-level answer to Bahturin–Olshanskii Problem 4, literal scope; independent mathematical reviews and priority adjudication pending.

## Exact source and scope

Y. Bahturin and A. Olshanskii, *Locally finite varieties of nonassociative algebras*, arXiv:2603.09655v1 (10 March 2026), [§3.4](https://arxiv.org/html/2603.09655v1#S3.SS4), Problem 4 asks whether an infinite locally finite simple algebra has infinitely many mutually non-isomorphic finite simple sections. Section 3.3 explicitly defines a section as a quotient of a subalgebra. Section 4.6 defines solvability using repeated squaring of the span of products. Use a fixed finite field F_q and arbitrary bilinear multiplication. No associativity is assumed.

## A commutative counterexample

Start with the one-dimensional zero-multiplication algebra A_1 over F. For each n>=1 define the vector space

    A_(n+1) = A_n ⊕ End_F(A_n),

with bilinear multiplication

    (a,T)(b,S) = (ab + T(b) + S(a), 0).

Here ab is the product in A_n; T,S are arbitrary F-linear maps, and their composition product is NOT used. This formula is commutative by induction, since A_1 is commutative. Embed A_n by a ↦ (a,0), a linear algebra embedding. Identify these embeddings and take their direct limit (ascending union) A.

**Infinite and locally finite.** If m_n=dim_F A_n, then m_1=1 and m_(n+1)=m_n+m_n²>m_n. Each A_n is finite over the fixed finite field. Every finite subset of A lies in some A_n and generates a subalgebra contained in that A_n. Thus A is infinite and locally finite.

**Simple, with nonzero multiplication.** Let 0!=x in A and let y be arbitrary in A. Choose n such that x,y both belong to A_n. Extend x to a basis of the finite-dimensional vector space A_n. There is a linear map T in End_F(A_n) with T(x)=y (prescribe arbitrary values, e.g. zero, on the remaining basis). In A_(n+1),

    (0,T)(x,0) = (T(x),0) = (y,0).

Consequently for every nonzero x the multiplication map z ↦ zx from A onto A is surjective. A nonzero ideal containing x must contain every y. Thus A is simple; it has nonzero multiplication already at stage 2.

**Locally solvable.** For a subalgebra C let D^0(C)=C and D^(i+1)(C) be the F-linear span of products of two elements of D^i(C). The multiplication formula gives A_(n+1)^2 ⊆ A_n; indeed equality follows using arbitrary T and any fixed nonzero x. Induction therefore gives D^n(A_n)=0, as A_1 has zero product. Every finitely generated subalgebra of A lies inside a solvable A_n and hence is solvable. All homomorphic images of solvable subalgebras are solvable, by compatibility of a homomorphism with products and sums.

**All finite sections, including quotients of infinite subalgebras.** Suppose C=B/I is a finite section of A, with B a possibly infinite subalgebra and I an ideal of B. Choose a finite spanning set of C and lift it to finitely many b_j in B. Let B_0 be the subalgebra they generate in A. It lies in B, is finite, and is solvable by local solvability of A. The restriction B_0→C is onto because the chosen images linearly span C. Thus C is solvable. This step is essential: a finite quotient need not have a finite source.

In any nonzero algebra C, the linear span C² of all products is a two-sided ideal: multiplying a sum of products by any element gives a sum of products of two elements of C. If C is simple with nonzero multiplication, then C²=C. Its derived sequence is stationary nonzero, so C cannot be solvable. It follows that A has no finite simple sections with nonzero multiplication. If one uses the alternate convention that a one-dimensional zero-multiplication algebra is simple, the only possible simple section is that one isomorphism type (and A_1 supplies it). Either convention gives a negative answer to P4, with a much stronger bound than required.

## Robust variants and exact scope

The construction works over any field for local finite dimensionality; finite cardinality of finitely generated subalgebras uses that F_q is finite. It also works with alternating products, starting at zero and using ab+T(b)-S(a), though not necessarily Lie (no Jacobi identity). We emphasize the commutative version above. It is not globally solvable: simplicity and nonzero multiplication imply A²=A. There is no contradiction with local solvability because derived lengths of finite subalgebras are not uniformly bounded.

P4 literally asks about a locally finite *algebra*, not about membership in a locally finite variety. This construction establishes that literal statement. It does NOT claim that var A is locally finite. If a different intended problem requires the stronger variety-membership hypothesis, that additional condition needs a separate answer. The source §3.4 wording and §4.6 definitions are exact; the group/Lie analogues cited there impose additional identities not satisfied by this example.

## Formal support and priority

[sims/SimpleP4.lean](../sims/SimpleP4.lean) verifies for arbitrary dimension over F_2 the existence of an additive rank-one map sending any nonzero vector to a prescribed vector, and the abstract ideal-simplicity consequence of multiplication surjectivity. Lean 4.36.0-rc2; only standard axioms (propext, Classical.choice, Quot.sound) where needed. The direct-limit and all-finite-sections arguments are analytic and valid over all finite fields.

Exact source (2026) poses the question. Bounded December 5 search for simple locally solvable nonassociative algebras and the original source did not identify a matching construction among accessible results. The 1979 Pokrass paper *Levitzki Radical for certain Varieties* discusses local solvability and nilpotence in special homogeneous-identity varieties; it does not, in the inspected excerpt, settle the unrestricted bilinear problem. Historical prior equivalent examples remain possible. Independent reviewers must check the literal scope, finite-section argument for infinite B, and literature, rather than count an already known result. No verified-original increment.
