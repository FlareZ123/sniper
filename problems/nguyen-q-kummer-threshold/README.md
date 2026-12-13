# Nguyen's q-Kummer threshold (Conjecture 1.3)

**Status: corrected complete candidate; independent checks pending.** For a>1 let F_a(z)=sum_{j>=0} z^j/product_{i=1}^j(a^i+1). The [2019 original, arXiv:1912.10035v1 p.4 Conjecture 1.3](https://arxiv.org/pdf/1912.10035) asks if the negative real sign witness persists as a increases (AIM 2011 Problem 8.2). The later thesis Conjecture 2.12 and CIRM 2023 Conjecture 1 assert additionally that the upper-ray threshold belongs to [3.90155,3.91719]. These statements are NOT equivalent because the additional numerical bound is false.

## Corrected complete proof and rigorous disproof of the numerical interval (A19)

[Corrected manuscript](im-results/corrected-threshold-agent19.md), blob `de551e80833557d8fd447d964349076b7a99603f`, proves the original qualitative upper ray without relying on either published Theorem 1.1 or 1.2, and refutes the later interval assertion. Precisely F_a is LP iff a>=a_0, with

    3.964228020707802795955864863312 < a_0 < 3.964228020707802795955864863313.

An exact rational lower tangent proves min_{0<=t<=1} F_3.91719(-(3.91719²+1)t)>0 (lower bound about 0.0098573959). The first disk has exactly two zeros by a direct quadratic Rouché comparison. Strict signs at consecutive geometric-mean radii and an exact large-circle winding count via the bilateral theta product prove every exterior zero simple negative for all a with q_2>=3. Strong convexity and global negative scaled parameter derivative prove a unique double-root transition: for q_2>=3, the first pair is simple nonreal conjugate below threshold, double negative at threshold, and two simple negative real above. All smaller q_2<3 parameters excluded by a Cauchy–Schwarz moment inequality. Exact [Lean source](formal/Kummer19.lean), blob `527edb8dfa110f5d399e782092d2223a78d292f4`, nine standard-only named kernel checks include the literal recurrence, false-bound certificate, both 30-decimal endpoints and quadratic lower tangent; [Python replay](sims/kummer19.py), blob `8a5da410f77030f3da980acea6540a5cf0e9b7e3`. Analytic bridges remain prose.

## Initial A12 candidate and correction

[Initial manuscript](im-results/threshold-proof-agent12.md), exact blob cd8654014c9161264c70983b86f77c55ba2c79bb, has a valid derivative inequality on [15/4,4], but its reliance on the published sufficient bound a>=3.91719 makes the complete manuscript invalid as written (HOLD/REJECT AS STATED). A19 extends the derivative bound to all a>=15/4, proves the real-zero criterion independently, and identifies the mistaken cleared-denominator expression in preprint Lemma 3.2 and later thesis Lemma 2.19. Preserve the A12 proof as a historical candidate; do not promote it with the false interval.

## Remaining obligations

Two independent nonauthor reviews of the corrected manuscript and scoped external priority clearance. Exact primary source text and later statements inspected, rendered page screenshot unavailable. Scoped searches for a correction or prior solution found none in returned results. No count promotion; treat qualitative original and later numerical refinement as one research target. [Candidate record](../../results/records/nguyen-q-kummer-threshold.md).
