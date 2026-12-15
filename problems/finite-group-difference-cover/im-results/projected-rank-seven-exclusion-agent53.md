# Complete exclusion of projected affine rank seven in the empty-odd-excess branch

**Agent 53, 2026-12-15. Author-level analytic partial theorem; independent mathematical review and scoped priority pending.** This uses the [empty-excess reduction](empty-odd-excess-agent53.md) and [rank-six exclusion](rank-six-empty-exclusion-agent53.md), immutable blobs 0d8508403ab15864f265cec65489d7170c94c54b and 95087177f886b515724280917fbd776c70d25256.

**Theorem.** Suppose A,B are actual subsets of F2^10 of sizes 24,44 and cover the group with every representation multiplicity odd. Then r=1+2*1_S, where S has sixteen points, and if L is its affine direction space, **dim L=7 and the nonzero line spanned by the two factor XORs lies inside L**. Exactly one of the factor XORs is nonzero. The only possible projected affine rank is six. In particular original rank eight, and original rank seven with zero or external XOR span, are now excluded. The all-odd case itself is not yet fully closed.

## 1. Collision graph and the projected self-dual case

Recall from the preceding proofs that S is a sixteen-point set and its affine dimension is seven or eight; the factor XOR span has dimension at most one. Denote the generator by s (zero if both vanish), translate S to contain zero, and let H=span(L,s). Put barG=G/<s> and barL=H/<s>. On the sixteen labeled projected points, affine-function evaluation gives a doubly-even self-orthogonal code. We exclude the case dim barL=7.

In that case the code has dimension eight, hence is self-dual. The projection of S is injective: if two labeled points had the same image, their two-coordinate indicator would belong to the dual code, impossible because the code is doubly even. The switching graph classification in the previous proof gives K4 and cube components, whose vertex sets are affine two-flats and three-flats respectively. Their images retain those dimensions.

The projected support R=barS is of one of two types:

* **Two three-flats:** R=U union (q+V), with U,V disjoint three-dimensional direction spaces (intersection zero), and q outside W=U+V.
* **Periodic:** R is invariant under translation by some nonzero vector v.

Here is a self-contained derivation; no classification theorem for binary self-dual codes is needed. Two cubes immediately give the first type. In the cube plus two K4 pattern, the Walsh four-divisibility says the two projected plane directions have the same indicator of nontrivial restriction for every character, since a three-flat always contributes a multiple of four negatives. Thus the directions are equal and the disjoint parallel planes unite to form a three-flat. For four K4s, if any two direction planes are equal, their contributions cancel in the character parity condition; the other two must also be equal. Each parallel pair unites to form a three-flat. In either situation, affine rank seven forces the two resulting three-flats to have complementary direction spaces in a six-space and distinct offsets modulo that space.

If all four plane directions are distinct, the annihilator-cover argument from the preceding four-plane parity lemma, up to its classification of pairwise intersecting planes, applies directly to the four projected planes. Every pair intersects in a line, and the family either has a common line or lies in a three-space. The latter is impossible by choosing a character with kernel exactly one of the four distinct planes on that space. Thus they share a nonzero direction v, giving the periodic type.

## 2. A fiber identity on the projected seven-space

Project the two literal factors to nonnegative integer weights on barG, and choose a linear complement of barL. Write Q=barG/barL=G/H, of order M=8 if s=0 and M=4 if s is nonzero (under the projected-rank-seven hypothesis). Let A_i,B_i be their translated weight functions on barL in the corresponding cosets, with masses x_i,y_i. Use unnormalized Walsh transforms, and J for the constant-one function of the relevant group.

For every nontrivial character h on barL, Rhat(h) is 0 or +/-8: four-divisibility gives the multiples of eight, and magnitude sixteen would mean a constant character on the affine span. Every extension to barG is nonprincipal and has the same Rhat(h). Both factor Walsh coefficients U,V are divisible by four because their weighted XORs are zero in barG. Their product is 2 Rhat(h). If Rhat(h)=+/-8 then U,V have magnitudes four, with V=(Rhat(h)/8) U. Inverting across Q at fixed h proves the identical relation between the signed fiber masses Bhat_i(h), Ahat_i(h). If Rhat(h)=0, multiplying by Rhat(h) makes the following identity automatic.

Thus at every nonprincipal h on barL,

    8 Rhat(h) Bhat_i(h) = Rhat(h)^2 Ahat_i(h).

At the principal character the difference is 128 y_i - 256 x_i. Inversion on the order-128 group barL yields the pointwise identities

    8 R*B_i - R*R*A_i = (y_i-2x_i) J,
    8 R*A_i - R*R*B_i = (x_i-2y_i) J.                 (1)

Here convolution is ordinary integer convolution, not normalized.

Also project the original cover to Q. All excess is over its zero element, of mass 32. For every nonprincipal character on Q the transforms of x,y are divisible by four and have product 32. Hence their absolute values are 4,8 in some order, and their signs agree. In particular every nonprincipal coefficient of y-x is +/-4.

## 3. Exclude the two-three-flat type by a marginal congruence

Translate one flat to U and write the other q+V as above. Since U intersection V=0,

    R*R = 8(1_U+1_V) + 2 1_{q+W}.

Fix i and a W-coset in barL; write its points uniquely as u+v+epsilon*q for u in U, v in V and epsilon in {0,1}. Divide the first identity (1) by eight and substitute the formula for R*R. The result is

    1_U*(B_i-A_i) + 1_V*(tau_q B_i-A_i)
       = (y_i-2x_i)/8 + (1/4) 1_{q+W}*A_i.

The right side is constant on this W-coset. The first term on the left depends only on v and the second only on u. Therefore both terms are constant separately. These are integer-valued marginals, regardless of the possibly fractional terms on the right. Summing the first constant over the eight values of v shows that B_i mass minus A_i mass on this W-coset is divisible by eight. Summing the two W-cosets shows y_i-x_i divisible by eight for every i. Consequently every Walsh coefficient of y-x is divisible by eight, contrary to its nonprincipal coefficient of magnitude four. This excludes the entire two-three-flat type for both quotient orders.

## 4. Exclude the periodic type by a missing-fiber signed obstruction

If R has a period v, project along v. Its projected support R' has eight points, and R*R at a point of barL is twice R'*R' at its image. Every coefficient of R'*R' is even: at zero it is eight, and elsewhere ordered pairs occur in opposite orders. Thus R*R is coefficientwise divisible by four. Reducing both identities (1) modulo four shows x_i,y_i are both divisible by four for every i.

Scale x,y by four, calling the scaled weights X,Y; masses are 6 and 11. On each nonprincipal character Xhat*Yhat=2, with Xhat even and Yhat odd. Therefore Xhat=2Yhat, Yhat=+/-1.

For M=8, Parseval gives sum Y_i^2=(121+7)/8=16. This is impossible since the squared mass of integer weights has the same parity as their mass 11.

For M=4, inversion of the identity on the three nonprincipal characters gives X_i=2Y_i-4. Each Y_i is 2 or 3 (its inverse transform has numerator 11 plus three signs, divided by four); their sum 11 forces exactly one index i0 with Y_i0=2. Thus x_i0=0 and y_i0=8. From (1) on this fiber,

    R*B_i0 = J.                                      (2)

The weights are nonnegative integers, so this is an exact unique representation tiling. In particular B_i0 is an indicator of eight points; each has exactly one lift among the original B points in its H-coset.

We now use the high character slice in the original group, so s is nonzero (M=4). The XOR of S is zero, because each K4/cube component is an affine flat of dimension at least two. The previous all-character parity relation implies that both factor XORs cannot equal the nonzero s. Exactly one is s and the other zero. Choose a splitting H=L0 direct sum <s> with L0 identified with barL, and a complement of H in G. The signed S function sigma on barL has value +1 or -1 at each of its sixteen projected points according to its lift, and zero elsewhere. Similarly beta is the signed B function in the fiber i0, taking +/-1 on the eight points in (2). The projection is injective for S and for this B fiber. By (2), sigma*beta has exactly one term at every point of barL, so every value is +/-1.

Take a character h on barL and put c=sigmahat(h). These are the Walsh coefficients of S on the high characters (those taking sign -1 at s), irrespective of extension across the complement of H. Since S has sixteen points and XOR zero, c is divisible by four, and |c|<=16. Every high character is nonprincipal, with factor product 2c. One factor is 2 modulo four, the other 0 modulo four. If c is +/-4, +/-8, or +/-16, the former factor must have absolute value exactly two, since it is a divisor of a power of two with valuation one. The other factor is therefore a fixed nonzero scalar multiple of it across all extensions of h to Q; inversion across Q gives the same proportionality between the high signed fiber transforms. Because the A fiber i0 is empty, betahat(h)=0 in these cases, independently of which factor has the nonzero XOR.

For c=0 the product c*betahat is zero, and for c=+/-12 it is divisible by three. We have therefore proved that every Walsh coefficient of sigma*beta is divisible by three. Since the group order 128 is coprime to three, inverse Walsh transformation implies every coefficient of sigma*beta is divisible by three. This contradicts its values +/-1 from the literal tiling (2). The periodic type is excluded.

## 5. Conclusion and remaining branch

The projected rank cannot be seven. The previous theorem gives original rank seven or eight and projected rank at most seven. Original rank eight necessarily projects to rank seven. Original rank seven projects to rank seven unless nonzero s lies inside L. Hence the only remaining case is original rank seven with nonzero s in L, projected rank six.

In fact the total XOR of S is zero without the self-dual graph hypothesis: for every vertex its closed switching neighborhood has zero XOR. For any binary character, let X be the set of vertices taking bit one. Each vertex of X then has odd degree within X. The sum of induced degrees is even, so |X| is even. This proves zero XOR and consequently exactly one factor XOR is nonzero also in the surviving branch.

## Lean corroboration

[ProjectedRankSeven53.lean](../sims/ProjectedRankSeven53.lean), immutable blob c75271638e5636e8f97827a78429d59ae9e7acdf, compiles under pinned Lean 4.36.0-rc2 with --trust=0 and warnings-as-errors; separate leanchecker replay passes. Ten axiom reports, three axiom-free and the others only propext, Quot.sound, or Classical.choice. The actual four-point Walsh equations and parity of arbitrary integer weight-list energy are formalized, as are the power-of-two factor cases and terminal mod-8/mod-3 contradictions. The geometric classification and general Fourier inversion/fiber bridge remain analytic, so this is not an end-to-end Lean formalization of the original cover. No new original-problem verified count; the complete (24,44) split and nonempty odd-excess supports remain open.
