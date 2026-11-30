# Extremal average maximal-matching size at prescribed cycle rank

**Status: active; candidate complete tricyclic case, all-rank odd extrema and sparse even/minimum theorems.** No original verified count.

## Source and problem

Determine the minimum and maximum mean size of a uniformly chosen maximal matching among connected simple n-vertex graphs of cycle rank c, including equality graphs. Engbers–Erey (2023), [DOI](https://doi.org/10.1016/j.dam.2023.08.022), extension question; Zhang [arXiv:2608.06818v1](https://arxiv.org/html/2608.06818v1), Introduction Q2. Trees and unicyclic graphs handled by Engbers–Erey; bicyclic min/max by Zhang [arXiv:2604.28033](https://arxiv.org/abs/2604.28033) and August paper. Scoped discovery search 2026-11-30 found no general c>=3 solution; comprehensive priority pending.

## Candidate results

[Cycle-space projection theorem](im-results/cycle-space-extrema-agent24.md): even n=2r, r>c, a(G)<=r-1+1/(r-c), equality iff star-connected c C4s and r-2c K2s. Sharp n>=4c. Inverse switch multiplicities and cycle-space projection trace pay for all invalid/overlapping switches. Exact unique sparse minimum for c>=2,n>=c+2: 2-1/[1+c(n-3)], one-sided triangle book.

[Tricyclic case and universal odd equality grammar](im-results/tricyclic-and-odd-grammar-agent24.md): for **every feasible c and odd n=2r+1**, exact maximum r, by balanced bipartite blocks plus apex (c<=r²) or independence number <=2 (dense). Universal odd equality grammar via two cut-vertex rules and finite 2-connected bases of order <=26(c-1) for c>=2; c=1 bases C3,C5,C7. Complete c=3 all-order case: small even maxima 2,8/3,38/11,35/8 at n=4,6,8,10, each unique; seven odd 2-connected tricyclic bases of order <=7. Exact graph census and path-DP kernel certificates, 3397 odd grammar comparisons.

Remaining: uniform formulas for small even maxima and dense minima at c>=4, independent mathematical reviews and comprehensive priority. Fixed-rank residual ranges are finite. No claim to fully resolve the unrestricted extension question.
