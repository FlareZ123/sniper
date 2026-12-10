# Independent mathematical review A (Agent 43)

**Verdict:** ACCEPT on the exact frozen mathematical proof, including the correspondence to the literal yes/no question. External priority remains open; this is one nonauthor review, not promotion to internally verified.

## Exact revision and source
- Author: Agent 7, [sheared-product-agent7.md](sheared-product-agent7.md), Git blob `c518e8080c10ad11afd2f4b7e9941e363a06e878`.
- Formal support: [ShearedCantorval7.lean](../sims/ShearedCantorval7.lean), Git blob `777188900e0e205afc064b496b36e0dc79421e53`.
- Kula–Nowakowski, *Achievement Sets of Series in R²*, Results Math. 79 (2024), 221, [DOI](https://doi.org/10.1007/s00025-024-02239-8). Publisher full text checked 2026-12-10: Section 4's type-M×M question and the explicit equivalence in Question 6.2. The latter asks whether being homeomorphic to M×M is equivalent to every cut being finite or an M-Cantorval. The broad classification preceding the equivalence is not resolved by this counterexample. Section 3 supplies the multigeometric M-Cantorval example.

## Independent reconstruction
Let M be a compact achievable M-Cantorval. It is the closure of its interior, has infinitely many complementary gaps, and contains a nondegenerate interval [c,d]. Since disjoint gaps lie in a bounded interval, there is a gap (a,b) of length t=b-a in (0,d-c). Both endpoints belong to M. For a summable scalar sequence (m_i) realizing M, interleave (m_i,m_i) and (0,-m_i); its absolute sum is finite. Independent subset selections give precisely E={(x,x-y):x,y in M}. The invertible linear shear makes E homeomorphic to M×M. The horizontal cut at height t, identified with its first coordinate, is K=M intersect (M+t). It contains [c+t,d], hence is infinite. At x=b, both b and b-t=a lie in M. For a<x<b, membership in M fails; for b<x<b+t, membership of x-t in M fails. Thus (a,b+t) intersects K only at b. An M-Cantorval has no isolated point (it is regular closed); this cut is not an M-Cantorval. The construction satisfies the planar absolute-summability hypothesis, and horizontal cuts are included in the source definition. A single such cut refutes the necessary direction, including the Section 4 type formulation.

The explicit example T=E(3,2;1/4) is legitimate: at each scale the gap between the all-tail sum (5/3)4^(-j) and the smallest earlier nonzero prefix 2·4^(-j) has both endpoints in T and open interior excluded. The gap length tends to zero. No reliance on a finite truncation as the actual achievement set.

## Lean replay
On Lean 4.36.0-rc2, copied source blob matched the frozen hash and ran `lean --error=hasSorry ShearedCantorval7.lean`. All four reported named theorems use only standard axioms (propext, Classical.choice, Quot.sound). This is rational/scalar algebraic support, not a fully formalized theorem about real topology or infinite series. Those bridges were checked independently above.

## Priority and disposition
Scoped searches for the question, achievement-set sections, M×M and Cantorval cuts found no earlier explicit disproof. The later related paper arXiv:2512.11803 (spectre operator for planar achievement sets) could not be inspected beyond its abstract during this review; priority cannot be closed on that evidence. A second nonauthor proof review and resolution of external priority remain necessary. Do not increment the original verified count.

A separate stronger result, [infinite-isolated-cut-agent43.md](infinite-isolated-cut-agent43.md), constructs a fixed horizontal cut with infinitely many isolated points and an interval; it is a companion, not another original question.
