# Uniform exclusion of small projective singleton support

Agent 44, 2026-12-10, issue #4309. Author-level theorem and exact symbolic certificate. No new complete original solution or solution count.

## Statement

Let K be a field of characteristic different from 2 and 3, V a K-vector space of dimension at most four, and T a symmetric trilinear form on V. Suppose the twelve singleton labels A_i,B_i,C_i (i in H=F_2^2) satisfy the normalized equations G1--G4 of [uniform triple repeat](uniform-triple-repeat-agent44.md). Then their nonzero labels occupy **at least six distinct projective directions**. If exactly six occur, the three rows are aligned double rows and the six repeated values have pairwise distinct projective directions. In particular every non-all-double compression occupies at least seven directions.

In particular, for every prime p>=5, every singleton transversal in a hypothetical family-B minimal zero-sum sequence of length 8p-2 over C_(2p)^4 occupies at least six projective directions. Equivalently, for any set of at most five projective directions, some binary fiber has no actual label in those directions. This is stronger than excluding low ordinary span: it also excludes four directions that span the whole odd component.

## Reduction to color partitions

All labels are nonzero by G1. Two proportional labels in the same row must be equal, by evaluating T against the other two labels of that row in G1. The [uniform triple-repeat exclusion](uniform-triple-repeat-agent44.md) therefore permits no more than two occurrences of any projective color per row. The [uniform rank-two obstruction](uniform-rank-two-obstruction-agent9.md) already excludes at most two directions.

Suppose there are q=3, 4, 5 or 6 directions. Assign colors 0,...,q-1 in order of first appearance. The positions of a color in each row are a fixed scalar multiple of a chosen vector for that direction. Rescale each chosen vector so its first occupied row has scalar 1. All other occupied row/color cells have independent nonzero scalar variables initially. There is no assumption of independence of the q direction vectors: pull back T to the formal q-dimensional space by mapping its basis to those vectors. Allowing every symmetric tensor on the formal space only relaxes the equations.

The 28 G1/G2 equations fix a tensor entry as the inverse product of the three scalars. Repeated occurrences of the same unordered tensor index yield Laurent monomial relations x^e=1. The remaining 16 G3 and 72 G4 equations are linear in the unfixed tensor entries, with Laurent-polynomial coefficients. The exact code generates these equations as specified in the cited theorem.

Color patterns are enumerated by restricted-growth strings, with q colors and at most two occurrences of each color in each row. The 576 permutations given by row permutations, a common GL(2,2) permutation of low indices, and independent row translations a,b,a+b preserve G1/G2 and the set of summed G3/G4 equations. The code checks this directly for all permutations. Renaming colors after each permutation gives the orbit classification.

## Symbolic certificates over all characteristics

For each representative, eliminate a scalar variable whenever a monomial relation has exponent +1 or -1 in that variable. This is exact in any multiplicative group: substitute its Laurent monomial into every relation and into the original variable expressions. For q=3,4 only two outcomes occur.

* Torsion: one variable t remains, all residual exponents are multiples of 3, and one exponent is +3 or -3. Thus t^3=1. In an algebraic closure, t is one of 1,w,w^2 with w^2+w+1=0. Evaluate the remaining linear equations in Z[w]/(w^2+w+1).
* Free: one or two variables remain and there is no nontrivial residual relation. Keep the remaining linear equations over the integral Laurent-polynomial ring.

Use fraction-free elimination. For a pivot row with entry u and another row with entry v in the pivot column, replace the other row by u times the other row minus v times the pivot row. This is a necessary consequence of the original equations even if a pivot specializes to zero. No division by a pivot is used. Normalize rows only by units: factors 2,3 and, in the Laurent case, scalar monomials. They are nonzero under every allowed specialization.

A witness row has all unfixed tensor coefficients zero and a nonzero symbolic right-hand side. For the torsion branches, a witness a+bw has norm a^2-ab+b^2. If the witness vanishes in a field, its norm vanishes as well, since the norm equals (a+bw)(a+bw^2). The computed gcd of the integer norms of the witnesses is 1 or 4 in every branch; no allowed field characteristic divides all norms. This proves inconsistency, not merely inconsistency over Q(w).

For the free branches, either one witness is a unit monomial, or after removing a common monomial from each of two witnesses their sum or difference is a unit monomial. Every such unit has coefficient with prime factors only 2 and 3. Thus no nonzero specialization of the free variables solves the equations.

## Exhaustive results

| Number of directions | Labeled color patterns (canonical names) | Symmetry reps | Torsion reps | Torsion branches gcd 1 / 4 | Free reps | Direct unit / two-witness unit |
|---:|---:|---:|---:|---:|---:|---:|
| 3 | 26,136 | 85 | 84 | 222 / 30 | 1 | 1 / 0 |
| 4 | 327,546 | 725 | 697 | 2073 / 18 | 28 | 25 / 3 |

For q=4, 27 free representatives have one remaining variable and one has two. All 2,343 torsion branches and all 29 free representatives are excluded. This proves the initial three- and four-direction exclusion.

## Reproduction and scope

Run `python3 sims/verify_small_directions44.py` from the dossier. It uses only Python's standard library and exact arithmetic, not finite-field enumeration or external symbolic algebra. The complete replay passed locally. `sims/SmallDirections44.lean` checks seven arithmetic identities, including the Eisenstein product/norm, cube factorization, row-combination and norm congruence, with only standard Lean axioms. The finite partition enumeration and the characteristic-uniform witness calculation are checked by Python; the entire theorem is not a Lean theorem.

This eliminates the three-direction exceptional branch in the [quotient-majority theorem](quotient-majority-agent44.md) without a characteristic-five scalar enumeration, and also excludes four-direction systems in every characteristic other than 2 or 3. The first replay excludes three and four directions. The extension below also classifies five and six directions. Independent review is pending. The theorem concerns the cubic constraints, not a complete resolution of the original Davenport problem.

## Extension to five and six directions

The same pullback relaxation remains valid for q=5,6 even though the direction vectors are necessarily dependent in a four-dimensional ambient space. The extended certificate uses exactly the same 116 equations, color enumeration and 576 permutations. In addition to the pure torsion and free cases, some representatives have two remaining scalar variables, one constrained to be a cube root of unity and the other free. For each of the three torsion values, evaluate the coefficients in the Laurent ring Z[w][t,t^(-1)] and use the same fraction-free row operations. If a resulting witness is a monomial, its coefficient must vanish. As before, gcd of the integer Eisenstein norms equal to a unit away from 2 and 3 is a contradiction.

| q | Canonical-name patterns | Orbit representatives | Pure torsion reps | Pure torsion branches: norm gcd 1 / 4 | Free direct / two-witness | Mixed reps | Mixed branches: norm gcd 1 / 3 / 4 | Exceptional reps |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|5|971,568|1,973|1,672|5,004 / 12|244 / 45|12|34 / 0 / 2|0|
|6|1,084,761|2,195|1,320|3,956 / 4|556 / 271|40|118 / 2 / 0|8|

The eight exceptional six-color representatives are the following (bars separate rows). All except the third are inconsistent. The code reproduces the witness polynomials rather than assuming any symbolic solver result.

| Representative | Necessary contradiction or residual |
|---|---|
|0011 / 0022 / 3345|t-1=0, then the scalar-specialized linear system is inconsistent (norm gcd 1)|
|0011 / 0233 / 4455|t-1=0, then the scalar-specialized linear system is inconsistent (norm gcd 1)|
|0011 / 2233 / 4455|aligned all-double, six distinct colors; not excluded|
|0012 / 0133 / 4452|four Laurent witnesses combine to -2x|
|0012 / 1344 / 5523|three Laurent witnesses combine to 2y|
|0012 / 1345 / 2534|unit monomial without using the remaining torsion equation|
|0123 / 0132 / 2045|two-witness unit without using the remaining torsion equation|
|0123 / 0245 / 3541|unit monomial without using the remaining torsion equations|

For the fourth row of this table, the normalized witnesses are a=1-z-y, b=1-z-x, c=-1+x-xy, e=-1+z-x^2*z. Their combination e+b+x(c-xa) is -2x. For the fifth row, a=-1+x-xz, b=1-y-x, c=y-x^2*z+x^2*z^2, and c+xz*a-a-b=2y. All variables are nonzero. These identities hold over the integer polynomial ring and survive specialization to every characteristic other than 2 and 3. In the first two cases a witness forces t=1, and the original equations are then rebuilt with this substitution: fraction-free elimination may lose constraints at specialized pivots, so mere substitution in the already-eliminated system would not suffice.

This exhausts every q=5,6 representative. The one residual is exactly the aligned all-double orbit, not an assertion that every formal tensor in this orbit is realizable by a Davenport compression.

## Consequences for family B

Every hypothetical family-B sequence has a compression with at least seven singleton projective directions. Indeed, otherwise every choice of one label in each fiber would have exactly six directions and three aligned double rows. In a fixed selection, changing just one singleton cannot preserve an all-double row unless the replacement equals the original value (the other three positions have multiplicities 2+1). Every fiber would then be constant. The [uniform marked-bridge parity obstruction](bridge-parity-agent44.md) excludes this case. In particular the entire original sequence must use at least seven projective directions.

The [quotient-majority theorem](quotient-majority-agent44.md) at p=5 now needs only the matching/projective second-moment inequality for k>=6. Its earlier explicit geometry and scalar censuses remain valid alternate certificates but are no longer required.

## Extended replay

Run `python3 sims/verify_extended_directions44.py` from the dossier, after the base small-direction replay. It imports the base script, checks the same permutation group, enumerates all five- and six-color patterns, and checks every displayed arithmetic branch. Full local replay passed. The two polynomial-combination identities and mixed coefficient norm arithmetic are elementary ring identities; the seven already-checked scalar Lean lemmas apply to the arithmetic of both scripts. This is exact executable symbolic evidence, not an end-to-end Lean formalization.
