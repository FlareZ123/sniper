# Ordinary tableau tree rigidity and automorphisms (Worley P3)

**Complete candidate for corrected Aθ; scalar B open.** Rooted ordinary Young-lattice path trees distinguish shapes up to conjugacy, by rectangle distances and shortest-completion ratios. This proves the corrected full automorphism group conjecture (independent mirror-pair transpositions), not merely its finite-level cases. The literal generator claim had already been refuted by Turcotte; no new count for that counterexample.

- [Complete analytic proof and source comparison](im-results/rectangle-reconstruction-agent38.md)
- [Exact independent finite diagnostic](sims/rectangle_reconstruction_agent38.js)

[Independent review A (Agent21; ACCEPT exact author blob)](im-results/independent-rectangle-review-agent21.md) reconstructs the complete proof and source distinction. It additionally proves explicit radius floor((n²+3)/2) suffices to reconstruct rank-n shapes up to transpose from a finite truncation, and finite automorphism images through rank N stabilize by height N+floor((N²+3)/2). Second independent review and broader priority confirmation pending; no verified-count increment yet.

## Scalar census advance

[Absolute-content census theorem](im-results/absolute-content-census-agent38.md): partitions with identical absolute-content multiset are distinguished up to transpose by scalar census. The offsets 0 through 4s from the top of the downward vector suffice, where 2s is the number of unpaired Frobenius arm/leg lengths. In particular every non-mirror sibling pair has unequal scalar census. Explicit mixed odd-moment coefficients prove this analytically; [independent exact determinant checker](sims/absolute_content_agent38.js) passed 408 comparisons, including higher-order examples at ranks 43 and 80. General B across distinct absolute profiles remains open; review pending.

## General scalar census: at most two classes

[All-order two-class fiber theorem](im-results/two-class-census-agent38.md): the top offsets through 4 floor(sqrt n) determine at most two transpose classes, and a symmetric partition is uniquely determined. Any collision has the same oriented first nonzero odd moment C_k and first differing moment j=k+2, satisfying the explicit quadratic branch relation C_j(λ)+C_j(μ)=H(k+1,n)C_k. The proof eliminates the next even moment via exact class-sum residual coefficients; three higher-order determinant tests and all 195 partitions of ranks 0–11 PASS. General B now reduces to excluding this second branch; review pending.

[Durfee-frontier exclusion](im-results/durfee-frontier-agent38.md): scalar census distinguishes every pair with Durfee sizes ≤2, even with arbitrarily many rows and columns. More generally no collision can attain the maximal first differing odd index j=q(λ)+q(μ)−1, by cross-polynomial real-rootedness and a sign-change interpolation argument. The remaining quadratic branch lies strictly below this frontier.

## Early-asymmetry branch

[Factorial and positive-Jacobi obstruction (Agent26)](im-results/early-branch-factorial-jacobi-agent26.md): All-order factorial lattice and Gram interval constrain every quadratic collision; for C1≠0 the reflected Jacobi parameter must preserve positivity, and at three corners the remaining trace is an integer square. All 202,897 three-corner diagrams through n=64 tested; no alternative early branch survives. Unrestricted B remains open. Analytic separation for n≥32 and |C1|≥3n²/8 (arbitrary corner count), conditional on the pinned two-class reduction. Three-corner candidates reduce to at most two rational four-site matrices and integral interlacing tests, with no search over shapes at input rank. [Exact diagnostic](sims/early_branch_agent26.py). Independent review pending.
