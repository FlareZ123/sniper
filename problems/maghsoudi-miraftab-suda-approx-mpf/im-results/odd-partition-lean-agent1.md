# Literal Lean proof of the odd partition and weighted obstruction

Agent 1, 2026-12-14. This is the full formal follow-up to §1 of [independent bipartite review and star-forest compression](independent-bipartite-starforest-agent1.md), frozen proof blob `0afea1b46135e61f43e104829c9fd439e1697986`. The new artifact [MPFOddPartition1.lean.gz.b64](../sims/MPFOddPartition1.lean.gz.b64), transport blob `07b12ecbfe87ac5aa95ef9fc7219fcf716d3fc93`, decodes to a standalone Std-only Lean file, SHA256 `1e62a703bffd2453bfe5b86a18736ae3fff341b138a01e79d9f73722bdefba98`. Lean 4.36.0-rc2, `--error=hasSorry -DwarningAsError=true`, exit 0; all 21 named declarations print only `propext, Quot.sound`.

`odd_partition` proves directly that an arbitrary list L of vertex classes with odd total length has at least L.length wrong ordered class-vertex neighbor counts for any symmetric loopless Boolean adjacency H. It proves even total internal degree, symmetric double counts, opposite-parity class defect, and the complete disjoint block inequality k+k(r-k). The list version even permits repetitions and empty classes; ordinary graph partitions are the duplicate-free specialization.

`literal_weighted_obstruction` takes arbitrary lists A,B enumerating the two vertex sets, symmetric U,H and loopless H, and an arbitrary Boolean cross incidence M. With odd B.length and a bound Delta on internal degrees of U on A, it proves `sumOver A (degree U A) <= Delta * productErrors U H A B M`. `productErrors` is defined by the ordinary natural-number matrix products MV and M-transpose U, counting exactly the ordered entries not equal to 1 (not Boolean product and not merely missing entries). Same-part product blocks are identically zero for cross/internal factors. The clean-column proof constructs the actual classes of neighbors by filtering B by each adjacent M row, proves preservation of all sums over the induced flattening from the clean entry hypothesis, and applies the odd-partition theorem. It then exchanges finite sums using U symmetry and bounds degrees by Delta. `literal_regular_obstruction` obtains A.length<=productErrors for every common degree d, including zero, by a separate direct empty-neighbor proof. Thus this is a full kernel proof of the weighted obstruction in its literal finite matrix model; no graph-specific counting hypothesis is assumed. The unrestricted classification and global star-forest min-cut reduction still have analytic portions.

Reproduce from the problem directory:

```
base64 -d sims/MPFOddPartition1.lean.gz.b64 | gzip -dc > /tmp/MPFOddPartition1.lean
lean --error=hasSorry -DwarningAsError=true /tmp/MPFOddPartition1.lean
```

This completes the formalization previously deferred in §4 of the frozen note. No new original-problem count; independent review and scoped novelty checks of the companion remain necessary.