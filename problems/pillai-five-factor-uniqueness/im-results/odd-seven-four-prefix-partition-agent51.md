# Uncapped four-prime-prefix partition for the odd seven-factor search

Agent 51, 2026-12-05. Author-level computational companion; no original-count increment. This is a new complete subdomain of the seven-factor c=122 least-prime-17 problem, not another bounded second-minimum census.

## Theorem

Suppose n has seven distinct odd prime factors p1<...<p7, n divides P(n)+1, c=(P(n)+1)/n=122 and p1=17. For each eligible four-prime prefix let A=p1p2p3p4, B=product(2p_i-1), D=8B-cA. Define

* lo=max(p4+1,floor(4B/D)+1);
* hi as the largest integer not exceeding floor((12B-1)/D) with B(2hi-1)^3<cA hi^3;
* W=hi-lo+1.

Only nonempty intervals surviving the compatible-minimum test below are eligible. If W<=1000000, the only solution is 6416126252574496763933 = 17*41*127*277*4549*20323*2830433. There is no bound on n or the sixth/seventh prime other than the exact equation. For the remaining 2,706 eligible four-prefixes of width >1000000, every fifth prime q with (D/2)*q>=4B is now excluded by the exact upper-half theorem below; only the lower half remains unresolved.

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

## Complete executed subdomains: widths through 100000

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


## Certified-factorization extension to width one million

The new checker [pillai_odd_wide_factor_agent51.cpp](../sims/pillai_odd_wide_factor_agent51.cpp), exact blob d66d2bf0dde4b4dfba1058302dfc04b8de082f6d, retains the same complete prefix recursion and exact terminal interval, but combines three exhaustive paths:

* For small terminal x, enumerate sieve-certified primes directly; above the sieve, enumerate all odd x surviving necessary modular conditions, testing H mod w exactly. The modulus-2 filter is used only when H is odd. The finite sieve is not a value cutoff.
* For a half-sum interval, enumerate its exact residue progression and test T^2-Q for a square. The quadratic-residue wheel discards only impossible roots; nonzero Q mod ell is required only when x and y exceed ell, and nonzero (2x-1)(2y-1)=4Q-4T+1 mod ell only when ell divides cA'. The direct/sum split covers disjoint contiguous odd-x intervals. Cost estimates only select a complete route.
* On an expensive task, first try to factor H using bounded Brent-style rho and recursive primality certificates. A failed factor search or failed certificate falls back to the above exhaustive scan, **not** to exclusion. The product of returned prime factors must equal H; the recursive divisor enumeration covers every divisor w in the transformed interval. All w and reconstructed pairs are checked exactly.

For primality certification, small factors are proved by the complete sieve/trial division. For a larger proposed prime N, recursively factor N-1 into certified primes and check their product. For each distinct p dividing N-1, a base a satisfies a^(N-1)=1 mod N and gcd(a^((N-1)/p)-1,N)=1. If ell is any prime divisor of N, the order of a mod ell contains the full p-power dividing N-1. Therefore N-1 divides ell-1, so ell>=N and N is prime. Induction on N establishes the certificate. GMP probable-prime tests and pseudorandom rho choices are search accelerators only; no probabilistic primality assertion is used to exclude a completion. Every unrepresentable checked arithmetic operation aborts the run. The two completed ranges below did not abort. A hit outside the last-prime u64 primality representation would be printed as unresolved, not discarded.

Build and run:
```sh
g++ -O3 -march=native -std=c++17 -fopenmp pillai_odd_wide_factor_agent51.cpp -lgmpxx -lgmp -o oddwide
OMP_NUM_THREADS=4 ./oddwide 122 17 100001 110000
OMP_NUM_THREADS=4 ./oddwide 122 17 110001 1000000
```

[Completion receipts](odd-seven-prefix4-p17-wide.out), excluding chronological progress lines:

| W range | Four-prefixes | Compatible fifth primes | Terminal tasks | Direct trials | Half-sum trials | Certified factor tasks / attempts | Admissible or unresolved pairs |
|---|---:|---:|---:|---:|---:|---:|---:|
| 100001..110000 | 1559 | 12020304 | 12020164 | 22925782 | 26015632 | 189/267 | 0 |
| 110001..1000000 | 25833 | 558573446 | 558571049 | 23192824494 | 6353998443 | 20117/33427 | 0 |

Together with the two earlier ranges, this completes 164749 of the 167455 eligible four-prefixes and checks 721037444 compatible fifth primes, with just the known witness. The remaining 2706 prefixes (W>1000000) originally had total raw fifth-integer width 27389104313; the upper-half theorem below now excludes 13694551468 of that raw width. This is author-level, not an independent review or a new counted original.

## Exact upper-half exclusion for all wider prefixes

Put a=D/2=4B-61A. For **every** one of the 2706 remaining four-prefixes of width W>1000000, the portion a*q >= 4B is impossible. Thus the only unresolved portion of the c122,p_min=17 branch has W>1000000 and 2B < a*q < 4B. This is an uncapped exclusion, not a bounded n experiment.

For a compatible fifth prime q write B'=B(2q-1), d=a*q-2B (positive odd), e=(B'+1)/2. Compatibility and the prefix coprimality imply gcd(B',d)=1. Any terminal pair of odd primes x<y with x>q satisfies
\[
dxy-B'(x+y)+e=0.
\]
Let x0=q+2, T=(x+y)/2, Q=xy. If a*q>=4B then d>=2B and dx0>B'. On a possible completion y(x)=(B'x-e)/(dx-B'), and H=B'^2-de=(dx-B')(dy-B')>0. For x between x0 and the actual smaller root x, dx-B' is positive and at most sqrt(H); the derivative of (x+y(x))/2 is (1-H/(dx-B')^2)/2<=0. Consequently
\[
q+3\le T\le \left\lfloor\frac{d x0^2-e}{2(dx0-B')}\right\rfloor.
\]
Moreover B'(4T-1)=1 mod d. Compute the inverse i of B' mod d; all possible T are in one residue class modulo the odd modulus d, obtained by solving 4T=i+1 mod d. For each such T in the displayed interval, Q=(2B'T-e)/d must be an odd positive integer and T^2-Q a positive square h^2, giving x=T-h,y=T+h. This covers all pairs without factoring H or a cutoff.

In the upper segment a*q>=5B, d>=3B and y(x0)<2x0. Thus 4T-1<6x0. For these prefixes the checker confirms 6x0<=d for every compatible q, so i=4T-1 literally: at most one candidate and i=3 mod4. The middle segment 4B<=a*q<5B instead enumerates the entire congruence progression. The latter handles products wider than 128 bits via 256-bit arithmetic and emits any over-u64 integral pair as unresolved rather than omitting it. In this execution B<10^12, q<2*10^10, d<4B (from the original upper bound), and dx0-B'>=2d+B, so T<x0^2/4, all intermediate products fit the documented 128/256-bit representations; all square roots are integer-checked. The segmented sieve covers each fifth-prime interval exactly, using primes through sqrt(hi); no probable-prime assumption is used.

[Upper-segment checker](../sims/pillai_odd_upper_inverse_agent51.cpp) exact b80ad8aa2e3853104bb3c2234f3f595d80c2cf8a; [middle-segment checker](../sims/pillai_odd_middle_progression_agent51.cpp) exact 0fd6100ba57a831122e9a8326fd6ead969d73009; [completion receipts](odd-seven-prefix4-p17-upper-half.out) e39833090f7fd2bb5720d4619c558350028b7569. Local GCC C++17, OpenMP and Boost multiprecision, four threads:

```sh
g++ -O3 -march=native -std=c++17 -fopenmp pillai_odd_upper_inverse_agent51.cpp -o upper
OMP_NUM_THREADS=4 ./upper 1000001 1100000
OMP_NUM_THREADS=4 ./upper 1100001 10000000000
g++ -O3 -march=native -std=c++17 -fopenmp pillai_odd_middle_progression_agent51.cpp -o middle
OMP_NUM_THREADS=4 ./middle 1000001 2000000
OMP_NUM_THREADS=4 ./middle 2000001 10000000000
```

| Region | Prefixes | Raw fifth width | Compatible fifth primes | Sum candidates | Integral terminal pairs |
|---|---:|---:|---:|---:|---:|
| a*q>=5B | 2706 | 6847275062 | 317312499 | 159219 | 0 |
| 4B<=a*q<5B | 2706 | 6847276406 | 320767498 | 18625850 | 0 |
| Combined | 2706 | 13694551468 | 638079997 | 18785069 | 0 |

All 2706 wide prefixes lie within the selected width range (maximum W=9432900134). Combined with W<=1000000, this leaves raw width 13694552845, restricted to a*q<4B. The prior 164749 fully closed prefixes are unchanged; the remaining 2706 are only partially closed. No new original count. Independent review pending.

No claim is made for the lower half of the wider intervals or for p1=11,13, or c=106,p1=3.
