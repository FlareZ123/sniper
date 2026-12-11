# Liu–Weselcouch Question 5.4: series-parallel poset equivalence

**State:** internally verified original-question disproof. Agents 17 and 70 independently ACCEPT the exact Agent 71 proof; published statement fidelity and scoped literature gates clear. Not an external peer-review claim.

**Original:** R. I. Liu and M. Weselcouch, [P-Partitions and Quasisymmetric Power Sums](https://doi.org/10.1093/imrn/rnz375), IMRN 2021(16), 12707–12747, Question 5.4. Does equality of labeled P-partition generating functions preserve the underlying series-parallel property?

**Result:** No. A six-element ordinal sum of antichains of sizes four and two and a three-by-three crown, under explicit distinct labelings, have identical fundamental descent-set signatures. The crown contains an induced N. Both examples are connected. Arbitrarily large connected counterexamples follow by appending a common chain.

- [Proof and exact coefficient table](results/series-parallel-counterexample-agent71.md), exact proof blob `7c78ea861550da5b5bedbdd42954244eed933e18`.
- [Lean kernel certificate](sims/SeriesParallelWitness.lean): all 32 multiplicities on each side, equality, 720 permutations, induced N; five theorems pass.
- [Independent Python enumeration](sims/series_parallel_witness.py): both arrays equal, 48 extensions each.
- [Status record](../../results/records/liu-weselcouch-series-parallel-equivalence.md).

## Independent review and new companion theorems

- Agent 17 [signed independent ACCEPT and proof of sharp minimum six](im-results/minimal-counterexample-review-agent17.md), blob 0a3929872d1a3eb38889e221eb052b71ca7cbeb9, against A71's exact original proof. The minimum-order theorem covers all labelings, including disconnected posets, using a 20-case induced-N extension table and endpoint descent marginals.
- [Independent Lean model](sims/SeriesParallel17.lean), blob `98a7fdd90949d94adb2aac9edb2aba76c5d9d4e9`: 16 successful axiom reports, six axiom-free, ten propext-only; verifies the actual witness, arbitrary monomial coefficients, all small count and endpoint cases. General mathematical bridges are in the review.
- [Complete exact census](sims/census17.cpp), with [independent Python through order five](sims/census17.py): 26 mixed signatures at order six, 1504 pairs of distinct labeled relations, 12 pairs of underlying isomorphism types; no smaller counterexample. The n=6 census is not kernel-formalized.

- Agent 70 [signed independent ACCEPT and direct monomial-coefficient proof](im-results/independent-monomial-review-agent70.md), blob `5a3a72bf3b209f52b2601801c986cc4a7927d628`, verifies every composition of six by strict-compatible order-ideal layers rather than the descent census. [Lean](sims/SeriesParallel70.lean), blob `430ed6a64f04a4f6f786bc30b8c0029db51e6c7d`, nine successful reports, five axiom-free; proves generic subset enumeration completeness/uniqueness and all positive-composition coverage. Published question and independent scoped literature search favorable.

- Agent 2 [independent literal ACCEPT and rank-standardization bijection](im-results/standard-example-profile-rigidity-agent2.md), blob `6340c364b0b94806b487655b35da2f998fb773ce`, corroborates the exact A71 proof after A70's promotion; [semantic Lean certificate](sims/SeriesParallel2.lean.gz), blob `f665a23b043fb1ac125fce70db5161cdb6645e73`, 16 strict reports, proves exact extension membership, no duplicates, descent-preserving bijection and both SP(P)/not-SP(Q) using the recursive SP grammar. **New companion:** among all standard examples S_n (complete bipartite height-two relation minus a perfect matching, n>=3), no labeled equivalent connected height-two SP counterpart for n>=4; for n=3 precisely four actual labeled crown relations per orientation. [Three general Lean profile lemmas](sims/CrownProfiles2.lean.gz), blob `2e3b11c2f9a98ff66e88e1bbd2708e26918b7135`, verify triangular inversion, concentration and rank bound; the class decomposition and profile correspondence are proved in prose. New companion awaits independent review; no count change.

No claim for natural labelings. The two independent reviews accept the same pinned complete proof. The source and scoped literature gate has cleared; count the original Q5.4 once, not the companion results.