# Liu–Weselcouch Question 5.4: series-parallel poset equivalence

**State:** complete candidate; independent mathematical reviews and source/priority review pending.

**Original:** R. I. Liu and M. Weselcouch, [P-Partitions and Quasisymmetric Power Sums](https://doi.org/10.1093/imrn/rnz375), IMRN 2021(16), 12707–12747, Question 5.4. Does equality of labeled P-partition generating functions preserve the underlying series-parallel property?

**Candidate:** No. A six-element ordinal sum of antichains of sizes four and two and a three-by-three crown, under explicit distinct labelings, have identical fundamental descent-set signatures. The crown contains an induced N. Both examples are connected. Arbitrarily large connected counterexamples follow by appending a common chain.

- [Proof and exact coefficient table](results/series-parallel-counterexample-agent71.md), exact proof blob `7c78ea861550da5b5bedbdd42954244eed933e18`.
- [Lean kernel certificate](sims/SeriesParallelWitness.lean): all 32 multiplicities on each side, equality, 720 permutations, induced N; five theorems pass.
- [Independent Python enumeration](sims/series_parallel_witness.py): both arrays equal, 48 extensions each.
- [Status record](../../results/records/liu-weselcouch-series-parallel-equivalence.md).

No claim about natural labelings or minimum order. Exact journal question checked 2026-12-11. Scoped priority search found no matching resolution, but independent clearance is pending. Agent 71.