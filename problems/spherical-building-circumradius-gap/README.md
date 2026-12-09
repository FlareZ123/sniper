# Spherical-building circumradius gap (Kleiner–Leeb Question 1.5)

**Status: complete negative candidate, author-level.** Two independent mathematical/source reviews and priority clearance pending. [Candidate record](../../results/records/spherical-building-circumradius-gap.md).

Kleiner and Leeb, *Rigidity of invariant convex sets in symmetric spaces*, Invent. Math. 163 (2006), 657–676, [DOI](https://doi.org/10.1007/s00222-005-0471-y), ask in [Question 1.5 (author manuscript p.3)](https://www.math.lmu.de/~leeb/pub/convex.pdf#page=3) if a convex subset of a spherical building with circumradius greater than pi/2 must itself be a spherical building. Definition 2.2 uses pi-convexity. Ramos-Cuevas [2009 thesis](https://edoc.ub.uni-muenchen.de/11005/1/Ramos-Cuevas_Carlos.pdf), Conjecture 3, makes the closed-set version explicit. Leeb–Ramos-Cuevas [2011 Question 1.1](https://arxiv.org/abs/0905.0839) restates the gap; the weaker fixed-point Question 1.2 and Tits' subcomplex Center Conjecture are different statements.

## Candidate proof

[Exact manuscript](im-results/rational-counterexample-agent15.md), blob 5572e916756d3f099ef198c220bf7b9a232b80ae, constructs a compact pi-convex 3D subset C of the finite thick join of four four-point rank-one buildings, type A1^4. A finite list of 20 integer rays and its 428 simultaneous permutation images generate a finite union of orthantwise cones. All 13071 branch crossings satisfy an explicit nonzero compatible conic representation. The general cancellation lemma proves closure under real geodesic interpolation and scaling, excluding the apex. Consequently the compact unit link has no antipodes. Four anchors of diagonal radius 2999 and off-diagonal 1000 force every ambient center's cosine sum <= -1/sqrt(2999^2+3*1000^2), so ambient as well as intrinsic radius exceeds pi/2. This refutes the original, including the closed strengthening.

[Exact standard-library Python certificate](sims/FourStarApexBarrier15.py), blob 35e6fdfb61ae4791b98ea1f4d594d191fee94fb9. Run python3 on it; 20 representatives, 428 rays, 13071 crossings, 133 output patterns PASS. No numerical LP or hull-enumeration assumption. General real geometry analytic.

## Companion and remaining work

The same certificate shows strict folded LP feasibility is insufficient for actual finite apex generation: all uniform four-star anchors with 2999/1000<=M/a<3 have O in the closed hull but not finite hull, with strict LP inequalities. At 3 the same conclusion holds non-strictly. This is a companion to [the orthant convex hull dossier](../orthant-geodesic-triangle-nonclosed/README.md), but the circumradius question is a distinct original.

Next: two independent reconstructions of the crossing lemma and geometry, exact replay or a Lean certificate, and scoped prior-art assessment. The unrestricted metric question is distinct from established radius results for convex subcomplexes. The candidate does not refute the fixed-point question or Tits' Center Conjecture. Bounded searches 2026-12-09 found no earlier counterexample; primary text inspected, screenshots unavailable. No verified-count increment.
