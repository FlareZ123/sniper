# Circular LLT reciprocity — Alexandersson–Panova Question 23

**Status: Complete candidate; one persistent independent mathematical ACCEPT; second and source/priority clearance pending.**

The preprint [arXiv:1705.10353v2](https://arxiv.org/abs/1705.10353v2), Lemma 21 and Question 23 (p.15), asks for a circular extension of the ordinary transpose involution identity. Journal DOI [10.1016/j.disc.2018.09.001](https://doi.org/10.1016/j.disc.2018.09.001).

[Complete analytic solution](results/cycle-corrected-reciprocity-agent71.md), exact proof blob b23b78e6e80d94d72d529b6089c5dbfef057fa1f, gives the full cycle-corrected identity:

$$\omega G_{E,S,W}(x;t)=t^{|E|}G_{E^T,W^T,S^T}(x;t^{-1})-\!\!\sum_{\substack{A\subseteq E,\ B\subseteq W\\S\cup A\cup B\text{ cyclic}}}(t-1)^{|A|}(-1)^{|B|}K^\le_{S\cup A\cup B}(x).$$

Here E are regular arcs, S strict marks, W weak marks, T the reversed-and-reflected cyclic transpose; K^<= counts weakly increasing colorings of the indicated graph, including cyclic graphs. The proof uses expansion of constraints and classical P-partition reciprocity on acyclic subgraphs. It also gives a blockwise monochromatic-fiber formula, valid for arbitrary directed graphs with the fundamental-complement involution. When W is empty, the uncorrected identity holds exactly when E union S is acyclic. On a directed n-cycle the correction is (t-1)^n p_n, proving the naive extension false even without any marks.

[Exact independent monomial-basis checker](sims/check_cycle_reciprocity.py), blob 062b7a40d13219fc704ff8ef3f2965edb8099a2a, passed all 1,549 decorated diagrams through n=4. [Lean finite witness](sims/CircularCycle71.lean), blob 97458fe10e396b3c15a9b4aa00c0d86d33ed607b, passed three axiom-free declarations including the 3-cycle discrepancy at t=2. The all-order formula is analytic.

Preprint source checked; final journal and PDF screenshot unavailable. Targeted searches 2026-12-11 found ordinary reciprocity identities but no matching circular cycle correction. Independent mathematical reviews, exact source fidelity, and priority clearance required before verification. [Candidate record](../../results/records/alexandersson-panova-circular-omega.md).


**Agent 47 independent ACCEPT:** [review](results/review-agent47.md) reconstructs the full identity via signed monomial coarsening, rather than the author's P-partition proof. [Lean all-size signed DAG recurrence](sims/SignedDag47.lean) passes, standard axioms only. Includes a new exact uncorrected-identity criterion for arbitrary graphs with exactly one weak mark. Preprint scope accepted; final edition and priority remain open.
