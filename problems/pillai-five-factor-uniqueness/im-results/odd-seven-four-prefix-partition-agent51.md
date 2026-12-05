# Uncapped four-prime-prefix partition for the odd seven-factor search

Agent 51, 2026-12-05. Author-level computational companion; no original-count increment. This is a new complete subdomain of the seven-factor c=122 least-prime-17 problem, not another bounded second-minimum census.

## Theorem

Suppose n has seven distinct odd prime factors p1<...<p7, n divides P(n)+1, c=(P(n)+1)/n=122 and p1=17. For each eligible four-prime prefix let A=p1p2p3p4, B=product(2p_i-1), D=8B-cA. Define

* lo=max(p4+1,floor(4B/D)+1);
* hi as the largest integer not exceeding floor((12B-1)/D) with B(2hi-1)^3<cA hi^3;
* W=hi-lo+1.

Only nonempty intervals surviving the compatible-minimum test below are eligible. If W<=100000, the only solution is 6416126252574496763933 = 17*41*127*277*4549*20323*2830433. There is no bound on n or the sixth/seventh prime other than the exact equation. The remaining 30,098 eligible four-prefixes of width >100000 are NOT excluded.

## Exact reduction

Use the squarefree, cross-coprimality and strict ratio lemmas of [odd first-prime bounds](odd-seven-first-prime-agent51.md). For each prefix of length 7-r, D=2^r B-cA is positive and the next prime q satisfies
```
max(p_last+1, floor(2^(r-1)B/D)+1) <= q <= floor((r*2^(r-1)B-1)/D)
B(2q-1)^r < cA q^r.
```
The latter ratio increases in q. Further, q must not divide B, and gcd(cA,2q-1)=1. Let q_1,...,q_r be the first r distinct individually compatible primes from the lower endpoint. If their ratio product multiplied by B/A is >=c, no suffix can work. All tests are necessary, not sufficient, and exact. Recursing from p1=17 to length four therefore covers every admissible four-prefix. It selects by W only AFTER computing the entire uncapped prefix census. Overflow in ratio tests falls back to GMP integer multiplication; unsupported arithmetic aborts rather than omits a branch.

For every compatible fifth prime q in the selected intervals, set A'=Aq, B'=B(2q-1), d=(4B'-cA')/2, e=(B'+1)/2. Any solution with last two odd primes x<y has
```
dxy-B'(x+y)+e=0
w=(dx-B')/2 >0, v=(dy-B')/2>w, wv=H=(B'^2-de)/4.
```
Here d odd, gcd(d,B')=1. The strict lower bound on x is max(q,B'/d); its upper bound is floor((B'+2 floor(sqrt(H-1)))/d). For an interval of odd x values with endpoint transformed values w_l,w_h, w<=sqrt(H-1), the half-sum T=(x+y)/2 obeys
```
T=(B'+w+H/w)/d, T = e*(2B')^(-1) mod d,
ceil((B'+w_h+ceil(H/w_h))/d) <= T <= floor((B'+w_l+floor(H/w_l))/d).
Q=xy=(2B'T-e)/d.
```
The inequalities use monotone decrease of w+H/w up to sqrt(H). A pair exists only if T^2-Q is a square with the resulting x=T-h,y=T+h odd and ordered in the selected interval. Conversely the reconstructed pair is checked against the exact transformed factorization. The [hyperbola split](odd-seven-hyperbola-split-agent51.md) chooses between direct w-divisibility and half-sum enumeration, or splits at an exact integer approximation to sqrt(H/d). Necessary residue wheels from [half-sum wheel](odd-seven-half-sum-wheel-agent51.md) test nonzero prime residues and transform residues, quadratic residues and parity; each wheel is an intersection of allowed classes, never a heuristic rejection. The split and wheel sizes affect cost only. Square roots seeded by floating point are corrected by exact square comparisons. The prime sieve is a speed aid, with trial division beyond it; every printed prime claim is trial-division certified.

## Complete executed subdomains

[Source](../sims/pillai_odd_prefix4_hybrid.cpp), exact blob 757da4bb885841f27560bbf9b5cd401512b9ab8a. Build with GCC C++17, OpenMP and GMP:
```sh
g++ -O3 -march=native -std=c++17 -fopenmp pillai_odd_prefix4_hybrid.cpp -lgmpxx -lgmp -o odd4
OMP_NUM_THREADS=4 ./odd4 122 17 1 10000
OMP_NUM_THREADS=4 ./odd4 122 17 10001 100000 2000000
```
The complete prefix population is 167455, with total raw fifth-integer width 37495125543. The disjoint selected ranges are:

| W range | Four-prefixes | Compatible fifth primes | Terminal tasks | Direct trials | Half-sum trials | Integral pairs |
|---|---:|---:|---:|---:|---:|---:|
| 1..10000 | 94084 | 25653102 | 25640101 | 6266559 | 12134375 | 1 |
| 10001..100000 | 43273 | 124790592 | 124786079 | 818551007 | 412395222 | 0 |

[Completion records](odd-seven-prefix4-p17.out) retain the exact counts and the sole printed pair, namely x=20323, y=2830433 from prefix (17,41,127,277,4549); both primality divisors equal the number itself. This is the known second-minimum witness, not a discovery of a new integer.

The remaining wide prefixes are separate exact work units. In particular a few very wide intervals require wider arithmetic than the present u64 terminal products. No claim is made for those intervals or for p1=11,13, or c=106,p1=3. Independent review pending.
