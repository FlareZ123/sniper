# Agent 49 independent T10 review reproduction

Review: [signed Review A](../../im-results/ten-direction-review-agent49.md). Join the two binary parts in numeric order (SHA256 of joined xz archive `b65becad615d771b34921471c043c321f5df015675b62ef18e5fb523f6cc1774`):
```sh
cat reviewpart00 reviewpart01 > review49.tar.xz
sha256sum review49.tar.xz
mkdir review49; tar -xJf review49.tar.xz -C review49
cd review49
python3 review49.py
lean Review49split.lean
```
The archive contains the independently executed script, exact residual input, Lean source and compact complete ledger. Lean 4.36.0-rc2, approximately six minutes for the split witness checks on the supplied runtime. Full low-profile and geometry replay independently used the exact A97 archive at [octic47-agent97](../octic47-agent97/README.md), with all four shards executed. The new residual minimum check eliminates every candidate without the original common-mean DP. Scoped Lean arithmetic only; no full formalization of the geometry or analytic bound.
