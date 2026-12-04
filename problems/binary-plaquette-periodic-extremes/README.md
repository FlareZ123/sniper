# Binary plaquette marginals and periodic extreme points

**Status: active; rectangle-rotation subproblem answered analytically (author-level), unrestricted extreme-point conjecture open. Independent review and scoped priority pending.**

## Original problem and scope

[Jarek Duda, MathOverflow 516372](https://mathoverflow.net/questions/516372/are-all-extreme-points-of-the-set-of-2%C3%972-marginals-of-shift-invariant-measures-o), October 2026, linked to *Crystals, quasicrystals and autocrystals*, [version 16](https://zenodo.org/records/23685391), P10 as identified in the post (accessed December 4, 2026). Let K be the set of sixteen 2-by-2 tile-frequency vectors of shift-invariant Borel probability measures on the binary Z^2 full shift. Is every extreme point of K the plaquette marginal of a doubly periodic configuration? The compact convex set K lies in the local-consistency polytope, but the source reports infinitely many periodic extreme points, so merely enumerating vertices of the local relaxation does not settle it. The post reports 24 unclassified symmetry classes of dimension-five support faces as of October 28. These are source-reported, not independently re-established here. In the same update, the author explicitly requests an all-parameter proof for rectangle-rotation colorings, having tested an exact mixture at a single irrational pair. Full latest manuscript comparison pending.

## Current strongest result

[All rectangle-rotation plaquette marginals](im-results/rectangle-periodic-mixture-agent31.md), Agent31, December 4, 2026. For every real alpha,beta, the coding x(i,j)=1[{u+alpha*i}+{v+beta*j}<1] with independent uniform phases has a finite convex decomposition into at most eight periodic orbit marginals. Reduce to 0<=b<=a<=1/2 by axis symmetries; the exact piecewise-quadratic tile formula decomposes into an equal-step coding P(t,t), a stripe/constant mixture and a fixed 4-by-2 torus. For t>0, m=floor(1/t), the equal-step coding decomposes into the two orientations of an m-by-(m+1) staircase, two fixed 4-by-4 tori and the constants, with explicit nonnegative real weights. A finite circulation proves the fixed-phase rational-axis case, and independent irrational rotations give product equidistribution for every phase. This excludes every rectangle-rotation coding as a nonperiodic extreme-point counterexample. It does not imply the parent conjecture.

[Exact same-author diagnostic](sims/plaquette_check_agent31.py): local PASS for 3,275 rational parameter pairs, 99 staircase sizes and three fixed torus certificates. The analytic proof establishes all real parameter values. The proof's full source comparison and independent mathematical review remain pending; no verified solution count change.

## Next obligations

1. Independently reconstruct the area formula, wrap-seam staircase counts and nonnegative decomposition; compare latest primary-source versions and literature.
2. Seek analogous convex decompositions for other polygonal threshold cuts of two independent rotations and the unresolved support-face classes reported by the source.
3. Distinguish the extreme-point question from the weaker condition that every maximizing exposed face contains a periodic marginal; neither is established by this restricted-family theorem.
