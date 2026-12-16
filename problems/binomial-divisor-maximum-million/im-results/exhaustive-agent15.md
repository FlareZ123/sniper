# Exact maximum of the divisor count of binomial coefficients, top at most one million

**Theorem (computer-assisted, complete candidate).** Among integers (1\le k<n\le10^6), the maximum of (\tau\binom nk) is (2^{53430}3^{54}5^4), attained exactly at ((999973,499979)) and its symmetric counterpart ((999973,499994)).

The supplied C++17 certificate covers all 250,000,000,000 symmetry-reduced pairs by disjoint recursively split integer boxes. It uses no floating-point arithmetic. The independent Python verifier checks the integer log brackets and the exact prime-exponent factorization. The run leaves exactly one point unpruned.

## 1. Exact valuation and score bounds

Set (a=k,b=n-k), so the domain is (1\le a\le b, a+b\le N=10^6). Legendre's formula gives
[
e_p=\sum_{j\ge1}\left(\left\lfloor\frac{a+b}{p^j}\right\rfloor-\left\lfloor\frac a{p^j}\right\rfloor-\left\lfloor\frac b{p^j}\right\rfloor\right).
]
Each summand is 0 or 1 (the carry in adding the two remainders modulo (p^j)). In particular (0\le e_p\le19), and for (p>1000) the exponent is 0 or 1. The divisor count is (\prod_p(e_p+1)).

Put (Q=4096). Integer tables LO[e], HI[e] are defined by (2^{\mathrm{LO}[e]}\le(e+1)^Q\le2^{\mathrm{HI}[e]}), with LO the largest possible integer and HI the smallest. All 20 inequalities are independently checked by exact Python integer exponentiation; no transcendental evaluation is used. Therefore the sum of lower brackets bounds (Q\log_2\tau) below; the sum of upper brackets bounds it above. For exponent 0 or 1 these bounds coincide. The candidate point's exact lower score is 219237888. Any box whose upper score is strictly smaller is safely excluded, even if an upper score coincides with the true score of a point. Strict inequality is essential; all other boxes are subdivided or retained as singleton leaves.

## 2. Bound for a rectangular box

Let (a\in[A_0,A_1]), (b\in[B_0,B_1]), and (C=\min(N,A_1+B_1)). For any prime power (q\le C), a carry requires
[
\lfloor C/q\rfloor\ge\lfloor A_0/q\rfloor+\lfloor B_0/q\rfloor+1.
]
Also the maximum possible remainder of (a\bmod q) is (A_1\bmod q) if the floors of (A_0/q,A_1/q) agree, and at most (q-1) otherwise. Similarly for (b). If the sum of these remainder bounds is below (q), a carry is impossible. Counting powers meeting both necessary conditions gives a safe upper bound on (e_p); applying the nondecreasing HI table gives the bound on its score contribution. For cheap preliminary bounds, counting all powers (p^j\le N) is also safe.

For primes (p>T\ge1000), only the first carry is possible. The necessary floor inequality alone gives the bound 0 or 1. Rather than examining each prime, split the integer interval ([T+1,C]) into consecutive intervals on which both (u=\lfloor A_0/p\rfloor) and (v=\lfloor B_0/p\rfloor) are constant. If the current left endpoint is (l), the right endpoint is the minimum of (C,\lfloor A_0/u\rfloor) when (u>0), and (\lfloor B_0/v\rfloor) when (v>0). Within such an interval the condition is simply (p\le\lfloor C/(u+v+1)\rfloor). Count primes in its initial qualifying subinterval by an exact Eratosthenes prime-count prefix table. Sum the counts, multiply by (Q), and add the small-prime upper bound. This is safe because every actual nonzero large-prime exponent satisfies the necessary condition. On a singleton box the condition is equivalent to a carry and the count is exact.

The staged cutoffs are 50000, 10000, 3000 (global small-prime bounds) and 1000 (box-specific power bounds). Any one stage can prune the box, so the staging changes only running time.

## 3. Exhaustiveness

Start with ([1,\lfloor N/2\rfloor]\times[1,N-1]). Normalize each box by tightening upper limits with (a\le b\), (a+b\le N), and raising the lower limit of (b) to at least the lower limit of (a). These operations discard only inadmissible points. Discard empty boxes. If not pruned, split the longer side at its integer midpoint into disjoint halves (ties split the (a)-side). Terminate at singletons. This is a finite exhaustive partition of the domain. The certificate counts the admissible points in each pruned box by summing
[
\max(0,\min(B_1,N-a)-\max(B_0,a)+1)
]
over (a\in[A_0,A_1]). Splitting at (B_0) and (N-B_1) reduces this to four arithmetic progressions; the positive part is handled by truncating the upper endpoint. Summed box counts plus retained singleton count equal (\lfloor N/2\rfloor\lceil N/2\rceil=250000000000).

The deterministic run has 285723 nonempty normalized nodes. The four stages exclude respectively 234253136719, 12761528227, 1520966299 and 1464368754 admissible pairs. Their sum is 249999999999. The sole retained singleton is (a=499979,b=499994); every other point is excluded by a strict integer bracket bound relative to this point's lower score. This proves unique maximality in the symmetry-reduced domain. No large-integer comparison of competing leaves is needed.

## 4. Exact value and calibration

Independent Legendre enumeration for the retained point gives exponent histogram
[
1:53422,\quad 2:52,\quad 3:2,\quad4:2,\quad5:2,\quad9:2.
]
It follows that the exact maximum is (2^{53422}3^{52}4^2 5^2 6^2 10^2=2^{53430}3^{54}5^4). It has 16113 decimal digits, SHA-256 eb871647369adda8a099759f9b395fb12583cba0e5a9081767bed7f1c2454893 (decimal digits, no newline). The sorted factor certificate, one p^e per LF-terminated line, has 53482 lines and SHA-256 2343ebd1f84e4627e76d919a907a17fa497a9ad2e8aed2c8ade0923ab842edd7. The verifier regenerates both exact objects, optionally writes them, and checks their hashes. The ratio to TheoremDB's recorded cutoff-scale lower bound is 12800/9477.

As a calibration, the identical algorithm at (N=20000) with the previously reported point (19971,9949) retains exactly that singleton among 100000000 pairs (36387 nodes).

## 5. Reproduction

From sims/:

```sh
python3 verify.py --write
g++ -O3 -std=c++17 certify.cpp -o certify
./certify
./certify 20000 19971 9949
```

Compare the default output with replay.txt. Runtime about five seconds locally; memory O(N) for the sieve and prefix count. The FNV-1a checksum records pruned boxes and their integer upper scores in traversal order; it is a reproducibility check, not a substitute for re-executing the exhaustive proof. The result is a complete candidate pending independent reviews and source-priority assessment.
