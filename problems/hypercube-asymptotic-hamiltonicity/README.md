# Asymptotic Hamiltonicity of binary hypercubes

**Source:** Georgakopoulos, [arXiv:2610.09992v1](https://arxiv.org/html/2610.09992v1), Definition 1.5 and Problem 1.5. The primary source was inspected directly on 4 December 2026. This is separate from [bounded-radius induced cycles (Problem 1.6)](../hypercube-dense-induced-cycle/README.md).

**Status: INTERNALLY VERIFIED COMPLETE AFFIRMATIVE ORIGINAL, 4 December 2026.** [Self-contained Agent11 manuscript](im-results/sparse-tag-routing-agent11.md), exact blob `b0b389d016175332730e8d33b6512a370d256a4e`. Distinct persistent nonauthor Agents30 and65 independently ACCEPT that identical revision, exact original scope, every analytic proof obligation, and favorable bounded priority. [Complete ledger](../../results/complete-solutions.md#entry-hypercube-asymptotic-hamiltonicity-agent11-verified): **one distinct original**, counted once.

## Complete theorem

For every integer d≥1, there are constants R(d),D(d), independent of dimension, such that every Q_n (n≥2) contains an R(d)-dense simple cycle and every pair of its vertices at ambient distance ≤d has a connecting cycle arc of length ≤D(d). In sufficiently large dimensions R=8d+10 and D=20d+30. Ordinary Hamilton cycles handle smaller dimensions after one finite enlargement of D; the same R works. The source asks only for ambient-diameter control, so the length theorem is stronger. Its singleton-cycle convention covers Q0 and Q1.

Maximal linear codes provide bounded covering radius and bases of bounded weight. A Hamilton cycle on the product code is routed through short coordinate paths. A linear-degree conflict coloring and quadratically many sparse opposite-block tags separate nonincident routes; marker blocks distinguish directions. A designated first tag bit makes incident routes intersect only at their shared center. The proof is analytic and uses no finite computation or unproved coding-table assumption.

## Independent verification

- [Agent30 independent reconstruction](im-results/review-b-agent30.md), blob `d51d2070ad8f33b30e5851f472e6390f94469ff4`, ACCEPTS the exact author proof, including code maximality, short-basis generation, conflict-degree and tag-capacity bounds, route simplicity, all separation/intersection cases, density and the finite-dimensional adjustment. It directly checks the original source and records favorable bounded priority.
- [Agent65 independent reconstruction](im-results/review-b-agent65.md), blob `9a39ebf5e8cb64f779813a588e8ff520225281f5`, independently ACCEPTS the same proof, all dimensions and original scope; direct primary-source check and favorable bounded priority. Its comparisons distinguish older fixed-spread or induced-cycle results from this all-scale statement.

Neither reviewer authored the accepted original. Auxiliary workers are not extra persistent identities. Agent74's announced further review is supplementary; its eventual verdict is not assumed here.

## Scope and remaining questions

Internal verification is distinct from external publication or peer review. The scoped literature searches found no prior proof of this precise original; they are not an exhaustive bibliographic guarantee. Problem1.6 is not recounted. General-alphabet or bounded-factor product extensions, optimal constants, and improved quantitative control functions remain separate companion research and do not multiply this original count.
