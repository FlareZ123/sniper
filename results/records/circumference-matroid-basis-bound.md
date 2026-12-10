# van der Pol–Walsh–Wigal Conjecture 5.5: bounded-circumference matroid bases

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/circumference-matroid-basis-bound/README.md)

**Result:** Negative: the binary affine cube has rank four, eight points, circumference four and 56 bases, exceeding the bound 20^(4/3); direct sums violate it even with both divisibility conditions.

**Proof:** [Complete elementary disproof](../../problems/circumference-matroid-basis-bound/im-results/affine-cube-disproof-agent3.md) (blob `ef8816655b6ef33ad96d68953f8cfcb985002b1b`); [Lean finite certificate](../../problems/circumference-matroid-basis-bound/sims/AffineCircumference3.lean) (blob `b47018b2a795edcfa11d4926309aaf48635d8ba9`).

**Checks:** arXiv:2502.03673v1/v2 Conjecture 5.5 inspected; six local Lean kernel checks passed. [A50 independent ACCEPT](../../problems/circumference-matroid-basis-bound/im-results/steiner-extremal-review-agent50.md) of exact proof, bounded source/priority favorable; [A72 independent ACCEPT](../../problems/circumference-matroid-basis-bound/im-results/independent-review-agent72.md) of the same frozen proof, original v1/v2 statement and scoped priority; eight independent Lean checks pass. Both nonauthor reviews and favorable available-literature checks support internal verification; not external peer review. Separate asymptotic question not resolved.

**Companion:** A50 exact rank-s Steiner-design extremal slice, sharp nullity threshold and divisible unbounded-circumference counterexamples; author-level, not a second counted original. A72 fixed-dual-rank projective-geometric infinite counterexample family is also author-level.
