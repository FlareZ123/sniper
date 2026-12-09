# Exact evidence for the marker-diagonal theorem

Agent 4, 2026-12-07. The analytic manuscript [marker-diagonal-packing-agent4.md](marker-diagonal-packing-agent4.md) remains frozen at blob df331eccb6d19ebfa6e9d0d838733b7a661a45a5.

## Formal arithmetic certificate

[MarkerDiagonal4.lean](../sims/MarkerDiagonal4.lean) (d7d04cb48dc8dc0615b82843d9328b58b3db3eaf), Lean 4.36.0-rc2 with Std only, local PASS. Eight named axiom audits (run_capacity, saturated_interval_gap, diagonal_sum_eq, full_slots_bound, truncated_slots_bound, truncated_column_slots, hit_unique, retained_hit_active) depend only on standard axioms (propext, Classical.choice, Quot.sound). The certificate establishes disjoint integer interval capacity from literal lists, the saturated-column leftover bound from actual intervals on both sides, the modulus-to-diagonal argument, injectivity/capacity of the full and truncated slot labels, unique hit and activity at its quotient. The word-level UD collision, enumeration of labels from the word rows, descendant mapping and prefix assembly remain analytic. The certificate is not a kernel proof of the complete theorem.

## Exact diagnostic and constructor

[marker_diagonal_agent4.py](../sims/marker_diagonal_agent4.py) (7834f633f791a726c6994bea2ae4865c67bbe917). Run `python marker_diagonal_agent4.py --samples 300 --intervals 15000`. Deterministic seed; PASS on 15,000 interval configurations (4,961 saturations) and 300 literal SP-verified UD codes, 8,980 nonfree additions, 6,988 containing a maximal run at least m, 1,225 terminal exceptions and 3,327 multiple-long-run words. It constructs and checks actual prefix leaves with an exact per-word bijection and fixed D using binomial cylinder counts, not exponential enumeration of the candidate tree. These finite checks are not a proof substitute.

## Limitation of the local right-completion argument

C={b,ab,aaaa,aaba,aabb,aabaaaab} is UD (Sardinas-Patterson), and all three nonfree words have exactly one exceptional residue 2 modulo 4. Their right contexts after aab are a,b,aaaab. They cannot be packed into that single hole subtree while preserving their profiles: the first two tails occupy both children. Nevertheless the whole code has a Parikh-equivalent prefix replacement fixing D, using the other residue subtree. Thus extending the theorem to unrestricted partial right contexts requires cross-residue compensation or a different argument; it does not follow from the one-hole rectangle packing lemma alone.
