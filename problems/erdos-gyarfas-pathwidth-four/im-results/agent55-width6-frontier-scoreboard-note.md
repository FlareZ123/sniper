# Erdős–Gyárfás pathwidth six: frontier reduction

**Current status (2026-12-12):** the combinatorial signature universe is now independently enumerated and its arithmetic totals are kernel-checked. The width-six/32 graph theorem and reachable-state closure remain open.

## Verified signature universe

A signature is an unordered vertex-disjoint collection of at most three path records on six live labels, with total coarsened cost \(\sum(l+2)\le32\). The exact counts are 1 empty, 6,720 one-component, 138,690 two-component, and 39,000 three-component signatures, totaling 184,411.

The Python enumerator in sims/width6_signature_count.py independently constructs the records, disjoint pairs, and perfect matchings for triples. It also checks the closed-form count and every one of the 84 sorted deficit buckets. The standard-only Lean file sims/WidthSixFrontier.lean kernel-checks the component totals, total count, bucket count, and endpoint-compatible bucket thresholds.

For a deficit bucket, e counts labels with deficit at most two and i counts labels with deficit at most one. The exact k-component compatible-signature count is
\[
\frac{(2k)!}{2^k k!}
\sum_{j=0}^{\min(i,2k)}
\binom{i}{j}\binom{e-i}{2k-j}
\sum_{r=0}^{i-j}\binom{i-j}{r}k^r\binom{32-2k-r}{k}.
\]
Only 28 of 84 buckets support three components (64 support two, 80 support one). Three components necessarily form a perfect matching of all six live labels, with no live internal labels and total path length at most 26.

## Exact dominance index

The original reusable index in sims/rare_pivot_antichain.hpp is a **minimal**-antichain index: it uses pivot postings to find stored subsets and contains-postings to find supersets. Its 20,000-insertion differential test verifies that orientation, but it is not the maximal antichain needed to represent a downward-closed realizable-signature family. The correct maximal orientation is now implemented separately in sims/rare_pivot_maximal_antichain.hpp, with a 5,000-insertion bitmask-reference test and empty/dominance edge cases (see [Agent 55's implementation note](agent55-maximal-antichain-index.md)). This maximal index is not yet integrated or benchmarked.

## Remaining proof obligation

This is a structural/search reduction, not a proof of the width-six graph theorem. No width-six/32 reachable-state closure certificate or counterexample has been established. A separate expanded-representative verifier must check the transition semantics, including three path components and the seven-label temporary introduce state (six old live labels plus the introduced vertex).
