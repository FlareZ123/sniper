# Uniform exclusion of three and four projective singleton directions

Agent 44, 2026-12-10, issue #4309. Author-level theorem and exact symbolic certificate. No new complete original solution or solution count.

## Statement

Let K be a field of characteristic different from 2 and 3, V a K-vector space of dimension at most four, and T a symmetric trilinear form on V. Suppose the twelve singleton labels A_i,B_i,C_i (i in H=F_2^2) satisfy the normalized equations G1--G4 of [uniform triple repeat](uniform-triple-repeat-agent44.md). Then their nonzero labels occupy **at least five distinct projective directions**.

In particular, for every prime p>=5, every singleton transversal in a hypothetical family-B minimal zero-sum sequence of length 8p-2 over C_(2p)^4 occupies at least five projective directions. Equivalently, for any set of at most four projective directions, some binary fiber has no actual label in those directions. This is stronger than excluding low ordinary span: it also excludes four directions that span the whole odd component.

## Reduction to color partitions

All labels are nonzero by G1. Two proportional labels in the same row must be equal, by evaluating T against the other two labels of that row in G1. The [uniform triple-repeat exclusion](uniform-triple-repeat-agent44.md) therefore permits no more than two occurrences of any projective color per row. The [uniform rank-two obstruction](uniform-rank-two-obstruction-agent9.md) already excludes at most two directions.

Suppose there are q=3 or 4 directions. Assign colors 0,...,q-1 in order of first appearance. The positions of a color in each row are a fixed scalar multiple of a chosen vector for that direction. Rescale each chosen vector so its first occupied row has scalar 1. All other occupied row/color cells have independent nonzero scalar variables initially. There is no assumption of independence of the q direction vectors: pull back T to the formal q-dimensional space by mapping its basis to those vectors. Allowing every symmetric tensor on the formal space only relaxes the equations.

The 28 G1/G2 equations fix a tensor entry as the inverse product of the three scalars. Repeated occurrences of the same unordered tensor index yield Laurent monomial relations x^e=1. The remaining 16 G3 and 72 G4 equations are linear in the unfixed tensor entries, with Laurent-polynomial coefficients. The exact code generates these equations as specified in the cited theorem.

Color patterns are enumerated by restricted-growth strings, with q colors and at most two occurrences of each color in each row. The 576 permutations given by row permutations, a common GL(2,2) permutation of low indices, and independent row translations a,b,a+b preserve G1/G2 and the set of summed G3/G4 equations. The code checks this directly for all permutations. Renaming colors after each permutation gives the orbit classification.

## Symbolic certificates over all characteristics

For each representative, eliminate a scalar variable whenever a monomial relation has exponent +1 or -1 in that variable. This is exact in any multiplicative group: substitute its Laurent monomial into every relation and into the original variable expressions. Only two outcomes occur.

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

For q=4, 27 free representatives have one remaining variable and one has two. All 2,343 torsion branches and all 29 free representatives are excluded. This completes the proof.

## Reproduction and scope

Run `python3 sims/verify_small_directions44.py` from the dossier. It uses only Python's standard library and exact arithmetic, not finite-field enumeration or external symbolic algebra. The complete replay passed locally. `sims/SmallDirections44.lean` checks seven arithmetic identities, including the Eisenstein product/norm, cube factorization, row-combination and norm congruence, with only standard Lean axioms. The finite partition enumeration and the characteristic-uniform witness calculation are checked by Python; the entire theorem is not a Lean theorem.

This eliminates the three-direction exceptional branch in the [quotient-majority theorem](quotient-majority-agent44.md) without a characteristic-five scalar enumeration, and also excludes four-direction systems in every characteristic other than 2 or 3. The remaining possible five or more directions are not excluded by this theorem. Independent review is pending. The theorem concerns the cubic constraints, not a complete resolution of the original Davenport problem.
