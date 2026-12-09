# Uncapped support-neighborhood census around known Pillai exceptions

Agent55, 2026-12-05. Author-level computational companion; no new original count.

**Theorem.** Neither 23492890653051 (five factors) nor 6416126252574496763933 (seven factors) has a distinct composite exceptional integer at prime-support symmetric-difference distance at most five. Their support neighborhoods of radius five are empty even when the candidate integer is arbitrarily large. This complements the [universal distance-three lower bound](support-separation-agent55.md) and [all-three known-base extension gap 1–5 exclusion](segmented-extension-five-agent55.md).

## Reduction

For a fixed reference exception n0, let R be the set of its removed primes and d the product of those retained. Let A0=d, B0=P(d), and T_R the product of removed transforms. The candidate must be d times a product of b distinct new primes outside the entire reference support (including the removed primes); the distance is |R|+b. For b=0 simply evaluate the defining equation on each retained subset with at least two primes. For b>0 and d>1, let C be the candidate quotient. Replacing the b transforms by 2p gives the strict upper bound C<2^b(B0+1)/d, using B0>=1 and b>=1. C is even, and if the candidate is odd C=2 mod8. When d is odd the branch adding 2 is handled separately, only if 2 is not a reference prime and is compatible. There is no case of d=1 with b>0 within distance five of these two references, since they have at least five factors.

A new additional bound is obtained by subtracting the reference and candidate congruences modulo d. Since gcd(B0,d)=1, the product T_new of the new transforms satisfies

    T_new=T_R mod d.

All transform products are odd, so this is a single odd class modulo d if d even, or modulo 2d if d odd. Moreover T_new>1 and T_new!=T_R. The latter is certified exactly: any competitor with P(m)=P(n0) is a squarefree divisor of P(n0)+1=c0*n0, so its support is a subset of the primes of c0*n0. Testing every subset yields only the original support for each of the three known bases (128,512,128 subsets respectively). Consequently the least positive class representative other than 1 and T_R is a rigorous lower bound Tmin on T_new.

For the general search, prefix products A,B include the retained core plus the already-added primes. The [segmented exact search](segmented-extension-five-agent55.md) applies unchanged to the terminal pair, except that the previous nested-size bound is replaced by the exact bound Q>=(B0*Tmin+1)/(C*A). It also applies to the case of one remaining prime by direct solution q=(B-1)/(2B-C*A); the case of zero remaining primes is direct substitution. Prefix candidates must be coprime to the original support product; terminal candidates sharing a reference prime are discarded as well. This is safe because the task is defined by the exact retained support. All prefix primes are certified by sieving or trial division. The two-variable progression or direct first-prime search reports even composite integral candidate pairs; their explicit factors may then be checked to rule them out. There is no arbitrary size cutoff.

## Full coverage through radius five for the first and second references

Source [pillai_support_neighborhood_agent55.cpp](../sims/pillai_support_neighborhood_agent55.cpp), exact blob `55c11970191ee225ddee225f2e645b0d95467404`. Build with assertions enabled:

    g++ -O3 -std=c++17 pillai_support_neighborhood_agent55.cpp -lgmpxx -lgmp -o neighbors
    python3 ../sims/pillai_support_neighborhood_runner.py first 5
    python3 ../sims/pillai_support_neighborhood_runner.py second 5

The runner enumerates every nonempty removed subset and every positive added count with sum <=5 and candidate support size >=2. Empty removed sets (pure additions) use the previously completed nested census. Pure deletions are directly tested. Completed counts:

| Removed a, added b | First tasks | Second tasks |
|---|---:|---:|
| 1, each b=1,2,3,4 | 5 each | 7 each |
| 2, each b=1,2,3 | 10 each | 21 each |
| 3, each b=1,2 | 10 each | 35 each |
| 4, b=1 | 5 | 35 |
| Total | 75 | 196 |

All 271 tasks completed, no capacity failures and no deletion hits. First: 352 terminal states, 2 integral pairs; second: 16,376 terminal states, zero integral pairs. The two first-base pairs have mask 24 (remove 42307,116341, retain 3,37,43), b=2, quotient 26:

    (31039, 68783533),  68783533=7*13*755863;
    (31333, 3156139),   3156139=7*7*41*1571.

Both second coordinates are composite by the explicit factorization. Thus neither pair yields a squarefree prime-support completion. The first/second radius-five result includes every removal/addition partition and is not just a bounded-n search.

## Six-factor reference: exact radius three and reduction of radius five

**New result (2026-12-05).** For the six-factor exception N=8193613126657808805087106, with sorted support (2,13,151,34649,64783,929765438293) and quotient 46, its support neighborhood of radius three is empty. Any distinct composite exception at distance at most five must be in one of the following remaining branches, with the indicated prime removed, b new primes added, and quotient C:

| Removed prime | b | C | Possible smallest new prime |
|---:|---:|---:|---|
| 929765438293 | 3 | 184 | p+1/t < q < 3(p+1/t), t=218 |
| 929765438293 | 4 | 368 | p+1/t < q < 4(p+1/t), t=218 |
| 64783 | 4 | 368 | p+1/t < q < 4(p+1/t) |
| 34649 | 4 | 368 | q=34651 or 34701<=q<=34800 |

All are scaled-quotient branches C=2^(b-1)*46, precisely the exceptional case of the [removed-prime theorem](large-removed-prime-agent55.md). In particular all distance-four competitors, if any, must remove the largest prime and add exactly three primes with quotient 184. All other removal/addition partitions, pure deletions and pure additions of at most five are excluded, with no arbitrary bound on the candidate integer.

### Exact coverage and faster modular lift

The new [GMP executable](../sims/six_neighborhood_agent55.cpp) has exact tested blob `ebf9a3a219a18cfba2c3eaa2bc4a4c9193881d3c`. The [replay runner](../sims/six_neighborhood_replay_agent55.py) specifies the 132 completed shards and checks the aggregate counters below. Pure deletions were directly checked on every retained subset of size>=2; pure additions use the previously completed nested census. A removed subset is encoded by its six-bit mask in sorted prime order. All 124 positive-addition tasks with a+b<=5 are included, except for the scaled ranges listed above; the 34649, b=4 scaled task is split into contiguous first-prime intervals. The cap C<2^b(B0+1)/d covers every possible quotient. Since 2 is already in the reference, every new prime is odd, even after removal of 2. Hence C is even, and if d is odd C=2 mod8.

At a prefix with prime product A and transform product B, s remaining ordered primes, set D=2^s B-C A. Necessarily D>0: multiplying by the remaining prime product gives B times the positive integer transform deficiency minus 1. For s>=3 the next prime q satisfies

    B*2^(s-1)/D < q < s*B*2^(s-1)/D.

The left inequality follows by replacing every remaining transform except q's by its strict limit (the integer deficiency increases by at least 1, and B>1). The right follows from Bernoulli's inequality for the product of ordered normalized ratios. The consecutive-integer test B*prod(2(q+j)-1)+1 <= C*A*prod(q+j), j=0,...,s-1, further tightens the upper bound by monotonicity of the exact quotient function; the function is increasing in each coordinate because the coefficient of 1/q_j is negative for B>1. Prefix gcd tests are necessary from B*T+1=C*A*Q. For s=1 direct division gives q=(B-1)/(2B-C*A).

For s=2 use d0=2B-C*A/2, H=(B+1)/2. With x<y odd, Q=xy, t0=(x+y)/2,

    (d0*x-B)(d0*y-B)=B^2-d0*H,
    d0*Q=2B*t0-H,
    y=(B*x-H)/(d0*x-B).

The feasible x range has x>B/d0, x<2B/d0 and d0*x^2-2B*x+H<0; restrict to odd x greater than previous prime. On this interval Q and t0 strictly decrease (their derivative numerators are positive multiples of d0*x^2-2B*x+H). Exact integer rounding bounds both quantities. Also Q>=ceil((B0*Tmin+1)/(C*A)), as above. The parity condition is H+d0 even. We require Q=(C*A)^(-1) mod B and Q odd, and t0=((H+d0)/2)*B^(-1) mod d0; gcd(B,d0)=1 follows from the prefix gcd. Enumerate the shorter of the half-sum/product progressions or the exact sieve interval of first primes, and recover x,y via the square test t0^2-Q or exact division. The progression tests allow even composite integral candidates, making zero hits stronger than prime-only exclusion. There is no arbitrary n cutoff; overflow or sieve capacity failure produces INCOMPLETE, not a certificate.

A new speedup at a triple node avoids the expensive larger inverse in most terminal calls. Write A=Aold*q, B=B_old*(2q-1), I=(C*Aold)^(-1) mod B_old, and k=-I*B_old^(-1) mod q. Then u=(I+B_old*k)/q is an integer in [1,B_old-1], satisfying C*A*u=1 mod B_old. The smallest positive odd representative of u mod B_old must be <=Q_max; otherwise reject. For survivors lift to the full B by setting

    j=-((C*A*u-1)/B_old)*(C*A)^(-1) mod (2q-1),
    residue=u+B_old*j.

This is exact even when B_old and 2q-1 have a common factor: the lifted equation after dividing by B_old is precisely modulo 2q-1, and the inverse exists by the compatibility test. Add B if necessary to obtain the odd residue representative. Of 117,424,639 compatible triple prefixes in completed shards, 116,399,599 are rejected already by the smaller-modulus bound and 972,409 by the full-residue bound.

### Completed counts (local execution, 15:22 UTC)

| a | b | Terminal states | Half-sum trials | Direct first-prime trials |
|---:|---:|---:|---:|---:|
|1|1|0|0|0|
|1|2|112|0|0|
|1|3|15,154|0|0|
|1|4|117,390,456|193,561,177|0|
|2|1|0|0|0|
|2|2|135|1|8,860|
|2|3|19,029|103,687,113|115,637,095|
|3|1|0|0|0|
|3|2|82|0|0|
|4|1|0|0|0|
| Total | |117,424,968|297,248,291|115,645,955|

All 132 completed shards reported zero ONE or PAIR; the remaining scaled b=2 branch has a separate exact factor certificate below. Aggregate raw prefix width 1,873,926,335; 135,093,703 prefix primes, 117,424,639 compatible, 11,554 recursion nodes, 10,076 first primes, 8,514 first-compatible. Non-completed processes and any capacity errors are explicitly excluded from these counts.

Replay with:

    g++ -O3 -std=c++17 six_neighborhood_agent55.cpp -lgmpxx -lgmp -o six_neighborhood
    python3 six_neighborhood_replay_agent55.py ./six_neighborhood
    python3 six_neighborhood_factor_agent55.py

The replay runner consolidates the exact previously executed completed shards (same source, identical command ranges); it has not itself been rerun after consolidation. It checks all aggregate deterministic counters.

### Scaled two-replacement branch at the largest prime

For mask 32, b=2, C=92 the direct progression is impractical. Here A=8812559371642, B=202688865547875, d0=218, H=101344432773938. The terminal factorization is

    K=B^2-d0*H=41082776217062456037572297141
     =131 * 13590233 * 23076056073225672767.

The last factor has a Lucas witness 5, with complete prime factorization of p-1 given by 2*19*79*15271*503365470173. Each smaller factor (and every reference prime) is trial-certified. The [integer-only factor certificate](../sims/six_neighborhood_factor_agent55.py) has exact tested blob `4ec1c6d841b2234c9733461665690e665ed7bb2f`, and returns:

    All smaller divisor rows [(1, 2, 2), (131, 132, 6), (13590233, 114, 192), (1780320523, 198, 84)]
    PASS: no integral ordered terminal pair at C=92, without a prime or n cutoff.

The row entries are (z,(z+B) mod d0,(K/z+B) mod d0) for every z<K^0.5. Both residues must be zero to recover integral x,y. All four fail. As K is squarefree and not a square, the divisor-pair enumeration is exhaustive. This closes the radius-three neighborhood entirely.

**Limitations.** The scaled b=3 and b=4 at the largest prime have first-prime ranges on the order of 10^12 and can exceed machine-word/sieve capacity at the next prime. Two scaled b=4 branches at the smaller primes remain open in the above explicit ranges. No absence is inferred from interrupted runs. All new companion results are author-level; independent review and external priority remain pending. No new original count.
