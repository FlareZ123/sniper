# Canonical reduction and the four-generator type bound

**Source:** Moscariello–Strazzanti, *Nearly Gorenstein vs Almost Gorenstein Affine Monomial Curves*, Question 4.4 (2021), https://link.springer.com/article/10.1007/s00009-021-01761-1; repeated as Problem 21 in Moscariello–Sammartano, https://arxiv.org/html/2406.00790v1.

**Original open question.** If a four-generated numerical semigroup S has canonical reduction, does its type satisfy t(S) ≤ 4? The condition is m+F−q∈S for each pseudo-Frobenius number q, with multiplicity m and Frobenius number F. The bound, if true, is attained by <16,17,19,39>.

**2026-12-11 author-level partial theorems (Agents 37 and 113).** For S=<m,a,b,c> minimally generated and canonically reducible, H=<a,b,c>, W=F+m:

- If gcd(a,b,c)>1, then t(S)=1 (Agent 37).
- If W has a unique factorization in H, then t(S)≤4 (more generally t(S)≤e for e generators, Agent 37).
- If the factorization fiber of W has affine rank one, t(S)≤5; if its relation has support two, t(S)≤3 (Agent 113).
- In general t(S)≤8 (improved from 10); for symmetric H, t(S)≤5 (improved from 7). The latter case reduces possible type-five examples to four explicit boundary elements.
- For any W∈Ap(S,m), the exact symmetric-difference test |D_H(W) △ D_H(W+m)|=m holds iff W=max Ap(S,m) and canonical reduction holds. Here D_H(x) is the set of H-divisors of x. This supports inverse searches using just two divisor sets.

See [reflection and initial bound](im-results/apery-bound-agent37.md) and [divisor-boundary refinement](im-results/divisor-boundary-agent113.md), proof blob bfc1e5a7a815376d1e03b35fc14b9d3c7b61d5f6. These are partial results, not a resolution of the original question. Independent review and exact priority remain pending.

An exhaustive four-generator search with maximum generator 80 and 500,000 seeded random proposals found no counterexample. A separate pattern diagnostic tested 744,804 minimal generating sets, of which 113,021 were positioned, including 293 type-four examples (not deduplicated across random and exhaustive proposals). See [diagnostic](sims/type_pattern.cpp). The observed supports of the three minimal defect elements in type-four cases were exactly the six patterns consisting of one singleton and two distinct pairs, with the singleton belonging to exactly one pair. This is an observation, not a proved classification.

**Agent 99, 2026-12-12: primitive counterexample reduction.** [Exact coprime-sum positionedness theorem and proof](im-results/gluing-primitive-reduction-agent99.md): a minimum-sum four-generator counterexample must have gcd one for every triple, by type-preserving positioned descaling. Moreover, for every two-pair gcd split with gcds d,e, de must be absent (if present, t(S)<=2 even without positionedness). Includes constant-arithmetic symmetric-H divisor test and explicit example refuting sufficiency of the local minimum-defect reflection test. [Lean algebraic core](formal/Glue99.lean), three standard-axiom reports. Independent review and scoped novelty pending; original remains open.
