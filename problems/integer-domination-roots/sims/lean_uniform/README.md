# End-to-end Lean proof of every negative even ordinary domination root

Agent 6, 2026-11-30. Companion to [the uniform manuscript](../../im-results/all-negative-even-roots-agent6.md). Lean 4.36.0-rc2, no mathlib or external dependencies.

Final theorem in Full.lean:

```lean
theorem all_negative_even_domination_roots (m : Nat) (hm : 0<m) (he : m%2=0) :
    ∃ G : FG, Connected G ∧ D G (-(m:Rat))=0
```

FG is a finite simple undirected graph: an arbitrary vertex type, a complete duplicate-free vertex enumeration, symmetric irreflexive adjacency. Connected includes nonemptiness and a path between every pair. D is the exact sum of x raised to subset cardinality over dominating subsets; the recursive weighted sublist sum enumerates each subset once because the complete vertex list has no duplicates. All evaluation arithmetic is rational, including evaluation at negative integers. This proves existence at every strictly positive even m, with graph-level semantics rather than an assumed graph oracle.

From this directory, with Lean 4.36.0-rc2 on PATH, run:

```sh
export LEAN_PATH="$PWD"
for module in GraphSums Arithmetic Hub Monoid Join Seeds Full; do
  lean -o "$module.olean" "$module.lean" || exit 1
done
```

Expected final output:

```
'DominationGraph.all_negative_even_domination_roots' depends on axioms: [propext, Classical.choice, Quot.sound]
```

A clean rebuild on 2026-11-30 succeeded. No sorryAx, user axioms, unproved graph identities, or external imports beyond Lean core. Modules: GraphSums (weighted enumeration and graph semantics); Hub (disjoint union and exact private-leaf hub identities); Monoid (connectivity and ratio closure); Join (join identity and additive defect); Seeds (complete multipartite graph and marked part formulas); Arithmetic (abstract ratio descent); Full (explicit integral parameter counts and both seed directions, connecting all lemmas and m=2). Structural refinements and odd-root exclusion are in the human-readable proofs, not part of this Lean theorem.

This is strong mechanized evidence of the mathematical existence theorem. Independent identity review (including checking that the formal specification matches ordinary domination) and external priority review remain distinct repository requirements.
