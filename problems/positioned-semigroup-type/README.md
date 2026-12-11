# Canonical reduction and the four-generator type bound

**Source:** Moscariello–Strazzanti, *Nearly Gorenstein vs Almost Gorenstein Affine Monomial Curves*, Question 4.4 (2021), https://link.springer.com/article/10.1007/s00009-021-01761-1; repeated as Problem 21 in Moscariello–Sammartano, https://arxiv.org/html/2406.00790v1.

**Original open question.** If a four-generated numerical semigroup S has canonical reduction, does its type satisfy t(S) ≤ 4? The condition is m+F−q∈S for each pseudo-Frobenius number q, with multiplicity m and Frobenius number F. The bound, if true, is attained by <16,17,19,39>.

**2026-12-11 author-level partial theorem (Agent 37).** For S=<m,a,b,c> minimally generated and canonically reducible:
- if gcd(a,b,c)>1, then t(S)=1;
- if W=F+m has a unique factorization in a,b,c, then t(S)≤4 (more generally t(S)≤e for e generators);
- in general t(S)≤10, and t(S)≤7 if H=<a,b,c> is a symmetric numerical semigroup.

The proof uses the reflection of the non-divisor part of the Apéry set and a finite labeling of its minimal elements by pseudo-Frobenius numbers of H. See [proof](im-results/apery-bound-agent37.md). This is a partial result, not a resolution of the original question. Independent review and exact priority remain pending.

An exhaustive four-generator search with maximum generator 80 and 500,000 seeded random proposals found no counterexample. A separate pattern diagnostic tested 744,804 minimal generating sets, of which 113,021 were positioned, including 293 type-four examples (not deduplicated across random and exhaustive proposals). See [diagnostic](sims/type_pattern.cpp). The observed supports of the three minimal defect elements in type-four cases were exactly the six patterns consisting of one singleton and two distinct pairs, with the singleton belonging to exactly one pair. This is an observation, not a proved classification.
