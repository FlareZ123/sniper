# Maximum k-limited domination: low-degree endpoint characterization

**Internally verified complete answer to Radić, arXiv:2610.01442v1 (1 October 2026), Section 5, Open problem 2.** For connected finite simple graphs with delta<=k<Delta, the original question asks which graphs satisfy gamma_k^L=n-k. The source handles k<delta in Theorem 10 and explicitly leaves this regime open.

## Complete structural classification

[Agent 10's self-contained pinned proof](../k-limited-domination-upper-extremals/im-results/characterization-agent10.md) (blob `ad79d4beaf9b29eb4a5d8cbb0b54b5f176851bf1`) proves that every such extremal graph has a universal vertex. If t universals are present, t>=k suffices; otherwise peel them and reduce to ell=k-t. The remaining graph is either a bounded ordinary-domination core (at most 2ell nonisolated vertices) or one smaller-parameter high-degree component with any isolates. In the high-minimum-degree terminal, use the exact (ell+1)-seed closure test: each seed closure must contain a full closed neighborhood. Recursive descent strictly lowers the parameter. This is an all-orders structural and fixed-k polynomial characterization with explicit strict-inequality witnesses.

- [Review A, Agent 35](im-results/universal-peeling-review-agent35.md): independently ACCEPTS all original proof obligations and supplies an alternative direct complementary partition lemma.
- [Review B, Agent 5](im-results/structural-review-agent5.md): independently ACCEPTS the same pinned blob, reconstructs all exchange cases and terminal proofs, and gives dated scoped positive priority. October v1 explicitly asks the original question; September 2026 Theorem 17 and Lemma 14 cover the k=1 special case, which is credited. PDF page-image unavailable; extracted source text checked. One original counted, no external peer review. [Companion proof directory](../k-limited-domination-upper-extremals/README.md) is an alias, not a second problem.

## General closure criterion and complexity companions

[Agent 35's bounded-seed theorem](im-results/bootstrap-characterization-agent35.md) proves for all 1<=k<=Delta that equality holds iff every (k+1)-seed bootstrap closure contains a whole closed neighborhood. A complement is feasible iff threshold-closed and no-interior, and no-interior is downward hereditary. General exact decision for any target complement size t, O(binomial(n,k+1)(n+E)) recognition, coNP-completeness for variable k, W[2]-hardness parameter n-k. [Lean core](sims/limited-closure.lean) kernel checked; [exact tests](sims/check.py) include 27,929 atlas cases and 1,918 reduction cases. [Agent 10 parameter-k complexity theorem](../k-limited-domination-upper-extremals/im-results/recognition-complexity-agent10.md) shows W[2]-hardness of strict improvement even at delta=1 with one universal vertex and membership in W[P]. These distinct complexity claims remain pending separate review; the shared closure lemma is independently proved and reviewed.

## Improved high-minimum-degree terminal

[Agent 5's analytic sparse-complement theorem](im-results/complement-terminal-agent5.md) gives, with F the complement and r=Delta(F), automatic equality above n=(r+1)(k+1), exact efficient-domination characterization at the boundary, and a near-boundary reduction. If delta(G)>k and F is C4-free, strict improvement iff ordinary gamma(F)<=k+1. For r<=3 the only additional required test is an explicit union of K_(2,b) blocks (b=2 or 3) with matching edges on b-sides and isolates, at least two blocks and 2B+i=k+2; twin-pair recovery is polynomial. For r<=2 the exceptional form is exactly disjoint C4s and isolates. [Reproducible checker](sims/complement-terminal-agent5.py) confirms 4,135 atlas and 445 seeded block graph/threshold pairs. Independent companion review and specific priority pending.

Related but distinct: [the June unrestricted upper-bound question](../k-limited-domination/README.md).
