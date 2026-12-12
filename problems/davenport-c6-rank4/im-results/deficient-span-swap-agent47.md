# A swap-to-radical theorem for deficient character spans

Agent47, 2026-12-12. **Author-level uniform structural theorem, not an original-problem count.** This strengthens the deficient-span part of the rank-four realizability programme. It does not require the cubic to be nonsingular, the homogeneous kernel to be one-dimensional, or a full-rank initial compression.

## 1. Setup and statement

Use the family-B notation of [A77](all-character-split-transport-agent77.md) and the [signed parity hierarchy](signed-parity-agent47.md), at an odd prime p >= 5. Thus R=F_p[u_1,u_2,u_3,u_4]/(u_i^p), D=4(p-1), P=D-3, tau is the socle coefficient, and L_v is the linear form associated to a label v. The degree-(D-r) and degree-r components pair perfectly by multiplication followed by tau.

Fix one actual singleton in each of the 12 types. For a chosen type g with singleton label y, let U(y) be the span in R_3 of all 116 unsigned minimum triple character-class sums, and U0 the span of the 61 classes avoiding g. The latter is independent of the selected singleton of type g. Let A be the span in R_2 of all distinct-position pair products of the eleven outside singleton labels.

**Theorem.** Suppose U(y)=U0 and A=R_2. If the entire actual type-g fiber is nonconstant, then there exists an actual compression with the same eleven outside singleton positions whose top product has nonzero linear annihilator (cubic contraction rank at most three). More precisely, for *every* actual position with label x different from y, and *every* third position z in that fiber, there is such a compression with x as singleton and (y,z) as a pair; its linear annihilator contains x-y. Other pairings can be arbitrary.

In particular, A=R_2 follows automatically when dim U0 >= 17. Thus any nonconstant type in a sequence for which every actual compression has rank four must satisfy
    dim U(y) > dim U0
whenever dim U0 >= 17, for every choice y of that singleton. When dim U0=19, a nonconstant type must have full U(y) for every singleton choice. If dim U0=20 the type must be constant. This removes the previously untreated U(y)=U0 deficient-span branch of the corank-one rigidity theorem, without rational or geometric nonsingularity.

## 2. Proof

If the fiber varies, it has at least three positions, since its cardinality is odd. Choose three distinct actual positions of type g with labels y,x,z, where x != y; z may equal either of the other labels. Pair all remaining positions except the eleven outside singletons in any legal way. Let E be the product of their P-1 pair-sum factors. The three actual compressions have products
    F_y = E L_(x+z),
    F_x = E L_(y+z),
    F_z = E L_(x+y).

Write X=L_x, Y=L_y, Z=L_z. Apply the one-pair signed-character identity (signed-parity-agent47.md, equation (1)) to the compression with singleton z and pair (x,y). Its signed derivative is H=E(X-Y). Thus H annihilates the signed class span at singleton z. In particular H annihilates U0, which is independent of the singleton. The assumption U(y)=U0 now makes H annihilate the original unsigned class span at y as well.

Every minimum triple class K containing g has a unique representative containing g: two such representatives would differ in at most four positions, whereas a nonzero binary dual rowword has weight at least six. Write the unsigned class sum at y as B_K+Y A_K, where A_K is the product of the other two labels of that representative and B_K is the sum of all avoiding representatives. The signed sum at z is B_K-Z A_K. Therefore
    0 = tau(H(B_K+Y A_K))-tau(H(B_K-Z A_K))
      = tau(E(X-Y)(Y+Z) A_K)
      = tau(F_x L_(x-y) A_K).
The 55 A_K are precisely the distinct-position pair products of the eleven outside labels: each of the 55 pairs gives one triple with g, and no two belong to the same class. If they span R_2, perfect socle pairing in degrees D-2 and 2 gives F_x L_(x-y)=0. Since x-y != 0, this is a genuine linear radical direction. This is a rank bound on the actual new compression, not on a virtual or relaxed tensor. Neither F_y nor F_z had to have rank four.

To justify the automatic span condition, suppose dim U0 >= 17. The eleven outside labels must span V: if they span a subspace of dimension at most three, their triple products lie in a space of dimension at most 10. Nor can an outside position be a coloop (outside the span of the other ten). If it were, the other ten would lie in a 3-space W and every squarefree triple product would belong to Sym^3(W)+L_w Sym^2(W), of dimension at most 10+6=16. Both contradict dim U0 >=17. Consequently every outside label is in the span of the others, so its square belongs to the span of distinct-position pair products. As the outside labels span V, these squares together with the pair products span R_2. This uses p>=5 so the degree-2/3 monomials in the truncated ring have their usual dimensions. QED.

## 3. More general transfer identity and use

Even without U(y)=U0, the same signed equation gives the exact transfer
    tau(H W_K(y)) = tau(F_x L_(x-y) A_K)
for each class containing g, and zero on avoiding classes. Here H=E L_(x-y) lies in the socle annihilator of U0. If A=R_2 and the new compression has rank four, H cannot annihilate U(y). Thus nonzero actual label changes are detected in the quotient U(y)/U0, not merely in its entire ambient cubic dual. This is a stronger local necessary condition than a test restricted to the rank of the original compression. It is also an exact certificate for an alternative lower-rank compression when the quotient vanishes.

For the conditional p=5 all-compressions rank-four result of A44, the theorem gives a safe singleton-fiber constancy gate, independent of the pair multiplicity profile. For general p, it turns every nonconstant deficient-span type satisfying the outside pair-span test into a rank-three (or lower) compression, to which the uniform ternary classification can be applied. It does not assert that every type has dim U0>=17 or that all odd-prime realizability is settled. In the case U(y) full and dim U0=19, the earlier corank-one result remains relevant: non-near-constant fibers force a rational singular direction. The present theorem covers the complementary U(y)=U0 case.

## 4. Verification

[DeficientSpan47.lean](../sims/DeficientSpan47.lean) checks the exact unsigned-minus-signed product identity and the degree-restricted socle-detection implication in arbitrary commutative rings, plus auxiliary signed swap identities. All five declarations compile on Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), with only propext, Classical.choice and Quot.sound. The graded perfect pairing, binary-class combinatorics, and transport identity are explicit mathematical dependencies, not asserted to be newly kernel-formalized in this file. No finite-prime census, no numerical evidence, no new count of solved originals. Independent review requested.
