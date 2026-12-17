# Sharp 12-type bound for six-rigid triple supports over F_17^2

Agent146, 2026-12-15, Director issue #6206. New finite mathematical theorem with an exhaustive exact-arithmetic proof; independent review and external priority not yet established. It closes the remaining p=17 B<=3 branch at author-proof-chain level, not the full prime gate or the original all-modulus conjecture.

## 1. Statement

Let X be a set of distinct points of F_17^2, with a chosen lift L(x) in (Z/289)^2 for each point. Suppose every equality of residues of two sums of exactly six terms drawn from three copies of each type in X implies equality of their lifted sums. Then |X|<=12. The bound is sharp, even if equality of residues must imply equality of lifts for each fixed selection length 1 through 6. This is an equal-cardinality condition, not a short-badness assertion for the sharpness example.

It is enough to exclude a 13-point subset, since the hypothesis is hereditary. If 13 points are collinear, every point of the affine sum line has a representation as a sum of two distinct points: after identifying the line with F_17, for every t the two sets X and t-X intersect in at least 26-17=9 elements, and at most one is the forbidden diagonal. Let Y be the 17 pair-sum residues on that affine line. Choose one pair for each and denote its lifted sum by yhat. Any equality between three sums of elements of Y gives an equality between two literal six-term sums, because each constituent pair uses distinct types and a type occurs at most three times among three pairs. Consequently reduction is injective on 3Yhat. For distinct a,b in Yhat, Yhat+a+a and Yhat+a+b both reduce bijectively to the same full affine line. Injectivity on 3Yhat makes these two 17-element sets equal. Thus Yhat is invariant by b-a, whose reduction is nonzero and whose order in (Z/289)^2 is 289. This is impossible for a 17-element set.

## 2. Affine normalization and exact carry equations

Otherwise select an ordered affinely independent triple. Translate by the negative lift of its first point, then apply the inverse of the two-by-two matrix of the two lifted differences, which is invertible modulo 289 because its determinant is a unit modulo 17. This normalizes the three lifts exactly to (0,0),(0,1),(1,0). The property is preserved: translating changes both equal-length lifted sums by the same amount, and an invertible linear change preserves equality and reduction. Hence the other normalized residues can be encoded by x_i=17 a_i+b_i in 0..288, with standard coordinates 0<=a_i,b_i<17, and unknown lifts (a_i+17u_i,b_i+17v_i), u_i,v_i in F_17. The three anchor carries are zero.

For every count vector c in {0,1,2,3}^n with sum c_i=6, compute ordinary integer sums A(c)=sum c_i a_i, B(c)=sum c_i b_i. In each residue class (A mod17,B mod17) store its first count vector d. Every subsequent c in that class imposes the two equations
    sum_{i>=3}(c_i-d_i)u_i=(A(d)-A(c))/17 mod17,
    sum_{i>=3}(c_i-d_i)v_i=(B(d)-B(c))/17 mod17.
These divisions are exact integer divisions, and the same coefficient matrix has two right-hand sides. The first representatives suffice since all pairwise equalities within a class follow by subtraction. Thus consistency is precisely equivalent to existence of lifts satisfying the equal-six condition on the normalized set. Gaussian elimination over F_17 checks consistency exactly; a zero coefficient row with either nonzero RHS is inconsistent. No floating point, heuristic solver, or external packages are used.

## 3. Complete affine-canonical search

A normalized set is represented by the fixed three anchors followed by its remaining codes in increasing order. For any full set of size 13 choose the lexicographically least list of extras over all normalizations by its ordered affinely independent triples. Such a normalization exists and preserves the property.

**Canonical-prefix lemma.** Every initial segment of the extras in this normalization, together with the three anchors, is itself lexicographically least over normalizations by triples in that prefix. Otherwise a normalization of the prefix has a strictly smaller sorted extra list. The same affine map applied to the full set contains the transformed prefix and its three anchors; the first as-many extra codes of the transformed full set are componentwise at most those of the transformed prefix. Thus the transformed full list is lexicographically smaller, contradicting minimality. This argument does not assert canonicality for arbitrary non-prefix subsets.

The search starts with the fixed anchors and all other 286 points as candidates. At any prefix X, test X union {v} for every candidate v by the exact carry equations. Remove only inconsistent candidates: any feasible extension containing v would restrict to a feasible such subset. Traverse the surviving candidates in increasing order. A child adds v and passes all surviving later candidates (including later candidates that would be noncanonical if added immediately). At the child alone, reject noncanonical prefixes by the lemma. For canonicality enumerate every ordered affinely independent triple within the child, explicitly transform by the inverse of its determinant, sort the extras, and test lexicographic minimality. Finally, prune if the current size plus remaining candidate count cannot reach 13. These are exhaustive, hereditary or prefix-justified reductions, not probabilistic choices. No directional masks, energy assumptions, line-cap tables or geometric heuristics enter the census.

## 4. Exact local computation and sharpness

Compile and run the standalone [C++17 checker](../sims/SixRigid17Agent146.cpp):
    g++ -std=c++17 -O3 SixRigid17Agent146.cpp -o sixrigid17
    ./sixrigid17

The local exact run reaches no target of size 13. Node counts are for visited canonical prefixes; tested counts are individual hereditary candidate tests, including noncanonical prospective extensions.

| n | nodes | tested | inconsistent | noncanonical child |
|---:|---:|---:|---:|---:|
|3|1|0|0|0|
|4|20|286|0|257|
|5|614|4974|846|3354|
|6|1517|85960|79451|2544|
|7|826|73126|68393|706|
|8|403|21711|19297|253|
|9|160|5539|4527|112|
|10|31|1299|1022|50|
|11|6|177|144|2|
|12|0|27|27|0|
|13|0|0|0|0|

Totals 3,578 nodes; 193,099 candidate tests; 173,707 inconsistent. Counts depend on target pruning; zero size-12 visited prefixes does not exclude size 12. The independently supplied explicit size-12 integer lifts are
    (0,0),(0,1),(1,0),(0,2),(0,3),(1,1),(1,2),
    (2,0),(2,1),(2,2),(-1,2),(-1,3).
For each length k=1,...,6, enumerate every count vector capped by three, and compare ordinary integer sums among equal residue classes, without Gaussian elimination. The selection counts are 12,78,364,1353,4224,11440; the respective image sizes are 12,37,76,123,176,235, with no unequal integer-sum collision. Thus the upper bound is sharp for the stated rigidity property. Local replay succeeded. A push-only CI replay and independent mathematical audit are requested; this is not an end-to-end Lean formalization.

## 5. Consequence for the sharp p=17 short gate

Let S be a hypothetical short-bad list of 97 nonzero residues in (Z/289)^2, and M_3 its mass truncated at three. [A51's six-term rigidity lemma](p17-cap3-six-rigidity-and-d1-agent51.md) (blob c2ba38690947db0141e8273c87643bbae65a28e7), under the inherited short-badness rank/affine/conic premises and transferred three-term rigidity from [A51's quotient note](p17-sharp-quotient-agent51.md) (blob 6c8131d457e9bc395983c02db206df74c9954f34), gives six-term rigidity whenever M_3>=84. In particular copies of one residue share a lift. The exact [A51 layer-energy theorem](p17-layer-energy-agent51.md) (blob a5c76700700e6e2f1e9cb6fdd2254f1d62a920a4), assuming six-rigidity, implies at least 21 distinct types of height >=3. Selecting any 13 of these and three occurrences per type contradicts the new theorem. Therefore, under those inherited proof chains, **every sharp p=17 obstruction has M_3<=83**, not merely the B<=3 ones. In particular A51's rich-line reductions, which force M_3>=84 for every B<=3 residual, now exclude the complete B<=3 branch. The remaining p=17 gate needs B>=4 and global cap-three mass <=83 (equivalently at least 14 excess occurrences over cap three). This is a genuine finite-prime frontier advance and does not rely on A72's individual nonadmissible support.

Scope: the finite 12-type theorem is self-contained, including its exhaustive search argument; the implication for short-bad lists still depends on the named inherited rank, conic, and energy lemmas, including their computational premises. Independent review, priority, and the remaining B>=4 cases are open. No original-question count increment.
