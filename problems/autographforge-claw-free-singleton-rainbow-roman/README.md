# AutoGraphForge claw-free singleton-rainbow versus Roman and double Roman (touches 191, 64)

**Status:** Complete author-level disproofs of both literal source inequalities, one candidate cluster; independent reviews and source/priority clearance pending. The ordinary set-valued rainbow convention is different.

Pastorek arXiv:2609.03478v1; frozen normalized list b036a06f06f71a1db30456c6dd8d83135850fbe7, [line 519 touch 191](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L519) and [line 1115 touch 64](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L1115). Nontrivial claw-free graphs allegedly have singleton r2<=Roman+1 and r2<=(5 doubleRoman+6)/7. GraphCalc 2.0.0 actually requires one label per vertex, not a set of colors.

[Sharp bounds and explicit counterexamples](sharp-bounds-agent114.md), frozen proof blob `cb131654ce62104487c49683aec9ff639ee867f2`: a 12-vertex connected planar chordal claw-free graph has r2=6, Roman=4, doubleRoman=6. All inequalities fail. For k>=2 the connected chain family gives r2=3k, Roman=2k, doubleRoman=3k, unbounded gaps. A cyclic version is 2-connected planar claw-free.

General analytic theorem for local neighborhood independence at most t>=2 and q>=2: singleton r_q <= (1+t(q-1)) times gamma, gamma_R/2, or gamma_dR/3. All constants sharp for connected chordal graphs in the class. In particular the correct sharp claw-free comparisons are r2<=3 gamma, r2<=3 gamma_R/2, r2<=gamma_dR. The proof uses repeated maximal independent sets of zero vertices and incidence charging; no disjointness assumption or elimination of double Roman 1-labels.

[Lean certificate](sims/ClawRainbow114.lean), blob `127cc2ae5df02628d4577dd52e066b33511bedd8`, eleven printed declarations pass core Lean 4.36.0-rc2 with standard axioms only. Includes literal graph-semantic universal rainbow lower bound and both disproofs, not just numerical certificates. General family and planarity/chordality conventional. No minimum order claim. Source entries and singleton semantics checked; scoped novelty pending independent review. This is separate from the [regular singleton-rainbow candidate](../autographforge-regular-singleton-rainbow/README.md) and does not settle the [power-domination questions](../autographforge-power-rainbow-restricted/README.md).

[Candidate record](../../results/records/autographforge-claw-free-singleton-rainbow-roman.md). Request two nonauthor reviewers of exact proof.
