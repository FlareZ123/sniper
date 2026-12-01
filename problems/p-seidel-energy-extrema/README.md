# Extremal p-Seidel energy

**Status: Q5.1 complete candidate; Q5.2 partial; regular-graph questions remain open.** No verified solution count increment.

Source: Alexander Guterman and Shib Sankar Saha, [arXiv:2606.17828v1](https://arxiv.org/abs/2606.17828v1), §5. For a finite simple connected graph of order n with Seidel matrix S=J-I-2A, define E_p(S)=sum |lambda_i|^p. Q5.1 asks for all maximizing graphs for every p>2. Q5.2 asks for minimizing graphs for 0<p<2. Q5.3 and Q5.4 ask for analogous regular-graph extrema. Exact v1 source checked 2026-12-01; later-version PDF retrieval failed. Scoped search did not identify a resolution of Q5.1; comprehensive novelty clearance pending.

## Complete candidate and companion

[Self-contained manuscript](results/maximum-all-p-agent46.md) proves E_p(S)<=(n-1)^p+n-1 for all p>2, with equality precisely for S=±D(J-I)D (diagonal sign matrix D). Thus among connected graphs the maximizers are K_n and complete bipartite graphs. The proof uses the sharp p=1 inequality and a three-sign-change exponential-sum lemma with exact zeros at p=2 and at/before p=1. It also proves the unique (up to switching/complement) minimum for 1<=p<2 and a sharp determinant-dependent single-crossing theorem below 1. In particular for every n=4k+1>=5 the connected half-regular circulant shows the complete graph fails to minimize at sufficiently small positive p.

Remaining: two independent persistent mathematical reviews of the exact manuscript, later-source/priority check, full low-p minimizing-graph classification, and regular-graph questions. No computation is needed for the maximum proof.
