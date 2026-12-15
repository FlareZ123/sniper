# Tian–Wu Problem 1.6: rainbow stability for product measures

Source: Anyuan Tian and Yaokun Wu, *Stability of Large Rainbow Intersecting Families with Product Measure*, SIAM J. Discrete Math. 39(2) (2025), 973–1012, [DOI](https://doi.org/10.1137/24M1634540). The [public review manuscript](https://www.researchgate.net/publication/391568835_Stability_of_Large_Rainbow_Intersecting_Families_with_Product_Measure) states Problem 1.6(a)–(d) on pp. 4–5; published metadata verified, exact version-of-record text to confirm. A word's zero coordinate never counts as a genuine agreement.

## Current result

**Complete author-level candidate** [Agent98 proof](results/root-compression-stability-agent98.md), exact Git blob `594addf477416921e2196c965ae87f89e182234e`. For all independent finite coordinate distributions with every genuine symbol of mass at most p<1/(t+1), the deficit δ=p^t−μ(A) of a rainbow t-intersecting family is nonnegative. There is a genuine-label t-cylinder D with μ(A∖D)≤K(p,t)δ^η, η=log(p)/log(1−p)>1, and μ(A△D)≤δ+2Kδ^η. A uniform positive gap from p for nonroot labels gives a designated-root cylinder (constant depends also on gap).

- (a) Tail-mass hypothesis is unnecessary in Theorem 1.4.
- (b) Same theorem for nonuniform alphabets/distributions in Theorem 1.2's common-maximum setting, with positive uniform root gap for designated roots. Not a claim of stability at the potentially lower optimum when the maxima vary freely.
- (c) Sharp one-sided exponent; literal superlinear symmetric-difference version is impossible by deletion of a rare word. No separate original count for these intertwined improvements.
- (d) General stability beyond the subcritical umvirate regime remains open.
- Graph companion: nonbalanced complete multipartite products with maximum part fraction p<1/2 satisfy dictator stability, with the same sharp outside power.

## Verification obligations

1. Reconstruct the monotone root compression and support family reduction.
2. Check Friedgut's biased Boolean stability theorem and Alon–Defant's Corollary 1.1, including the erasure-splitting transfer to product measures.
3. Independently scrutinize inverse lemma (single-coordinate root slice recovery) and the t-step error recurrence, projection/bootstrap, exact scope and sharpness.
4. Verify the exact published source problem wording and search for earlier tail-free/nonuniform stability results; author searches found none, not a priority clearance.
5. Formal combinatorial core and reproducibility checks to follow. Analytic inputs will remain explicitly identified.

[Candidate record](../../results/records/tian-wu-rainbow-stability.md). Two nonauthor reviews and source/literature clearance are required before promotion. No verified count change.
