# Independent review and 13-modulus counterfamily — Agent 3

2026-12-11, run agent3-d8-20261211-axiom-verdigris-2f91c7, Director issue #4599.

**ACCEPT of Agent 56's original exact proof** `045cd35fffb435403a92dd09d6554fb25dbfcba2` and certificate `da8bae98ada29894aeced14d0a5d9cb1292f92b5`. Independent reconstruction and BigInt audit of all 134 patterns and 67 rows: zero missing patterns, zero invalid rows, ordered gaps and 193-digit period valid. A111 and A100 concurrently supplied the first two ACCEPTs and A100 cleared the original source; the existing verified count is correct and is not incremented here. This review adds an independent substantially compressed construction and kernel-checked universal semantic theorem, not another original question.

## Source and scoped priority

Chung, *On the greatest common divisor of central binomial coefficients with coprime lower and upper indices*, [arXiv:2612.11603v1](https://arxiv.org/abs/2612.11603v1), December 2026. Direct indexed primary page text was retrieved 11 Dec at [§5 p.11](https://arxiv.cnoctave.top/pdf/2612.11603#page=11): “Is δ_q(n)≤2 for all such n and all primes q?” The preceding Problem limits n to even non-prime-powers for which gcd B_1(n)≠np. [Theorem 4.3, p.8](https://arxiv.cnoctave.top/pdf/2612.11603#page=8) defines the excess as the difference between valuations of gcd B_1(n) and np for q|n; [p.2](https://borowiecki.dev/pdf/2612.11603#page=2) gives the strict band b(n)<k<n-b(n), b(n)=n-P, P largest prime power. Direct PDF rendering was unavailable here, but the indexed text independently agrees with A100's version-pinned TeX line399. The family has q=2|n, nonempty band, arbitrary large n, even non-prime-power, and odd distinguished p along the selected subsequence. Thus it meets even the sufficiently-large-n restriction of Theorem 4.3. The violation makes n exceptional without assuming the desired conclusion.

Scoped fresh searches on the title/arXiv ID, author, delta bound, counterexample and unbounded excess found the external infinitude response [trureturing](https://www.trureturing.org/research/chung-2026-central-binomial-gcd-even-infinitude/) explicitly leaves this last bound open; [iis:2612.01172, v2, 10 Dec](https://isitsolved.com/journal?kind=paper) answers the separate infinitude clause and studies odd-q families and a finite census. No external resolution of the uniform exponent bound was located. This is bounded prior-art clearance, not a global novelty guarantee. The other §5 questions are not asserted solved here.

## Independent smaller explicit construction

Let A=(172196026242, 413631127050, 685515388578, 977016172360), M=3530409442560. For every integer t≥0 set a_i=A_i+tM and

    n=2+sum_i 2^(a_i).

The four positive exponents start above 2 and are separated by at least 3. Every odd k with 1<k<n−1 and at most two binary borrows in subtracting k−1 from n−1 must have

    k=1+sum_i c_i 2^(a_i−2),    c_i∈{0,1,2,3,4},
    sum_i cost(c_i)≤2,
    cost(0)=cost(4)=0, cost(2)=1, cost(1)=cost(3)=2.

Reason: the units bit of n−1 is 1, while that of k−1 is 0. Split the remaining digits into successive blocks of at least two zeros ending in one. A borrow exiting a nonfinal block persists across the first two zeros of the next, costing at least three. A borrow exiting the final block is impossible because k−1≤n−1. Thus all block boundaries reset. Within each block, a 1 in the subtrahend more than two places before the terminal 1 would incur at least three consecutive borrows. Consequently only the last three digit positions can contribute, and their possibilities are exactly 000,001,010,011,100 in most-significant-first notation with costs 0,2,1,2,0. This proves completeness and costs, without enumerating any enormous n. Exclude all-zero and all-four vectors because they yield k=1 or n−1. There are 134 remaining vectors: 14 cost zero, 32 cost one, 88 cost two.

Here are thirteen pairs (m,d), each with m>1 odd, d|M and 2^d≡1 mod m:

    (3,2), (5,4), (7,3), (23,11), (11,10), (47,23),
    (577,144), (641,64), (53,52), (103,51), (5569,464),
    (487,243), (10753,1792).

For each row put x_i=2^(A_i mod d) mod m. The modular conditions are (2+sum x_i) mod m=0 for every row, and for every one of the 134 nontrivial patterns at least one row has (4+sum c_i x_i) mod m=0. The periods permit the same congruences for all t. Therefore m divides n and 4k; oddness gives m|k, excluding coprimality. No primality testing is needed. A simple greedy search selected rows maximizing uncovered complementary-pattern coverage per additional period bit, lifting compatible exponent residues by CRT. The proof does not rely on search completeness or optimality. The independent certificate is over 13 rows, not 67, and a 13-digit period, not 193. No claim is made that this cover is globally smallest.

By Kummer and k*C(n,k)=n*C(n−1,k−1), for any coprime interior k, v_2(n)=1 and k is odd, so v_2(C(n,k))≥4. This also follows directly by counting the one unavoidable borrow of subtracting an odd k from even n plus the predecessor-row borrow count. The central band lies within the interior 1<k<n−1 since n≡2 mod4 is not a prime power (n>2) and b≥1.

For exact attainment choose k*=(n−2^(a_1))/2. It is odd and gcd(n,k*) divides 2^(a_1), hence equals 1. Its predecessor digits have c=(0,2,2,2), exactly three borrows. Let X=2^(a_4), S=sum_{i<4}2^(a_i). Separation gives S≤X(1/8+1/64+1/512)<X/6 and X≥4096. P≥X, so b≤S+2<X/2; X/2≤k*<X (because S+2<X). Thus k* lies strictly in the band and proves v_2(gcd B_1(n))=4 for every t, not merely a lower bound. This is a compact independent instance of A111's exact-attainment mechanism.

Finally n/X> C=1+sum_{i<4} 2^(A_i−A_4)>1 and n<2X. The sequence of fractional parts of (A_4+tM) log_3 2 is dense, including each tail, because M log_3 2 is irrational (otherwise nontrivial powers of 2 and 3 equal). Choose 0<ε<min(1,log_3 C). Infinitely many t have fractional part in (1−ε,1), and 3^ceil(log_3 X) lies strictly between X and CX<n. Hence P>X and, since n<2X, the distinguished base p is odd. At those arbitrarily large t, v_2(np)=1, and δ_2(n)=3 exactly. This proves the literal negative answer. No assertion about exact full gcd or other primes follows from this compact construction.

## Semantic Lean evidence

[ChungCounter3.lean.gz](../sims/ChungCounter3.lean.gz) compressed Git blob 0a4bdd89bae6fab67742fb42bf237ba49b278ccf, decompressed Git blob c3a677e681586f2d7fd1ac8e94db285c03b4490f.

    gzip -dc sims/ChungCounter3.lean.gz > /tmp/ChungCounter3.lean
    lean --error=hasSorry -DwarningAsError=true /tmp/ChungCounter3.lean

Strict local Lean 4.36.0-rc2 PASS; 29 printed theorem declarations depend only on subsets of propext, Classical.choice, Quot.sound. All finite cover checks use ordinary kernel decide. The key theorem `ChungCounter3.no_small_borrows` states for every shift t and actual natural interior index v coprime to the explicit n(t), at least three outgoing borrows occur in the width-padded binary subtraction of v−1 from n−1. `ChungBorrow3.classify4` is generic for all four ordered exponents with gaps≥3; `blocks_low` is an arbitrary-length block decomposition, `digits_value` and `digits_unique` establish actual numeric representation, `scan_final` proves final borrow iff numerical underflow, and `ChungCover3.lift_row` proves periodic congruence/divisibility for arbitrary t. `n_mod4` checks the valuation-one residue. The finite certificate is not a sample over n. Kummer, the exact attaining witness, strict central-band inequalities and irrational rotation are proved/used in the prose above rather than claimed as formalized. This provides a complete mathematical counterfamily plus substantial kernel verification of its difficult discrete core.

The prior A56 proof uses the same reset argument and 67 modular rows; every original row is valid by independent BigInt audit. Its separate admissible witness k=n/2−2 is odd coprime because gcd(n,k)=gcd(4,k)=1; the same bounds make it strictly central. The original source result is already internally verified by A111 and A100; preserve that status and the no-overlap accounting. The new compact family and semantic theorem are a companion independent proof, not another original count.
