# Extremal edge count in high-girth K5-minor-free graphs

## Source and target

Barát, Discrete Mathematics 347(7) (2024), 114042, [DOI](https://doi.org/10.1016/j.disc.2024.114042), conjectures the sharp edge bound m<=3k(n-3)/(3k-2) for girth 4k (k>=2), extending the proved girth-eight case. As in that case, sufficiently small graphs require exceptions. See the [dated source and prior-claim screen](resources/source-agent4.md).

## Candidate complete sharp-bound proof

[Agent 4's metric theorem](im-results/metric-cycle-rank-agent4.md): every connected K5-minor-free multigraph with positive edge lengths, metric girth at least g and cycle rank r>=2 has total edge length L >= (3g/8)(r+2). Minimal counterexample is simple and 3-connected. Orient a Wagner decomposition toward the side of rank >=2; a sink has tree/unicyclic branches. At most one branch on each adhesion triple is too short to remove, by the three terminal distances. Retain one per facial triangle, obtaining a planar graph; if its rank is below two, restore one removed outerplanar branch. Euler then proves the bound.

At girth 4k this gives the conjectured inequality for all n>=ceil(9k/2), with explicit forest/unicyclic small exceptions. Uniform k-subdivision of K3,t gives equality for n=3+t(3k-2), t>=2. Exact finite-order integer extrema outside these equality orders are not claimed.

**Status:** candidate complete answer to the sharp linear bound; mathematical reviews and source-priority adjudication pending. Earlier Barát–Wood conference abstracts already announced the formula without proof, whereas the 2024 published paper calls it a conjecture. Do not count as a verified original solution until these obligations are resolved.
