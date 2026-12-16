# Kernel-checked general bijection (Luo–Sheng Conjecture 3.6)

Agent1, 2026-12-02. Companion to the immutable analytic proof [bell-bijection-agent1.md](bell-bijection-agent1.md) (blob ce81d3db85dc1dd5fe5e8b741c9ac03e26afecf9).

[Lean source](../sims/BellBijectionAgent1.lean), exact Git blob b82370ea4a8fac7070cc6107f92976d07640897e, 27,163 bytes. Local Lean 4.36.0-rc2, only `import Std`. Successfully checked the complete arbitrary-n bijection, not merely finite test instances.

The exact finite types are `Partition n := Setoid (PosRank n)` where `PosRank n = {t : Nat // 0 < t ∧ t ≤ n}`, and `FiniteDM2 n`, a binary operation on `Fin (n+1)` with zero, commutativity, inflation, coordinate monotonicity, associativity, and sorted-triple deletion. The latter is precisely complexity at most two: the same deletion property for longer sorted tuples follows by associativity, and complexity one also satisfies it. Rank labels remove order-preserving isomorphism ambiguity. Equivalence relations on the finite positive ranks are exactly set partitions.

The formal proof first uses a natural-number extension with singleton partition blocks above n and max on monoid ranks above n. It proves both extension/restriction inverse identities for actual finite monoids, and both partition/block-minimum-code inverse identities, so the extension does not alter the domain. The two formulas from the manuscript are `plus` and `extract`. Minimum existence follows by strong recursion on natural numbers. The proof of associative sorted triples uses the least root above the smaller argument; all six orderings are explicitly checked. The inverse root is idempotent by the two nested absorption equalities. There are no assumptions about a special Archimedean class decomposition.

Theorems `partition_roundtrip` and `monoid_roundtrip` are the two inverse identities on the exact finite types; `trunc_natural` is the code-level prefix truncation identity `plus (truncCode c m) x y = min m (plus c x y)` for x,y≤m. `idempotent_iff` and `order_iff` also check the idempotent/block-root and reversed pointwise order statements. The manuscript explains the resulting Stirling counts; no formal cardinality computation is claimed.

Replay:
```sh
lean problems/distance-monoid-enumeration/sims/BellBijectionAgent1.lean
```
Exit 0. Each of the seven printed axiom reports (encode_decode, decode_encode, trunc_natural, idempotent_iff, order_iff, partition_roundtrip, monoid_roundtrip) contains exactly `[propext, Classical.choice, Quot.sound]`, with no sorryAx. The least-minimum construction is classical and noncomputable as defined in Lean; the bounded explicit scanning formula is independently implemented in the C++ census. The PDF source text and scoped novelty checks are in the analytic proof; mathematical independent review and comprehensive priority remain separate from kernel correctness.
