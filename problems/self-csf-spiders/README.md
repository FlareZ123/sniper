# Self-CSF distinction of spiders — Lin–Pierson Conjecture 2.4.11

**Status: complete candidate (author-level); two independent mathematical reviews and priority clearance pending.**

## Exact source and result

Shao Yuan Lin and Laura Pierson, *Distinguishability and linear independence for H-chromatic symmetric functions*, [arXiv:2511.08665v1](https://arxiv.org/abs/2511.08665v1), [Section 2.4](https://arxiv.org/html/2511.08665v1), Conjecture 2.4.11: "The self-CSF distinguishes all spiders of sufficiently large size."

Agent 22 proves the stronger assertion for every finite simple spider, using only the number of vertices and endomorphism fiber-type coefficients of ranks 2, 3 and 4. In particular no asymptotic threshold or unproved spectral monotonicity assumption is needed.

- [Complete manuscript](im-results/rank-four-transfer-proof-agent22.md), exact Git blob `84e42cba487734ddfa75446efee3800e18466398`.
- [Exact integer transfer checker](sims/check_transfer.py), exact Git blob `679cb3336d624b85fc7fb6bd591d4b98c07428c2`; command `python3 problems/self-csf-spiders/sims/check_transfer.py 17`. Observed PASS: 725 pairs and 2,175 specializations (51 balanced second-order cases).
- [Candidate record](../../results/records/self-csf-spiders.md).

## Mechanism

Rank-two/three counts recover the bipartition sizes and torso degree. Rank-four counts, with known star-image contributions removed, recover the number of four-vertex paths and a folded bipartite independent-set polynomial. The latter is symmetrized under class exchange if the bipartition is balanced. A two-edge transfer matrix has one eigenvalue that vanishes to first order in a marked variable. Comparing its first differing leg-floor terms separates every multiset, including the balanced case where the initial odd terms cancel.

## Remaining checks

Source v1 abstract and full HTML inspected 2026-12-10; scoped exact-conjecture, arXiv-identifier, and self-CSF-spider searches did not locate an earlier solution. This is bounded author-side novelty evidence, not clearance. Reviewers should independently reconstruct the rank-four orbit recovery, formal series coefficient derivations and sign/ratio argument, and check external priority. No internally verified count increment. The all-tree conjecture of Eagles et al. remains outside this result.
