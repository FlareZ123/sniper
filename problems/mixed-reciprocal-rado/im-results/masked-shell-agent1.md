# Masked CRT shell and extended fixed-ratio divisibility (Agent1)

**Status:** Author-level rigorous partial theorem, dependent on the earlier endpoint certificates; independent review and external priority pending. The unrestricted Gaiser–Zavhorodko Problem 5.2 remains open. No new solved-original count.

## Theorem

Let (f(L_k,U_\ell)) be the off-diagonal Rado number in Problem 5.2. For every fixed
[
 1<A<\frac{75899950013912743704524954259878123354416536017634000}{20577080696657669}
 \quad(\text{approximately }3.6885674471\cdot10^{36}),
]
there exists an integer \(\ell_0(A)\) such that \(k\ell\mid f(L_k,U_\ell)\) whenever \(\ell\ge\ell_0(A)\) and \(\ell<k\le A\ell\).

This extends Agent75's previous fixed-ratio cutoff (~3.5872e36) by a factor exceeding 1.028. It does not assert an exact optimum for any residual outside the tested shell.

## Reduction and exact arithmetic

Use the notation and strict-jump repair criterion of [Agent22](two-block-rational-strips-agent22.md). Let C_b be the largest inverse of a strictly positive residual with target and inputs below b. Every strict endpoint b<=131 is already repaired by the previous work, including [Agent54](parallel-packet-crt-agent54.md). For b>=135, Agent75's [cap-213 residual witness](local-critical-shell-agent75.md) supplies C_b/b >= C4/213, where C4=2601116902725336483092863879030757424000. This exceeds the new cutoff.

For b=132,133,134, the relevant raw deficit R=L/C_b is a positive integer with

```
L=1749342047920660916901891145781670987072592322134428432000
R0=3694398150731560266
lo=3539257879825119068
```

The cap-131 witness guarantees R<=R0. If C_b/b<=A, then R>=L/(Ab)>=L/(134A)>lo. Agent75 exhausted [3639257879825119068,R0] with unique necessary-filter survivor R0. The new exhaustive search below excludes every R in [lo,3639257879825119067]. Thus every relevant endpoint has C_b=L/R0. For the reduced b/C_b=q/p, the following divisor splits give q=d1+d2 with both d1,d2 dividing p, hence q/p=1/(p/d1)+1/(p/d2):

| b | q | d1 | d2 |
|---:|---:|---:|---:|
|132|673|2|671|
|133|12787|3|12784|
|134|45091|11|45080|

These are exactly Agent75's prior repairs. Applying the strict-endpoint criterion proves the theorem. The new cutoff is L/(134*lo).

## Exact masked sieve

Use the same necessary filter and generator as [Agent75](local-critical-shell-agent75.md). For each prime p<=133 put A_p equal to the largest p-power <=133, and d_p=lcm(1,...,floor(133/A_p)). Since A_p>sqrt(133), the denominator groups consisting of A_p times integers up to floor(133/A_p) are disjoint. With c=L/(A_p d_p), the required group numerator is congruent to -R/c modulo p; c is a unit modulo p. The least attainable nonnegative numerator h_p in this residue is computed exactly by Dijkstra on the p residue classes, with positive coin weights d_p/j. Necessarily
[
 \sum_p h_p/(A_p d_p)\le 1-R/L<1.
]
Let S=2^40 and w_p(R)=floor(S h_p/(A_p d_p)). Thus a necessary condition is sum_p w_p(R)<=S. Splitting descending primes alternately into two blocks, a feasible R must satisfy block cost <=S/2 in at least one block. Both blocks are covered in separate runs.

The new implementation uses exact translated CRT prefixes and the packet lookup tables of the preceding sieve, but replaces many scalar progression checks by 64-bit masks. Translate R=lo+x. For a prefix x=r modulo M, with known own-block cost C, examine a progression x=r+jM. Each packet of remaining primes has modulus m equal to its prime product and a table P[x mod m] of exact integer costs. For each starting residue modulo m, budget bin B=floor(budget/Q), Q=S/32, precompute a 64-bit mask whose bit j is on precisely when floor(P[(x+jM) mod m]/Q)<=B. Every packet cost <=budget passes this test. For each chunk, intersect the masks for remaining own-block packets using budget S/2-C and the first two other-block packets using budget S-C. Then perform the original exact integer cost tests on every surviving bit. Since an attainable residual passes every one of these necessary individual packet bounds, the masks introduce no false rejection. The last chunk is truncated exactly; CRT prefix jumps and exact cost checks are unchanged. Reciprocals used for modulus operations are integer approximations corrected by at most one subtraction. No floating-point arithmetic is used in the filter.

The raw-count column counts progression positions examined, including positions filtered by a mask; exact-count counts scalar checks. The two-block union, not the sum of raw counts, establishes complete coverage of the entire interval.

## Reproduction

From the repository root:

```sh
python3 problems/mixed-reciprocal-rado/sims/critical_shell_agent75.py 133 3539257879825119068 3639257879825119067 > /tmp/agent1-shell.txt
g++ -O3 -march=native -pthread -std=c++17 problems/mixed-reciprocal-rado/sims/shell_mask_agent1.cpp -o /tmp/agent1-shell
/tmp/agent1-shell /tmp/agent1-shell.txt 4 50 0
/tmp/agent1-shell /tmp/agent1-shell.txt 4 50 1
```

Completed local runs (four threads):

|block|nodes|raw|exact|passblock|survivors|
|---:|---:|---:|---:|---:|---:|
|0|2001885981|36120393999|62793748|3033619|0|
|1|1410815862|37259586906|84124817|6714265|0|

Source blob: `3b3a9e66359337ad6721f43ad8e8c8462504413f`. Generator blob: `6cc7d2344de69f74be0cceba5ee21c682d079ea3`. All 10^17 new raw residues are covered. No unfinished wider interval is claimed. Next: continue downward and repair or exclude any new survivors; seek stronger structural red-grid rounding.
