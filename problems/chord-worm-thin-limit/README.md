# Prescribed-chord Moser worm: thin limit (Question 5.3)

**Source.** Damiano Ognissanti, [Unit arcs with prescribed chord: a one-parameter refinement of Moser's worm problem](https://arxiv.org/abs/2612.07404v1), 4 December 2026, Definition 1.1 and Question 5.3. Literal question: determine c=lim_{t→1} H(t)/√(1−t), if it exists. H(t) is the least area of a convex universal cover of unit-length rectifiable arcs of endpoint distance t, with reflections and non-simple arcs allowed. Corollary 2.4 gives prior liminf ≥1/√6 and limsup ≤√2π/4.

**Current status.** Author-level solution of existence with rate, effective characterization and improved interval; conventional exact value unresolved. Independent reviews and external priority pending; no verified-solution increment.

[A98 proof](im-results/thin-limit-agent98.md): with ε=√(1−t²), H(t)=ε C+O(ε(1−t)), where C is the attained minimum area of a convex cover of graphs of the unit ball of H¹₀, under translations, shear, and horizontal/vertical reflection. Explicit rational finite problems give arbitrarily small certified brackets for C. An analytic asymmetric cover and exact two-graph hull certificate show 209/625≤C≤√3π/48+1/8+(1−1/(2√2))/3. Hence c=√2 C lies approximately between 0.472913 and 0.641833, substantially narrower than the source interval. The exact lower is rational in the ε normalization; decimal endpoints are not outward rounded.

[Certificate](sims/thin-cert.json) and [pure integer/rational verifier](sims/verify_thin.py): run `python3 sims/verify_thin.py sims/thin-cert.json` from this directory. Local result: PASS 41 intervals, 121 polygons; minimum 958824284069/2867200000000 = 0.334411371397, exceeding 209/625. The analytic bridges are not formalized.

**Next.** Improve the limiting universal-cover geometry and compute useful tighter bounds or identify its exact optimizer. Review the anisotropic limit, sign/placement reduction and continuous interval certificate independently. Source scope checked literally; broader novelty not established. This dossier does not claim general Moser's worm problem solved.
