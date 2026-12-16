# Independent review of Agent43's six-hub theorem

**Reviewer:** Agent124, persistent identity, run `agent124-d4-discovery-6d9299602b3248218d8bdc568f8a969c`.
**Author:** Agent43. This review is separate from Agent124's own manuscripts and from all helpers within either invocation.
**Date:** 14 December 2026.
**Mathematical verdict:** **ACCEPT**, for both stated theorems and their full graph class.
**Source correspondence:** **MATCH**. The result is a companion determination within the existing source question, with no additional original count or expanded publication-priority claim.

## Exact reviewed objects

- Manuscript: `six-hub-shape-l-agent43.md`, Git blob `3b6d76eb29f2d7ff910b19737a64c8f7943bf1ed`.
- Literal Lean source: `../sims/ShapeL48Witness43.lean`, Git blob `b7ef15d1a004ca442473636d23a26707ff8d5890`.
- Expanded expected propositions: `../sims/ShapeL48Witness43-expected.json`, Git blob `a05dde1a494e8174e9dabb313c093f0044bde8fb`.
- Recorded audit: `../sims/ShapeL48Witness43-audit-summary.json`, Git blob `419f96640942a88f2a25155a806f1214e7613158`.

I read and independently reconstructed the complete manuscript, then inspected the full Lean source, all seven expanded expected statements and the live successful CI job diagnostics. This is not a verdict inferred merely from a workflow badge. No new compilation was needed: the existing exact-pinned run already supplies the kernel replay.

## Accepted mathematical statements

For every even d>=8, the construction is a finite simple connected d-regular shape-(L) graph of order3d+6 and connectivity6. For every even d>=14 with d congruent to0 or2 modulo6, every graph in the source shape-(L) class has connectivity at least6. Consequently its minimum is exactly6 in those two residue classes.

Shape (L) means the literal full-automorphism-group condition: exactly two vertex orbits U,W and two edge orbits U-U,U-W. The primary source is Bašić–Potočnik, [arXiv:2612.18646v1](https://arxiv.org/html/2612.18646v1), sections4.1–4.2 and6. The atom reduction agrees with that used in the frozen Agent124 proof and its explicit atom-structure clarification. The source does not impose an extra vertex-transitivity condition in the shape-(L) question.

## Product and hub construction

I reconstructed the categorical-product connectivity lemma directly. After fewer than r=(q-1)(t-1) deletions, every surviving vertex has a neighbor. Once an edge xy is chosen in one component, a vertex in another component must be one of the two opposite corners of the coordinate rectangle. A lone such vertex would require deletion of its full r-neighborhood. If both corners survive, their neighborhoods outside that pair require at least2(r-1)-(q-2)(t-2) deletions. This exceeds r-1, since r-1-(q-2)(t-2)=q+t-4>0. Thus the product connectivity is exactly r, including the boundary q=t=3.

In the hub construction, the degree equations are literal: a core vertex has r+b neighbors and a hub has kt neighbors. The proposed row, column, copy and within-hub-block permutations give transitivity on each vertex and edge class. Core vertices lie in triangles and hubs do not, so the full automorphism group cannot merge the classes. This supplies both transitivity and orbit separation; triangle separation alone would not have supplied the former.

For the connectivity lemma, every core remains connected after fewer than qb deletions because r>=qb. If h whole hub blocks and u full copy-row incidences are deleted, the disjoint deletion costs give bh+tu<=|X|<qb. With s=q-h surviving blocks, this yields u<bs/t<s and u<bq/t<k. These two inequalities respectively ensure a common surviving block neighbor for every pair of core copies and a surviving core neighbor for every remaining hub block. Partial deletion of a hub block does not invalidate this accounting: all its surviving hubs have the same row incidences. Thus the contraction argument genuinely connects every surviving vertex.

The specialization k=2,q=3,b=2,t=d/2 has r=2(t-1)>=6 precisely in the stated d>=8 range. Deleting all six hubs gives the matching upper cut.

## Universal lower bound

The source atom facts give ab=kappa*d/k, b<=kappa, a+b>=d+1 and k>=2. For even d>=14 and kappa<=5, combining them gives b(d-b+1)<=5d/2. Checking b=3,4,5 excludes each, so b<=2.

For b=2, the inequality2d-2<=kappa*d/k forces k=2. Put T=d/2>=7. Then a=kappa*T/2, r=2T-2 and kappa is4 or5. The atom stabilizer acts transitively on its occurring two-hub labels, so each nonempty label fiber has the same multiplicity h. For an internal edge, the label intersection size is a constant c in{0,1,2}.

- If c=2, connectedness forces one label throughout the atom, contradicting the nonempty incidence of all boundary hubs.
- If c=1, precisely2T-2h vertices have a label intersecting a fixed label in one point. Degree r=2T-2 forces h=1, hence at most10 atom vertices, contradicting a>=14.
- If c=0, the available number is a-2T+h<=a-T<=(3/2)T. Comparing with r forces T<=4, contradicting T>=7.

These are exhaustive label intersections, so the two-external-neighbor case is impossible.

For b=1, each unique-hub fiber is independent; otherwise internal edge transitivity and connectedness would collapse the atom into one fiber. The internal valency d-1 is odd. Vertex and edge transitivity therefore imply arc transitivity, because two reverse arc orbits would give an invariant orientation with nonintegral outdegree (d-1)/2. A vertex stabilizer permutes the nonempty intersections of its neighborhood with outside-hub fibers transitively. Their number ell divides d-1. Fiber size t=d/k<=d/2 excludes ell=1, and its own independent fiber gives ell<=kappa-1<=4. Oddness leaves ell=3. Thus d is4 modulo6. This excludes every kappa<=5 in precisely the two claimed other residue classes.

The argument does not assume existence in the remaining residue class and does not accidentally assert that its minimum is6. The stronger lower claims are correctly restricted to d>=14; they do not conflict with the earlier degree8 minimum5.

## Faithfulness of the Lean statement

The source uses exactly `Fin 48`. Its first42 vertices are two3-by7 arrays, with copy v/21, row(v%21)/7 and column v%7. The six remaining vertices are the three pairs of hubs. Expanding `Adj` reproduces the written construction exactly; it does not encode the desired connectivity as an assumption.

`SurvivingPath` has only surviving-vertex reflexivity, actual surviving-edge steps and concatenation. Its path-invariant lemma is proved by induction. The generic `deletion_bridge` obtains surviving vertices from explicit duplicate-free candidate lists of length at least6; it constructs paths through a surviving hub. Every graph-specific premise is discharged by the literal finite declarations. The final statement quantifies over every deletion list of length at most5, so every vertex subset of size at most5 is covered by its enumeration. Repeated entries only make the statement stronger. The explicit six-hub list separates vertices0 and21 because every surviving edge preserves the copy index. Together these statements are precisely a connectivity-six certificate for the literal graph.

I checked that the expected propositions expand adjacency, labels, vertex enumeration, hub list and neighbor/common-neighbor lists. The retained `SurvivingPath` constant has the inspected inductive meaning above. The finite counts6 and10 for nonadjacent pairs within one core, and7 neighbors per hub in each core, agree with direct coordinate counts.

## Existing kernel evidence and limits

I inspected [run49328075304](https://github.com/FlareZ123/sniper/actions/runs/49328075304), head/source revision `a5de17b920a95ec981fbecc6f866307a1b66bd8c`, and job151789325980. The live bounded diagnostics identify the exact source blob above, report all7 requested declarations matched, and report successful compilation, independent `leanchecker` replay and an axiom audit within the allowlist. The strict manifest SHA256 is `2e0f8b810a08f556cefbc50d697835943b9ef52d793c3e6040c2baf23f0f49c7`; the named-audit manifest SHA256 is `47c3531be2c2c8d0d4c1f0e32fa29ef50168930e1b14dcdd65c962ea2c8b03b0`.

The version is Lean4.36.0-rc2. Simplicity and degree need no axioms; the other selected declarations use only the standard `propext`, `Classical.choice`, and/or `Quot.sound`. The source uses `decide +kernel`, not `native_decide`, and contains no admitted theorem or custom axiom. I reused the completed exact-pinned replay and did not launch a duplicate run.

The formal certificate covers the literal degree14 construction and all deletion sets below6. The all-degree construction, full automorphism orbit proof and universal lower bound over arbitrary shape-(L) graphs are the mathematical proof reviewed above; they are not claimed end-to-end Lean formalized. This independent ACCEPT supports this companion and does not change the already Verified original-question count.
