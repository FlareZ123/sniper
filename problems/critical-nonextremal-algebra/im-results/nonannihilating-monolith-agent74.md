# Nonannihilating monoliths cannot enlarge a three-dimensional single generator

Agent 74, 2026-12-06. Issue #4060, companion to Bahturin–Olshanskii P6. **Author-level analytic theorem, independent review and external priority pending; no original-count increment.**

## Statement

Let F be any finite field of cardinality q. In the fixed-field signature of arbitrary bilinear (not necessarily associative or unital) algebras, let A be critical, dim A > 3, and let D have dimension 3 with var(A)=var(D). Then the monolith M of A and the monolith N of D are one-dimensional annihilator ideals: AM=MA=0 and DN=ND=0.

This removes the entire nonzero-action case, not just two-coordinate or scalar-fibre constructions, from the outstanding single-generator minimum problem over F3 and fields of Mersenne-prime multiplicative order. It does NOT prove that the remaining annihilating case is impossible. The original P6 priority gate is unchanged.

## 1. Minimal subdirect product and shared action quotient

Use the minimal finite subdirect representation lemma in [Agent 7's monolith-action bound](small-generator-structural-obstruction-agent7.md), exact blob 698620696a4d345ae4e7684a580a2d44444303ee. Choose f:S -> A surjective with S a subdirect subalgebra of a finite product of sections B_i of D, minimizing the numbers of factors lexicographically by descending dimensions. In the finite field setting, finite products suffice by taking the finite space of term functions on the generators. The lemma gives SI factors B_i and one-dimensional monoliths N_i, with every supported N_i contained in S and mapped isomorphically to M. They are square-zero. The transported joint left/right action on each N_i agrees on S with the action on M; its common rank is at most one. Every B_i has dimension at most three. These conclusions use criticality of A and do not assume criticality of D.

First, at least one factor has dimension three, irrespective of the action rank. If all had dimension at most two, the same monolith-action bound applied with d=2 would force rank zero and one-dimensional annihilator monoliths. A two-dimensional such SI factor has basis v,z, z annihilating, v*v=k v+a z. If k is nonzero then F(v+(a/k)z) is an ideal disjoint from Fz, impossible. Thus k=0 and the factor is commutative and all triple products vanish. One-dimensional square-zero factors obey the same identities. Hence A is commutative with all triple products zero; A^2 is in its annihilator, which is exactly M because every nonzero annihilator line is an ideal. Any two elements of A lie in the proper subalgebra spanned by them and z. An identity of all proper subalgebras, after expanding bilinearly and discarding triple products, is a sum of linear and quadratic terms. Evaluate on single variable supports and pairs of variable supports, subtracting single-support contributions from pairs; every term has support at most two, so this recovers its value on arbitrary tuples. Thus every such identity holds in A, contrary to criticality. This also proves D is SI, because a dimension-three section of D is D itself.

Assume for contradiction that the rank is one. Write M=Fz; choose fixed scalars l,r, not both zero, so that on M the actions of a are l alpha_A(a), r alpha_A(a). Likewise normalize nonzero linear forms alpha_i on the factors, with alpha_i(s_i)=alpha_A(f(s)) for all s in S. Each N_i lies in ker(alpha_i). The dimension-three factor D has rank-one action. We use a common normalized alpha on every D copy.

For each i, let T_i be the largest two-sided ideal contained in ker(alpha_i). Equivalently, T_i is the intersection of kernels of alpha_i composed with every finite sequence of left and right multiplications (including the empty sequence); the latter intersection is itself an ideal. For any s in S, if s_i lies in T_i, apply arbitrary such multiplication contexts in S. The common action equality makes their alpha_j values vanish for all j. Subdirectness allows arbitrary context multipliers in the jth factor to be lifted to S, one by one. Hence s_j lies in T_j. The maps S -> B_i/T_i therefore have the same kernel and isomorphic images.

In D, N is contained in the two-dimensional K=ker(alpha). If K is not an ideal, the maximal T is N and D/T has dimension two. Every B_i/T_i then has dimension two, forcing every B_i to have dimension three and T_i=N_i. The joint quotient of S by the sum of supported N_i has dimension two, whereas it surjects onto A/M of dimension at least three. Contradiction. Thus K is an ideal. In all factors the common quotient is one-dimensional with product alpha(xy)=k alpha(x)alpha(y) for a fixed scalar k. For dimension-two factors ker(alpha_i)=N_i. (For a dimension-one factor rank one with square-zero monolith is impossible.)

## 2. Table and the generator-number obstruction

Choose basis e,u,z of D with alpha(e)=1, K=span(u,z) and N=Fz. Write its multiplication:
    
    e e = k e + a u + eta z
    e u = b u + gamma z       u e = c u + delta z
    u u = d u + iota z
    e z = l z                 z e = r z
    u z = z u = z z = 0.

Write P=D/N. Its ideal Fu is annihilated by N in any lift. There is no subalgebra complement to N in D: such a complement would contain the lift of Fu as a nonzero ideal of D disjoint from N, contrary to SI. Consequently any lifts of a generating tuple of P generate D.

Let T be the image of S in the product of all B_i/N_i. Since S contains the sum of the supported N_i, the map to T has precisely this sum as its kernel, and T surjects onto A/M. The common alpha form factors through T and A/M. On D copies, coordinates of T are of the form (x, beta_i), with beta=x beta0+V, where V is a linear subspace of the zero-alpha coordinate space F^I, I the set of D copies. Each projection of V to F is surjective, by subdirectness. Two-dimensional factors contribute only the common alpha coordinate after quotienting.

Generator-number lemma: if D is generated by g elements, D belongs to var(A), and no g-tuple generates A, then D belongs to the variety of all proper subalgebras of A. Indeed, take any identity in that variety. Substitute arbitrary g-variable terms for its variables. Every evaluation on a g-tuple of A lies in a proper subalgebra and satisfies the substituted identity, hence the identity holds in A and in D. Evaluate the g generators in D and use arbitrary term substitutions to obtain the original identity on all of D. If var(D)=var(A), this contradicts criticality of A.

Suppose d=0. In T the zero-alpha kernel has zero multiplication, and multiplication by any alpha-one element acts on that kernel by b on the left and c on the right. Every one-generated subalgebra lies in the span of x and x*x-k alpha(x)x; that span is closed by the preceding rules. The same is true in every quotient, including A/M. If the affine polynomial a+(b+c-k)s is nonzero for some s in F, then e+s u generates P by squaring and subtraction, and its lift generates D. But A/M of dimension at least three is not monogenic, so neither is A, contradicting the generator-number lemma. Otherwise the affine polynomial vanishes for every s; a=0, b+c=k (also over F2). Then P and T satisfy the product rule xy=b alpha(x)y+c alpha(y)x, inherited by A/M. Any subspace is closed, so A/M cannot be generated by two elements. D is generated by lifts of e,u. Again the generator-number lemma gives a contradiction. This excludes d=0.

## 3. Idempotent blocks and exact table of A

If d is nonzero, replace u by d^{-1}u+d^{-2}iota z. After renaming coefficients, u*u=u. At least one of gamma,delta is nonzero (otherwise Fu itself is an ideal disjoint from N).

The space V is now a subalgebra of the coordinatewise algebra F^I, with all coordinate projections onto F. Such an algebra is exactly the space of vectors constant on the blocks of a partition of I. For completeness, for each v in V the vector v^(q-1) is the indicator of its support. Taking unions by x+y-xy gives the all-one vector. Define two coordinates equivalent when their values agree on all v in V. Indicators of a class are products of separating indicators 1-(v-v_i 1)^(q-1); thus all block indicators lie in V. Conversely every v is constant on these classes. The product in T of an alpha-one lift with the all-one zero-alpha vector shows b1+beta0 lies in V, hence beta0 lies in V.

Thus S contains a lift e0 whose D coordinates are all e and whose dimension-two coordinates are fixed alpha-one elements; take zero central coordinates. It also contains elements u_j, supported on one partition block and equal to u there, zero elsewhere, with exact orthogonal idempotent multiplication. For a supported z_i of a D copy, write f(z_i)=c_i z with c_i nonzero. Put C_j=sum(c_i over its block) and U_j=f(u_j). If U_j=0 then C_j gamma=C_j delta=0, hence C_j=0. Conversely if C_j=0 and U_j is nonzero, its span is an ideal disjoint from M: this follows from the products with e0, all u_j and central elements, which span S. Impossible by SI. The surviving idempotents are linearly independent modulo M: multiply a relation by an individual U_j; M annihilates each U_j. Along with e=f(e0) and z they form a basis, with m=dim A-2 >=2, and all surviving weights C_j nonzero. The full table is

    e e = k e + a sum_j U_j + eta_A z
    e U_j = b U_j + C_j gamma z
    U_j e = c U_j + C_j delta z
    U_j U_j = U_j; U_j U_i = 0 for i != j
    e z = l z; z e = r z
    U_j z = z U_j = z z = 0.

Here eta_A includes central contributions from possible dimension-two factors. Nothing in the table or argument assumes exactly two factors.

## 4. A complementary line implies noncriticality

If the polynomial a+(b+c-k)h+h^2 has a root h in F, define the proper subalgebras

    L_j = span(e+h sum_{i!=j} U_i, U_j, z) (1<=j<=m),
    L_0 = span(e+h sum_i U_i, z).

Closure follows from the root equation, using the table. In the product of these subalgebras, take the subdirect fibre of tuples with common alpha. The map

    (x_1,...,x_m,x_0) -> sum_j x_j - (m-1)x_0

is a surjective linear homomorphism to A. In coordinates, common alpha is preserved; for U_i all terms other than its own have coordinate h alpha and cancel. Central output is the sum of the separate central coordinates minus (m-1) times the base one. To verify multiplicativity, alpha products are all common; for U_i in the products only its own coordinate pair remains after cancellation of the other base pairs. The central terms split into the common eta_A alpha alpha' term, separate bilinear contributions C_i(gamma alpha beta_i'+delta beta_i alpha'), and the terms l alpha z'+r z alpha'. All obey the same inclusion-exclusion. Surjectivity follows by choosing each free U_i coordinate and one central coordinate independently. The argument works in every characteristic, including when m-1 vanishes in F. A is generated as a variety by proper subalgebras, contradicting criticality.

## 5. No complementary line: the total-weight dichotomy

Assume a+(b+c-k)h+h^2 has no root in F. There can be no dimension-two factor with rank-one monolith action. Indeed, a two-dimensional subalgebra of D avoiding N would be a complement, already excluded. One containing N projects to a line of P; if alpha is nonzero on that line it is complementary to Fu, giving a root; if alpha is zero the action on N is zero (and in an SI subalgebra N is its monolith). The only possible dimension-two quotient of D is P; if SI its monolith is contained in Fu and hence equals the idempotent line Fu, not square-zero. These exhaust dimension-two sections. Thus eta_A=eta C where C=sum_j C_j, including vanished blocks whose weights are zero.

If C is nonzero, the proper three-dimensional subalgebra span(e,sum_j U_j,z) is isomorphic to D by e->e, u->sum U_j, z->Cz. Equal varieties imply noncriticality.

If C=0, use a separating unary identity. Write x=alpha e+sum beta_i U_i+zeta z in A (in D use one block of weight 1). Define Q_i=a alpha^2+(b+c-k)alpha beta_i+beta_i^2. For alpha nonzero Q_i is nonzero by the no-root assumption. If b!=c let W(x)=x(xx)-(xx)x. Its alpha coordinate is zero and its i-th idempotent coefficient is (b-c)alpha Q_i. If b=c, change e to e-b sum U_i (simultaneously in D to e-bu). This makes b=c=0, preserves gamma,delta,l,r and C, and transforms the no-root polynomial by translation; in particular the new a is nonzero. Then W(x)=(xx)(xx)-x(x(xx)) has alpha coordinate zero and i-th coefficient a alpha^2 Q_i. These formulas follow by expanding the displayed multiplication table; the Lean coordinate certificate checks them over an arbitrary commutative ring.

Take H(x)=W(x)^(2(q-1)), using left-associated powers. For a zero-alpha element all powers of degree at least two have zero central coordinate and componentwise powers of idempotent coefficients. Hence H is sum U_i when alpha is nonzero, and zero otherwise. The products xH and Hx have zero alpha. Taking their qth powers removes their central coordinates and fixes each idempotent coefficient. Consequently

    x H(x) - (x H(x))^q = C gamma alpha z,
    H(x) x - (H(x) x)^q = C delta alpha z.

Both are identically zero in A when C=0. In D the total weight is one and at least one of gamma,delta is nonzero, so one identity fails at e. This contradicts equal varieties.

All cases of nonzero action are impossible. The shared rank is zero and both monoliths are annihilating, as asserted.

## Reproducibility and boundaries

[Nonannihilator74.lean](../sims/Nonannihilator74.lean) checks fifteen general ring/table lemmas with Lean 4.36.0-rc2: cubic and quartic selectors, zero-alpha product/powers, left/right extraction for one and two blocks, complementary-subalgebra closure and exact two-block inclusion-exclusion homomorphism. The fifteen printed axiom reports contain only standard axioms (propext, Classical.choice, Quot.sound); no native evaluation axioms or sorryAx. The finite-field indicator argument, minimal-product lemma, generator-number argument and general m-block structural proof are analytic, not claimed end-to-end formalized.

For the original source and independent P6 reviews see [the dossier](../README.md). Independent verification of this new companion should particularly examine the contextual shared-kernel argument, the generator-number lemma in the fixed-field signature, and the exclusion of two-dimensional sections in the rootless case. This proof advances the sharp single-generator frontier but is not a new numbered original solution.
