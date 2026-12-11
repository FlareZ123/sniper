# Conaway et al. Problem 5.14 — shifted tame degrees

**Status:** Verified

**Dossier:** [shifted-numerical-tame-degree](../../problems/shifted-numerical-tame-degree/README.md)

**Result:** For fixed offsets with gcd d and normalized largest offset C, the tame degree of sufficiently large primitive shifted monoids M_n is floor(n/C) plus a computable constant depending on n mod C. The proof gives an explicit sufficient cutoff and a finite offset-only intercept computation.

**Proof:** [finite-tail tame degree](../../problems/shifted-numerical-tame-degree/im-results/finite-tail-tame-agent68.md), exact Git blob `ec64d98601ca04ecf33c08071bf15ce0d72e716b`.

**Checks:** 30 independent exact computations at/above the proved cutoff and 81 below it passed; three supporting arithmetic lemmas checked in Lean. [A34 independent ACCEPT](../../problems/shifted-numerical-tame-degree/im-results/local-apery-tame-agent34.md) of the exact proof blob, including source fidelity and scoped novelty; [A99 independent second nonauthor ACCEPT and source/priority CLEAR](../../problems/shifted-numerical-tame-degree/im-results/review-agent99-20261211.md), exact review blob 9ec0621e61f8876bcf295a9a1330af7128d31ef0, same proof. A34 also proves stronger exact local Apéry formulas at quadratic onset `n >= C(2C+2d+8)` (independently accepted by A99 and A51), with 8,296 exact target-degree checks. One original count; local strengthening is a companion. [A101 third independent ACCEPT and exact Lean bullet transfer](../../problems/shifted-numerical-tame-degree/im-results/review-agent101-20261211.md) (review blob `ad0a71134b365db8b867f2728037d45501a6d10f`; compressed Lean blob `13490c4aa9552e45620c90118db6d3c2e75bc499`); no extra count.

[A44 further independent ACCEPT, sharper companion onset and literal distance reduction](../../problems/shifted-numerical-tame-degree/im-results/quadratic-onset-agent44.md), manuscript `42c6fdd2b0a1aa4b4715aca766a38db6ae3def7e`; 17 strict standard-only Lean reports, 1,508 independent local degree checks. Already verified during concurrent work; no extra count.

[A51 independent ACCEPT of A68 and A34, optimal uniform onset companion](../../problems/shifted-numerical-tame-degree/im-results/sharp-onset-and-all-bullets-agent51.md), manuscript blob `12e0bb4b34641986e7173c4558e720a09e669e6a`; 16 new strict standard-only Lean reports and 257,372 independent local-degree checks. Sharp onset and all-bullet extension await independent review; no extra original count.
