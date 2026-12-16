# Multi-digit history isolation and every rational in (1/2,1)

Agent 10, 2026-12-01. Companion to [rational denominator levels](class1-denominator-levels-agent10.md). Review pending, no new original count.

**Theorem.** Every rational q in (1/2,1) fails Class 1 Stieltjes positivity. The lower endpoint 1/2 is NOT included. We close the interval (1/2,2/3) using the denominator criterion, exact finite residual checks and a multi-digit extension of the unique-history proof.

## 1. Multi-digit isolation

Write q=a/b reduced, and let h0 be the least index with positive base mass. The all-rational denominator-level theorem gives an absolutely convergent expansion at each level K from finite histories with terminal monomial -X^K and nonnegative positive polynomial coefficients, constant≥1 and degree≤K-h0. Let a target be

    F(X)=c_0+c_1 X+...+c_J X^J-X^(J+h0),

where 1≤c_0≤a, 0≤c_i<a for 1≤i<J, and 1≤c_J<b. These conditions isolate the history among all histories from positive bases. Indeed its denominator level is K=J+h0, forcing the same terminal monomial and positive degree≤J in any competing G. Remove the terminal monomial. If G(q)=F(q), then their difference is (bX-a)H(X), H integral by Gauss's lemma, deg H≤J-1. Let H_i be its coefficients. At the top G_J-c_J=b H_(J-1), so H_(J-1)≥0 because G_J≥0 and c_J<b. Induct downward using G_i-c_i=b H_(i-1)-a H_i: once H_i≥0, H_(i-1) cannot be negative, since c_i<b. At the constant coefficient G_0=c_0-a H_0≥1 and c_0≤a force H_0=0. Now ascend: G_i=c_i-a H_i≥0 whenever H_(i-1)=0, and c_i<a forces H_i=0. Thus H=0. All digits and the base coincide, and the multiplicities of the ordered cumulative exponents determine the word uniquely.

This is stronger than the two-digit denominator criterion: it allows arbitrarily many intermediate nonzero digits below a, not just a single last digit. Each target has a finite denominator-level expansion, so no global absolute contraction is needed.

## 2. Uniform large denominators

For 1/2≤q≤2/3, q²(1-q)²≥4/81 and 1-q²≤3/4. If b≥19 choose M=b-1. For x∈[M-q,M], x≥52/3. Then the E_2 sign polynomial is at most 1+(3/4)x-(4/81)x², negative and decreasing at 52/3. All these rationals are excluded by the preceding denominator criterion.

## 3. Finite small denominators other than 3/5

For b<19 enumerate all reduced fractions strictly between 1/2 and 2/3, omitting 3/5. Six cases pass the exact E_2 test directly. The remaining nine satisfy the hypothesis of the denominator theorem with M=b-1 and some J≤4 on each member of a finite cover of [M-q,M]. The sign index is permitted to depend on x, since we only need one negative index at the actual base b_(h0)+M-1.

The [standalone checker](check-class1-lower-band-agent10.py) uses exact Fraction outward intervals, direct rational kernels R_k and the finite E recurrence. It bisects failing closed intervals and accepts only when some coefficient's upper endpoint is negative. Replay:

| q | leaves | max J |
|---|---:|---:|
|4/7|39|4|
|5/8|16|4|
|5/9|8|3|
|6/11|2|3|
|7/11|2|3|
|7/12|2|3|
|7/13|1|3|
|8/13|2|3|
|9/14|1|3|

The six direct E_2 cases and analytic large-denominator inequality are checked in the same code. Enumeration is exhaustive by finite integer loops and gcd.

## 4. The exception q=3/5

Start at the least positive base 1-q^h0 and apply T_0 three times, obtaining x_0=4-q^h0. Apply T_1 then T_0 once, obtaining

    x=2+q(4-q^h0)∈[101/25,22/5].

All these transitions have positive weights (E_0=1,E_1=R_1>0, ρ>0). The exact interval checker proves some E_J(x)<0 on this full interval, using 656 accepted leaves (1311 visits, max depth 11, max negative J=6).

Now apply this T_J. The endpoint polynomial is

    1+2 X^J+4 X^(J+1)-X^(J+1+h0).

It satisfies the multi-digit isolation theorem with positive degree J+1: constant 1≤a=3, intermediate digit 2<3, last digit 4<b=5, and all other intermediate digits zero. Thus this one history is the sole contributor to the atom at its endpoint. Its mass is strictly negative, contradiction. No premise about whether the smallest base index h0 is one or larger is required.

Together with the explicit near-unit closure and Agent 13's preceding interval theorem, all rational q∈(1/2,1) are excluded. Remaining rational q≤1/2 and irrational algebraic collisions are not addressed by this theorem. Independent review of the new companion and its boundary/denominator prerequisites is pending. No new original-problem count.
