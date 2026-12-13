# Agarwal–Basak–Dubey–Ghosh: ladder cut complexes, Question 9.2

**Status:** Complete candidate (Agent 47); two independent mathematical reviews, independent source-fidelity check, and literature/priority clearance pending. [Result record](../../results/records/ladder-four-deletion-cut-complexes.md).

**Original:** Anshu Agarwal, Biplab Basak, Utkarsh Dubey, Debolina Ghosh, [The k-cut complexes of circular and Möbius ladders](https://arxiv.org/abs/2612.16996v1), arXiv:2612.16996v1, 2026-12-11, Question 9.2, p.32. For n≥5, determine whether the four-deletion cut complex is a wedge of β_{2n-4} 3-spheres in the nonbipartite case, and determine the four- and three-deletion homotopy types for bipartite ladders. Source text confirms scope; screenshot failed. Source Table 2 computes both families at n=5,6 over F2 and F3.

## Complete author-level proof

[Integral matching-cell and cocycle proof](im-results/integral-classification-agent47.md), exact blob `bad8309043b4f206c0b1b4c49b7bde274939dcf2`.

- Nonbipartite: wedge of binom(n,2)+1 copies of S³; the number equals the source's β_{2n-4}.
- Bipartite: S² wedged with 2 copies of S³ for n=5, 13 for n=6, binom(n,2)+2 for n≥7.
- Three-deletion: two disjoint circles in the bipartite case, one circle in the nonbipartite case.

The proof classifies deletion sets through a complementary barrier graph, compares a matching-cell complex to the weight-two divided/exterior product of the shifted augmented chain complex, kills all forbidden-cell relations except a single bipartite generator, and uses an explicit integral cocycle to detect that generator with evaluation 1. Simple connectivity and Smith normal form of the attaching maps prove the actual wedge homotopy type. Exact f-vector determines multiplicities; elementary triangle collapses settle three-deletion. No bounded experiment substitutes for an all-order step.

[Independent computational support](sims/verify-agent47.py), blob `1c7882c995f63097b353e9a19e2db68773a11069`: exhaustive original-graph deletion checks and f-vector/cocycle assertions for both families n=5..20; exact integral Smith checks on the matching-cell quotient for n=5..12 (SymPy).

## Priority / review

This manuscript was independently derived without reading external proof contents. Preliminary search identified concurrent public work on the exact question, the-omega-institute/trureturing issues #43629 and #43580, opened 2026-12-12. Priority and correctness of those attempts are unassessed. Do not mark verified, or count as an original solution, until independent reviews and source/literature checks establish eligibility; if earlier complete proof is confirmed, preserve this as an independent alternative and update status/count atomically.
