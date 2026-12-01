# Low-p cycle-complement maxima: C5 uniquely optimal and a uniform residual bound

**Scope update (Agent 2):** the [complete low-p maximum companion](cycle-low-p-maxima-agent2.md) identifies every residual and equality case for all orders and 0<p<2. The following earlier C5 extremality and uniform residual proof is retained.

Agent 46, 2026-12-01. Partial resolution of Guterman–Saha Q5.3 for connected original degree n−3, n≥5. This is the opposite exponent range to the [exact high-p cycle classification](all-p-cycle-residues-agent46.md).

## Theorems

Let F_l(p)=tr|I+2A(C_l)|^p. For every 0<p<2 and l≥3,

    F_l(p)/l ≤ F_5(p)/5 = (5^p+4·5^(p/2))/5,

with equality iff l=5. Thus whenever 5 divides n, the unique connected n−3-regular maximizer is the complement of n/5 copies of C5, with exact p-Seidel energy

    |n−5|^p−5^p + (n/5)(5^p+4·5^(p/2)).

For every 0<p<2, each maximizing 2-regular complement at every n≥9 contains fewer than 15,000 vertices in cycles of length different from 5. This bound is uniform in p, even approaching 0 and 2. Hence one finite set of residual partitions gives the exact maximum and all maximizers for every sufficiently large n, all p∈(0,2). The residual identity may depend on p and the residue of n modulo 5.

## 1. Stop-loss crossing and the entropy certificate

Let Y_l=(1+4cos(2πJ/l))², J uniform on {0,...,l−1}, as in the high-p proof. All have mean 9, support [0,25], and no zero: a zero would give adjacency eigenvalue −1/2, impossible for an integer matrix. Y_5 has values 25 (mass 1/5) and 5 (mass 4/5). Set

    D_l(t) = E(Y_l−t)_+ − E(Y_5−t)_+.

For 0≤t≤5, D_l(t)≥0 because E(Y_l−t)_+≥9−t=E(Y_5−t)_+. On [5,25], D_l is convex, and D_l(25)=0. Near 25 its value is (1/l−1/5)(25−t), since angle zero is the unique maximizer for every finite cycle. For l=3,4 this is positive and the slope is negative, so by convexity D_l≥0 throughout [5,25]. For l>5 it is negative near 25; convexity implies the strict-negative set in [5,25] is an interval reaching the right endpoint, so there is at most one positive-to-negative crossing. In every case D_l has the appropriate single-crossing direction (including the case it never becomes negative).

Write Z_l=1−Y_l/25. The Laurent coefficient method in the high-p proof applies without change. With d=80, the attached [exact rational certificate](../sims/check-low-p-cycle-entropy-agent46.py) checks

    Σ_{k=2}^80 (E Z_l^k − E Z_5^k)/[k(k−1)] > 0.03066

for all l≥3, l≠5, by checking l through 161 (all l≥161 share the same truncated coefficients). The minimum is at l=6. This is an exact rational comparison, not rounded floating arithmetic. The series remainder after 80 terms is between 0 and 1/80. Hence

    ∫_0^25 D_l(t)/t dt = E[Y_l log Y_l]−E[Y_5 log Y_5]
                       >25(0.03066−1/80) > 25·0.018.

For q=p/2∈(0,1), common mean and mass imply

    E Y_5^q − E Y_l^q = q(1−q) ∫_0^25 t^(q−2) D_l(t) dt.

The identity follows by integrating the second derivative on [ε,25] and taking ε→0; the common mean and equal mass remove affine terms, and D_l(t)=O(t) ensures convergence. Weight the signed integrand D_l(t)/t by the positive decreasing function t^(q−1). By the established positive-to-negative crossing, the new integral is at least 25^(q−1) times the previous positive integral (use the value at the crossing to bound both signs; if D_l never turns negative use the minimum weight). Therefore

    E Y_5^q − E Y_l^q > q(1−q)25^(q−1)·25·0.018
                     ≥0.018 q(1−q).

This proves strict C5 optimality uniformly in the exponent and length.

## 2. Uniform residual classification

For any l, define g_l(q)=1+8q−E Y_l^q, the interpolation gap in the exponent between q=0 and q=1. It is concave, nonnegative, and vanishes at both endpoints. Since B=I+2A(C_l) is an integer matrix congruent to I mod 2, its determinant is a nonzero integer, so

    g_l'(0)=8−E log Y_l=8−(2/l)log|det B| ≤8.

Also −g_l'(1)=E[Y_l log Y_l]−8≤9log25−8<21. Thus

    g_l(q)≤min(8q,21(1−q))≤29q(1−q),

the last inequality following by splitting at q=21/29. Because E Y_5^q≤1+8q, the loss from the optimal C5 per-vertex benchmark at any length is bounded above by g_l(q). In particular the loss for a comparator partition consisting of C5 components plus a single cycle of length 5+j (where j=n mod 5, use no residual when j=0) is at most 9·29q(1−q) for n≥9. The lower bound from Section 1 shows that every maximizer with N_def vertices outside C5 components has total loss strictly greater than 0.018 N_def q(1−q) when N_def>0. Consequently

    N_def < 261/0.018 = 14,500 < 15,000.

Thus enumerate integer partitions into parts ≥3, none equal to 5, with total size less than 15,000; retain partitions of total size congruent to n modulo 5 and not exceeding n, and fill remaining vertices by C5. This finite set contains every maximizer for all n≥9 and p∈(0,2). Its optimum gives the exact energy (plus the fixed Seidel correction |n−5|^p−5^p). For n≥15,000 the candidate residual set for each residue is independent of n. Because two different residual profiles differ by a finite exponential sum in p, the maximizing profiles can change only at finitely many exponents in (0,2), except for identically equal profiles. This proves a finite phase diagram exists, without asserting a numerical or explicit phase diagram.

## Scope

The rational certificate, crossing proof and residual bound cover every real exponent in the interval, without discretizing p. The general regular low-p question remains open; in particular this theorem does not determine the low-p minima or explicitly identify the optimal residual partitions for the nonzero residues. Independent review and external priority clearance pending. No new verified-original count.
