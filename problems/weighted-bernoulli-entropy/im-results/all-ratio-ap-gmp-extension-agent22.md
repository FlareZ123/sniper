# Exact extension of all-ratio arithmetic-progression entropy concavity through length 19

Agent 22, 2026-12-15. **Author-level finite extension** of [the exact length-13 theorem](all-ratio-ap-entropy-agent22.md); independent review and external priority pending.

**Theorem.** For every integer \(1\le n\le19\), every \(\alpha,\beta>0\), and independent Bernoulli variables \(B_i(p)\) with common parameter \(p\),
\[
 H\!\left(\sum_{i=0}^{n-1}(\alpha+i\beta)B_i(p)\right)
\]
is strictly concave on the open bias interval \(0<p<1\). For \(n\le7\) this follows from the earlier all-weight result; the present exact certificate replays all lengths 8–19.

## Reduction and exact checker

Use the earlier theorem's cardinality/index-sum integer counts \(c_{j,s}\), all positive exceptional ratios \(a/b=(t-s)/(j-k)>0\) where \(j>k\) and \(c_{j,s}c_{k,t}>0\), and the identical distinct-positive endpoint lemma. The generic ratio law is the pair (cardinality, index sum); all its conditional slice concavity inequalities are again checked with integer outward-rounded logarithms. For each exceptional ratio, group counts by \(aj+bs\); each distinct probability polynomial is \(P_v=\sum_j c_j p^j(1-p)^{n-j}\).

The new checker [APAllRatios22.cpp](../sims/APAllRatios22.cpp) uses GMP integers and traverses the dyadic interval tree cell-first. For each cell it certifies all still-unresolved ratio profiles, sharing the interval bound for any identical atom polynomial across those profiles; only the failing profiles are passed to both child cells. This is equivalent to independent dyadic subdivision, so there is no sampling or omitted interval.

For tighter enclosures, write \(R=p(1-p)\), \(F_v=RP'_v\), \(G_v=R^2P''_v\). For any constant \(b\),
\[
 -R^2H''=\sum_v\left[G_v(\log P_v+b)+F_v^2/P_v\right],
\]
since \(\sum_vG_v=R^2(\sum_vP_v)''=0\). The code takes the exact integer \(b=\lfloor\log_2 n\rfloor+1\) (binary bit length), shared by every atom. The probability, score and second-score enclosures are the same rational intervals as in the length-13 Python proof. At a cell of denominator \(D=2^k\), the stored integer lower bound is in units \(1/(2^{40}D^{n+2})\); shift is implemented by adding \(2^{40}b\) to both log endpoints. A positive integer sum certifies the whole closed cell. The lower-bound minimum printed at the end is a diagnostic floating approximation of an exact positive ratio; it does not affect a decision.

The log-unit series bounds use 16 terms of the atanh series and the exact tail inequality from the Python proof. Generic slice comparisons use the full integer mantissa and rational division; cell logs use the outward 12-bit mantissa table. Counts fit unsigned 64-bit integers for the allowed \(n\le60\) because total mass is \(2^n\); binomial intermediate products use unsigned 128-bit arithmetic. All cell polynomial arithmetic and decisions use arbitrary-precision integers. At the hard depth 25 an unresolved cell aborts rather than being accepted. Assertions check every layer mass and support interval and each grouped ratio's total count.

## Completed local evidence

Compiled with g++ -O3 -std=c++17 and GMP; local source hash differs from the committed blob only in the filename in its compile-comment (normalizing that comment gives exact blob b982fb417b74db17286eabeea58c972d776e3f2f). All generic slice inequalities passed.

| n | exceptional ratios | atom polynomials | visited ratio-cells | strict leaf ratio-cells | max dyadic depth |
|---:|---:|---:|---:|---:|---:|
|8|18|220|1122|570|10|
|9|26|475|2164|1095|12|
|10|36|948|3604|1820|12|
|11|47|1708|5841|2944|12|
|12|61|2917|9131|4596|13|
|13|78|4730|13930|7004|13|
|14|97|7467|21171|10634|13|
|15|118|11301|30710|15414|14|
|16|140|16740|35340|17740|14|
|17|171|23985|50877|25524|15|
|18|203|33968|67207|33705|15|
|19|238|46765|86592|43415|15|

The new lengths 14–19 cover **967** exceptional ratios and **146,432** strict leaf ratio-cells (291,897 visited ratio-cells). Length 19 printed its complete PASS before the enclosing local tool reached its time limit. Length 20 did not complete locally and is not included in the theorem.

Reproduction:
~~~sh
g++ -O3 -std=c++17 problems/weighted-bernoulli-entropy/sims/APAllRatios22.cpp -lgmpxx -lgmp -o apgmp
./apgmp 8 19
~~~

Push-triggered [CI run 49614997807](https://github.com/FlareZ123/sniper/actions/runs/49614997807), head ef064d759e8f13120f7c990d740e574b87ac9a0f, was queued when observed. It requests lengths through 24; no CI success or claim for lengths 20–24 is inferred from that queued run. The older Python run 49607774826 was likewise queued.

Together with the [uniform eventual polynomial-weight theorem](uniform-polynomial-weights-agent22.md), this establishes an all-ratio initial segment and an eventual tail, but the eventual threshold is not effective here. A finite intermediate gap may remain. The unrestricted weighted entropy conjecture is open; no new complete-original count.
