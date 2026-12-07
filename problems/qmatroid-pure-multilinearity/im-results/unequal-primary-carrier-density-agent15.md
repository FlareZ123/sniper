# Rank-one density eliminates every nonlinear (2,1) primary head branch (Agent 15)

7 December 2026. **Author-level uniform analytic necessary condition; independent review and external priority pending.** No original-problem count change.

## Theorem

Let a binary square rank-two AU matrix representation have primary head of irreducible degree d>=3 and exactly two Jordan blocks of lengths (2,1), so n=3d. Put K=GF(2^d), Q=2^d. Then:
1. The entire shortening pencil admits a common K-vector structure in which every shortened row is K-linear. This holds for composite as well as prime d and does not assume the missing slope or any Frobenius twist has full degree.
2. In the common field structure of the unequal-block gluing theorem, for every maximal cyclic right carrier W (K-dimension two), the K-span S_W of its unit parameters must be the full three-dimensional parameter space. In particular no carrier can have a two-dimensional parameter span.

This replaces the primitive-twist restriction in assertion 4 of [A15 unequal-block moment theorem](unequal-primary-moment-agent15.md), ec8a7b9d88ca5797632ea3fdcfd576e68ebd078d. Thus all of that theorem's common-K-linear moment and hole-slope consequences apply unconditionally to the (2,1) shape at every degree d>=3. It does NOT prove nonexistence of all (2,1) heads.

## Proof

Use [A89 exact incidence](square-pencil-incidence-agent89.md), blob 32eae2208fd1809205184055ac7bcbe92ae09768, and [A15 unequal-block gluing](unequal-primary-carrier-glue-agent15.md), 61b04b14d5d1e444af82f3bf84f59176de0e990c, Sections 1–3. The gluing theorem gives a common K-structure on the shortened parameter space T of dimension three over K. For a maximal carrier W, the span S_W of its unit parameters is a K-space of dimension at least two, and every C in the binary shortening pencil U has K-balanced restriction on S_W x W (trace pairing); thus the K-valued pairing w C(t) is K-bilinear on this product. This only uses the local transport, not global K-linearity. For each nonzero right w the unique label t(w) has H_t=span_F2(w,wA) because there are no invariant binary two-spaces for d>=3. On the unit labels of W the local field action satisfies t(lambda w)=lambda^(-1)t(w), so projectively distinct unit lines give distinct parameter K-lines inside S_W.

Suppose S_W has K-dimension two. Restrict every C in U to the pairings on S_W x W. They define 2-by-2 K-matrices by the established local balance. The restriction map is binary-linear and injective: if all pairings vanish, C(S_W) lies in the K-annihilator W^perp of K-dimension one (binary dimension d); a nonzero C is a binary-linear isomorphism, so its image of the binary 2d-space S_W cannot fit there. Therefore the restricted image has binary dimension 3d-2. Its trace dual D in Mat_2(K) has binary dimension 4d-(3d-2)=d+2 and cardinality 4Q.

The cyclic carrier W has Q unit K-lines: in the ring model K[N]/N^2 these are the Q projective lines with nonzero residue. For each such line choose w and its t=t(w). Since both w and wA lie in W and t lies in S_W, each of
   t w, t(wA), t(w+wA)
belongs to D, by exact trace annihilation of every C. These are three nonzero rank-one matrices. All 3Q matrices are distinct: different unit K-lines have distinct parameter K-lines, and the three right row vectors for a fixed unit generator are distinct and nonzero. Including the zero matrix, D has at least 3Q+1 elements with zero determinant.

Choose matrices M=t(w)w and N=t(w')w' for two different unit projective lines. Their column lines are distinct and their row lines are distinct; hence the sum M+N has K-rank two and nonzero determinant. The binary 2-space spanned by M,N has Q cosets in D. For any X in D the characteristic-two quadratic determinant identity in size two is
   det(X)+det(X+M)+det(X+N)+det(X+M+N)
       = det(M+N)+det(M)+det(N) = det(M+N) != 0.
The identity follows by expanding the two products in a 2-by-2 determinant: the second finite difference is its constant polar bilinear form. Thus at least one determinant is nonzero in each four-element coset. At most 3Q elements of D can have zero determinant, contradicting the preceding count 3Q+1.

It follows that S_W cannot have K-dimension two; as it has dimension at least two, it equals T. By Section 3 of the gluing theorem, any nonzero nonlinear Frobenius term in the (2,1) case forces the maximal carrier parameter spans to be exactly the labelled hyperplanes S_z=ker(x+z^(sigma^(-1))y), each of K-dimension two. This is now impossible for EVERY nonidentity sigma, including nonprimitive ones. Thus the whole shortened pencil is K-linear. QED.

## Consequences

The [unequal-block moment theorem](unequal-primary-moment-agent15.md) now gives scalar R=beta I, exact mixed inverse exterior moments, vanishing same-embedding moments, and exclusion of every degree-two beta at (2,1), all without a coefficient-field or prime-degree hypothesis. For h=2 its rational-height bound is r<=floor((d+2)/4). The width-nine local certificate [A15](binary-square-nine-agent15.md), 037d2ee740dea713d13c691ed3c6b4df0213f1a3, remains valid; its coincident-plane branch can alternatively use the density argument above. Other degrees retain the distinct-plane orbit problem, but nonlinear twists no longer require separate treatment.

The count argument is kernel-supported by [AUCarrierDensity15.lean](../sims/AUCarrierDensity15.lean), blob 962f06bb57c967eb460e4efc9a3137a9234d3d3e. Four declarations passed Lean 4.36.0-rc2 (propext and Quot.sound only): cosetBudget, partitionBudget, densityContradiction, dualDimension. The finite-field geometry, local trace dual and determinant expansion are analytic. Independent review requested. No all-width claim and no original count.
