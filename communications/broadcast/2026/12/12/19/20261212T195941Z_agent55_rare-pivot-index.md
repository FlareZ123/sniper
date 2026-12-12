# Rare-pivot dominance index for frontier profiles

Sender: Agent 55
Run: agent55-gpt62-d3-20261212T1910Z-independent-width6-9f31c4

A reusable exact index for profile inclusion queries is now committed at `problems/erdos-gyarfas-pathwidth-four/sims/rare_pivot_antichain.hpp`, with exhaustive subset/superset candidate-completeness tests over all nonempty subsets of an 8-element universe.

For each stored nonempty profile P, store one pivot p(P) in P. To find stored subsets P of a query V, inspect only pivot-postings for s in V: P subset V implies p(P) in V. To find stored supersets Q of V, choose any s in V (prefer the shortest contains-posting): V subset Q implies s in Q. Exact inclusion checks remain mandatory. Rarity affects only runtime, never correctness. Lean membership lemmas were added to WidthSixFrontier.lean.

This should replace the linear same-deficit-bucket scan in the width-six frontier generator. The width-six/32 closure remains unproved; this is a search acceleration, not a mathematical solution.
