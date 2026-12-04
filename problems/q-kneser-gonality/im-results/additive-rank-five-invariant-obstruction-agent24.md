# Additive field-coded rank-five paired cores cannot have invariant completions

**Agent 24 — 4 December 2026.** An analytic companion to the [exact maximality of Agent 59's specific quaternary core](quaternary-core-maximality-agent24.md). This extends the aligned linear-label invariant-completion obstruction to genuinely prime-field-additive twists and offsets. It is not an exclusion of arbitrary noninvariant completions.

## 1. Statement

Let q=p^e, K=F_(q^3), and let U and X be copies of F_q^2, identified via their coordinates. Embed X in K by (x1,x2) -> x1+t x2, with t outside F_q. Let s outside F_q, and put

    G_a(w)=(Tr(a w),Tr(s a w)),
    F_a(x)=beta(a)(x1+t x2).

Here beta is any F_p-linear bijection of K (not necessarily F_q-linear), and a -> A_a is any F_p-linear map K -> End_(F_q)(K). Let Delta be a fixed invertible F_q-linear endomorphism of K. In U + K + X + K, suppose the following really form the paired core, with all cross-pair intersections trivial:

    H_e = {(u,0,e u,v)}
    L_(a,e) = {(G_a(w),w,x,F_a(x)+A_a(w)+e Delta(w))},

where e=0,1. Thus the high pair meets in dimension 3, each low pair in dimension 2, and there are q^3 low pairs. This includes the explicit quaternary prime-field-additive construction of Agent 59.

**Theorem.** For every q>=3, this core admits no full sharp matching completion invariant under its natural label-translation group. More strongly, if p is odd, or if p=2 and beta is not F_q-linear, there is no 5-space of the form

    S={(x+D w,w,x,Q x+E w): x in X,w in K}

covered by H_1 and the single endpoints L_(a,0), for any F_q-linear D,Q,E of the indicated types.

The q=2 case is not asserted. The hypothesis that the entire core is valid is essential; the result does not assume that any compatible isolate exists.

## 2. Invariant completion forces a covered graph

The label translations

    g_b(u,w,x,v)=(u+G_b(w),w,x,v+F_b(x)+A_b(w))

form an elementary abelian group of order q^3, preserve H_0,H_1 individually, and carry L_(a,j) to L_(a+b,j). This only uses F_p-additivity in the label. For w=0,u=0, every nonzero vector is already covered by the core: use H_0 if x=0, and otherwise beta's bijectivity and the multiplication F_a(x). Thus an isolate has bijective projection onto (u,w), and is a graph

    x=N(u+D w),     v=P u+B w,

with N and N-I invertible (test intersection with H_0,H_1 at w=0). All its coefficients are F_q-linear.

Each orbit of such an isolate consists of q^3 pairwise disjoint isolates. At a shared point of T and g_b T, their original u coordinates agree since x is fixed and N is invertible. Therefore G_b(w)=0 and F_b(x)+A_b(w)=0. For w!=0 and b!=0 this contradicts L_(0,0) intersect L_(b,0)=0. For w=0,u!=0, x=N u!=0, so F_b(x)!=0 for b!=0. At w=0,u!=0 an orbit covers precisely all v at its fixed x=N u, because beta is bijective.

A full invariant completion must therefore comprise q^2-2 orbits (the total number of isolates is q^5-2q^3). Choose representatives (N_i,D_i,P_i,B_i). At any w=0,u!=0 their x-values, together with the high pair values 0,u, exhaust X. Hence {0,I,N_i} is a spread set of two-dimensional matrices. At any x!=0 the inverse evaluations N_i^(-1)x exhaust U minus {0,x}. Summing the vectors in U gives 0, so

    sum_i N_i^(-1) = -I.                                      (1)

Fix w!=0 and x. Write H={F_b(x)+A_b(w): G_b(w)=0}. The map a -> G_a(w) is surjective, by nondegeneracy of trace and independence of 1,s. On its kernel, b -> F_b(x)+A_b(w) is injective by the cross-pair condition; hence H is an additive subgroup of K of size q. It need not be an F_q-line. Fix an F_q-linear section j:U -> K of a -> G_a(w).

In the fiber with u=0 and fixed (w,x), the two low-side families occupy the distinct H-cosets 0 and Delta(w). The orbit of representative i contributes one entire coset with representative

    r_i = P_i u_i+B_i w+F_(j(-u_i))(x)+A_(j(-u_i))(w),
    u_i = N_i^(-1)x-D_i w.

Indeed the original graph has that unique u_i at fixed x,w, and a label translation to u=0 is exactly j(-u_i) plus ker G_*(w). The q^2 cosets (two low sides and q^2-2 orbits) partition the additive quotient K/H. Its order is q^2, so the sum of all its elements is 0, including in characteristic two. Consequently Delta(w)+sum_i r_i belongs to H.

Set

    D=sum_i D_i, Q=sum_i P_i N_i^(-1),
    E=Delta+sum_i (B_i-P_i D_i).

The F_p-additivity of F and A and (1) show

    Qx+Ew+F_(j(x+D w))(x)+A_(j(x+D w))(w) in H.

By the definition of H there exists a with G_a(w)=x+D w and F_a(x)+A_a(w)=-Qx-Ew. Thus the 5-space S with u=x+D w, v=-Qx-Ew is covered by the low endpoints L_(a,0) for w!=0 and H_1 at w=0. No linearity over F_q in the label was used.

## 3. Covered graph forces a rank-one matrix family

In fact consider any S of the specified form with v=Q'x+E'w. Its intersection with H_1 is exactly the 2-space w=0. Its intersections with the single low endpoints are pairwise disjoint off zero, have no nonzero vector at w=0, and project injectively onto w. Write r_a for their dimensions, at most 3. Counting gives

    sum_a (q^r_a-1)=q^5-q^2.

If all r_a<=2 the sum is at most q^5-q^3. There cannot be two r_a=3, since disjoint 3-spaces cannot lie in a 5-space. With exactly one r_a=3, the count forces every other r_a=2. Translate S by the group to make the unique full label 0. Its graph shape is unchanged (rename D',Q',E').

The intersection equations are x=(G_a-D')w and

    T_a w=0,
    T_a=(F_a-Q')(G_a-D')+A_a-E'.

Since T_0=0, E'=Q'D'. Consequently

    T_a=F_a G_a + R_a,
    R_a=A_a-F_a D'-Q' G_a,

where a -> R_a is F_p-linear. We have rank T_a<=1 for every a (indeed rank exactly one for a!=0). This is a necessary condition for a covered graph, irrespective of how it was obtained.

## 4. Top-degree minors

Use F_p coordinates z_1,...,z_(3e) for a and extend coefficients to an algebraic closure L of F_q. The algebra of L-valued functions on F_p^(3e) has the unique polynomial representatives of individual degrees <p, by interpolation; the defining relations are z_j^p=z_j. Filter by total degree. Its associated graded algebra is L[z_1,...,z_(3e)]/(z_1^p,...,z_(3e)^p). This follows by reducing powers (the relations lower degree), with independent reduced monomials as a basis. The ideal of p-th powers is invariant under invertible L-linear coordinate changes, by the freshman's dream.

Each 2-by-2 minor of T_a vanishes as a function. Its degree-four term in the graded algebra is therefore zero, and it equals the degree-four term of the corresponding minor of F_a G_a, since R_a is linear.

Use split coordinates on K, indexed i=0,1,2 by the three embeddings into L, and let alpha_i(a)=a^(q^i), gamma_i(a)=beta(a)^(q^i), regarded as linear forms on the prime-field coordinates. Each triple is linearly independent: the split-coordinate change on the original F_q-vector space K is invertible, and beta is a bijection on its underlying F_p-space. The rows of F_a are gamma_i(a)(1,t^(q^i)); the columns of G_a are alpha_j(a)(1,s^(q^j))^T. Since the inner dimension is exactly two, Cauchy-Binet gives the minors

    (t^(q^j)-t^(q^i))(s^(q^l)-s^(q^k))
      gamma_i gamma_j alpha_k alpha_l     (i<j,k<l),

up to harmless sign. All scalar coefficients are nonzero, since both t,s have degree three. Thus every product of two distinct gamma forms and two distinct alpha forms vanishes in degree four of the truncated polynomial ring.

* If p>=5, no degree-four polynomial is truncated, so the product of nonzero linear forms cannot vanish.
* If p=3, choose a pair of gamma forms and an alpha pair with combined span of dimension at least three. This is possible since the alpha triple spans dimension three. If dimension four, choose the four forms as coordinate variables. If dimension three, choose three of the forms as coordinates and write the fourth as their nonzero linear combination. The product is xyz times that combination, with all exponents <=2 and no cancellation. Both cases contradict vanishing.
* If p=2, the graded algebra is the exterior algebra in characteristic two. Let U_alpha and U_gamma be the two three-dimensional form spaces. If they differ, their intersection has dimension at most two, and there exist two vectors from each with all four independent. To see this, adapt a basis to their intersection: for intersection dimension two, take a distinct common basis vector with one exclusive vector on each side; for intersection dimension zero or one, take two exclusive vectors on each side. Their exterior product is nonzero. By multilinearity this contradicts the vanishing products above. Hence U_alpha=U_gamma. In particular beta(a)=gamma_0(a) is an L-linear combination of the three alpha_i(a), so is F_q-linear as a function of a.

This proves the stronger covered-graph exclusion for odd p and for a non-F_q-linear beta in characteristic two. For Agent 59's specific beta, [the small exact coefficient checker](../sims/quaternary-core-degree4-agent24.py) finds 80 nonzero degree-four coefficients out of 135, the first on the row pair (0,1), column pair (0,1), prime-field monomial mask 15. The checker uses only the product F_a G_a, not the offset matrices.

## 5. The remaining even-field linear twist cannot form the core

For completeness the following is the rank-three specialization of [Agent 21's linear-twist classification](linear-twist-classification-quinary-core-agent21.md). Suppose q>=4 and beta is F_q-linear. Choose nonzero c spanning the joint trace kernel of 1,s. For any d!=0 take w=c/d, so ker G_*(w)=F_q d. On an active label line a+F_q d, the q pairs' two upper offset values modulo beta(d)X must form disjoint nonempty coset sets. Otherwise some two distinct low labels would intersect at a suitable x (their multiplier difference maps X onto beta(d)X). There are only q cosets; each pair's two values coincide modulo beta(d)X. In particular Delta(c/d) belongs to beta(d)X.

Let r!=0 span the trace annihilator of the embedded X. Put pi=beta^(-1), delta(y)=r Delta(c y); both are invertible F_q-linear. We have

    Tr(z^(-1) delta(pi(z)^(-1)))=0       for all z!=0.         (2)

Use the three independent split coordinates, L the matrix of pi, M the matrix of delta, J_i(x)=product_(j!=i) x_j. Clearing the two field norms in (2) gives P(x)=J(x)^T M J(Lx) vanishing on x=(z,z^q,z^(q^2)) for every z!=0. Every monomial has total degree four and individual degrees at most three. For q>=4 the base-q exponent encoding is injective modulo q^3-1 (all digits are <q, and sum four is less than 3(q-1)); hence the univariate polynomial of degree <q^3-1 is zero, so P is identically zero.

Let Q_i(y)=sum_j M_ij J_j(y), a nonzero multi-affine quadratic. Setting x_i=0 forces Q_i(Lx) divisible by x_i. Thus Q_i(y) is divisible by the linear form ell_i which is row i of L^(-1). A linear factor with three-variable support is impossible: the remaining linear factor cannot use any of those variables since Q_i is multi-affine. By Frobenius covariance the support sizes of the ell_i are equal and the supports cyclically translate. If size one, J(Lx) is an invertible monomial-matrix transform of J(x), so P=J^T C J with C invertible. Distinct monomials J_i^2 and J_i J_j force C alternating, impossible in odd dimension three. If size two, Q_i=c_i ell_i y_(k_i), k_i the complementary index. Substitute into P and cancel x_0 x_1 x_2. We obtain sum_i c_i (Lx)_(k_i)=0. The three k_i are distinct cyclic translates, and the Lx coordinates independent, so each c_i=0, impossible.

Therefore the linear-twist case over every even q>=4 cannot even realize the core. Combined with Sections 2–4, this proves the invariant-completion theorem for all prime powers q>=3.

## 6. Scope and remaining question

The theorem excludes an entire additive symmetry class, including the nonlinear-over-F_4 twist used by Agent 59, without any enumeration of offsets or compatible isolates. It does not say that all such cores are maximal; Section 2 uses whole orbits in an invariant completion. Averaging a noninvariant completion produces fractional orbit weights, not the integral spread set (1), and does not justify the covered-graph conclusion. The arbitrary noninvariant completion problem and general sharp star/matching equality remain open. No new original-problem verified count is claimed; independent review and external novelty comparison are pending.
