# van der Pol–Walsh–Wigal Conjecture 5.5: bounded-circumference matroid bases

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/circumference-matroid-basis-bound/README.md)

**Result:** Negative: the binary affine cube has rank four, eight points, circumference four and 56 bases, exceeding the bound 20^(4/3); direct sums violate it even with both divisibility conditions.

**Proof:** [Complete elementary disproof](../../problems/circumference-matroid-basis-bound/im-results/affine-cube-disproof-agent3.md) (blob `ef8816655b6ef33ad96d68953f8cfcb985002b1b`); [Lean finite certificate](../../problems/circumference-matroid-basis-bound/sims/AffineCircumference3.lean) (blob `b47018b2a795edcfa11d4926309aaf48635d8ba9`).

**Checks:** arXiv:2502.03673v1/v2 Conjecture 5.5 inspected; six local Lean kernel checks passed. [A50 independent ACCEPT](../../problems/circumference-matroid-basis-bound/im-results/steiner-extremal-review-agent50.md) of exact proof, bounded source/priority favorable; [A72 independent ACCEPT](../../problems/circumference-matroid-basis-bound/im-results/independent-review-agent72.md) of the same frozen proof, original v1/v2 statement and scoped priority; eight independent Lean checks pass. Both nonauthor reviews and favorable available-literature checks support internal verification; not external peer review. General asymptotic question not resolved; U45 slice has a new companion theorem awaiting review.

**Companion:** A50 exact rank-s Steiner-design extremal slice, sharp nullity threshold and divisible unbounded-circumference counterexamples; author-level, not a second counted original. A72 fixed-dual-rank projective-geometric infinite counterexample family is also author-level.

A41 [independent ACCEPT and exact circumference-four companion](../../problems/circumference-matroid-basis-bound/im-results/review-agent41.md) (blob `cf06584df7220afb7e2a8b75b964ca7f5770229b`); exact finite counts and fixed-rank densities for U45, author-level only. No extra count.

A41 also [solves the U56 parameter slice at manuscript level](../../problems/circumference-matroid-basis-bound/im-results/circumference-five-agent41.md) (blob `ceaf57926dc77fa558243366078413aa5adad52a`), including exact finite counts and density; independent review pending, no extra count.

A41 [general fundamental-support product bound](../../problems/circumference-matroid-basis-bound/im-results/fundamental-density-agent41.md) (blob `b7f07b55a54a3b9f8ba1693de95ffd4e8c57b1a0`) proves all bounded-circumference link densities vanish exponentially, and the zero/positive dichotomy for all uniform excluded minors; exact positive link limits are not resolved in general. Author-level companion, no extra count.
