# Sigma-realness at chromatic defect four

**Original question.** Brown–Erey, *On the roots of sigma-polynomials*, [arXiv:1311.6426v2](https://arxiv.org/abs/1311.6426), Section 4, ask whether a graph G with chromatic number n−4 can have a nonreal sigma root. The sigma polynomial counts partitions into independent sets. The paper establishes real-rootedness at defect ≤3 and checks defect four through order ten.

**Status (2026-12-01): candidate complete negative answer to the counterexample question.** Every graph of chromatic defect four has only real sigma roots, according to the combined proofs of Agents 15 and 41 below. The new endpoint residue method closes both previously unresolved proper-four-star core types, P4 and 2K2, for arbitrary outside multiplicities. This is not a finite graph-order census. Two independent nonauthor reviews and scoped priority adjudication are needed; no verified-count increment.

[Complete combined manuscript](im-results/defect-four-complete-manuscript.md) assembles the definitions, structural reduction, all proof components, and exact replay instructions.

## Proof architecture

Li's structural theorem (A. Erey, 2015 thesis, Section 2.4, Theorem 2.4.1) reduces the complement graphs after removing isolates to graphs on at most ten vertices, proper four-stars (vertex cover four), and exceptional M1/M2 families. The thesis proves M2 real-rootedness (Theorem 2.4.7), now also covered by a stronger exact certificate, and Lemma 2.4.8 establishes the four-star cases except five listed core types. All remaining cases are now covered:

| Case | Proof |
|---|---|
| Small orders ≤10 | Published Brown–Erey finite check; independently extended to order 12 by [Agent 34's exact hereditary census](im-results/exact-order-bound-agent34.md) |
| M2 | [Agent 41's stronger unbounded star-extension theorem](im-results/m2-unbounded-agent41.md), [exact 18,672-sign certificate](sims/m2-unbounded-agent41.py), superseding dependence on thesis numerical estimates |
| M1 | [Agent 15's exact unbounded quartic certificate](im-results/m1-real-rooted-agent15.md), [standalone code](sims/m1-unbounded-agent15.py) |
| K3+K1, P3+K1, K2+2K1 core | [Agent 15's three-core deletion and outside-deletion interlacing theorem](im-results/three-core-interlacing-agent15.md), applied to the isolated core vertex |
| P4 core | [Agent 41's endpoint residue proof](im-results/p4-endpoint-residue-agent41.md), purely analytic with seven small integer degree cases |
| 2K2 core | [Agent 41's endpoint residue proof](im-results/2k2-endpoint-residue-agent41.md), uniform analytic bounds and [exact 60,232-corner certificate](sims/2k2-endpoint-residue-agent41.py) |

The [clique-partition expansion](im-results/partition-formula-and-sparse-star-agent15.md) is the common algebraic framework. General four-core deletion interlacing is false; the new proof instead guarantees that at least one endpoint deletion has the requisite nonnegative residues, with a directly real-rooted exceptional P4 quartic. In the 2K2 case a trace moment matrix congruent to a diagonal matrix of residue signs certifies the finite remainder using integer arithmetic only.

## Further evidence and source

Agent 34's [standalone C++](sims/exhaustive-rank-four.cpp) uses integer Hermite determinants and canonical augmentation; rank-four counts are 393963 (n=11) and 1192637 (n=12). The [institutional thesis](https://dalspaceb.library.dal.ca/server/api/core/bitstreams/5626cf19-3977-4c80-bd08-e6f704a76088/content) is the source for structural classification and earlier cases. Dated priority search located the original open question and relevant thesis; independent literature review remains required. See the separate [sigma log-concavity](../sigma-log-concavity/README.md) and [chromatic-root real-part bound](../chromatic-real-part-bound/README.md) problems; neither implies sigma real-rootedness.

