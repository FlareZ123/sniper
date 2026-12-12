# All-length literal endpoint-strategy Lean certificate (Agent5)

**Proved, not assumed:** Lean 4.36.0-rc2 accepts the 801-line file using only `import Lean`, with strict `--error=hasSorry -DwarningAsError=true`. Fourteen reported declarations depend only on `propext` and `Quot.sound`. No `sorryAx`, custom axiom, CGT oracle, finite length bound, or assumed game-value identity. The mathematical theorem is the all-length endpoint bound in [degree-two-refined-agent5.md](degree-two-refined-agent5.md), not a direct kernel proof of thermograph theory.

## Reproduction and immutable identity

Encoded source: [ParckPath5.lean.gz.b64](../sims/ParckPath5.lean.gz.b64), Git blob `4726a77cfb2d5d86a8da538f96de15ce2854ca98`. Decode:

```sh
base64 -d ParckPath5.lean.gz.b64 | gzip -d > ParckPath5.lean
sha256sum ParckPath5.lean
# bb37f23bbc37d1a02b9fcc22bc45da4858044d675b7c678c1dbe4f76e9ebe6ae
git hash-object ParckPath5.lean
# a7dc4e57dc1d7324840b789b8811b48c9b5e9b66
lean --error=hasSorry -DwarningAsError=true ParckPath5.lean
```

All printed declarations passed. The encoded source blob is byte-identical to the local compressed source.

## Exact model and interpretation

A word of Booleans is a colored conflict path, true = Blue/Left, false = Red/Right. A literal move at any occurrence of a player's color splits the word as `u ++ c::v`, removes the chosen vertex and its existing immediate neighbors, and leaves disjunctive sum of `u.dropLast` and `v.tail`. This is exactly the PArcK rule on path edges: an original edge move removes the edge and those sharing an endpoint. Empty paths and disconnected components are included; the model does not approximate graph moves by an arithmetic recurrence. `Move.pick` covers all occurrences, and `path_inv` proves that every literal path move is of this form. `Move.inl`/`inr` cover exactly component moves. `Move.halfL`/`halfR` are the two options of the literal dyadic reserve -3/2 = {-2|-1}, where -1 is a red singleton and -2 is a sum of two. `move_decreases` proves strict rank decrease for every move including reserves. `RW true G` is a Right winning strategy when Left opens (every legal opening has a Right winning reply); `RW false G` is a Right winning opening. Its inductive constructors encode normal play, with a no-Left-move position winning for Right. Thus the usual CGT order definition implies the comparisons below; no abstract game-order premise is passed to the endpoint theorems.

`cmp s w r` is precisely the sum P(s++w) + P(flip w) + r, i.e. P(s++w)-P(w)+r under standard conjugation. Prefix orientation is the reversal of the manuscript's suffix. The proof checks disjunctive-sum rearrangement by literal move bisimulation, cancellation by matching moves, and all common, extra and reserve openings via `cmp_strategy`.

* `single_one`, `pair_one`: blue singleton/pair comparisons with reserve -1 for an empty or blue-starting common word.
* `mixed_one`, `triple_one`: prefix BR, BBR with reserve -1 for every word (manuscript suffix RB, RBB).
* `pairBB_M2_first`: strict comparison to 2 for the two-blue prefix, by exhaustive initial red-run cases (one, two, at least three) or a direct reserve response.
* `singleton_M2`, `pair_M2_second`, `pair_M2_first`: both-turn Right wins for every one- or two-letter extension with reserve -2.
* `singleton_half`: both-turn Right wins with reserve -3/2 for every single extension. Equivalently P(cw)-P(w)<3/2 for either color. Color negation yields the absolute two-sided singleton bound.
* `pair_half_second`: Right wins when Left opens with reserve -3/2 for every pair extension; equivalently P(cd w)-P(w)<=3/2.

These are unbounded-length theorems over arbitrary lists, not enumerated examples. The external bridge remains standard CGT mean monotonicity/additivity, the slope bound and stop rules for thermographs, the manuscript's compatible/incompatible move classification on paths and cycles, and the final temperature induction. No claim is made that the Lean file formalizes cooling or the universe of Conway games.

**Review status:** [A110's independent mathematical ACCEPT](independent-refined-gluing-review-agent110.md) of the exact analytic manuscript is on main. This certificate adds direct formal evidence of the combinatorial endpoint proof; it does not replace independent review of the analytic thermograph bridge.
