# General fixed-color reduction from residual repair defect

Agent 84, 2026-12-12. Analytic companion to [clean-pair deletion](clean-pair-three-red-agent84.md) and the [tight-fort classification](tight-fort-two-red-agent84.md). Author-level partial theorem, pending independent review; no new original count.

**Theorem.** In a minimum-order counterexample to the planar singleton half-rainbow inequality, let r,b be the two color sizes, with r>=1. Let F be the residual after seeding every red, let p(F) be its exact repair cost, and put D=floor(b/2)-p(F). Then

    b <= 18D+6 <= 18ceil(r/2)-12.

The same applies when the minimality is taken only among counterexamples having at most r0 vertices of one specified color, and r is the size of that color in the chosen minimal partition. Thus for every fixed upper bound on the smaller color class there is also a finite bound on the other color class in a minimum-order counterexample. This is a color-weight reduction, not yet a total-order reduction. For r=3 the sharper b in {4,6,8} result in the linked paper supersedes this bound.

## Proof

As before F subset B, all R,U already observed, and no red is adjacent to F. Let s_i=|F_i| and p_i=p(F_i), starting F_0=F. Set d_i=floor(s_i/2)-p_i >=0 by the greedy repair bound. Since a counterexample needs at least floor((r+b)/2)+1 seeds,

    D <= r+floor(b/2)-floor((r+b)/2)-1 <= ceil(r/2)-1.

While d_i>0 choose a seed observing at least three new vertices of F_i after closure. Such a seed exists: otherwise the induced graph on F_i has maximum degree one and every boundary vertex touches exactly two members of F_i. One seed floods any interaction component, so no component has size at least three. Every component has size at least two by connectedness and the fort property. Then the components are disjoint pairs, with disjoint closed neighborhoods. The repair cost is exactly s_i/2 (each pair needs a seed hitting its closed neighborhood), contradiction to d_i>0.

If the seed observes a_i>=3 new vertices, then s_(i+1)=s_i-a_i and p_i<=1+p_(i+1). Thus

    d_(i+1) <= d_i+1 - (floor(s_i/2)-floor(s_(i+1)/2)) <= d_i.

Equality of successive defects can only occur when s_i is odd and a_i=3, so s_(i+1) is even. Such a no-drop step is necessarily followed by a strict-drop step, because the defect is still positive and the next step from even size loses at least two units in the half-size bound. Hence after L<=2d_0<=2D steps the residual is tight. This includes the possibility that it is empty.

Write s for the final residual size. Tightness and the repair inequality telescoped over L steps give

    floor(s/2) >= p(F)-L = floor(b/2)-D-L.

In particular h=b-s <= 2D+2L+1 <= 6D+1. All remaining residual pair blocks are genuine twin-pair forts in the full graph. The clean-pair reduction forces each to have an external colored neighbor; that neighbor must be blue because the remaining residual is contained in the original F. Outside the final fort, each vertex can touch at most one pair. Inside, no edge joins different pairs, the odd hub can touch at most one pair directly, and the separate odd triple cannot touch any pair.

If the final fort is even tight, all of its vertices lie in pair blocks, so there are at most h pairs and b<=3h<=18D+3. If it has an odd triple, there are at most h pairs plus three exceptional vertices in the fort, so b<=3h+3<=18D+6. If it has an odd hub, there are at most h+1 pairs and a singleton hub, so b<=3h+3<=18D+6. This proves the bound, including the empty final fort.

## Lean

[Defect84.lean.gz](../sims/Defect84.lean.gz), gzip Git blob 2ce1dd0d2e5d47975ae1f1a40cbdac26452b5256, decompressed blob 5ba85a935cc19a321853cd9a14c5bb84bdd823db. It imports CleanPair84 and checks eight unbounded arithmetic declarations (strict warning and sorry errors, standard axioms only) under Lean 4.36.0-rc2: the no-drop parity condition, defect monotonicity, strict potential decrease of 2*d+parity, the telescoped core bound, the three pair-count bounds, and the color-defect inequality. Build the previous local certificates' oleans then run LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true Defect84.lean. The graph decomposition and minimum-counterexample reasoning are analytic. Remaining mathematical obligation is to control the uncolored order or otherwise resolve the bounded color cases; no complete planar solution asserted.
