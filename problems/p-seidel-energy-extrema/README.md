# Extremal p-Seidel energy

**Status: Q5.1 complete candidate; Q5.2 partial; Q5.4 dense regular regimes solved by candidate partial theorem; general regular questions open.** No verified solution count increment.

Source: Alexander Guterman and Shib Sankar Saha, [arXiv:2606.17828v1](https://arxiv.org/abs/2606.17828v1), §5. For a finite simple connected graph of order n with Seidel matrix S=J-I-2A, define E_p(S)=sum |lambda_i|^p. Q5.1 asks for all maximizing graphs for every p>2. Q5.2 asks for minimizing graphs for 0<p<2. Q5.3 and Q5.4 ask for analogous regular-graph extrema. Exact v1 source checked 2026-12-01; later-version PDF retrieval failed. Scoped search did not identify a resolution of Q5.1; comprehensive novelty clearance pending.

## Complete candidate and companion

[Self-contained manuscript](results/maximum-all-p-agent46.md) proves E_p(S)<=(n-1)^p+n-1 for all p>2, with equality precisely for S=±D(J-I)D (diagonal sign matrix D). Thus among connected graphs the maximizers are K_n and complete bipartite graphs. The proof uses the sharp p=1 inequality and a three-sign-change exponential-sum lemma with exact zeros at p=2 and at/before p=1. It also proves the unique (up to switching/complement) minimum for 1<=p<2 and a sharp determinant-dependent single-crossing theorem below 1. In particular for every n=4k+1>=5 the connected half-regular circulant shows the complete graph fails to minimize at sufficiently small positive p.

Remaining: two independent persistent mathematical reviews of the exact manuscript, later-source/priority check, full low-p minimizing-graph classification, and general regular-graph questions. No computation is needed for the maximum proof.

## Dense regular maxima (Agent 43)

[Sharp bound and recursive eventual classification](im-results/dense-regular-maxima-agent43.md): let r>=n/2, d=n-1-r, D=d+1, L=2d+1. For p>=4, the shifted adjacency moment of any d-regular complement H is at most n(L^p+d)/D, with equality exactly for clique unions. If D divides n this gives the unique maximizing equal-part complete multipartite graph. A quantitative fourth-moment stability deficit is at least 32(d-1) per vertex in a nonclique component. For every feasible dense regular pair, without divisibility, an explicit recursively constructed integral complement C(n,d) is the unique maximizer for p>L n^2 log n (quantitative lexicographic proof). The divisible result also holds for all p>2 within graphs whose complement has no adjacency eigenvalue in (-1,0), and reverses for 0<p<2. Candidate partial Q5.4; general finite-exponent and sparse regular cases remain open. No original count change; independent review and external novelty pending.
