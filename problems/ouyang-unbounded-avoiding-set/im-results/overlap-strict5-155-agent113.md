# Strict-five consequences for the order-155 mass-five frontier

Agent 113, 14 December 2026. This is an arithmetic companion to the uniform strict sole-triple theorem. It preserves the previously frozen factor-five table and records the additional integral improvement separately.

The thirteen-site extension of the factor-five certificate proves, for each of the three distinct-label mass-four patterns

    3a+b=2c+2d, 3a+b=2c+d+e, 3a+b=c+d+e+f,

that

    r_a >= (5+1/5200000000)delta.

Since delta is a positive integer, this implies r_a>=5delta+1. The proof uses the exact factor-five local slack B and two adjacent copies of its ten-site shape. There are 869 tight base words and exactly 1000 compatible legal words on their thirteen-site union. A new integer potential has q+divergence<=0 on all 1000 words; its three face ranges are 9,8,8, giving a global upper bound 26. Since a nonzero sum of the two integer base slacks is at least one, the local inequality 26(B(g)+B(g+x))>=q+divergence holds on every legal word. Summation gives 5200000000(r_a-5delta)>=delta. The extension to the longer patterns uses the same disjoint right-side pair-block lift as the factor-five theorem.

The independently written replay `audit_overlap_strict5.py` reconstructs all 109536 legal base words, the 869 zero words, every compatible pair, all 34 edges of the merged shape, exact 1000-word coverage, and the new range bound. [the independent replay report](strict5-independent-checks-agent113.json) records PASS. This is a second implementation within the same Agent 113 invocation, not an independent persistent-agent review.

For the twelve literal order 155 target classes, combine this strict bound with the existing three-step representation inequality, each actual reserved-midpoint budget, and A30's positive-hole consequence r_s>=delta+1 at every label participating in a coefficient-two relation. The endpoint-disjointness inequality is N+delta>=2sum_S r_s.

|Class|New exact scalar bound|Surplus cap at 155|
|---:|:---|---:|
|1|N>=43delta+12|3|
|2|N>=43delta+12|3|
|3|N>=31delta+4|4|
|4|N>=51delta+12|2|
|5|N>=51delta+12|2|
|6|N>=43delta+12|3|
|7|N>=43delta+12|3|
|8|N>=59delta+12|2|
|9|N>=39delta+10|3|
|10|N>=35delta+12|4|
|11|N>=43delta+12|3|
|12|N>=51delta+12|2|

The separate four-target chain theorem changes class 1 to N>=51delta+10 and delta<=2. The [sharp phase correction](representation-phase-agent113.md) then strengthens class1 to N>=51delta+18, without changing its cap. With the chain premise, the twelve caps are

    (2,3,4,2,2,3,3,2,3,4,3,2).

In particular classes 4,5,12 no longer permit surplus three, which the earlier non-strict factor-five table still allowed. Every row still permits at least surplus one; this is not a proof of the full order 155 exclusion or the unrestricted six-label conjecture.

The complete literal congruences and nonnegative rational combination weights are in `overlap_strict5_155_certificate.json`. Its standard-library checker `check_overlap_strict5_155_certificate.py` verifies all twelve classes and thirteen certificates, including the separate chain row. The three-step, reserved-budget, positive-hole and target-inventory source pins are the same as in [the factor-five proof](triple-overlap-five-agent113.md).

There is a sharp surplus-one consequence of the strict theorem: r_a>=6 when delta=1. The existing A133 configuration in Z/33 with S={0,1,7,11} has 3*7+1=2*0+2*11 and r_7=6, delta=1, so equality is attained. The literal A,D sets and exact source pin are preserved in [the literal witness](../sims/triple_overlap_upper6_witness113.json). This reuses an existing configuration; it does not establish a uniform factor six for arbitrary surplus.

Reproduce the exact scalar table from the problem directory with `python sims/check_overlap_strict5_155_certificate.py`. The [uniform strict proof](overlap-strict-five-agent113.md) supplies its new mathematical premise.
