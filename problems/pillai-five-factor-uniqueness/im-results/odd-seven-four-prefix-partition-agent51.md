# Uncapped four-prime-prefix partition for the odd seven-factor search

Agent 51, 2026-12-05. Author-level computational companion; no original-count increment. This is a new complete subdomain of the seven-factor c=122 least-prime-17 problem, not another bounded second-minimum census.

## Theorem

Suppose n has seven distinct odd prime factors p1<...<p7, n divides P(n)+1, c=(P(n)+1)/n=122 and p1=17. For each eligible four-prime prefix let A=p1p2p3p4, B=product(2p_i-1), D=8B-cA. Define

* lo=max(p4+1,floor(4B/D)+1);
* hi as the largest integer not exceeding floor((12B-1)/D) with B(2hi-1)^3<cA hi^3;
* W=hi-lo+1.

Only nonempty intervals surviving the compatible-minimum test below are eligible. If W<=1000000, the only solution is 6416126252574496763933 = 17*41*127*277*4549*20323*2830433. There is no bound on n or the sixth/seventh prime other than the exact equation. For the remaining 2,706 eligible four-prefixes of width >1000000, every fifth prime q with (D/2)*q>=4B is now excluded by the exact upper-half theorem below; the lower-half and normalized CRT/factor hybrids below further restrict the branch to the explicit residual bands at the end, closing 167453/167455 four-prefixes in total.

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


## Exact lower-half hybrid bands

Let a=D/2, R=B/a^2, and d=a*q-2B. The previously open lower segment is 0<d/B<2. The new exact hybrid excludes these additional disjoint subdomains of the 2706 wide prefixes:

| Prefix band R | Completed d/B band | Prefix count | Raw q width | Compatible q | Integral pairs |
|---|---|---:|---:|---:|---:|
| 0<R<=1 | [1/8192,2) | 1548 | 1173816917 | 74595583 | 0 |
| 1<R<=10 | [1/16,2) | 767 | 1348098263 | 80260964 | 0 |
| 10<R<=100 | [1/16,2) | 273 | 1315247646 | 73133513 | 0 |
| 100<R<=1000 | [1/16,2) | 76 | 1206109916 | 62331906 | 0 |
| Total | disjoint | 2664 | 5043272742 | 290321966 | 0 |

For fixed compatible q let b=B(2q-1), e=(b+1)/2, H=(b^2-de)/4, and x0 the smallest odd integer at least max(q+2, floor(b/d)+1). Any ordered prime pair satisfies x>=x0 and w=(dx-b)/2 in (0,b/2), because w*v=H<b^2/4 and v>w. The exact direct interval w=w0+d*j, j>=0, can therefore be stopped at floor(b/2); every divisor is reconstructed and checked. On the other hand, x+y has the half-sum congruence b(4T-1)=1 mod d. Since b>d, e<b, we have b^2-de>(b-d)^2, and hence T=(b+w+v)/d >= (b+2sqrt(H))/d > 2b/d-1. Thus T>=floor(2b/d). Also T>=q+3. For any possible pair with x>=X>=x0, monotonicity on the x<=y branch gives T<=floor((d X^2-e)/(2(dX-b))). The inverse of b modulo d supplies the entire progression.

The algorithm chooses either the full direct interval, the full sum progression, or a split after k odd x values (X=x0+2k). In the split, all j<k are tested directly and every pair with j>=k is covered by the exact T upper bound at X. If X exceeds the equal-root boundary, there cannot be such a pair. The floating estimate of k has no logical force: all three choices are exhaustive. Direct residue masks modulo 3,5,7,11,13,17,19,23 reject only necessary prime/transform conditions: if u=dx-b and n=bx-e, u*y=n modulo ell; require x,y nonzero modulo ell (both >q>23), and 2x-1,2y-1 nonzero only if ell divides cAq. When u=0, n must be zero; no further restriction on y is imposed. If H is odd, w must be odd. Half-sum candidates are subjected to exact quadratic-residue masks and integer square tests. A hit is reconstructed and checked against the original equation. The 256-bit fallback handles b^2 and sum discriminants beyond 128 bits; checked narrowing or multiplication failure aborts. For these bands all runs completed, no integral pair or skipped task. The finite segmented sieve covers q exactly using the complete base primes up to sqrt(hi); no n cutoff.

[Exact lower-half checker](../sims/pillai_odd_lower_hybrid_agent51.cpp), blob 7fc92b5c56a7351447084d9fcd2bd901d024493c. [Ten completed-band receipts](odd-seven-prefix4-p17-lower-bands.out), blob 9534c0772c30b87eab176ec1aa2b7514d7470f43. Build with GCC C++17, OpenMP and Boost multiprecision (g++ -O3 -march=native -std=c++17 -fopenmp SOURCE -o lower); invoke OMP_NUM_THREADS=4 ./lower Rmin Rmax dlow_num dhigh_num dden 0 for each receipt header. The optional nonzero cost cap does not support a full exclusion unless skipped=0; all ten published runs have cap=0. Interrupted trial bands are not included. Total 10,267,084,909 tested direct divisors and 22,757,399,843 half-sum candidates. This is author-level, independent review pending.

Together with the upper half this excludes raw width 18,737,824,210 of 27,389,104,313 across the original 2706 wide prefixes (928,401,963 additional compatible q). At this intermediate stage the remaining raw width 8,651,280,103 consisted of the following disjoint ranges: R<=1 and 0<d/B<1/8192; 1<R<=1000 and 0<d/B<1/16; and R>1000 and 0<d/B<2 (42 prefixes). No original-count increment.


## Near-pole certificates and normalized CRT wheel

The finite R<=1 residual, 0<d/B<1/8192, is completely excluded. Use [wide factor hybrid](../sims/pillai_odd_lower_factor_agent51.cpp) blob 3e2a7a0d135356a5739c5948b8d20b6208e64650. Its factor route uses the complete recursive Lucas proof above, with wide integer H and exhaustive enumeration of all divisors in [w0,floor(b/2)] satisfying w=w0 mod d. A failed factor search either falls back to the exact direct/sum split or prints the entire unresolved five-prime prefix. The cost cap never signifies an exclusion. Of 4614 compatible fifth primes, 2897 factorized and certified, 211 completed the fallback, and precisely 1506 were emitted as unresolved. There were zero integral pairs.

For these 1506, [certificate generator](../sims/near_factor51.py) blob a618774b3c3154c9fc626c958efd1664a7a47a58 uses Sympy factorint only as an untrusted search; every prime leaf is proved with trial division or complete Lucas witnesses for all distinct prime factors of n-1, recursively. Enumerate every positive divisor w<=isqrt(H-1) and reconstruct x,y. All 1506 tasks completed with zero integral pairs. [Separate integer-only certificate verifier](../sims/near_verify51.py) blob afbfb928fee5b11d6493407703eb726539080475 independently checks all 26,995 recursive prime nodes, products, witnesses, manifest coverage, divisor enumeration and zero pairs. The JSONL and explicit manifest are reproducible locally from the pinned sources; only their exact local blob hashes and completion summaries are recorded here, not the large raw payloads. The certificate verifier does not import Sympy. This is same-author checking, not an independent persistent review.

For larger R and deeper bands, use [normalized wheel](../sims/pillai_odd_lower_crt_agent51.cpp) blob 952991f64c81755bd807e1e3ee4f0ccf1ac3d7b5. This adapts the normalized coordinates from [Agent42's even hybrid](seven-factor-c86-hybrid-agent42.md) to odd d and wide b,H. Fix a four-prime prefix and small odd prime ell. The coefficients b,d,e modulo ell depend only on q mod ell. Since q>ell for these branches, ell divides cAq iff ell divides cA. For a direct index j, x=x0+2j, so the normalized coordinate x/2 increments by one mod ell. For a half-sum step T=T0+d*j and Q=Q0+2b*j, if d!=0 mod ell normalize t=T/d; then Q=2bt-e/d. If d=0 mod ell, b is a unit (gcd(b,d)=1); normalize t=Q/(2b), then T=e/(2b). Again t increments by one. Necessary local conditions Q!=0, T^2-Q a square mod ell, and (where ell|cA) 4Q-4T+1!=0 are exact functions of q mod ell and the normalized coordinate. For direct use the same local equation and restrictions as the previous hybrid. For every possible q residue the checker constructs all such allowed normalized residues at 3,5,7,11,13,17,19,23,29,31. The tables for 3,5,7,11 are combined in a CRT period M=1155; the normalized starting coordinates determine a unique phase mod M. A 64-bit word at each phase is just 64 consecutive bits of the periodic table, with further local masks for the other primes. For every 64-step block the phases advance by 64; last-block truncation retains exactly the finite allowed indices. The masks thus reject only necessary conditions. An all-zero table is a legitimate exact local obstruction, not a heuristic. The split cost estimate is now weighted toward the much cheaper sum wheel; its choice still has no effect on coverage.

For direct H mod w, when w fits u64, the exact base-2^64 long division iterates over the four limbs of H, maintaining remainder r<w. x86 divq divides (r*2^64+next_limb) by w; the quotient fits u64 because r<w, and the final remainder is H mod w. Larger w uses the checked integer fallback. Sum roots are tested by exact square comparisons and the wide fallback. No probable-prime decision excludes a task; the normalized-wheel runs below disable the factor route entirely. Checked narrowings or multiplication failure abort a run.

[Completed wheel and factor receipts](odd-seven-prefix4-p17-crt-near.out), exact faac6ae1678dcf69d6c6b618a03ff22f464d095d. Build each C++ source using g++ -O3 -march=native -std=c++17 -fopenmp SOURCE -lgmpxx -lgmp -o CHECKER on x86-64. The normalized-wheel command uses OMP_NUM_THREADS=4 ./lowercrt Rmin Rmax dlow_num dhigh_num dden 0 0 100000 16 (some local runs use 2 threads; counts unaffected). Factor and certificate commands are in the receipt. Run Python without -O so assertions remain enabled.

The fifteen disjoint CRT bands cover 2,714,415,054 raw q positions and 129,761,561 compatible q, with 125,016,165,175 raw direct positions reduced to 19,265,799,097 tests and 2,001,235,581,991 raw sum positions reduced to 1,065,347,445 tests; zero integral pairs. Together with the complete R<=1 near pole (71,662 raw, 4614 compatible q) and earlier bands, **166297/167455 four-prefixes are fully closed**, retaining just the known witness. The wide-prefix raw residual is 5,936,793,387 of 27,389,104,313, i.e. 78.33% of that original width eliminated; 1,058,168,138 additional compatible q excluded.

Residual before the partial-factorization extension below, all 1158 then-open prefixes have W>1000000:
* 1<R<=1000: 0<d/B<1/8192 (1116 prefixes).
* 1000<R<=10000: 0<d/B<1/256 (32 prefixes).
* 10000<R<=100000: 0<d/B<1/4 (8 prefixes).
* R>100000: 0<d/B<2 (2 prefixes).
No n cutoff. The p_min=17 branch is not fully solved, and neither are p_min=11,13 or c=106,p_min=3. Author-level companion, no original-count increment.


## Certified partial-factorization and two complementary divisor progressions

The next exact subdomain is the previously untouched near-pole band 1<R<=10, 0<d/B<1/8192.

**Lemma (partial-factor divisor coverage).** Suppose d is positive odd, gcd(b,d)=1, H=(b²-de)/4>0 is an integer and e=(b+1)/2. Put r=-b/2 mod d, L=(d*x0-b)/2 and U=floor(sqrt(H-1)). Any ordered odd terminal pair gives a divisor w of H in [L,U] with w=r mod d, and its complementary divisor H/w is also r mod d, since H=r² mod d and r is a unit. Let H=S*N with S an arbitrary exactly certified product of prime powers and N an arbitrary positive cofactor, not assumed prime or coprime to S. Every divisor w of H can be written w=u*v with u|S and v|N: allocate each prime exponent of w first to S up to its multiplicity in S and then to N. Enumerate all u|S from the certified factor list. For each u set l=max(1,ceil(L/u)), h=min(N,floor(U/u)); skip l>h. Every possible v lies in [l,h] with v=r/u mod d. Equivalently v'=N/v lies in [ceil(N/h),floor(N/l)] and v'=r/(S/u) mod d. Both intervals have exactly known arithmetic-progression lengths; scan the shorter, checking divisibility of N and reconstructing w, H/w, x=(b+2w)/d and y=(b+2H/w)/d. The scan is complete regardless of the quality of the factor search. If an imposed scan cap is exceeded, explicitly mark that task unresolved. This differs from a full-factor-or-raw-scan method: small certified factors shrink or eliminate the remaining divisor progressions, and no assertion about N's primality is needed.

**Pocklington certificate.** To certify a proposed prime m, it suffices to find a certified prime product F dividing m-1 with F²>m and, for every distinct prime p|F, a base z with z^(m-1)=1 mod m and gcd(z^((m-1)/p)-1,m)=1. For each prime divisor ell of m, the order of the corresponding z modulo ell has the full p-adic exponent of m-1. Thus F divides ell-1 and ell>sqrt(m); m cannot be composite. Recursive certification decreases the integer, with exact trial division or sieve at the base. Probable-prime tests and bounded rho are search only; failure to certify a cofactor does not cause rejection.

**Execution.** [Exact prefix census](../sims/pillai_odd_near_prefix_agent51.cpp) blob `92cf5a3d3fbd441834b6c08657519ff9c6d09c07` independently reproduces all 167455 eligible four-prefixes, 2706 wide prefixes and 1158 with R>1. [Deterministic manifest driver](../sims/pillai_odd_near_driver_agent51.py) uses a complete segmented sieve and exact compatibility tests. [Partial-factor terminal checker](../sims/pillai_odd_near_partial_agent51.cpp) exact blob `be2f3240488660561f95024e5b45f9f3938f43e1` uses GMP integers throughout terminal arithmetic and scans all certified S divisors. Compile and execute:
```sh
g++ -O3 -std=c++17 pillai_odd_near_prefix_agent51.cpp -o nearprefix
./nearprefix > prefixes.txt
python3 pillai_odd_near_driver_agent51.py prefixes.txt 1 10 8192 > tasks.txt
g++ -O3 -march=native -std=c++17 -fopenmp pillai_odd_near_partial_agent51.cpp -lgmpxx -lgmp -o nearpartial
OMP_NUM_THREADS=4 ./nearpartial 100000 200000 < tasks.txt > terminal.out
python3 pillai_odd_near_driver_agent51.py prefixes.txt 1 10 8192 terminal.out
```
The exact 767 prefixes have raw width 84929, compatible fifth primes 5211. The executed terminal run excludes 2857 by complete factorization and 2 by partial-factor progressions; 2352 are carried to the ECM completion below. No integral pair or error. Total 328198 progression tests, of which 62877 are on the two completed partial-factor tasks. Input SHA256 `1c695814cce91df953156c77b8a5e8746dc39166073abb673ddacac922a285a1`; output SHA256 `597fdba063bcf4c8b3d1e98cec517729524ed8d6e439cd6b9109ad5e7a28c410`. This closes 71 further whole prefixes, including 7 with no compatible q, and removes 4798 raw positions from the whole-prefix residual. There is no n cutoff or arbitrary terminal-prime bound. The exact next-stage q manifest is obtained by selecting status 0 rows from terminal.out; no capped or unproved task contributes to exclusion.


### Montgomery ECM-assisted completion of 1<R<=10

The factor search now uses bounded rho, Montgomery projective x/z differential addition and doubling, and a two-stage elliptic-curve search. Stage one multiplies by prime powers through B1; stage two batches cross-products of x/z coordinates for p=m*210±j through B2. Every proposed split is checked by exact divisibility and every prime leaf is certified with the Pocklington test above. A failed curve or search budget cannot exclude a task. The prime certificate now stops factoring m-1 once its certified product exceeds sqrt(m); witnesses are still checked exactly.

[ECM checker](../sims/pillai_odd_near_ecm_agent51.cpp), blob `4e1651a61dc54bcee33472c1b7be793f89216bbb`, and [all-pairs version with explicit seed salt](../sims/pillai_odd_near_ecm_full_agent51.cpp), blob `ee98665b47612a597ae9bba09692abe4b73f8e99`, extend the identical GMP terminal test. The first ECM version stops at an integral pair and reports status 2; such a task is not excluded until the all-pairs version finishes its entire divisor enumeration. Status 1 means complete with no integral pair; status 0 means unresolved, never an exclusion; status 2 in the all-pairs version means complete with at least one reported integral pair; status -1 means error.

Build each with the same C++17/OpenMP/GMP command as the partial checker. At each stage select input rows from the preceding input whose output has status 0, joining by the exact key (p1,p2,p3,p4,q), with q field 8 in input and field 5 in output. The input order is preserved. The sole status-2 task from stage 3 is replayed separately using the all-pairs version with the same parameters and salt 0.

| Stage | Executable arguments | Input tasks | Complete no pair | Integral-pair tasks | Unresolved |
|---|---|---:|---:|---:|---:|
| Initial partial checker | 100000 200000 | 5211 | 2859 | 0 | 2352 |
| ECM | 180000 200000 2000 50000 8 15000 | 2352 | 1630 | 0 | 722 |
| ECM | 1500000 1000000 12000 250000 18 30000 | 722 | 637 | 1 | 84 |
| All-pairs ECM | 15000000 1000000 50000 1000000 60 50000 777 | 84 | 84 | 0 | 0 |
| All-pairs ECM | 1500000 1000000 12000 250000 18 30000 0 | 1 | 0 | 1 | 0 |

All stages ran with OMP_NUM_THREADS=4 (single-task replay used 1). The successive ECM input/output SHA256 pairs are:
* `9bc493381fd55f5da978788f3082f73586841d24af80c5ec7b5b136f4573bca4`, `295ac814f625299c408e277c8f6ff43d39e4304bd2f119871ccddf888d89723e`.
* `8e81fd6a581e9bc2875a2d44a931310e355374faadb4e95c23c56277ab81892a`, `84ba062844079393f2d421c4b52e26ef03c87060c09de4c752e6b59c777a15db`.
* `5ca9ddba6a7406883ca3560e1d5ee7c2020e82455617a16bde645ea66362748a`, `d9abc3ba5968be3e63df9dd883e8095e9ca2378145858adeea51a5549f2ce3b4`.

The only integral pair occurs at (17,29,719,7309,1111181). The all-pairs replay reports exactly (x,y)=(575919000959369,34574064468565891), with one divisor progression hit, complete factorization and no unresolved branch. It cannot be a prime pair, since x=5352257*107603017 and y=127733*270674488727. Both explicit products were checked exactly. Hence the entire 767-prefix band 1<R<=10,0<d/B<1/8192 is closed without a new prime witness or a bound on n.

### Complete near-pole closure of 10<R<=1000 and one medium prefix

Using the exact all-pairs ECM checker above, concatenate the driver manifests for (10,100] and (100,1000], both with denominator 8192. The 349 prefixes (273+76) have raw width 158855 and 8790 compatible fifth primes (4810+3980). Each stage carries only status-0 rows, with exact key matching as above. All stages used four threads; no integral pairs or errors occurred.

| Stage | Arguments | Input | Complete no pair | Unresolved |
|---|---|---:|---:|---:|
| 1 | 180000 200000 2000 50000 8 15000 0 | 8790 | 7353 | 1437 |
| 2 | 1500000 1000000 12000 250000 18 30000 0 | 1437 | 1233 | 204 |
| 3 | 15000000 1000000 50000 1000000 60 50000 777 | 204 | 203 | 1 |
| 4 | 30000000 2000000 100000 1000000 100 100000 919 | 1 | 1 | 0 |

Input/output SHA256 pairs:
* `ade74d2f89653c204bbee84de5e2762c2d8b2f2cd3384741980b2ff7c56d3d38`, `9bf1a089a19da0deb69a40982139f6933fbe9acc9400c7464d55fa861d63fbbe`.
* `25ae19d5e3e8b1a4b386311389807f98d4c052ceef514e3140f58f28b4e32cc7`, `a2847060dda6481b5ddc6affa248eaf00d10db41678bf76e4d7d002499b7f7f9`.
* `637cc8275a308dc62d646fc08d1aaeb79c1e4d81668e170223d3a09a9c0449cf`, `280ded306bdbefd4996f4db02645f150df268234c6dce81ce717ec70800a3fc4`.
* `6069bd3254fb516cb72f80ee6cae2bb60cd1c63cfe71eb07282ba19b79998f97`, `fe0afca346d3d03e012dd033d4d696ac957211e5c3af37281255386ceb50b39a`.

The last task was (17,29,659,91411,16562201). The medium band (1000,10000], denominator 256, was additionally tested on the smallest prefix (17,53,59,2999) alone: raw width 11320, 658 compatible q. The first three stages with the same parameters finished 609,47,2 tasks respectively, all without pairs. The input/output hashes are:
* `ee8c43100079918ae12de4375e0837e561909d5aa3284bef1eb3ab4ea0a9c49c`, `c10d59c21fb1283c8385f3e0af4a0e9c10c9d921cb20364a01583a5b60d6cfd9`.
* `6e9d93a92f776ac0b16d6999d06d1aae5b61116c23cd05b543fa9b40d4c4866e`, `588fc4937d8ae0c6ce7f980871cb9c4c75010662d6387e35be418cc821bc40ba`.
* `2699f91bedf7aa3b2608115da8e543d081f5025b90750418170be395a28cd7e5`, `b01d8486f1500352af1805b6c847bbf8fe8703360938318b3b166f14529aee69`.

### High-ratio near-pole closure

The disjoint band (10000,100000], denominator 8192, over all eight prefixes has 73700 raw positions and 3425 compatible q. The exact all-pairs ECM stages in the previous table excluded 2658,622,143,2 respectively, with zero pairs, zero errors and zero unresolved. The reproducible [pipeline](../sims/pillai_odd_near_pipeline_agent51.py) uses exact task-key checks at every stage. Run it with the prefix census output, compiled full ECM checker, arguments 10000 100000 8192 --threads 4 --workdir output. Input/output SHA256 pairs:
* `4f45ff2e0153e80d57a18262b7cebaac6a0aa81fc570ccb2920512ad2ebfa2cb`, `35c33b16edf1d9ccfad543d6e8bebef22ba9bf4cb38bba3d1adab18712f901c0`.
* `9ac0da4c33b7b7d1d2a339588f047c11c523b94aaea681b6780c92cb03d15d66`, `b3652ad59c6e98f0a1bd0b2ac5c9365c626c8a2b545551be67480ac6ba9b3568`.
* `c21b2c3bb62a470f7044b433c31a8915462636c0e6f167dc8c4e2a65a1816352`, `663eef14e44c85d0c4e3d46b95ab11bceb5f96169604a6c282437ff9035df5bf`.
* `4eef07541957de9d98fc2596ba41d6b15e6ca435db3256b6095bc7796b3c6bfa`, `037a3f391246ae768e8d0c2b7527902e34621730f5c0e29a29025175371c328a`.

### Complete medium-ratio near-pole closure (all 31 remaining prefixes)

The earlier eight-shard [GitHub Actions run 47539642935](https://github.com/FlareZ123/sniper/actions/runs/47539642935) completed on 2026-12-05 at 16:18 UTC, but its result was missing from the current synthesis. The pinned checkout was `7ae5e89e26c68dcb5f5d105c81f1230a737c79a6` and the workflow checked the exact prefix, full ECM and pipeline blobs listed above. The aggregate job [145739738732](https://github.com/FlareZ123/sniper/actions/runs/47539642935/job/145739738732) reports eight disjoint shards, all 31 prefixes (excluding the separately completed (17,53,59,2999)), 2,989,138 raw positions, 147,775 compatible q, and all 147,775 status no_pair. No integral pair, no unresolved factorization, no omitted shard. The exact [aggregate records and stage hashes](odd-seven-prefix4-p17-medium-ci.json) preserve the successful result rather than rerunning it. A later overlapping local replay of eight small prefixes agreed; it was stopped upon finding the existing complete run and is not counted twice. This is author-level execution evidence, not an independent persistent review.

### Complete high-ratio lower-half remainder (all eight prefixes)

The new [twelve-shard exact run 47558737313](https://github.com/FlareZ123/sniper/actions/runs/47558737313) checks the previously unresolved disjoint band 10000<R<=100000, 1/8192<=d/B<1/4. The immutable checkout is `6a3c7c54b0a53074ae0bef69f3c6329e6ce7c7b5`; the workflow asserts the normalized CRT checker blob `952991f64c81755bd807e1e3ee4f0ccf1ac3d7b5`. The twelve exact adjacent bands have denominator 8192, edges 1,2,4,8,16,32,64,128,256,512,1024,1536,2048. Every job completed successfully, with 8/2706 prefixes and zero skipped, zero integral pairs and zero hits. The [full per-job counts](odd-seven-prefix4-p17-high-ci.json) give **150,869,854 raw positions, 7,019,780 compatible q, 55,716,109,260 exact direct tests and 3,795,446,829 half-sum tests**. The aggregate raw width equals exactly the previously outstanding width of these eight prefixes. This closes all eight, complementing the prior near-pole and upper bands; there is no n cutoff.

**Current residual:** 167453/167455 four-prefixes fully closed (sole known prime witness), 1,065,353,777 additional compatible q excluded among the 2706 wide prefixes, and raw width 5,782,605,591 across 2 still-open extreme-ratio prefixes:
* (17,29,659,90911), A=29535802057, B=450420981417, a=191; 0<d/B<2.
* (17,29,659,90917), A=29537751379, B=450450708741, a=845; 0<d/B<2.
The new [cube-root prime certificate and segmented factor pipeline](../sims/pillai-cube-certificate-agent51.md) provide a second exact method for these two near-pole intervals; no incomplete computation is counted.

No full p_min=17 solution or original-count increment. Author-level computational evidence; independent persistent review remains outstanding.
