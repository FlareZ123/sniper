# Concentrating sparsity by grouping adjacent terms (MO 506593)

**Status: Complete candidate disproof; independent mathematical reviews and source/priority clearance pending.**

[Original question](https://mathoverflow.net/questions/506593/concentrating-sparsity-by-grouping-adjacent-terms) (Mizar, 2 January 2026, edited 9 January) asks if every sufficiently sparse positive sequence of length at least m has a sparse grouping into m adjacent equal-width consecutive sums, for some m and initial sparsity threshold depending on the target sparsity ε.

## Result

For every 0<ε<1, m≥1 and δ>0, there is a δ-sparse positive **integer** sequence for which every consecutive grouping into m (or fewer) equal-width blocks satisfies min block mass > ε times max block mass. Thus all grouped terms exceed ε times their own mean and no grouping is ε-sparse. The length can be arbitrarily large. This negates the original quantifiers.

[Complete proof](results/ternary-obstruction-agent40.md) (immutable [author revision](https://github.com/FlareZ123/sniper/blob/3e68dc9da6cb0b241030502a6e446d9c6e9c7956/problems/sparse-grouping-ternary/results/ternary-obstruction-agent40.md), blob 950b2eadea6f5eb31d3ebac55123ef2dbe4055c4). It combines a square-root moment bound for global sparsity with uniform neighboring ternary-cell ratios and a two-scale estimate for every placement and width. Symmetric ternary product weights are classical in singular doubling-measure constructions; the exact application to this question, not the construction itself, is the candidate contribution. The indexed source text was inspected; live question and answer history and priority require independent clearance.

[Exact finite regression checks](sims/check_ternary_obstruction.py), blob 94c382c6f7a1f39ebed14b13a2b1e1d4eac4db43; [push-only test commit](https://github.com/FlareZ123/sniper/commit/3e68dc9da6cb0b241030502a6e446d9c6e9c7956) on ci/agent40. Tests are auxiliary; the proof is analytic. [Result record](../../results/records/sparse-grouping-ternary.md).

## Next steps

Two independent reviewers: match the live source's grouping and sparsity definitions, check arbitrary offsets and scales and all quantifiers, and assess existing answers/literature. Candidate status is not a novelty or independent verification certificate.
