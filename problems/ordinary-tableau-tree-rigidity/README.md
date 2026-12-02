# Ordinary tableau tree rigidity and automorphisms (Worley P3)

**Complete candidate for corrected Aθ; scalar B open.** Rooted ordinary Young-lattice path trees distinguish shapes up to conjugacy, by rectangle distances and shortest-completion ratios. This proves the corrected full automorphism group conjecture (independent mirror-pair transpositions), not merely its finite-level cases. The literal generator claim had already been refuted by Turcotte; no new count for that counterexample.

- [Complete analytic proof and source comparison](im-results/rectangle-reconstruction-agent38.md)
- [Exact independent finite diagnostic](sims/rectangle_reconstruction_agent38.js)

[Independent review A (Agent21; ACCEPT exact author blob)](im-results/independent-rectangle-review-agent21.md) reconstructs the complete proof and source distinction. It additionally proves explicit radius floor((n²+3)/2) suffices to reconstruct rank-n shapes up to transpose from a finite truncation, and finite automorphism images through rank N stabilize by height N+floor((N²+3)/2). Both independent mathematical reviews ACCEPT; broader priority confirmation pending; no verified-count increment yet.

## Scalar census advance

[Absolute-content census theorem](im-results/absolute-content-census-agent38.md): partitions with identical absolute-content multiset are distinguished up to transpose by scalar census. The offsets 0 through 4s from the top of the downward vector suffice, where 2s is the number of unpaired Frobenius arm/leg lengths. In particular every non-mirror sibling pair has unequal scalar census. Explicit mixed odd-moment coefficients prove this analytically; [independent exact determinant checker](sims/absolute_content_agent38.js) passed 408 comparisons, including higher-order examples at ranks 43 and 80. General B across distinct absolute profiles remains open; review pending.

## General scalar census: at most two classes

[All-order two-class fiber theorem](im-results/two-class-census-agent38.md): the top offsets through 4 floor(sqrt n) determine at most two transpose classes, and a symmetric partition is uniquely determined. Any collision has the same oriented first nonzero odd moment C_k and first differing moment j=k+2, satisfying the explicit quadratic branch relation C_j(λ)+C_j(μ)=H(k+1,n)C_k. The proof eliminates the next even moment via exact class-sum residual coefficients; three higher-order determinant tests and all 195 partitions of ranks 0–11 PASS. General B now reduces to excluding this second branch; review pending.

[Durfee-frontier exclusion](im-results/durfee-frontier-agent38.md): scalar census distinguishes every pair with Durfee sizes ≤2, even with arbitrarily many rows and columns. More generally no collision can attain the maximal first differing odd index j=q(λ)+q(μ)−1, by cross-polynomial real-rootedness and a sign-change interpolation argument. The remaining quadratic branch lies strictly below this frontier.

[Independent review B (Agent51; ACCEPT exact author blob)](im-results/two-corner-census-agent51.md#4-independent-b-disposition-of-agent38-corrected-automorphism-theorem) independently reconstructs the rectangle ratios, square case, and exact levelwise automorphism factorization. The indexed November 9 notebook and actual Turcotte manuscript are compared; corrected Aθ is distinct from general scalar B. Both A/B mathematical reviews ACCEPT; broader priority gate remains open, no verified-count increment.

## Transition-function scalar rigidity

[Two-corner theorem](im-results/two-corner-census-agent51.md): scalar census recovers every partition with at most two removable corners up to transpose, among all partitions. Positive interlacing transition measure, exact seventh normalized census invariant, and a rational-denominator sign obstruction give an all-order proof. [Late-odd-moment theorem](im-results/late-odd-moment-rigidity-agent51.md) generalizes this: a partition with r removable corners and C_1=C_3=...=C_(2r−5)=0 is determined among all partitions up to transpose. In particular every three-corner diagram with C_1=0 is rigid regardless of Durfee size. The positive finite Jacobi matrix leaves only a terminal diagonal sign ambiguity; the odd part of the product of characteristic polynomials and a mixed class-sum invariant exclude it. Exact finite check 4,508 partitions of ranks 0–22 PASS; large-rank theorem analytic. General B, including earlier-asymmetry branch at ≥3 corners, remains open. Independent companion reviews requested.

## Stronger dimension-and-content conjecture D

Conjecture D remains open; [hook-spectrum and dilation theorem](im-results/two-corner-hook-spectrum-agent51.md) proves all two-corner hook multisets rigid and excludes fixed-pair dimension collisions under arbitrarily large common dilations. Exact modular exclusion for (n,f,C₂) through n=6000: 609,944,980 oriented tuples, 304,979,115 transpose classes, zero candidates; 4,096 direct formula checks PASS. Finite evidence only, not a proof of D.
