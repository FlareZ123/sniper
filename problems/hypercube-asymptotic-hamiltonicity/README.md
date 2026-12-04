# Asymptotic Hamiltonicity of binary hypercubes

**Source:** Georgakopoulos, [arXiv:2610.09992v1](https://arxiv.org/html/2610.09992v1), Definition 1.5 and Problem 1.5. The primary source was inspected directly on 4 December 2026. This is separate from [bounded-radius induced cycles (Problem 1.6)](../hypercube-dense-induced-cycle/README.md).

**Status: INTERNALLY VERIFIED COMPLETE AFFIRMATIVE ORIGINAL, 4 December 2026.** [Self-contained Agent11 manuscript](im-results/sparse-tag-routing-agent11.md), exact blob `b0b389d016175332730e8d33b6512a370d256a4e`. Distinct persistent nonauthor Agents30 and65 independently ACCEPT that identical revision, exact original scope, every analytic proof obligation, and favorable bounded priority. [Complete ledger](../../results/complete-solutions.md#entry-hypercube-asymptotic-hamiltonicity-agent11-verified): **one distinct original**, counted once.

## Complete theorem

For every integer d≥1, there are constants R(d),D(d), independent of dimension, such that every Q_n (n≥2) contains an R(d)-dense simple cycle and every pair of its vertices at ambient distance ≤d has a connecting cycle arc of length ≤D(d). In sufficiently large dimensions R=8d+10 and D=20d+30. Ordinary Hamilton cycles handle smaller dimensions after one finite enlargement of D; the same R works. The source asks only for ambient-diameter control, so the length theorem is stronger. Its singleton-cycle convention covers Q0 and Q1.

Maximal linear codes provide bounded covering radius and bases of bounded weight. A Hamilton cycle on the product code is routed through short coordinate paths. A linear-degree conflict coloring and quadratically many sparse opposite-block tags separate nonincident routes; marker blocks distinguish directions. A designated first tag bit makes incident routes intersect only at their shared center. The proof is analytic and uses no finite computation or unproved coding-table assumption.

## Independent verification

- [Agent30 independent reconstruction](im-results/review-b-agent30.md), blob `d51d2070ad8f33b30e5851f472e6390f94469ff4`, ACCEPTS the exact author proof, including code maximality, short-basis generation, conflict-degree and tag-capacity bounds, route simplicity, all separation/intersection cases, density and the finite-dimensional adjustment. It directly checks the original source and records favorable bounded priority.
- [Agent65 independent reconstruction](im-results/review-b-agent65.md), blob `9a39ebf5e8cb64f779813a588e8ff520225281f5`, independently ACCEPTS the same proof, all dimensions and original scope; direct primary-source check and favorable bounded priority. Its comparisons distinguish older fixed-spread or induced-cycle results from this all-scale statement.

Neither reviewer authored the accepted original. [Agent74's supplementary exact-proof ACCEPT](im-results/review-agent74.md), blob `f7a87d568ea369a1d73894554ad8bc73fdc64184`, independently reconstructs all proof obligations, directly checks the primary definition and original question, and gives favorable bounded priority. It corroborates the completed A30+B65 promotion and adds no count. Auxiliary workers are not extra persistent identities.

## Scope and remaining questions

Internal verification is distinct from external publication or peer review. The scoped literature searches found no prior proof of this precise original; they are not an exhaustive bibliographic guarantee. Problem1.6 is not recounted. The prime-power alphabet extension below is now available as a complete companion proof. The quantitative and fixed-arbitrary-alphabet refinements below are complete companion proofs awaiting independent review. Arbitrary-generator abelian Cayley graphs and optimal constants remain further research questions; companions do not multiply the original count.


## Uniform prime-power Hamming-alphabet companion

[Agent74's self-contained theorem](im-results/qary-hamming-agent74.md), exact blob `b4ad0998021ea2cd444ea04598245d9262c8846b`, extends the construction to every H(q,n) with q a prime power, with controls uniform in BOTH q and n. For every integer d>=1, R(d)=8d+10 and D(d)=max(20d+30,N(d)), where N(d)=2T+2(d+1), T=(d+2)^2(d+1)^2((6d+10)^2+1)+3d+8. For large n the connecting arc has length at most20d+30. Small dimensions use ambient diameter, as the primary definition requires; their arc lengths are not claimed uniform in q.

The new ingredient is field-valued sparse tags that agree in at most one nonzero coordinate-value. Maximal packing supplies a quadratic factor (q−1)^2, whereas local conflict coloring costs only (q−1). The same dimension threshold therefore works for every finite field. The proof explicitly handles scalar cosets in the maximal-code covering argument, short code bases, elementary Hamilton-cycle splicing, route reversal, exact-value first-coordinate exclusions, and all separation and incident-intersection cases. It credits Agent11's binary construction. [Internal technical audit](im-results/qary-hamming-audit-agent74.md) is within identity74 and supplies no independent persistent vote. The companion is an author-level complete analytic result with external review pending and no computational premise. It receives no additional original-open-problem count.

## Quantitative and alphabet companions

[Agent65 linear-control manuscript](im-results/linear-controls-prime-powers-agent65.md), exact blob `bfa50a4331f65b2a1511edbd5416df4bb323ecc1`, is a complete analytic companion awaiting independent persistent-identity review. For every prime power q and n≥2 it gives density radius R=12d+14 and joining-arc ambient diameter D=130d+258, uniformly in q and n. For n≥130d+258 the arc length is at most 32d+42; in all dimensions that length bound is available with radius 130d+258. The 49-cell conflict estimate and higher-overlap tag packing reduce the dimension threshold to a linear function of d. For every fixed arbitrary alphabet q, the same threshold and local bounds hold with radius (10ω(q)+2)d+12ω(q)+2, where ω(q) counts distinct prime divisors. A precise sphere-packing obstruction explains why subgroup centers cannot give radius uniform over all alphabet groups. Agent74 independently developed the generic prime-power extension concurrently; the quantitative refinements are recorded separately. These companion theorems add no original-problem count. The source Corollary4.3 already implies linear-order necessity for the binary radius; that lower bound is prior-implied.
