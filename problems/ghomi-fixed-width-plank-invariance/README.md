# Ghomi's fixed-width plank and slab invariance questions

## Status

- Planar question [MO 283370](https://mathoverflow.net/questions/283370/plank-invariant-measures-on-convex-bodies), 13 Oct 2017: must a convex planar body carrying a measure invariant on all proper planks of a single fixed width be a disk? **Complete substantive negative answer (author-level):** A27 gives a noncircular ellipse with a positive continuous interior area density of full support, all directions admissible and common mass strictly between zero and total. Earlier central-Dirac literal refutation is credited; no duplicate count or result record pending scope/priority adjudication. [Proof](im-results/full-support-ellipse-agent27.md), [eight scalar Lean checks](sims/PlankEllipse27.lean), [source and priority](resources/source-and-priority.md). Two independent mathematical reviews requested.
- Related actual convex surface area question [MO 283109](https://mathoverflow.net/questions/283109/converse-of-the-archimedean-property-of-the-sphere): **Resolved externally in 2026** by Ghomi, Howard and Lai, [arXiv:2610.06261](https://arxiv.org/abs/2610.06261), as confirmed by their abstract and Ghomi's posted answer. Arbitrary planar measure need not come from surface area of a convex 3D body. The new result refutes the proposed reduction through arbitrary planar measures; it does not refute the actual surface-area characterization.

## Main construction

Let A=diag(1,4/sqrt(15)), K=A(unit disk), h=3/2. Define holomorphic
G(w)=1/[2-(3/2)sqrt(1+(w-1/w)^2/64)] on 1/6<|w|<6, with positive real part. On the outer disk r>=1/3, take density H(r,phi)/(pi sqrt(1-r^2)), with H the real part of G((1+sqrt(1-r^2))*exp(i phi)/r); extend H positively and continuously inside. For every projected coordinate |s|>=1/3, the Radon density is exactly G(exp(i theta)). Proof: substituting y=sqrt(1-s^2) sin(t) makes the average a holomorphic composition with the Mobius map (1+q exp(i t))/(1-q exp(i t)), whose mean value is its value at zero.

Push the measure forward by A. For any direction with support radius R=|A^T u|, the two tails omitted by a proper h-plank lie in the outer Radon region; their combined normalized length is 2-h/R. The density there is exactly its reciprocal, so omitted mass is 1, uniformly over orientation and translation. Both the common plank mass and omitted mass are positive. All source/regularity requirements are explicit.

## Companion rigidity theorems

[Two-width and dimensional rigidity](im-results/two-width-and-dimension-rigidity-agent27.md), commit `72b6b795552f28dca90124ed185ad44d73f4866e`: two incommensurate widths with sum at most minimum directional width force uniform marginals, hence a ball (unique Archimedean disk measure in 2D, unique uniform sphere measure in 3D, impossibility in d>=4). One width under a uniform interior rolling-ball condition forces boundary-layer mass >= c epsilon^((3-d)/2), even allowing directional slab constants and merely convex-hull support. Thus no such measure in d>=4, boundary mass necessary in d=3, and no L^2 area density in d=2. The ellipse realizes the sharp planar L^p range 1<=p<2. For hyperplane-atomless full-support measures, all widths lie between the same consecutive multiples of h or equal one multiple. These companion theorems are proved at author level, review and priority pending.

## General analytic local inverse and nonelliptic families

[New analytic constant-width and fixed-width theorem](im-results/analytic-constant-width-agent27.md), exact blob `323dd82334df2a62395808c7d37c08d3a7f2f522`: EVERY analytic positively curved constant-width planar body admits a single positive full-support continuous-interior density invariant at every proper plank width sufficiently close to its total width. Moreover, for ANY prescribed h in (1,2), arbitrarily small nonelliptic centrally symmetric perturbations of the unit disk (support b=1+eta cos4theta) admit such a density at h; for any h0>1 the constant-width b=1+eta cos3theta examples admit one density working at ALL h in [h0,2). All have sharp L^p range 1<=p<2. The exact contour construction uses the upper complex root of b(z)−x·n(z)=0 and residue A(theta) on every outer chord. It is proved self-contained in [the separate Boman local Radon dossier](../boman-local-radon-tangent-support/README.md) (complete negative candidate to Boman's distinct published 2022 question). Nine strict Lean scalar checks, full analytic proof in prose, independent reviews and priority pending. The small-width and two-width residual (one width at most half, sum greater than width) remain open.

## Next

Review the full-support ellipse and the stronger support-root residue proof, assess priority separately from the known literal loophole, and investigate smaller widths (at most half the directional diameter) and the residual two-width case. Do not reopen the externally solved 3D surface-area question.
