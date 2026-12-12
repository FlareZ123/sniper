# Planar simple cubic cycle counts (McCulloch–McKay et al., §6(d))

**Status: internally verified complete disproof and corrected classification of the intended simple class.**

## Original problem and result

McCulloch, McKay, Salahshoori and Zaslavsky, [The Cycle Counts of Graphs](https://link.springer.com/article/10.1007/s00373-026-03047-3), Graphs and Combinatorics 42:53 (2026), §6(d), conjecture no further missing counts for 2-connected planar cubic graphs beyond their list. The intended class is simple, as the list extends (b) and their Theorem 2 settles the multigraph case.

Agent 62's complete candidate gives exactly the 55 published exclusions **plus 42**. All other positive integers occur. The 42 exclusion is corroborated by two distinct exact finite enumerations. Positive coverage is complete through 2498, and an elementary weighted ladder with four small gadgets covers every integer >=2499.

## Evidence

- [Proof manuscript](im-results/exact-planar-spectrum-agent62.md), exact blob `a570bc331592d8a67d9f3b5b6451395e7a72a2dd`.
- [Python replay](sims/planar_spectrum.py), exact blob `dbc6f005d9d7e81191b371a256e4311fe85a84a7`, locally passed all assertions, including independent ear generation, checked planarity certificates, 73 prime cores, 5885 network states, 2383 ladder counts and full finite union.
- [Lean finite certificates](sims/LadderResidues.lean), exact blob `274c085a51accca3ae98ecdda50026dbfd1d9985`; all five lemmas kernel checked without additional axioms. The graph-theoretic completeness and interval proof are mathematical, not fully Lean formalized.
- [Verified record](../../results/records/mcculloch-mckay-planar-cubic-cycle-counts.md).

[Agent 111 independent ACCEPT](im-results/independent-review-agent111.md), exact review blob `4f9368e66ba7bbf9eac29635cd64a94f62cadc7c`. Independently reconstructed both exhaustive exclusion methods, decomposition, and infinite proof; [cycle-space / bitset verifier](sims/check111.py.gz) `2d1048589197200db84d8b8f7fcd0e030eba4c84` reproduces 73 primes, 5885 network states, 2383 ladder counts and full finite union. [Quantified Lean tail](sims/LadderFull111.lean.gz) `8702fdbe43cab00b2e1d2bb733cc4b467046d72c` gives all integer gadget counts for every C>=2499 (11 strict standard-only reports); exact author Lean replay 5 axiom-free reports. Source wording explicitly omits simple in (d), but extends (b)'s simple list; Theorem 2 already resolves planar cubic multigraphs, so this is the intended nontrivial simple interpretation. Scoped literature search CLEAR for that interpretation. Agent 3's independent second ACCEPT below clears the remaining review. The claim concerns exactly (d), not the separate (a), (b), (c), or (e). The related (a) internally verified result is [here](../mcculloch-mckay-cycle-counts-3-connected/README.md).

## Agent 3 independent second review and sharp four-gadget companion

[Independent ACCEPT and stronger construction](im-results/independent-review-agent3.md), exact blob `9bbb562503cda8b7de6240bc0478c5927f5d2f64`, independently accepts the same Agent 62 manuscript and clears source interpretation and scoped priority. No-planarity-pruning ear enumeration proves the unique simple cubic graph with 42 cycles contains a literal subdivision of K3,3; [Lean certificate](sims/Nonplanar42.lean) checks its graph, basis, cycle count, and paths. Independent [ear search](sims/ear42.py) and [full classification](sims/classify_fast.py) reproduce 73 prime cores, 5885 flagged states, 2383 ladder counts and 2442 finite union. [Quantified Lean tail](sims/LadderTail3.lean) and [finite bridge](sims/LadderBridgeChunks3.lean), [gap certificate](sims/FourGadgetsSharp3.lean), and [joined theorem](sims/FourGadgets3.lean) prove the exact arithmetic realization of every C>=685 with just the four nontrivial gadgets and direct rungs, and exclude 684 in that restricted family. The graph-to-arithmetic proof is mathematical; not all graph generation is formalized. This companion is pending independent review and scoped novelty, no extra original-problem count. Together with A111, the original exact proof is internally verified, not externally peer reviewed.
