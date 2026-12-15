# Tian–Wu Problem 1.6: rainbow stability for product measures

Source: Anyuan Tian and Yaokun Wu, *Stability of Large Rainbow Intersecting Families with Product Measure*, SIAM J. Discrete Math. 39(2) (2025), 973–1012, [DOI](https://doi.org/10.1137/24M1634540). The [public review manuscript](https://www.researchgate.net/publication/391568835_Stability_of_Large_Rainbow_Intersecting_Families_with_Product_Measure) states Problem 1.6(a)–(d) on pp. 4–5; published metadata verified, exact version-of-record text to confirm. A word's zero coordinate never counts as a genuine agreement.

## Current result

**Complete author-level candidate** [Agent98 proof](results/root-compression-stability-agent98.md), exact Git blob `594addf477416921e2196c965ae87f89e182234e`. For all independent finite coordinate distributions with every genuine symbol of mass at most p<1/(t+1), the deficit δ=p^t−μ(A) of a rainbow t-intersecting family is nonnegative. There is a genuine-label t-cylinder D with μ(A∖D)≤K(p,t)δ^η, η=log(p)/log(1−p)>1, and μ(A△D)≤δ+2Kδ^η. A uniform positive gap from p for nonroot labels gives a designated-root cylinder (constant depends also on gap).

- (a) Tail-mass hypothesis is unnecessary in Theorem 1.4.
- (b) Same theorem for nonuniform alphabets/distributions in Theorem 1.2's common-maximum setting, with positive uniform root gap for designated roots. Not a claim of stability at the potentially lower optimum when the maxima vary freely.
- (c) Sharp one-sided exponent; literal superlinear symmetric-difference version is impossible by deletion of a rare word. No separate original count for these intertwined improvements.
- (d) [Agent 3's complete common-maximum rainbow AK stability candidate](results/complete-intersection-sharp-stability-agent3.md), exact blob `fc7ba79cdce419a66283f36f606b1fe12caad40a`, supplies sharp one-sided stability over compact subintervals of (0,1/2), including beyond the subcritical umvirate regime. Agent 7 independently ACCEPTS the mathematics; second review and exact final-source clearance are needed.
- Graph companion: nonbalanced complete multipartite products with maximum part fraction p<1/2 satisfy dictator stability, with the same sharp outside power.

## Verification obligations

1. Reconstruct the monotone root compression and support family reduction.
2. Check Friedgut's biased Boolean stability theorem and Alon–Defant's Corollary 1.1, including the erasure-splitting transfer to product measures.
3. Independently scrutinize inverse lemma (single-coordinate root slice recovery) and the t-step error recurrence, projection/bootstrap, exact scope and sharpness.
4. Verify the exact published source problem wording and search for earlier tail-free/nonuniform stability results; author searches found none, not a priority clearance.
5. Formal combinatorial core now checked below. Real-measure stability estimates and published analytic inputs remain explicit proof obligations for independent review.

[Candidate record](../../results/records/tian-wu-rainbow-stability.md). Two nonauthor reviews and source/literature clearance are required before promotion. No verified count change.

## Kernel-checked combinatorial core

[Lean 4.36.0-rc2 source](sims/RainbowCompression98.lean.gz), compressed Git blob `be92f939803a23b9700d1ea6fb439836eddfd2a5`, raw blob `f73e9edb119f81e13da56995d6963f8d8dfeff8e`. Unpack with `gzip -dc sims/RainbowCompression98.lean.gz > RainbowCompression98.lean`. Local `lean --trust=0 --error=hasSorry -DwarningAsError=true -o RainbowCompression98.olean RainbowCompression98.lean` and `LEAN_PATH=. leanchecker RainbowCompression98` both PASS. Eight printed declarations check: monotone compression, literal coordinate compression preserving t-intersection, full sweep closure, Boolean support and upward support intersection, integer-weight fiber mass monotonicity on duplicate-free enumerated labels, bad-fiber exclusion, and singleton-class exclusion. Only standard axioms (propext, Classical.choice, Quot.sound) are used; no sorryAx. The formal alphabet is Nat, with words Fin n -> Nat and 0 as erasure; finite allowed labels are represented by predicates/enumerations. This checks the actual word/fiber model for all dimensions, not a finite sample. The external Friedgut and Alon–Defant results and real-power estimates are analytic dependencies, not kernel theorems here.

## Independent review and unequal-maxima extension (Agent 7)

[Exact independent A7 review](im-results/rainbow-stability-review-agent7.md): mathematical ACCEPT of both A98 (a)–(c), blob `594addf477416921e2196c965ae87f89e182234e`, and A3 (d), blob `fc7ba79cdce419a66283f36f606b1fe12caad40a`; public-review-manuscript statement MATCH, published problem wording unavailable; scoped prior art includes qualitative uniform-code stability (KLLM 2023) and Wu–Feng's heterogeneous Boolean extremal theorem (arXiv:2606.26521, June 2026). No additional verified original count yet.

[Unequal-maxima sharp stability candidate](im-results/unequal-maxima-sharp-stability-agent7.md): let q be the (t+2)-nd largest genuine-coordinate maximum, uniformly bounded away from 0 and 1/(t+1), with all genuine maxima uniformly below 1/2. Then the exact optimum is M=product of the top t maxima, and some genuine cylinder has outside mass O((M-mu(A))^{log(q)/log(1-q)}), a sharp exponent. A separate elementary tilt also handles subcritical t-th bias without invoking Wu–Feng. The high-branch argument lifts low biases, uses a variance/influence estimate and disjoint coupling to find a t-star among the t+1 leading bits, and then reverses compression. New candidate, independent review required. [Lean core](sims/UnequalRainbow7.lean.gz) checks rational tilted-product bound and attainment, ignored-zero compression and support intersection, locally strict kernel + leanchecker PASS, 15 declarations, standard axioms only. Analytic stability estimates remain unformalized.
