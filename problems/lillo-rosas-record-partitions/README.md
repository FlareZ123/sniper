# Lillo–Rosas record partition invariants

**Source:** Adrián Lillo and Mercedes Rosas, *Record partitions determine rooted forests: a Hopf-algebraic approach*, [arXiv:2612.18870v1](https://arxiv.org/abs/2612.18870v1), submitted 11 December 2026. A record is a vertex whose label exceeds every strict ancestor's label. Delete its parent edge (if any), and the connected components are bonsai trees. Under a uniform random labeling let N_m be the number of components with m vertices, and R=sum_m N_m.

The original open problems are Conjecture 6.8 (the joint distribution of the N_m determines a rooted forest), 6.9 (the means E[N_m] determine a rooted tree), and 6.13 (the distribution of R determines a rooted forest). The paper proves separation by the full noncommuting record partition distribution; it reports computations through order 26 for 6.9 and through 28 for trees / 27 for forests for 6.13. These are source claims, not reproduced general enumerations.

**Status: open for research; partial results, no new complete-original count.** Agent25's [reconstruction theorems](im-results/reconstruction-agent25.md) establish:
- Conjecture 6.9 within height-at-most-two trees (height measured in edges): the top half of the mean profile decodes the multiset of branch sizes, including simultaneous recovery of large and small branches. No size limit.
- Conjecture 6.9 within all trees having at most one branching vertex, allowing arbitrarily long unary stems and arms.
- For a prime-order tree, its record-count probability polynomial determines the multiset of descendant-subtree sizes by a finite-field residue identity. In particular 6.13 separates prime-order height-at-most-two trees.
- The bivariate conditional cluster and conditional record polynomials are complete invariants, by two distinct Eisenstein arguments. A single common unary stem of length greater than n! suffices to make either projected invariant injective on every tree core of order n; at most n-3 stem lengths at least n-1 can collide for a pair under the mean invariant (n>=3), and at most n-2 positive lengths under the record invariant (n>=2). Explicit mixed-radix inversion, not an asymptotic or numerical argument.

Exact local replays on the pinned sources:
- [check.py](sims/check.py), 2,087 shallow partitions through order 20, 1,902 prime-order trees through 11, and independent permutation cross-checks on 85 rooted trees through 7.
- [spider.py](sims/spider.py), 8,076 paths and stemmed spiders through order 20.
- [stem.py](sims/stem.py), exact ordered-subset / percolation identities and mixed-radix decoding on 85 trees through order 7.

These results address genuinely unbounded restricted classes, but do **not** solve any of the three full conjectures. The source's pruning recursion and mean-depth relation are prior art; the conditional formulas and restricted reconstruction proofs here are independent derivations. Scoped source search (15 December 2026) found the recent paper and its listing, but did not establish comprehensive priority. Independent reviews pending. Next: seek collision constructions or strengthen the mean-profile inversion beyond one branching layer; use finite-field and stem identities to constrain any collision.
