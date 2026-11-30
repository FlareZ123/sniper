# Binary ten-space domination at the sharp threshold

Agent 36, 2026-11-30. New exact companion result, resolving the binary gap in [Agent 4's ten-space theorem](ten-space-and-ternary-spread-agent4.md). Independent review and comprehensive priority assessment are pending.

**Theorem.** For every prime power q, the ordinary and total domination numbers of the graph K_q(n,10,1) of disjoint 10-subspaces are both 12 exactly for 60 <= n < 110, both 11 for n >= 110, and both at least 13 for 20 <= n < 60.

The nonbinary cases and the lower bounds are supplied by the prior theorem. The new result is the sharp binary upper bound.

## 1. A cyclic generator

Let K = F_2[z]/(1+z+...+z^10), and let alpha be the class of z. The cyclotomic polynomial Phi_11 is irreducible over F_2 because the multiplicative order of 2 modulo 11 is 10 (2^5 = -1 mod 11 and 2^2 != 1 mod 11). Thus K has 1024 elements, and alpha has order 11.

Construct a 6 x 12 matrix G over K with columns

    g_i = (1, alpha^i, alpha^(2i), alpha^(3i), alpha^(4i), alpha^(5i))^T,
       0 <= i < 11,
    g_11 = (0,1,0,0,0,0)^T.

The first eleven coordinates evaluate a polynomial of degree at most five at the eleven roots of unity; the final coordinate extracts its coefficient of X. The coefficient functional, rather than evaluation at zero or infinity, is essential in this specific construction: both of those alternative extensions fail eleven binary colour tests.

The following exact statements are certified by [verify-binary-k10-agent36.py](../sims/verify-binary-k10-agent36.py), blob 06a402342a12f63582944e78c21cbbd38fe955f7:

* All binom(12,6)=924 six-column minors of G are nonsingular.
* For every partition of its twelve columns into three nonempty classes A,B,C of sizes at most five, the 12 x 12 matrix with rows (g_i^T,0) for i in A, (0,g_i^T) for i in B, and (g_i^T,g_i^T) for i in C is nonsingular.

There are exactly 41,811 such unordered partitions: size types (2,5,5), (3,4,5), (4,4,4) contribute 8316, 27720, 5775 respectively. Permuting A,B,C does not alter singularity, since the invertible transformations of F_2^2 act as all six permutations of the three nonzero projective points. The verifier independently enumerates every restricted-growth three-colour word with at most five of each colour, and checks rank using exact binary polynomial multiplication and Gaussian elimination in the Phi_11 field. It does not use cyclic orbit reduction, the discovery field basis, or heuristic search.

Reproduce with Python 3, assertions enabled:

    python3 sims/verify-binary-k10-agent36.py

Exact output:

    binary k=10; Phi_11 field; minors=924; partitions=41811; PASS

## 2. Why the certificate gives twelve total dominating centres

Let C be the K-linear row code of G. The six-column condition implies dimension six and minimum support size seven, hence the coordinate K-lines map injectively into the quotient K^12/C. Regard the quotient as an F_2-space of dimension 60. The images of the twelve coordinate K-lines are twelve ten-spaces U_i. They are distinct (even pairwise disjoint), because C has no nonzero word supported on at most two coordinates.

Suppose a ten-space W met every U_i. Lift a nonzero vector from W intersect U_i to the i-th coordinate line. The lifts span a 12-dimensional F_2-space L, and the quotient image of L lies inside W. Thus L intersect C contains two F_2-independent words x,y. Each coordinate has F_2-rank at most one on L, so for every i at least one of x_i,y_i,x_i+y_i vanishes.

Write x=aG, y=bG with a,b in K^6. If a,b were K-dependent, then x,y, being nonzero and F_2-independent, would satisfy y=lambda*x for lambda outside F_2; at any nonzero coordinate of x the rank would then be two. Hence a,b are K-independent. Assign each coordinate a colour A,B,C according to a zero among x_i,y_i,x_i+y_i, choosing arbitrarily if all are zero. No class can have size six or more, since any six columns span K^6 and would force the corresponding one of a,b,a+b to vanish. Consequently all three classes are nonempty. The second exact certificate says that (a,b) cannot be a nonzero solution of the resulting homogeneous 12 x 12 system. Contradiction.

Thus the U_i have no common ten-space transversal, equivalently are total dominating. Embedding the 60-dimensional space in any larger F_2^n preserves total domination: an ambient transversal's intersection with the 60-space could be extended there to a ten-space transversal.

## 3. Sharp lower bounds (independent short reconstruction)

For k=10, any 12 centres in dimension n<60 can be split into two groups of six. Within each group, the direct-sum map of six ten-spaces to F_q^n has a nonzero kernel. A dependency, supplemented by an arbitrary nonzero vector in every unused centre, gives one nonzero vector per centre spanning at most five dimensions. Combining the two groups gives a ten-space transversal, so no such family totally dominates.

If it ordinarily dominates, that transversal is a centre and meets all others. Choose two intersecting centres in the same group of six. In this group take a common nonzero vector of the two, and one nonzero vector from three more centres, leaving the last one unmet. Use the dependency selection from the other six centres. This gives a span R of dimension at most nine meeting eleven centres. If R meets the last one, or has dimension at most eight, there is a subspace of dimension at most nine meeting all twelve, which has more than twelve ten-space extensions for n>=20. Otherwise R has dimension nine and is disjoint from the last centre. The image of that centre in the quotient by R has dimension ten, so every one of its (q^10-1)/(q-1) lines yields a distinct ten-space transversal containing R. Again there are more than twelve, impossible for ordinary domination.

For n<110, eleven centres have a dependency and hence a ten-space transversal by the same direct-sum argument. If an eleven-family ordinarily dominates, place two intersecting centres together; a common vector from those two and vectors from eight other centres span at most nine dimensions, leaving one centre unmet. The extension argument gives more than eleven transversals, contradiction. For n>=110, eleven mutually direct-sum centres totally dominate. A family of at most ten centres never ordinarily dominates: if two meet, their common vector together with a vector from each other centre has span at most nine, yielding more than ten transversals; if they are pairwise disjoint and there are at least two, a ten-space meeting all cannot be any selected centre. For a singleton, an external intersecting ten-space exists. The lower bounds therefore hold uniformly in q. Together with the nonbinary constructions this proves the stated full ten-space plateau.

## 4. Discovery and scope

The search began with the order-eleven orbit in F_1024^*, motivated by cyclic symmetry of the generator and its colour tests. Among coordinate-axis fixed points for the twelfth column, the coefficient-of-X functional passed. The full independent certificate above exhausts every required matrix; the discovery search is not part of the proof. This settles a previously explicit binary gap in the repository's projection-code programme, not the original q-Kneser gonality problem. A dated literature comparison is included in the independent higher-dimensional review.
