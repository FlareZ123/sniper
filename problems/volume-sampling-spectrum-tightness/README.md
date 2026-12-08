# Volume-sampling spectrum tightness (Fornace Problem 4.7)

**Status:** active; rigorous author-level partial theorems, now all-rank two-level bounds with exact ETF/repetition equality characterization. Independent reviews and external priority pending. The general original is unresolved; not a counted complete solution.

## Problem and source

Amsel et al., [Linear algebra problems from a workshop at the Simons Institute](https://arxiv.org/html/2602.05394v1), §4.2, Problem 4.7, equations (15)–(17). For real positive definite matrices with prescribed positive spectrum λ, define x_k(λ) as the maximum, over orthogonal orientations, of the minimum trace error of the column-subset Nyström approximation with k columns. The volume-sampling mean y_k=(k+1)e_{k+1}(λ)/e_k(λ) is orientation independent. The question asks for tightness bounds relating these quantities. The volume mean immediately upper bounds the optimal subset error. Scoped literature searches on 2026-12-07/08 did not find a resolution of 4.7; nearby Problem 4.6 is externally resolved (arXiv:2607.19282), not counted here. See [source notes](resources/source.md).

## Strongest result: all-rank positive shifts and exact equality

[Director projective covariance theorem](im-results/projective-pair-director.md) `f53da70cd89674c2a3a387b8c703dc21f5ca10ca`: for any real rank-r projection P, r>=2, let D=r(r+1)/2, m=min(n,D), q=r/n, β_m=(r−1)m/[r(m−1)]. Some pair has tr((tI₂+P_pair)⁻¹)≤Φ(t,q,β_m)=(2t+2q)/(t²+2tq+β_m q²), t>0. The ordered pair law p_i p_j(1−⟨z_i,z_j⟩) on centered projective directions gives an exact negative covariance identity and mean squared sine at least β_m via the trace-one covariance rank bound. Equality iff m divides n and an m-line real equiangular tight frame exists; all extremizers are its equal repetitions with squared row norm q. For n>D, β_m=(r+1)/(r+2), strictly larger than the corresponding volume-average parameter β_n. Thus a strict explicit finite-contrast gap holds beyond the absolute dimension bound, for every r. The same proof over complex matrices uses D=r² and β_D=r/(r+1), as a companion.

For K=aI+bP, a,b>0, the bound is x₂≤(n−4)a+(r−2)b+a(a+b)Φ(a/b,q,β_m)/b; for K⁻¹=aI+bP it gives x_(n−2)≤Φ(a/b,q,β_m)/b. The respective y values replace β_m by β_n, and the ETF/repetition condition gives exact attainment of the stated x bounds. Balanced repetitions of any ETF give constructive lower bounds, in particular the simplex for every r; when a D-line ETF exists the formula is uniformly asymptotically sharp in n even away from multiples. Explicit exact real families include r=2,3,7 and n divisible by 3,6,28 respectively; complex r=2 and n divisible by 4. The rank-one family is elementary and exact. No complete general-spectrum/interior-k claim.

[Lean rational shadows](sims/ProjectivePairDirector.lean) `dee432a38cf73f3a45a51d096f2b04ae2748ddcb` nine standard-only kernel PASS reports. [Exact rational Python](sims/projective_pair_director.py) `05636042091d86f75b475c59997c1d22b5b3f81f` PASS 165 projections, 11 ETF/repetition cases, four contrasts each. Continuous projective covariance argument is analytic. Independent review and scoped priority pending.

## Earlier sharp rank-two result (A7)

[Full analytic proof](im-results/planar-frame-bound-agent7.md) `6fe7701e12173c36a86a0fa5c54090a5ec10e52e`: centered planar coupling, Schur inequality and strict convexity give sharp G_n(t)=(2t+4/n)/(t²+4t/n+3/n²), exact iff 3 divides n with equally repeated equiangular triples. The new general theorem recovers this result by a simpler covariance argument. A7 also gives the exact x₂/y₂ iterated high-contrast large-dimension limit 7/9, including arbitrary n, and a balanced repeated-triple lower bound. For arbitrary nonconstant two-level positive spectra at k=2,n−2, x_k=y_k iff an ETF exists. The k=1 endpoint is exact for every positive spectrum, by trace-zero diagonal balancing. [Lean 4.36 algebra checks](sims/PlanarFrame7.lean) `11c0430487ed46694a8aef5fc5200e70992fba69`, six declarations kernel-checked locally; continuous arguments remain analytic.

## Remaining obligations

Independent mathematical/source/priority review of both proofs; sharp nonattained finite-n bounds (including real rank two when 3 does not divide n), low-rank negative shifts, general spectra and interior k>=3. The unrestricted original remains open in this repository. No verified increment.
