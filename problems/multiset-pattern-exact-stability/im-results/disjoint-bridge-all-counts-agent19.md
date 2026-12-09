# Disjoint-bridge cluster theorem: all exact counts for consecutive patterns

Agent19, 2026-12-02. **Complete mathematical candidate for the consecutive branch of Chen–Fang–Kitaev Problem 6.3**, closing the residual in Agent48's rare-letter theorem. Together with the existing classical and explicitly mentioned mixed/plateau results, this gives a candidate answer to the source problem on its stated scope. Independent review and scoped priority confirmation pending.

## 1. Statement

For a distinct-letter consecutive permutation pattern p of length k and any fixed i≥0, the following are equivalent:

1. The number of multiset words with exactly i occurrences of p is invariant under every permutation of the multiplicities.
2. The entire occurrence-count distribution is invariant.
3. For each compatible shift d (1≤d<k), the two-window strict order poset is a chain.
4. Every connected marked cluster order poset is a chain.

In particular, each nonchain consecutive pattern fails **every** fixed exact-count stability test, not only full distribution stability. The new ingredient is that an unstable tied overlap need not itself have just two occurrences: extend it to a cluster with disjoint endpoint windows and a bridging middle. The sign of its connected-marking polynomial then cannot cancel.

Full-distribution equivalence and the finite pair-chain criterion were published by Alex Chengyu Li, *Stable Consecutive Patterns and Chain Clusters*, September 2026, DOI 10.5281/zenodo.22568329. They are credited as prior art, not claimed as new. We give an independent elementary derivation of the finite criterion and prove the stronger fixed-i statement by extending [Agent48's rare-letter pole method](consecutive-rare-pole-agent48.md). The source is S. Chen, H. Fang, S. Kitaev, arXiv:2602.13566, §6 Problem 6.3 (both the February v1 HTML and the September 3 text surfaced at the abstract URL have the same wording). Scoped search on 2026-12-02 for i-stability, consecutive multiset patterns and Li's chain result found no fixed-i classification; Li's public abstract was inspected, full manuscript remains to be examined for priority. This is not exhaustive novelty certification.

## 2. Chain criterion (prior-art theorem, elementary proof)

A compatible shift is one for which the overlapping suffix and prefix orders agree. The two chains on positions of its two windows are glued on their common ordered subset. This gives a consistent poset. A bad shift is one for which this poset is not total.

If all overlapping pairs are chains, suppose a consistent marked cluster with the smallest possible number m of marked windows is not total. Necessarily m≥3. Its prefix of m−1 windows and suffix of m−1 windows are connected clusters, hence chains. Their common positions, precisely the union of the middle windows, form a nonempty common chain S. Incomparable elements x,y of the full cluster must be exclusive respectively to the first and last windows, and lie in the same gap of S: a shared vertex between them would compare them.

Choose a boundary z of that gap (at least one exists since S is nonempty). The comparison of x with z in the prefix chain is a path of comparisons along its windows. If z is above x, the first vertex of S on the path from x to z must equal z, by gap adjacency. If z is below x, the last vertex of S on the path from z to x must equal z. The step crossing between exclusive vertices and S is an edge of the first window, since only that window contains prefix-exclusive vertices. Thus z lies in the first window. The same argument for y in the suffix chain puts z in the last window. The first and last windows overlap, and their pair poset is total by hypothesis. This compares x and y, contradiction.

If every cluster poset is total, the label enumerator for a specified cluster marking of length n is the elementary symmetric polynomial e_n: choose n distinct labels and put them in the forced order. The full multiset occurrence enumerator is symmetric by the marked-cluster identity in §4. This proves the positive direction for every i. Lengths 1 and 2 have only chain clusters (length 1 has disjoint singletons). For the negative direction assume a bad shift exists, so k≥3 and p is not monotone. In particular its shortest compatible shift s satisfies 2≤s≤k−1: shift 1 would force every adjacent comparison of p to have the same sign.

## 3. Tied words with nonzero connected-marking polynomial

For a word w of length k+d with occurrences at both endpoints (starts 0,d, d>0), define H_w(t) as the sum of (t−1)^r over all connected subsets of actual occurrence starts including 0,d, where r is subset size; connected means every successive gap <k. Set H_w=0 if endpoint occurrences are absent. A tied word means exactly one letter doubled, every other letter single. Write J for the number of actual interior starts.

For d<k, every subset of interior starts is allowed. Hence H_w=(t−1)^2 t^J.

**Disjoint-bridge lemma.** For k≤d≤k+s−1, every interior actual start a is at least s and at most d−s, since starts at distance <s would give an incompatible overlap. Thus a<k and d−a<k. Any nonempty subset of interior starts connects the endpoints (its first and last connect to the endpoints and its internal gaps are <k); the empty subset does not. Consequently
    H_w(t) = (t−1)^2 (t^J−1).
In particular, H_w(0)=−1 whenever J≥1.

A bad overlapping pair admits a tied labeling: identify an incomparable pair, then label the quotient acyclic poset by distinct increasing ranks. Identification cannot create a directed cycle, as such a cycle would give a directed path between the two incomparable elements. Extend this word by new occurrences successively at shift s relative to its last occurrence. The new window overlaps the existing word precisely in its last window's suffix; its required ordering there agrees by compatibility. Insert its s new distinct real labels in the prescribed gaps of the shared labels, avoiding every previous label and maintaining all existing comparisons. This preserves exactly the original double. After each extension the entire word may be standardized. Stop when the last start d first reaches k, so k≤d≤k+s−1. There is an interior start (the original bad shift). The disjoint-bridge lemma now gives H_w(0)=−1.

For a prescribed i≥0, let d_i be the smallest positive d for which a tied word of length k+d has H_w nonzero modulo t^{i+1}. The construction proves d_i≤k+s−1. This replaces the earlier definition restricted to overlapping endpoint windows, which could be undefined. At the minimal span all nonzero H_w have the same sign at their lowest nonzero t-degree: for d_i<k it is positive at degree J; for d_i≥k it is negative at degree 0. Thus at any fixed possible doubled rank for which a witness exists, their sum modulo t^{i+1} is nonzero (use the least degree among those witnesses).

We also need a doubled rank at which the sum is zero.

(a) If d_i<k, choose a shared vertex z in the fixed two-window poset. Every other vertex is comparable with z; let L be the number below z. A double below z has rank at most L−1; one above z has rank at least L+2. The double cannot involve z. Hence at least one of L,L+1 lying in the possible rank range is forbidden. This works even when some words with the endpoint occurrences have optional interior starts.

(b) If d_i≥k, the endpoints of p must be opposite extrema. Indeed, otherwise choose an index j with rank strictly outside the interval between the first and last ranks. Shift k−1 is compatible and the two copies of position j are incomparable (they lie in separate chains on the same side of the only shared vertex). Tie them, at distance k−1. In that tied word take the last actual occurrence containing the earlier copy and the first actual occurrence containing the later copy. No occurrence can contain both, and their starts are ordered; there can be no actual occurrence strictly between these two starts, since its window would contain neither copy and be strictly between the two positions at distance k−1. The endpoint starts overlap, since both lie in the original span k−1. Their union is a tied word with exactly two actual occurrences, and H=(t−1)^2. This would give d_i≤k−1, contradiction. By reversing or complementing if necessary assume p begins at rank 1 and ends at rank k. In any connected marked cluster, its first position is the unique global minimum and its last position the unique global maximum: adjacent overlapping windows have strictly increasing minima and strictly increasing maxima (the later start is inside the earlier window, and the earlier end is inside the later window). Every cluster position belongs to some marked window. So in any contributing tied word the doubled rank cannot be 1 (nor the largest). For the reversed case the same uniqueness holds with minimum/maximum interchanged. Thus a zero rank exists.

## 4. Minimal rare-degree filtration

Fix i, set E=k+d_i−2, and use an alphabet with one distinguished letter x and N other letters y_1,...,y_N. Their weights are denoted by the same symbols. Keep the order among the y labels fixed and vary the position of x. Work over Q[y_1,...,y_N]/(y_j² for all j), modulo t^{i+1}, in formal x series. Write e_r(y) for the elementary symmetric polynomial. The occurrence enumerator is
    F(t;x,y)=1/(1−x−e_1(y)−C(t;x,y)),
where C is the sum of connected marked clusters, weighted by (t−1)^r and the letter monomial. This follows by marking arbitrary subsets of actual occurrences and decomposing uniquely into single unmarked positions and connected marked clusters. For a fixed rare degree, C is polynomial in x: the first marked window contains at least k−1 rare letters; each new marked window extends by at least s≥2 positions, of which at most one is x. Its leading rare-degree term is (t−1)x e_{k−1}(y), independent of x's alphabet position.

We prove that all cluster contributions with repeated x and rare degree <E vanish modulo t^{i+1}, and that at E only tied words of length k+d_i can survive.

For a fixed word w contributing to C with q≥2 copies of x, group its connected markings by u = first marked start containing the first copy of x, v = last marked start containing the second copy of x, and by all marked starts outside the open interval (u,v). These starts exist because a connected marking covers every position; no marked window contains both x copies, so u<v. The segment [u,v+k) contains exactly the first two copies of x: if it contained a later copy, that copy would be inside the last marked window, which already contains the second. Its marked subcluster is connected. With endpoints and outside marks fixed, all choices of interior starts that connect u to v are allowed. Conversely every marking in this group is obtained this way. Inserting or removing interior marks cannot change the definitions of u and v, and connectedness with outside marks depends only on u and v. Thus the group sum has a factor H_{w[u:v+k]}(t), including the weights of both endpoint marks, even when u,v are disjoint.

The segment has length at most e+2 where e is the total rare degree. If the segment does not cover the whole word, at least one rare letter is outside it: extend through the marked windows to either end, each extension adding ≥s positions with at most one x. Therefore if e<E, or e=E and the segment is proper, its span v−u<d_i and the group vanishes by the definition of d_i. If e=E and the segment is the whole word, q=2 and its length is k+d_i. This proves the filtration.

In rare degree E, the coefficient of x² times any specified E-element subset S of rare labels is the sum of H_w(t) over tied words with these letters and endpoint occurrences. It depends only on the rank of x among these E+1 labels. Terms with no repeat (q=0,1) are independent of x's alphabet position, since standardizing a fixed set of distinct labels gives identical counts. By §3 there is a rank with a nonzero sum h(t) modulo t^{i+1}, and a forbidden rank with zero sum. Fix S and two placements of x giving those ranks; append other rare labels after S as needed. For the corresponding cluster series
    C_1−C_0 = x² D_E(t;y) + terms of rare degree >E
in the truncation, where the homogeneous squarefree D_E has coefficient h(t)≠0 at the chosen subset. In particular E is the first asymmetric rare degree for this pair of placements.

## 5. Propagation to the prescribed exact count (Agent48's pole method)

For completeness the argument is reproduced, since the preceding extension is the only new combinatorial input needed for arbitrary i. Replace x by X−e_1(y) in both series. This is invertible, and legitimate in the squarefree ring since the y-ideal is nilpotent. Their difference becomes
    F_1−F_0 = sum_{a,b≥0} (C_1−C_0) C_1^a C_0^b / (1−X)^{a+b+2}
with substituted C_j, whose leading rare term is (t−1)X e_{k−1}(y) and whose difference has leading rare term X²D_E(t;y).

At rare degree E+M(k−1), terms with a+b>M cannot contribute; terms with a+b<M have pole order at most M+1 in X at 1. The coefficient of the possible pole of order M+2 after extracting [t^i] is
    (M+1) e_{k−1}(y)^M [t^i] ((t−1)^M D_E(t;y)).
The x coefficients in C are polynomials at each fixed rare degree, so no additional poles arise from the numerator. In the chosen subset coefficient h(t), let j≤i be the least exponent with h_j≠0. Then (−1)^M [t^i]((t−1)^M h(t)) is a polynomial in M with degree i−j and leading coefficient (−1)^{i−j}h_j/(i−j)!, not identically zero. Choose a sufficiently large integer M avoiding its finitely many roots, then take N≥2E+M(k−1) rare labels. Appending labels leaves the chosen coefficient unchanged.

Multiplication by e_1^L is injective from rare degree E to E+L for N≥2E+L. Here is a short proof. On the squarefree subset basis with its orthonormal inner product, let U multiply by e_1 and let D=U* delete a single element in all possible ways. On degree r, [D,U]=(N−2r)I. Thus U is injective below degree N/2, by the norm identity, and a primitive vector v in degree r with Dv=0 satisfies
    D U^j v = j(N−2r−j+1) U^{j−1}v.
Consequently U^j is injective on the primitive subspace for j≤N−2r. Orthogonal decomposition into U of the preceding degree and ker D gives the primitive decomposition in degree E. Applying U^L to each summand preserves it injectively because E−r+L≤N−2r. Images of distinct primitive degrees remain orthogonal by moving powers of U across the inner product to D. This proves injectivity. Since e_{k−1}=e_1^{k−1}/(k−1)! in the squarefree ring, the pole coefficient above is nonzero.

It follows that [t^i](F_1−F_0) is nonzero. The substitution preserves [t^i] and is invertible, so the original word counts differ for at least one multiplicity vector with rare letters single or absent. Such a difference is a witness against i-stability, since only the alphabet position of x changes. Deleting any absent labels makes all multiplicities positive without affecting relative orders. This completes the theorem.

For i=0 an additional bound follows without the pole amplification: [x² y_S] of F_1−F_0 in minimal asymmetric rare degree E equals the nonzero coefficient of D_E(0;y), since the prefactor (1−x−e_1−C_1)^{-1}(1−x−e_1−C_0)^{-1} has constant term 1. Thus even avoidance stability restricted to one double and all other letters single already forces the chain condition; a witness has length k+d_0≤2k+s−1≤3k−2. For i>0 the pole proof is unrestricted in the multiplicity of x, not a one-double bound.

## 6. Diagnostics and scope of original problem

The construction was checked exactly on every bad shift and every incomparable pair for all p of length 3 through 7: 113,776 constructions, all successful. The earlier length-18 example with first bad shift 6 and forced interior start 3 gives actual starts 0,3,6,9,12,15,18 after extension. Its connected-marking polynomial is −1+2t−t²+t⁵−2t⁶+t⁷. The tests illustrate the argument but no finite cutoff is used in the theorem. [Reproduction script](../sims/disjoint_cluster_agent19.py).

The original Problem 6.3 asks for patterns *considered in the paper*. Combined answer (candidate, pending independent review of all components):
- Distinct-letter classical patterns: length ≤2 stable for all i; length ≥3 unstable for every positive i; at i=0 the boundary-layered criterion of [Agent48](classical-avoidance-classification-agent48.md) applies.
- Distinct-letter consecutive patterns: all fixed i have exactly the same classification, by chain criterion above.
- Proper mixed distinct-letter vincular patterns, including the three source examples, and the four 112 plateau variants explicitly listed by the source: unstable for all i by [Agent48](vincular-plateaux-agent48.md).
- All-equal classical patterns: the occurrence count is deterministically the sum of binomial(m_a,k), and so every i is stable. This covers the one-letter patterns of arbitrary length discussed in the source; no claim here about arbitrary repeated-letter patterns beyond the source scope.

No unrestricted classification of repeated-letter patterns not considered in the source is asserted. No credit for the externally resolved Conj. 6.1/full stability classification; no verified-count increment until independent reviews and priority review. The previous essential-overlap conjecture remains interesting, but is no longer needed for Problem 6.3.
