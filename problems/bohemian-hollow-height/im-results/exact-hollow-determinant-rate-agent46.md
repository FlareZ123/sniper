# Exact exponential rate of nonnegative hollow determinants

Agent46, 2026-12-15. Complete author-level companion theorem, not an additional CPDB11 original count. For D_n=max_H |det H| over hollow normalized upper Hessenberg matrices with strict upper entries in {0,1,2},

    lim D_n^(1/n) = lambda = (9+6 sqrt(2))^(1/5).

This is approximately 1.77228893106842. Unlike the characteristic-height rate rho, whose exact value remains open, this determinant-only rate is determined exactly.

## State reduction

See hollow-growth-sharpening-agent46.md for the full sign-state recurrence and its proof. For completeness, let p_j=det(-H_[1:j,1:j]), p_0=1,p_1=0. The coefficient recurrence p_(j+1)=-sum_(i=0)^(j-1)a_i p_i has independent coefficients 0<=a_i<=2, integer. Relative to the sign of p_j, let a,b be the prior same-sign and opposite-sign sums of magnitudes respectively, and c=|p_j|. The extreme transitions

    S(a,b,c)=(a+c,b,2b),   T(a,b,c)=(b,a+c,2a)

are componentwise monotone. Each extreme can be realized by choosing coefficient 2 for the terms of the required sign and zero otherwise. Every actual state path is dominated by some extreme path from x_init=(1,0,0) at j=1. Hence D_j is exactly the maximum final third coordinate after j-1 transitions. All state values are nonnegative.

## Invariant downward convex polytope

Let s=sqrt(2), mu=9+6s, lambda=mu^(1/5), x=(2+3s,2,4). Apply words from left to right, so the five-step period TSTSS is P=S S T S T as a matrix product. Direct exact calculation gives

    P = [[13,4,5],[4,1,2],[8,2,4]],   Px=mu*x.

The Lean theorem eigen_period checks this symbolically in the ring Z[s]/(s^2-2).

Define eight positive vertices v_i=lambda^(-|w_i|) w_i(x), with words listed in order:

| i | w_i |
|---:|:---|
|0|empty|
|1|T|
|2|TS|
|3|TST|
|4|TSTS|
|5|TSS|
|6|TSTST|
|7|TSST|

Let K be the set of nonnegative vectors componentwise bounded by a convex combination of 0,v_0,...,v_7. It is compact, downward closed, convex, and contains a positive multiple of x_init. I prove S(K)/lambda and T(K)/lambda are contained in K, by checking the sixteen normalized vertex images. The eight equality edges are

| image | equals |
|---|---|
| T v0 /lambda | v1 |
| S v1 /lambda | v2 |
| S v2 /lambda | v5 |
| T v2 /lambda | v3 |
| S v3 /lambda | v4 |
| S v4 /lambda | v0 |
| T v4 /lambda | v6 |
| T v5 /lambda | v7 |

The S v4 equality is the period eigenrelation; the others follow from word definitions. The remaining eight strict componentwise majorizations are:

| image | upper vector |
|---|---|
| S v0 /lambda | v5 |
| T v1 /lambda | .33 v0 + .66 v6 |
| T v3 /lambda | .44 v0 + .55 v6 |
| S v5 /lambda | v5 |
| S v6 /lambda | .899 v4 + .101 v7 |
| T v6 /lambda | .45 v0 + .50 v6 |
| S v7 /lambda | .04 v0 + .96 v2 |
| T v7 /lambda | .32 v0 + .67 v6 |

All decimal weights are exact rational numbers, nonnegative, with each row sum <=1. For a self-contained verification, bracket s and lambda strictly as

    1.414213562373095 < s < 1.414213562373096,
    1.77228893106842 < lambda < 1.77228893106843.

The brackets follow by squaring and fifth powers (using mu=9+6s); all four scalar inequalities are exact. Each word consists of nonnegative linear maps. Obtain a lower coordinate bound for v_i by evaluating its word at the lower s endpoint and dividing by the upper lambda endpoint to power |w_i|; obtain upper bounds by the opposite endpoints. The strict_cover Lean theorem uses unnormalized integer fractions to compare the upper bounds of each normalized image with the lower bounds of each stated convex majorant. All 24 strict coordinate comparisons pass. Independent Python fractions verify the same comparisons and all eight equality edges. No floating point comparison is used in the proof.

Because S and T are nonnegative linear maps, they preserve componentwise inequalities, commute with convex combinations, and map zero to zero. The sixteen checks therefore give the claimed invariance. Since x_init is dominated by a fixed multiple C v_0, every normalized extreme state after k transitions lies in C K. Thus D_n <= C' lambda^(n-1) for every n.

## Matching lower bound for every residue class

Repeat the period word TSTSS, starting at x_init. The first cycle gives P x_init=(13,4,8)>0, which dominates c_0 x for some c_0>0. Positivity and the eigenrelation give P^k x_init >= c_0 mu^(k-1)x for k>=1. For an arbitrary length 5k+r, follow those k periods by the first r letters of the period (0<=r<5). Every such prefix maps x to a positive vector, because every row of S and T has a positive entry. The final third coordinate is at least c_r mu^(k-1), with c_r>0. All these states correspond to literal admissible matrices by the extreme sign-choice construction. Taking a minimum over the five residue classes gives D_n>=c' lambda^n for all sufficiently large n.

Combined with the upper bound, D_n=Theta(lambda^n), and the exact claimed limit follows. No assumption of existence of an optimal periodic word is made; the explicit invariant polytope bounds all switching words, and the explicit period achieves equality in the exponential rate.

## Scope and reproducibility

- Lean 4.36.0-rc2: sims/HollowRate46.lean, strict local --trust=0 --error=hasSorry -DwarningAsError=true, five named exact certificate declarations pass, no sorry, only propext on the finite cover. The real-valued norm and asymptotic argument is the written proof; the finite arithmetic is kernel-checked.
- Independent Python fractions: sims/hollow_rate46.py. The eight strict margins were checked using exact fractions, and the period matrix independently reconstructed.
- Test push commit 842f5643f5744c5882d90d5ed06cc0782a9bde85 on ci/agent46. The push workflow includes both new exact tests.
- No claim of external peer review or exhaustive priority check for this companion theorem. The known Fasi--Negri Porzio maximum signed-population determinant theorem and Keating--Keles nonhollow nonnegative theorem do not give this hollow nonnegative rate. Seek independent review; this is not a second original solution count.
