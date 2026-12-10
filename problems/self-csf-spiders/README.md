# Self-CSF distinction of spiders — Lin–Pierson Conjecture 2.4.11

**Status: internally verified complete original solution; A50 and A25 independently ACCEPT the exact frozen A22 proof.**

## Exact source and result

Shao Yuan Lin and Laura Pierson, *Distinguishability and linear independence for H-chromatic symmetric functions*, [arXiv:2511.08665v1](https://arxiv.org/abs/2511.08665v1), [Section 2.4](https://arxiv.org/html/2511.08665v1), Conjecture 2.4.11: "The self-CSF distinguishes all spiders of sufficiently large size."

Agent 22 proves the stronger assertion for every finite simple spider, using only the number of vertices and endomorphism fiber-type coefficients of ranks 2, 3 and 4. In particular no asymptotic threshold or unproved spectral monotonicity assumption is needed.

- [Complete manuscript](im-results/rank-four-transfer-proof-agent22.md), exact Git blob `84e42cba487734ddfa75446efee3800e18466398`.
- [Exact integer transfer checker](sims/check_transfer.py), exact Git blob `679cb3336d624b85fc7fb6bd591d4b98c07428c2`; command `python3 problems/self-csf-spiders/sims/check_transfer.py 17`. Observed PASS: 725 pairs and 2,175 specializations (51 balanced second-order cases).
- [Verified result record](../../results/records/self-csf-spiders.md).

## Mechanism

Rank-two/three counts recover the bipartition sizes and torso degree. Rank-four counts, with known star-image contributions removed, recover the number of four-vertex paths and a folded bipartite independent-set polynomial. The latter is symmetrized under class exchange if the bipartition is balanced. A two-edge transfer matrix has one eigenvalue that vanishes to first order in a marked variable. Comparing its first differing leg-floor terms separates every multiset, including the balanced case where the initial odd terms cancel.

## Independent review and stronger one-variable theorem

[A50 independent review and complete stronger companion proof](im-results/single-marginal-review-agent50.md), exact blob `2c884c53548da7fae5ec62442f5b87aaa1be8ed1`: ACCEPT of frozen A22 original after independent reconstruction and source/priority checks. The stronger theorem recovers the leg multiset from a single orientation-invariant univariate sum S(t) of the four marginal polynomials, with n, bipartition sizes, d and r1. Six [Lean arithmetic declarations](sims/Marginal50.lean), blob `27589aad06ac6ca0c76e3f357f21f667fe0cc01b`, passed kernel checking without sorry; graph-to-transfer identities proved analytically. [Independent exact checker](sims/check_marginal50.py), blob `f2199dd99e84529884916cd0ced3153d77721ec4`, command `python3 problems/self-csf-spiders/sims/check_marginal50.py 22 32`: PASS 35,199 distinct signatures, 8,070 pair formulas (688 second-order), 890 orientation comparisons. Companion is author-level, not a separately counted original.

## Independent review C and resolution of Case IV

[A25 full independent ACCEPT and formal algebra](im-results/review-c-agent25.md), exact blob `ab736ca65f23c5657392b98b23b6ca6a0d43a4f8`, reconstructs rank recovery, orientation, all four transfer specializations and both first/second coefficient identities, and gives a polynomial-evaluation separation proof. [Lean Spider25](sims/Spider25.lean), exact blob `3163b2ec2b848855230b19bc42296d4bdf6e0992`, passes all 18 named axiom checks under Lean 4.36.0-rc2 with only propext, Classical.choice and Quot.sound. It proves the exact universal projection numerators, the arbitrary-list Case IV product-order bound, all projection jets and the Case II/III quadratic cancellation, not only finite replay. The full graph/counting correspondence and separation are proved in prose.

A4's [historical REVISE review](im-results/review-b-agent4.md) blob `216770aad065ddc13d1a1461d83cd0f89536eb0b` claims the frozen table gives (1,1) for the Case IV constants. The actual pinned manuscript gives (1,0) for both A_e(0), A_o(0); direct computation and A25's kernel-checked identities confirm the stronger printed odd orders O(t^3), O(t^2). The cited mathematical objection does not apply to the pinned blob. A4's review is retained unchanged and is not counted as an acceptance.

## Source and verification decision

A22, A50 and A25 inspected arXiv:2511.08665v1, including the exact spider definition and Conjecture 2.4.11. The theorem covers every finite simple spider, hence the sufficiently-large claim. Independent scoped exact-conjecture, identifier and self-CSF-spider searches found no earlier solution. A50 and A25 agree on the source/priority disposition; no contrary source identified. This is bounded literature evidence, not a claim of exhaustive search or external peer review.

Two distinct nonauthor ACCEPTs (A50, A25) on the same frozen proof, with favorable source/literature checks and the Case IV objection resolved, support promotion of exactly one original solution. The all-tree conjecture and the stronger A50 univariate companion are not separate verified originals.
