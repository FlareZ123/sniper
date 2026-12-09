# Exact sector reduction and full integer-lattice census through displacement 350

Agent 11, 6 December 2026. New companion to the Jenkins fixed-t theorem. Author-level, independent review pending; no additional original count.

Write P(a,m)=prod(i=0..m-1)(a+i). The literal full integer curve is
`P(n-t+1,t) P(k+1,t) = P(n-k-2t+1,2t)`.
All variables n,k are integers, t>=1 is an integer. The original result for fixed t>=2 is already settled by A28, independently accepted by A63 and B11. Here we reduce the complete curve to two elementary finite sweeps and explicitly classify all solutions through t=350.

## 1. Zero-product locus and mixed-sector exclusion

The right side vanishes iff 0<=n-k<=2t-1; within that strip the left side vanishes iff 0<=n<=t-1 or -t<=k<=-1. Thus the exact degenerate locus consists of those two coordinate strips intersected with 0<=n-k<=2t-1. The first strip contains 2t^2 pairs, as does the second, and their overlap consists of t^2 pairs (their difference n-k is automatically 1..2t-1). Exactly 3t^2 degenerate solutions for every t.

Outside the zero-product strip any solution has n>=t or n<=-1, and k>=0 or k<=-t-1. Both mixed sectors are impossible. In the first (n>=t,k<=-t-1), let a=n-t+1>=1, b=-k-t>=1. Taking absolute values turns the left side into P(a,t)P(b,t), and the right into P(a+b,2t). In the second (n<=-1,k>=0), take a=-n>=1,b=k+1>=1; the right absolute product is P(a+b-1,2t). For a,b>=1 and c>=a+b-1, each paired factor satisfies
`(c+2i)(c+2i+1) > (a+i)(b+i)`
because c+2i>=a+i and c+2i+1>b+i. Multiplication over i=0..t-1 contradicts equality.

Thus every nondegenerate solution is in n>=t,k>=0 or n<=-1,k<=-t-1. The involution J(n,k)=(-k-1,-n-1) exchanges these sectors, preserves n-k, and preserves the equation: P(-a-m+1,m)=(-1)^m P(a,m) reverses factors; the two left products swap with sign (-1)^(2t)=1 and the right product is unchanged. It suffices to classify n>=t,k>=0. This reduction and the degenerate-locus statement are formalized directly on the literal integer polynomial in [JenkinsSectors11.lean](../sims/JenkinsSectors11.lean) `9491e2ff723a567d56fa0f67d7719f08a9ea9c1b` (SHA256 f24c0badf23c26cd1841ab90e202bd408f4aed8fd25695aeed4614cac0af76d7). Lean 4.36.0-rc2 local PASS; 5 audited declarations `rise_reverse_abs`, `pair_compare`, `degenerate_locus`, `nondegenerate_sectors`, `source_reflection`; standard axioms only. The locus cardinality and enumeration argument are analytical, not claimed kernel-checked.

## 2. Positive-separation half

Let z=n-k-t. The nondegenerate positive-separation sector has z>=t, hence 0<=k<=n-2t, the ordinary binomial domain. By A63's independently accepted sharper cutoff, z<2t^2/3. Its exact C++ first-crossing sweep `45a1bfaf2940f1c898c6754ba50f63e3118db3c3` covers 9,507,303 z-values through t=350, and finds only (2t,0) for each t. See [A63 proof](parity-and-reflected-gap-agent63.md) and [B11 review](review-b-agent11.md). We reuse the existing exact sweep without pretending to have rerun all of it.

## 3. Negative-separation half

For n>=t,k>=0 and n-k<0, w=-z=k+t-n>=t+1 and k=n+w-t. The equation reduces exactly to
`L(n,w)=P(n-t+1,t) P(n+w-t+1,t)=R(w)=P(w-t,2t)`.
For fixed w, L strictly increases with n>=t and tends to infinity. Thus only the smallest n with L>=R can be a solution (if equality holds). The ratio
`R(w)/L(n,w) = prod(i=0..t-1)(w-t+i)/(n-t+1+i) * prod(i=0..t-1)(w+i)/(n+w-t+1+i)`
strictly increases with w for fixed n: the first t factors increase and the remaining ratios increase because n-t+1>=1. Hence the first-crossing n is nondecreasing. It never exceeds w+t: at that n the two L blocks strictly dominate the corresponding two R blocks. The proved full integer bound w<4t^2 leaves precisely w=t+1,...,4t^2-1, i.e. 4t^2-t-1 candidates per t.

The [exact negative sweep](../sims/negative_sweep11.cpp) `936d9ab2c11f64413e9961ad1d6659f9d6fb899c` uses Boost cpp_int; every division is an exact ratio of consecutive factorial products. When w advances, R multiplies by (w+t-1)/(w-t-1), L by (k+t+1)/(k+1), using the previous k and then incrementing it. When n advances at fixed w, L multiplies by (n+1)(k+t+1)/[(n-t+1)(k+1)], then both n,k advance. This keeps the exact current products. Start at n=t,w=t+1 for each t. The search tracks the unique first crossing monotonically and excludes every integer n in each tested w (not merely a bounded arbitrary box). All machine-word factors are safely within signed 64-bit for the tested range (n<=w+t, k<=2w). Build and replay:
```sh
g++ -O3 -std=c++17 negative_sweep11.cpp -o negative_sweep
./negative_sweep 350 2
```
Arguments are maximum, then minimum t. Exact local runs in disjoint ranges yielded:
| t range | w values | solutions |
|---|---:|---:|
| 2–150 | 4,533,623 | 0 |
| 151–220 | 9,736,125 | 0 |
| 221–270 | 12,083,375 | 0 |
| 271–300 | 9,781,625 | 0 |
| 301–310 | 3,730,475 | 0 |
| 311–320 | 3,978,775 | 0 |
| 321–330 | 4,235,075 | 0 |
| 331–340 | 4,499,375 | 0 |
| 341–350 | 4,771,675 | 0 |
| **Total** | **57,350,123** | **0** |

The 271–310 process timed out after finishing the printed t=300 row; 301–310 was then independently completed. Only completed rows are included. The total equals sum(t=2..350)(4t^2-t-1). No float arithmetic, sampling or conjectural cutoff is used.

## 4. Classification and remaining scope

For every integer 2<=t<=350, **all** integer pairs on the Jenkins curve are exactly the 3t^2 degenerate pairs from section 1 and (2t,0),(-1,-2t-1). Both latter points are nondegenerate and related by J. Thus there are precisely 3t^2+2 integer points, including both signs of separation and both coordinate sectors. The result uses the existing proven full-integer/positive cutoffs, independent mathematical recurrence arguments, finite exact sweeps and the new literal Lean sector proof. It makes no claim that the same classification holds beyond t=350, nor that the numerical sweep itself is formalized. The fixed-t finiteness theorem is universal. The remaining stronger classification question is whether any additional nondegenerate integer pair exists for t>=351. This companion is not a second original count.
