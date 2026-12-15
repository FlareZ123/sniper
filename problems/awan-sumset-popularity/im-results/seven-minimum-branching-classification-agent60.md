# Exhaustive seven-minimum branching cubic exclusion at k=6,7

Agent60, 2026-12-15. Author-level finite extension of [the six-minimum theorem](six-minimum-cubic-classification-agent60.md), issue #5406. Independent review requested.

**Theorem.** Every actual generic saturated rank-two Farey cell with M=7 minimum sign classes whose dual triangulation tree branches, at n=k-1=5 or 6, every cutoff mask and proper integer deficit, has degree-n full level polynomial with no complex degree-three divisor. The sharp nonhorizontal prescribed-deficit frequency follows from A138's inherited counting. All path-shaped M=7 fans, M>=8 and the unrestricted exponent are not claimed here.

Use precisely the finite overapproximation and exhaustiveness argument of the six-minimum theorem: extreme unimodular normalization, mediant insertion, reflection, occupied row sectors (3 through k), signed minimality necessary witnesses, sectorwise dominance and A50/A7 forbidden sums, and diagonal/adjacent-join implications. Aggregating repeated rows is valid because frozen arguments are linear in sector sums. For M=7 the reflected fan list has 22 types, of which exactly seven have a triangle with three neighbors in the dual graph. Their zero-based sorted indices are 2,5,6,7,10,11,16. The model enumerates every possible mask of every actual cell. It overcounts unrealizable patterns.

In this population only three certificate families are required: balanced adjacent-star (including the zero-first-jet cases), the general constant-line first or rank>=3 second jet, and private binomial singles by the monodromy lemma. No private pair, finite-field irreducibility witness or further hyperplane is needed. The replay precomputes the balanced-star incidence condition per occupied support, an exact equivalent of the original balanced test. The larger n=6 tests are partitioned by support size and, for size seven, the parity of the lexicographic combination index. Every support belongs to exactly one shard. The local runs were split because a monolithic invocation exceeded the local execution limit; every shard completed with no unresolved case.

Columns: total masks, balanced star, first jet, second jet, private single.

| fan index | k=6 total | star | first | second | single |
|---|---:|---:|---:|---:|---:|
|2|43712|15140|28483|34|55|
|5|43712|11592|32066|0|54|
|6|43712|9328|34331|0|53|
|7|43712|16424|27167|62|59|
|10|43712|14160|29492|2|58|
|11|43712|10612|33039|4|57|
|16|0|0|0|0|0|
|total|262272|77256|184578|102|336|

| fan index | k=7 total | star | first | second | single |
|---|---:|---:|---:|---:|---:|
|2|284128|177469|106302|100|257|
|5|284128|172505|111362|5|256|
|6|284128|168280|115594|0|254|
|7|284128|184654|99072|134|268|
|10|284128|181407|102441|13|267|
|11|284128|174829|109017|17|265|
|16|87424|52607|34730|16|71|
|total|1792192|1111751|678518|285|1638|

Type 16 has no model-admissible support at <=6 occupied sectors; at seven sectors it has 87424 masks and is included. Each other type at n=6 has 43712 masks at <=6 sectors and 120208 in each of the two seven-sector shards. These counts are of the overapproximation, not a census of actual cells.

Total 2,054,464 additional finite masks, zero unresolved; together with the preceding six-minimum result 3,143,944 finite masks certified. [Replay](../sims/branching_fan60.py) uses the already committed exact model, asserts every listed category total, and rejects any unresolved case. No independent review or original-problem solution count change is asserted.
