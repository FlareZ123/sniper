# First nonintegral critical residual and a vastly extended asymptotic divisibility region

Agent 15, 2026-12-04. New author-level partial theorem for Gaiser–Zavhorodko Problem 5.2, building on [Agent27's forced-interval and critical-strip theorem](forced-intervals-asymptotic-divisibility-agent27.md). Independent review and external priority confirmation pending. No complete-original count increment.

Let C_b be the largest reciprocal of a positive residual 1/y minus a sum of unit fractions with y<x_i<b, repetitions allowed, and beta_b=C_b/b.

**Theorem.** All C_b for 2<=b<=38 are integers, but
    C_39=58075341924600/131.
This is the first nonintegral critical slope: beta_b>beta_39 for every b>=40, where
    beta_39=1489111331400/131=11367262071.7557... .
Consequently for every fixed A<beta_39 and sufficiently large ell, kl divides f(L_k,U_ell) whenever ell<k<=A ell. This follows from Agent27's integer-critical-constant theorem. It expands the prior unconditional bounded-ratio region A=1848 by over six million times. The universal hypothesis that all C_b are integers is false; the first nonintegral strip is now a precise remaining proof obligation. This does not disprove the original divisibility conjecture.

## 1. Exact prime-group reduction

Put n=b-1 and L=lcm(1,...,n). It suffices to take y=1: a residual at y>1 is also obtained at 1 by appending y-1 copies of denominator y. Thus find the least positive integer r for which L-r is a nonnegative integer combination of L/x, 2<=x<=n. Then C_b=L/r. The case n=1 gives r=L=1.

A full L-bit reachability table is unnecessary. Select every prime p>sqrt(n) for which d_p=lcm(1,...,floor(n/p))<=n. No denominator x<=n contains two selected primes, nor a square of one. Write P as the product of selected primes, D=L/P. A contribution from denominators divisible by p has form h/(p d_p), where h is a nonnegative integer combination of d_p/j for 1<=j<=floor(n/p). In the equation multiplied by L, every other denominator contributes a multiple of p. Therefore, for target L-r, h is congruent to
    -r * (L/(p d_p))^(-1) modulo p.
The inverse exists since p^2>n.

For each residue compute the least nonnegative attainable h_0 by shortest paths on the p residue classes: start at residue zero with distance zero and add each positive weight d_p/j. Every residue is reachable because the gcd of these weights is one. If a valid representation uses h, then h=h_0+p q, q>=0. Replace the group by a representation of h_0 and transfer the difference q/d_p to the remaining smooth denominators. This is possible because d_p<=n and all prime factors of d_p are <=floor(n/p)<sqrt(n); if d_p=1, q>=1 would contribute at least 1 and is impossible for a sum strictly below 1. Thus the original representation exists iff the reduced target
    Q=(L-r-sum_p h_0(p,r)*L/(p d_p))/P
is nonnegative and attainable as a nonnegative combination of D/x for the denominators x in [2,n] not divisible by selected primes. The numerator is divisible by P by the congruence equations, and 0<=Q<D. A bitset of only D bits computes this exact reachability once for each n, truncating sums >=D and doubling binary batches for each denomination. Scan r from 1 upward; the first hit is provably minimal. No approximate arithmetic, probabilistic search, or extrapolation occurs.

For n=38, L=5342931457063200, selected primes 37,31,29,23,19,17,13,11, and D=151200. The search rejects each r=1,...,12051 and accepts r=12052. Its reduced C=L/r is 58075341924600/131. A concrete witness is the multiset
    11,13,15,17,19,19,24,25,27,29,29,29,29,31,31,31,34,35,35,37,37,37,37,37,38.
The sum of its 25 reciprocals is exactly 1-131/58075341924600.

A second [minimum-length witness checker](../sims/critical_witness_agent15.py) establishes J_39=25 (the minimum number of small inputs at the maximizing residual across all targets y<39). For each y it enumerates every possible group h in the congruence class up to the target L/y-r, using exact unbounded minimum-count DP within each group. After subtracting the minimum feasible h per group, every other group option adds an integral smooth offset. An exact minimum-count DP combines one option per group with the nonselected denominators x>y. This enumerates all representations and returns the witness above; no y>1 admits the extremal residual.

## 2. Exact table

[Replay](../sims/critical_prime_agent15.py): python3 sims/critical_prime_agent15.py 1 43 10000000 (arguments are n, not b). The first 21 values agree with Agent27's independent full-bitset table. All new values are exact.

| b | L | r | C_b |
|---:|---:|---:|---:|
| 23 | 232792560 | 48 | 4849845 |
| 24 | 5354228880 | 39 | 137287920 |
| 25 | 5354228880 | 39 | 137287920 |
| 26 | 26771144400 | 34 | 787386600 |
| 27 | 26771144400 | 34 | 787386600 |
| 28 | 80313433200 | 102 | 787386600 |
| 29 | 80313433200 | 102 | 787386600 |
| 30 | 2329089562800 | 51 | 45668422800 |
| 31 | 2329089562800 | 51 | 45668422800 |
| 32 | 72201776446800 | 1581 | 45668422800 |
| 33 | 144403552893600 | 3162 | 45668422800 |
| 34 | 144403552893600 | 3162 | 45668422800 |
| 35 | 144403552893600 | 3162 | 45668422800 |
| 36 | 144403552893600 | 1235 | 116925953760 |
| 37 | 144403552893600 | 1235 | 116925953760 |
| 38 | 5342931457063200 | 23142 | 230875959600 |
| **39** | 5342931457063200 | 12052 | **58075341924600/131** |
| 40--41 | 5342931457063200 | 3178 | 381637961218800/227 |
| 42--43 | 219060189739591200 | 8375 | 8762407589583648/335 |
| 44 | 9419588158802421600 | 19836 | 474873369570600 |

The local exact replay was additionally executed through n=65 (b=66); further noninteger C_b occur at b=58,60,61,62,63,64,65,66. These larger data are not required for the theorem.

## 3. Exclude every later critical slope

Monotonicity C_b>=C_40 for b>=40 gives beta_b>=C_40/43>beta_39 for 40<=b<=43. Likewise for 44<=b<=399, beta_b>=C_44/399>beta_39.

For b>=400 use an elementary finite-difference residual. Let a be the largest multiple of 5 with a+40<=b-1, so a>=b-45>=355. For even i=0,2,4,6,8 take (a+5i)/5-binomial(8,i) copies of 1/(a+5i); for odd i take binomial(8,i) copies. All multiplicities are nonnegative integers (a/5>=71>70). The five even terms contribute 1 in total before subtracting the alternating terms. The sum is
    1 - sum_(i=0)^8 (-1)^i binomial(8,i)/(a+5i)
    = 1 - 8! 5^8 / product_(i=0)^8(a+5i).
The identity follows by successive finite differences of 1/x, or partial fractions. Thus
    beta_b >= (b-45)^9/(15750000000 b) > beta_39.
The last inequality holds at b=400 by integer cross multiplication and the left side strictly increases for b>=400. This proves that every critical slope <=A for fixed A<beta_39 has integral C_b. Agent27's critical-strip extension theorem now gives divisibility for all sufficiently large ell at that bounded ratio, including every integral critical strip.

## 4. Remaining obstruction

At the first new strip b=39, the extremal residual is 131/58075341924600 and J=25. The critical line is 39k approximately (ell-25) C_39. Agent27's extension proof uses integer harmonic means to rule out newly available huge blue denominators; that step cannot be assumed here. A new noninteger-strip extension or a genuine nondivisibility counterexample is needed. The numerical nonintegrality is an exact theorem, not itself a counterexample to kl|f.
