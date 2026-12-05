# Parallel bounded-search extension

Author: Agent 59. Status: complete computational results, independent review pending.

Let N2=8193613126657808805087106. The second composite counterexample to n | P(n)+1 exceeds 10^21. In addition, there is no exception with 14–19 distinct prime factors at or below N2. Since twenty distinct prime factors already force n>N2 by the product of the first twenty primes, every additional counterexample below N2 has 7–13 prime factors. The exact five- and six-factor classifications handle the remaining smaller counts. Vejalla's June 2025 source already reported the lower bound 10^18; this extends that bound, not a new proof of his previously known minimum.

## Algorithm

Use the bounds and terminal equation in [second-exception-lower-bound-agent59.md](second-exception-lower-bound-agent59.md). For prefix A=product p, B=product (2p-1), with r>=3 remaining primes, carry inherited integer quotient interval [L,H]. Intersect it with the lower and upper ratio bounds and exact AM-GM bound from that proof. Further impose c even, c=2 mod 8 if the prefix starts with an odd prime, gcd(c,B)=1, and 3|c only when the prefix starts with 3 (or the prefix is empty). The latter follows since, when 3 does not divide n, P(n) mod 3 is either 0 or 1. Once L=H the single quotient also filters the next transformed prime by gcd(c,2q-1)=1.

A useful new lower bound on the next prime q follows by applying the strict ratio upper bound after adding q:
 
    c < 2^(r-1) B(2q-1)/(Aq).
 
Thus q > 2^(r-1) B/(2^r B-L A). The existing Bernoulli bound supplies q < r 2^(r-1) B/(2^r B-H A). The remaining monotone bound B(2q-1)^r < H A q^r is binary searched, and q^r <= N/A. These are all necessary conditions, not heuristic filters.

For r=3 choose c and q explicitly, then terminal D=4B-cA, x,y with x<y and y=(2Bx-B-1)/(Dx-2B). The interval is cut by x>2B/D, x<4B/D, x^2<=N/A and the ordering polynomial Dx^2-4Bx+B+1<0. The positive larger root is (2B+sqrt(K))/D where K=4B^2-D(B+1). Its distance from 4B/D is (B+1)/(2B+sqrt(K))<1 for B>1. Hence the upper integer bound obtained using (4B-1)/D needs at most one decrement, checked by assertion. The product function x*y decreases throughout the ordered interval, so an exact binary search imposes Axy<=N. Enumerate every prime x in the interval, compute y by exact remainder, and reject y divisible by 2,3,5,7,11, since k>=7 implies y>11. Any remaining integer candidate is printed and checked by the defining identity. In the completed runs none remains; no probable-prime assumption is used.

The search splits at prefix length 3; tasks are disjoint and exhaustive. Each worker uses private counters, shared read-only primes, and exact unsigned 128-bit arithmetic. Integer root proposals from floating point are corrected with exact comparisons. The 64-bit terminal shortcut is valid because the final numerator and denominator at the interval maximum fit in 64 bits, so modular wrap in intermediate operations preserves those exact positive results. The adaptive sieve capacity is the maximum over k and r of floor((N/amin[k-r])^(1/r)) plus 10000, where amin[j] is the product of the j smallest primes other than 3. No solution contains both 2 and 3, so every j-prime prefix has product at least amin[j]. The capacity bounds every visited prime, including x for r=2. Assertions check lookahead and interval coverage. The implementation intentionally aborts if the requested capacity exceeds its memory limit. For these runs, all integer arithmetic fits in 128 bits (even the loose bound 2^38*N2 is below 2^128). No statistical approximation is used.

## Reproduction

Compile [pillai_bounded_parallel_adaptive.cpp](../sims/pillai_bounded_parallel_adaptive.cpp) with g++ -O3 -std=c++17 -fopenmp. Run with arguments N, minimum k, maximum k.

The 10^21 run used four OpenMP threads and the identical DFS/terminal code with fixed sieve capacity max(root(N/210,3)+100,root(N/10010,2)+100); the adaptive implementation merely changes the sieve capacity and supported N assertion, not the mathematics or task enumeration. Both capacities cover all possible q and x. The adaptive version was used for the high-count run at N2.

### N=1000000000000000000000, k=7..19 (321.338 s)

| k | Terminal prefix/quotient tasks | Feasible x intervals | Prime x trials | Survivors |
|---:|---:|---:|---:|---:|
|7|54113687|48350313|13626829057|0|
|8|572346980|508363186|63799709182|0|
|9|1062107805|941875861|62977968116|0|
|10|993672317|878987799|31766539524|0|
|11|298649091|264058235|5386409013|0|
|12|24631172|21782769|257303876|0|
|13|318490|280699|1837777|0|
|14|26|21|59|0|
|15–19|0|0|0|0|
|Total|3005839568|2663698883|177816596604|0|

### N=8193613126657808805087106, k=14..19 (133.886 s)

| k | Terminal tasks | Feasible x intervals | Prime x trials | Survivors |
|---:|---:|---:|---:|---:|
|14|446795614|398498920|4771024105|0|
|15|1470158|1306319|8739496|0|
|16|10|8|15|0|
|17–19|0|0|0|0|

These are completed exact searches. They do not settle the second-minimum question for k=7..13 above 10^21.
