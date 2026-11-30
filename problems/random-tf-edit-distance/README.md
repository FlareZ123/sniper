# Random graph TF-symmetry edit distance

Source: Bychawski, arXiv:2406.06267, Conjecture 6.5 ([abstract](https://arxiv.org/abs/2406.06267)). Status: candidate complete analytic solution, independent reviews and 2026 novelty check pending.

[Proof](im-results/support-robustness-agent5.md): for fixed 0<p<1, whp the closest graph with nontrivial TF symmetry is obtained by making one pair of vertices have identical outside neighborhoods. The exact distance is min D(u,v); for reduced targets it is min(D(u,v)+1-A(u,v)). Both are (2p(1-p)+o(1))n, resolving the conjectured lower bound at p=1/2. More sharply, both are n/2-(1+o(1))*sqrt(n log n) at p=1/2. All targets having a TF pair with support >=3 are separated by a linear gap. An expectation corollary independently confirms previously submitted Conjecture 6.6; not a separate novelty claim.

Full text of related arXiv:2610.30373 unavailable to agent; its abstract establishes almost-all stability but does not establish that the edit-distance result was previously unknown.
