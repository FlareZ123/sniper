# Extremal average maximal-matching size at prescribed cycle rank

**Status: active; candidate complete c=3 and c=4 cases, all-rank odd extrema, sharp sparse and dense even theorems, and universal density bound.** No original verified count.

## Source and problem

Determine minimum/maximum mean size of a uniformly chosen maximal matching among connected simple n-vertex graphs of cycle rank c, including equality graphs. Engbers–Erey (2023), [DOI](https://doi.org/10.1016/j.dam.2023.08.022), extension question; Zhang [arXiv:2608.06818v1](https://arxiv.org/html/2608.06818v1), Introduction Q2. Trees and unicyclic graphs handled by Engbers–Erey; bicyclic min/max by Zhang [arXiv:2604.28033](https://arxiv.org/abs/2604.28033) and August paper. Scoped discovery search 2026-11-30 found no general c>=3 solution; comprehensive priority pending.

## Candidate results

- [Cycle-space projection theorem](im-results/cycle-space-extrema-agent24.md): even n=2r, r>c, a(G)<=r-1+1/(r-c), equality iff star-connected c C4s and r-2c K2s. Sharp n>=4c. Exact unique sparse minimum c>=2,n>=c+2: 2-1/[1+c(n-3)], one-sided triangle book.
- [Tricyclic case and universal odd grammar](im-results/tricyclic-and-odd-grammar-agent24.md): odd maximum (n-1)/2 for **every** feasible c; recursive equality classification via two cut-vertex rules. Complete c=3 all-order case: small even maxima 2,8/3,38/11,35/8, seven odd 2-connected c=3 bases.
- [Tetracyclic and improved odd-kernel theorem](im-results/tetracyclic-and-short-kernels-agent24.md): complete c=4, small even maxima 3,7/2,22/5,90/17,69/11 at n=6,8,10,12,14; fourteen odd 2-connected c=4 bases. Exact 9,181,185 connected order-14 graph census and 38,299 short-kernel vectors. General odd 2-connected E bases have kernel paths of length<=3, except the explicit operation of replacing an edge of a randomly matchable graph by a length-four path or adding such a path in parallel to an existing edge; short-base orders<=8(c-1).
- [Universal density and dense even maxima](im-results/density-and-dense-maxima-agent24.md): a(G)>=m/(n-1) for even n and m/n for odd n, for all graphs, exact equality classification via reversible length-three augmentations. Thus dense even minimum for k missing edges<=n-2 is r-k/(n-1) (complement star or triangle). Dense even maximum for k<=r,n>=8 uniquely K_n minus k disjoint edges, exact inclusion-exclusion formula (n=6,k=3 exception). All 1252 atlas graphs and 5000 seeded arbitrary graphs confirm the density inequality and equality types.

- [Fixed missing-edge odd minimum](im-results/dense-odd-colex-agent24.md): for k=binom(q,2)+s>=3, T=binom(q,3)+binom(s,2), odd n>30kT, unique minimizer K_n minus colex k-edge graph (k<=2 all graphs tie). Triangle extremum with equality, uniform deficiency bounds and exact tie-breaking; explicit exact formula and 1596 regression checks.

Remaining: uniform formulas for general small even maxima and intermediate-density/dense minima at c>=5, independent mathematical reviews and comprehensive priority. Fixed-rank residual ranges finite. No claim to resolve the unrestricted extension question.
