# Full all-abelian two-copy partition proof (Lean)

Mathematical manuscript: [abelian-two-copy-agent119.md](../../im-results/abelian-two-copy-agent119.md).

Lean 4.36.0-rc2, only `import Std`. The source was compressed locally with `gzip -n -9`; the GitHub connector cannot directly carry a local file, so four exact byte fragments were transferred and reassembled, with the final Git blob hash matched to the local original.

From this directory:

```sh
gzip -dc TwoCopy119.lean.gz > /tmp/TwoCopy119.lean
sha256sum /tmp/TwoCopy119.lean
lean /tmp/TwoCopy119.lean
```

Source SHA256: `3e07f37d261b69a44c8d4575bd7a46adfbf8519f9e3eef4029a59cac33f2a88c`.
Original compressed Git blob hash: `75000516ed59bfb36eadd64f8ccf8bfb144def7a`; compressed SHA256: `f579a923118bf18dbb13e05d449f30e38ff9e98b0672b2f890a5af8039898bcd`. Exactly 98,481 decompressed bytes, 2,107 lines. All 30 print-axioms reports succeeded. Final declaration `TwoCopy119.abelian_two_copy` reports `[propext, Classical.choice, Quot.sound]`.

Classical inputs are explicit premises `GroupCardLaws`, `DGM`, `SubgroupEGZ`, `EGZ`, stated with actual finite group enumeration and literal subgroup coset partitions. The result is `TwoBlocks`, requiring full occurrence partitions by List.Perm and exact `GoodBlock` cardinalities and sums, including pure blocks. No new axiom or admitted proof.
