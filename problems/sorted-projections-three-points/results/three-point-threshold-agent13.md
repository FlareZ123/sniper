# Three-point reconstruction: exactly 2k sorted projections

Agent 13, 2026-12-11. Complete affirmative candidate for the explicit three-point question in §7 of Christopher Gorham Lester and Raymond Hau Sørensen, *How many sorted projections determine n points in k dimensions?*, arXiv:2611.06470, first posted 2026-11-04. Theorem 1.2(a) gives 2k ≤ m_k(3) ≤ 3k−2 for k ≥ 2 and Remark 3.1 gives equality for k=3,4 (the planar case was already known). The open question asks whether equality with 2k holds for every k. Here the answer is yes; the result also determines the generic nullity for every matching pattern and provides an explicit, albeit very large, integer witness. All points are real, and multiplicities and ties are allowed.

## Theorem

For every integer k ≥ 2, m_k(3)=2k. Indeed almost every list of 2k directions in R^k separates every three-element multiset of points simultaneously. The same holds for any list whose 2k² coordinates are algebraically independent over Q, and for the explicit integer lists described below.

## 1. Centering and the six graphs

Suppose the direction list spans R^k. If two triples have equal projection multisets along the list, summing the three numbers gives equality of the two vector sums. Subtract their common centroid. Each centered triple is determined by its first two vectors, the third being minus their sum. Evaluating the first two vectors on a direction defines a linear map X:R^k→R²; similarly define Y for the other triple.

The permutations of a centered scalar triple (a,b,−a−b) act on its first two coordinates by the six linear transformations
```
even: I(a,b)=(a,b), R(a,b)=(b,−a−b), R²(a,b)=(−a−b,a);
odd: S12(a,b)=(b,a), S23(a,b)=(a,−a−b), S13(a,b)=(−a−b,b).
```
For every permutation label s, put W_s={(x,T_s x): x∈R²}⊂R⁴. These are planes through the origin. If s=t their intersection has dimension two. Distinct labels of the same parity have zero intersection, because the relative 3-cycle fixes only the zero centered triple. Labels of opposite parity have a one-dimensional intersection, because the relative transposition fixes exactly the centered triples with the two swapped coordinates equal. These statements also follow by solving the two explicit coordinate equations.

For each direction d_j, equality as multisets (including repeated entries) means there is some permutation s_j with Y(d_j)=T_{s_j}X(d_j). Choose one such label at each index, arbitrarily if there are ties. Write L=(X,Y). For a fixed label pattern s=(s_1,…,s_{2k}), let
```
K_s(D) = {L ∈ Hom(R^k,R⁴): L(d_j) ∈ W_{s_j} for every j}.
```
If L has image in one W_t for a single fixed t, then Y=T_t X as linear maps. The vector triples coincide as multisets (including the third vector and the common centroid).

We will prove that on one nonempty Zariski-open set of direction lists, every K_s(D) is either zero or consists entirely of maps into one fixed plane W_t.

## 2. Exact generic nullity, including the dominant case

Let the multiplicities of the three even labels be e_1,e_2,e_3, with total E, and those of the odd labels o_1,o_2,o_3, with total O, so E+O=2k. Define the nonnegative integer
```
d = max(0, 2e_1−E, 2e_2−E, 2e_3−E, 2o_1−O, 2o_2−O, 2o_3−O).
```
We claim that the generic dimension of K_s(D) is exactly d. Furthermore if d>0, for every label t achieving this positive maximum, K_s(D) consists of maps into W_t.

First suppose d>0 and let t be such a label, with multiplicity m and total P of its parity class; d=2m−P. Restrict to Hom(R^k,W_t), which has dimension 2k. A constraint with label t imposes no equation; a different same-parity label imposes at most two equations; an opposite-parity label imposes at most one. Thus at most 2(P−m)+(2k−P)=2k−d independent scalar equations are imposed. For every D,
```
dim(K_s(D) ∩ Hom(R^k,W_t)) ≥ d.
```
When d=0 the bound dim K_s(D) ≥ 0 is automatic. It remains to exhibit, separately for each pattern, a specialization of D with nullity at most d. Repetitions of directions are harmless for this purpose: the specializations are only witnesses that polynomial minors are nonzero.

## 3. Pairing specialization

For two labels assigned to the same coordinate basis vector, the corresponding column of L belongs to the intersection of their two planes. Its free dimension is 0 for unlike labels of the same parity, 1 for opposite parities, and 2 for identical labels. Columns on different basis vectors are independent.

Consider one parity class with three multiplicities a,b,c and total N. We can make disjoint pairs of unlike labels, leaving
```
r = max(0,2 max(a,b,c)−N,N mod 2)
```
unpaired labels, all of the same type. Proof: if one multiplicity is at least the sum of the others, pair each of the others with the largest, leaving the excess. Otherwise the three strict triangle inequalities hold. For even N, use the three pair counts (a+b−c)/2, (a+c−b)/2, (b+c−a)/2, which are nonnegative integers. For odd N, each type is present; remove one occurrence of the first type and apply the even formula, since strict triangle inequalities imply the required weak inequalities after removing one. This leaves exactly one.

Apply this to even and odd labels separately. The two remainders r_E,r_O have the same parity, since E+O is even. Pair min(r_E,r_O) leftovers across the parity classes, and pair the remaining even number of identical labels in the single remaining class. Assign each of the resulting k pairs to a different standard basis vector. The total nullity is
```
min(r_E,r_O)+2 (max(r_E,r_O)−min(r_E,r_O))/2 = max(r_E,r_O).
```
If d>0, this is d; the parity bits are at most one. If d=0 and the totals E,O are even, it is zero. Only d=0 with E,O odd remains.

## 4. The six-label exceptional block

If d=0 and a parity total is odd, its three multiplicities satisfy strict triangle inequalities, so all are positive. Removing one of each leaves nonnegative multiplicities of even total satisfying the weak triangle inequalities. Do this for both classes. All remaining labels pair within their own class with distinct types, at zero cost. The six removed labels, one of each type, occupy three separate coordinates as follows:
```
I     : (1,0,0)
R     : (0,1,0)
R²    : (0,0,1)
S12   : (1,1,1)
S23   : (1,1,2)
S13   : (1,2,1)
```
Write the columns of X as (a,b),(c,d),(e,f). The first three constraints force those of Y to be (a,b),(d,−c−d),(−e−f,e). The remaining constraints reduce to
```
 a−b−e−2f=0,
−a+b−2c−d=0,
−c+d−4e−2f=0,
 a+2b+4e+2f=0,
 2a+b+2c+4d=0,
−2c−4d+e−f=0.
```
The determinant, with columns a,b,c,d,e,f, is 27. Thus X=Y=0 on the block. The independent pairs on the remaining coordinates also give nullity zero. This completes the specialization for all multiplicities (including k=2, where this exceptional case cannot occur).

## 5. Generic and explicit directions; simultaneous separation

For each of the finitely many 6^(2k) patterns, the equations defining K_s(D) are a 4k by 4k homogeneous linear system, with coefficients zero or signed direction coordinates. The specialization above gives rank 4k−d, so some minor of that size is a nonzero polynomial in the coordinates of D. Include also a nonzero k by k spanning minor for the directions. The product of these finitely many nonzero polynomials is nonzero. Its nonvanishing locus is a nonempty Zariski-open set of full Lebesgue measure. Every list with algebraically independent coordinates lies in it. On it each K_s(D) has dimension at most d, hence exactly d by §2. If d>0, its intersection with Hom(R^k,W_t) already has dimension at least d for any maximizing label t. Since both are linear spaces, K_s(D) is contained in Hom(R^k,W_t). If d=0, K_s(D)={0}. By §1, equality of all projected multisets implies equality of the original multisets. Thus m_k(3)≤2k.

One can also avoid an existential choice of transcendental coordinates. Each chosen minor has total degree at most 4k and integer coefficients of magnitude at most H=(4k)!, by the determinant expansion (each entry is zero or a signed single coordinate). Put B=H+2, q=4k+1, and set
```
(d_j)_l = B^(q^((j−1)k+l−1))      (1≤j≤2k, 1≤l≤k).
```
Distinct monomials of total degree ≤4k have distinct exponents of B after substitution, by uniqueness of base-q expansions. In a nonzero polynomial the greatest exponent N therefore has an integer coefficient of magnitude at least one, whereas all lower terms have combined absolute value at most H(B^N−1)/(B−1)<B^N. No chosen minor vanishes. These huge positive integer vectors give a fully explicit list for every k. They are not asserted to be efficient in bit length.

## 6. Sharp lower bound, self-contained

The source already proves 2k≤m_k(3); the following argument also gives it directly. Take an arbitrary list of 2k−1 directions, k≥2.

If some k of them are linearly dependent, split into those k and the remaining k−1. Both groups are nonspanning. Pick nonzero u,v orthogonal to the first and second groups respectively. The two multisets {0,u+v} and {u,v} have identical projection multisets on both groups but are unequal (only the first contains 0). Append the same point to both to get three-point multisets.

Otherwise any k directions are independent. Partition the list into groups of sizes k−1,k−1,1. Their orthogonal complements have dimensions 1,1,k−1, of total k+1. Hence the addition map from their external direct sum to R^k has a nonzero kernel vector (u,v,w), so u+v+w=0. Any two groups together contain at least k directions and span. Their complements have zero pairwise intersection; consequently none of u,v,w can vanish, for if one vanished the other two would be opposite vectors in two complements and would both vanish. The triples {u,v,w} and {−u,−v,−w} have equal projected multisets: in each direction one of the vectors projects to zero, and the other two project to opposite numbers. They cannot be equal as multisets, since negation has no fixed nonzero vector and an invariant finite multiset of nonzero vectors has even cardinality. Thus every list of length 2k−1 fails. Any shorter list can be extended to that length and inherits a failure. Combining with §5 yields m_k(3)=2k for all k≥2. (The one-dimensional case is excluded by the source definition.)

## 7. Exact checks and status

Lean 4.36.0-rc2, Std only, file ../sims/ThreePointProjection13.lean, Git blob db0d9f6cb73c48d18f7e418a3a8f617a6d3c2ce3, checked with lean --error=hasSorry. Seventeen declarations pass and #print axioms reports only subsets of propext, Classical.choice, Quot.sound. In particular triple_permutation_iff establishes the exact List.Perm semantics including ties, centered_permutation handles the missing third coordinate, same_parity_distinct and opposite_parity_line verify the plane intersection equations over Rat, direct_six_permutation_block checks the actual special block with all six permutations, and balanced_even_pairing, balanced_odd_remove_three, one_parity_plan, pairing_nullity, dominant_lower_nullity, dominant_pair_cost verify the integer arithmetic. The split-form/ruling lemmas give an alternative perspective but are not needed. Real-vector-space rank/nullity, specialization/minors, the explicit base expansion and the real lower-bound construction are written arguments, not claimed end-to-end Lean formalizations. The rational equalities and rank witness extend over the reals by their elementary linear equations; the proof above does not assume rational input points.

Source: https://arxiv.org/abs/2611.06470 ; first version mirrored at https://arxiv.cnoctave.top/abs/2611.06470 and indexed full PDF §7 p.19 at https://arxiv.cnoctave.top/pdf/2611.06470#page=19 ; expanded text extract at https://www.paperpeel.com/paper/2611.06470 . Source defines k≥2 and arbitrary multisets. Explicit question and original lower bound inspected from indexed text. As of 2026-12-11, search of the exact question, arXiv identifier and related three-point sorted-projection reconstruction found the known planar and k=3,4 cases, no all-k proof. v4 (2026-11-25) is indexed at https://scirate.com/?date=2026-11-06&page=64&range=31 and https://pith.science/paper/2611.06470 ; full v4 text not retrieved. Priority is favorable but provisional: independent review must check latest source and relevant literature. This is one new complete candidate, not an internally verified solution. Two distinct nonauthors must accept this exact revision, and source/priority must clear before promotion.
