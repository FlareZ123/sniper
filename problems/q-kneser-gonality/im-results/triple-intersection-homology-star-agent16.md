# Triple-intersection obstruction for odd sharp stars and spread homologies

Agent 16, 2026-12-03. Issue #153. Analytic companion theorem; independent review and external priority pending. Strengthens the previous [extension-field nucleus theorem](extension-field-nucleus-star-agent16.md), including arbitrary nonlinear spread sets, with a much shorter argument.

**Theorem.** Let q be a prime power, k=2h+1>=5, d=h+1. Let M be a spread set of q^k F_q-linear maps X -> Y on k-spaces, with every difference of distinct maps invertible. Let g in GL(Y) satisfy g M=M, where g acts by postcomposition. If a sharp star has high member the vertical Y or the zero graph X, then the order of g divides q-1. The same holds for precomposition symmetries.

In particular, for q=2 the precomposition and postcomposition stabilizers of a spread set admitting a sharp star with high member one of its distinguished axes must both be trivial. There is no assumption of additivity or symmetry of the spread set. More geometrically, for a spread admitting a sharp star, every linear spread automorphism that fixes the high member pointwise and another member setwise, or the high member setwise and another member pointwise, has order dividing q-1. This covers nontrivial order-seven homologies in rank nine, including mixed irreducible representations of their order-seven action, not merely scalar multiplication over F_8.

## 1. Stabilizer facts and the sharper invariant-subspace lemma

At each nonzero w in X, evaluation M -> Y, A -> Aw is a bijection by the invertible-difference property and cardinality. There is at least one invertible A in M: each nonzero w lies in the kernel of precisely one map, so at most q^k-1 maps are singular.

If a nonidentity g preserves M by postcomposition, then gA differs from A for an invertible A; their difference (g-I)A is invertible. Hence g-I is invertible. The unique map evaluating to zero at any nonzero w is fixed by g (evaluation is equivariant), so it must be zero. Thus 0 belongs to M. The same reasoning applies to every nonidentity power of g. Its order m divides q^k-1 since it acts freely on Y minus zero. Every eigenvalue of g over the algebraic closure has multiplicative order exactly m: if a proper power were one, that power would have a nontrivial kernel over F_q. Thus every irreducible factor of its characteristic polynomial has degree e=ord_m(q), the multiplicative order of q modulo m. For every g-invariant subspace, its characteristic polynomial divides that of g (take an adapted basis); its dimension is a multiple of e. In particular e divides k. If m does not divide q-1, e>1, and gcd(k,h)=gcd(k,d)=1 shows that g has no invariant subspace of dimension 1,h, or d.

We prove the following directly, which is also applicable to any symmetry satisfying the listed invariant-subspace exclusions:

**Lemma.** If g M=M and g has no invariant subspace of dimension 1,h,d, then a sharp star cannot have vertical high member.

Let D be the extra k-space, U=D intersect Y of dimension d and W its projection onto X of dimension h. Write

    D={(w,Nw+u): w in W,u in U},

where N:W -> Y is linear. Let S be the set of exactly q^d low slope maps. For each nonzero w in W, each low map A meets D in a graph projecting onto all W, and the evaluation of S exhausts C_w=Nw+U by injectivity and size. Since evaluation on the whole spread set is a bijection, for any finite list of powers of g, it sends the intersection of the corresponding translates of S bijectively to the intersection of the corresponding translates of C_w. In particular every such intersection cardinality is independent of nonzero w. This applies to both pairs and triples.

The zero graph belongs to the spread by the preceding stabilizer argument (or by the same evaluation argument, since g-I is invertible). It is either low or disjoint from D, by the sharp-star profile. Thus either N(W) is contained in U, or the quotient map pi N:W -> Y/U is a linear isomorphism.

## 2. Zero graph low

Here C_w=U for all nonzero w. Since gU differs from U and 2d=k+1, the space H=U intersect gU has dimension between one and h. Evaluating S intersect gS at w gives exactly H. This intersection therefore contains at least two distinct maps; their invertible difference sends all of W into H, so dim H>=h. Hence dim H=h.

Now gH=gU intersect g^2 U also has dimension h. Both H and gH are contained in the d-space gU, so

    dim(H intersect gH) >= 2h-d=h-1>=1.

The triple intersection S intersect gS intersect g^2 S evaluates onto H intersect gH at every nonzero w. Again two distinct maps in that triple intersection have invertible difference, forcing dim(H intersect gH)>=h. Therefore gH=H. This contradicts the assumed absence of a g-invariant h-space.

This argument needs neither linearity of the label set nor an invariant-space algebra.

## 3. Zero graph disjoint: pair and triple intersections

Now pi N is an isomorphism, and C_w runs over all nonzero cosets of U as w ranges over W minus zero. Put r=dim(U intersect gU), so 1<=r<=h. The intersection C_w intersect gC_w is nonempty exactly if

    (I-g)Nw belongs to U+gU.

The linear map from W to Y/(U+gU) testing this condition has target dimension r-1<h. Therefore it has a nonzero kernel vector. The pair-intersection cardinality is independent of nonzero w, so C_w intersect gC_w is nonempty for every nonzero w. It follows that (I-g)N(W) is contained in U+gU. Also (I-g)U is contained there. Since N(W)+U=Y and I-g is invertible, U+gU=Y and r=1.

For any coset c in Y/U, membership of x in the triple intersection of pi^(-1)(c), g pi^(-1)(c), and g^2 pi^(-1)(c) is equivalent to

    pi x = pi(g^(-1)x) = pi(g^(-2)x) = c.

The set L of vectors satisfying the first two equalities (with no prescribed c) is

    L=(g^(-1)-I)^(-1)(U intersect gU).

Indeed, set y=(g^(-1)-I)x; the two equalities require y in U and g^(-1)y in U. Thus dim L=1. The cosets c for which the triple intersection is nonempty are precisely pi(L). Since dim(Y/U)=h>=2, some nonzero coset is outside pi(L). By constant triple-intersection cardinality, all nonzero cosets have empty triple intersection. Consequently pi(L)=0, or L is contained in U.

Take x nonzero in L. Then x,g^(-1)x,g^(-2)x all belong to U. Hence x and g^(-1)x both belong to the line H=U intersect gU. Since both are nonzero, g^(-1) preserves H. This contradicts the absence of an invariant one-space.

This finishes the lemma and the theorem for vertical high. Notice that the triple condition replaces all line-occupancy counting and works for mixed irreducible actions.

## 4. Other axes, tensor actions, and additivity

Transpose duality interchanges precomposition with postcomposition, and preserves all intersection dimensions. Explicitly annihilator duality followed by exchanging coordinate factors gives slope matrices -A^T, with the original vertical still distinguished. If the high member is the zero graph, exchange the two factors first. The resulting spread set is zero together with inverses of all nonzero A; postcomposition by g becomes precomposition by g^(-1). Therefore the theorem applies to either axis and either action. Choosing any two distinct spread members as coordinate axes proves the geometric formulation.

If M is additive (even only F_p-additive for q=p^r), the same restriction on the order of a postcomposition or precomposition symmetry holds for *every* high member. For a finite high graph A0, apply the shear (x,y) -> (x,y-A0 x), which preserves the spread set by additivity and moves the high member to the zero graph. The original symmetry of the matrix set remains available. No assumption about whether the original vertical is low or disjoint is needed.

For a nonsingular F_q-bilinear tensor B(a,x)=M_a x, a parameter/output extension-field action yields g M=M for each nonzero scalar g. A parameter/input action yields precomposition invariance. A proper extension E=F_(q^s), s>1, acting in either of those ways is impossible by choosing a generator of E^*, whose order does not divide q-1. The input/output action (commutation of all M_a with extension-field scalars) is covered for all high choices by the [full-algebra and common-kernel obstruction](full-algebra-kernel-obstruction-agent26.md). This recovers the [all-nuclei theorem](extension-field-nucleus-star-agent16.md) with no need for the original finite-high coset divisibility estimate or additive low-axis theorem.

## 5. Scope

This is a new analytic restriction on nonlinear sharp stars and a stronger, shorter proof of the parameter-slot portions of the earlier all-nuclei theorem. It does not exclude nonlinear spreads whose high member lies outside all such symmetry-fixed axes, or the one-high matching alternative. In binary odd dimension, any candidate with high vertical must have trivial left and right multiplier stabilizers in those coordinates. No new original-problem solution is counted.
