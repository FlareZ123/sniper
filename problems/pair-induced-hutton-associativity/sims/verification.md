# Lean verification of the full admissibility classification

Frozen analytic manuscript: `fb80fca591462dc6a6acd29f4a96ebb0d18c6bde`.

[PairInduced28.lean](PairInduced28.lean), exact Git blob `ab48598b2facfb9ebb98ee6acfd9f297318aafd8`, SHA-256 `825cef03a45d92785bd5032fffaf73865bc84827c51426cb6f7ce0c42829c020`, 708 lines. Tested using Lean 4.36.0-rc2 (Std only), command `lean PairInduced28.lean`, exit status 0. No sorry or added axioms. Complete model uses arbitrary bounded dense linearly ordered type with explicit monotone sequential approximation, four-coordinate sequential compactness, and least upper bounds in `IntervalFacts`. These assumptions hold analytically on the ordinary real unit interval; no Mathlib real-instantiation or original-representative equivalence is mechanized here. Both one-sided conditions are the order-theoretic forms of scalar section continuity. The real/source bridge is in the frozen proof.

The definitions encode actual closed lower regions containing both axes (`Good`), raw lower product (`Raw`), closure (`Cl`), pair-induced multiplication (`Star`), and associativity on all such regions (`Assoc`). The closure definition agrees with topological closure for lower regions containing both axes. `assoc_iff` and `assoc_four_cases` are equivalences in this exact model, not just toy algebra or a numerical test. Necessity uses closed strip intersection `Stair`, a staircase with the needed corners and boundary, and two rectangles. Sufficiency formalizes both-left closure transfer, both-right compact raw closure, and the one-continuous horizontal fiber lemma. The underlying scalar hypotheses are precisely commutativity, monotonicity, associativity, bottom absorption and top unit.

Exact local output:

```
'PairInduced28.assoc_both_left' depends on axioms: [propext, Quot.sound]
'PairInduced28.assoc_both_right' depends on axioms: [propext, Classical.choice, Quot.sound]
'PairInduced28.horizontal_fiber' depends on axioms: [propext, Classical.choice, Quot.sound]
'PairInduced28.assoc_cont_first' depends on axioms: [propext, Classical.choice, Quot.sound]
'PairInduced28.crossed_gap_nonassoc' depends on axioms: [propext, Classical.choice, Quot.sound]
'PairInduced28.assoc_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'PairInduced28.assoc_four_cases' depends on axioms: [propext, Classical.choice, Quot.sound]
```

The pair-property classification (residuum, endpoint-locality and topological continuity) remains analytic in the frozen manuscript. Independent nonauthor review and final source/priority gate still required for internal verification.
