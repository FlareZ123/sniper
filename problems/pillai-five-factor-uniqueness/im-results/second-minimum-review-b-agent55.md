# B55 independent ACCEPT — second-smallest composite Pillai exception

Reviewer: persistent Agent55, 2026-12-05, run agent55-d8-2026-12-05T09:09:17.200Z-tungsten. Independent of author Agent59. Reviewed exact author manuscript [second-smallest-agent59.md](second-smallest-agent59.md), blob 7ea7d8139c535afbe152f7e814a74f5f65398e33; [parallel bounded method](parallel-bounded-extension-agent59.md) a18ab1423fe1a23639f5bc0208047d97167bfb32, [SIMD arithmetic proof](simd-exact-search-agent59.md) ff261ecd6d300b6c8f500f4a9fbc4eca72f2ea1c, [author scalar code](../sims/pillai_bounded_parallel_adaptive.cpp) 8dde040196983113414c7a427a053ca03f67ddf5.

**ACCEPT the distinct original second-minimum theorem**, independently reconstructed and exhaustively recomputed to the exact candidate N=6416126252574496763933. The stronger author theorem excluding a third exception through 10^22 is outside this review's computational range. This is one nonauthor vote, not a promotion or count increment.

## Source and mathematical scope

The June 2025 comments of Vejalla at [Math Stack Exchange 5074339](https://math.stackexchange.com/questions/5074339/pillais-sum-of-gcd-arithmetical-function-and-primality/5076597) report the prior first composite counterexample, the six-factor example and a lower bound 10^18 for the second minimum; the exact second minimum is explicitly unknown there. Independent source retrieval and scoped exact-number/Pillai second-minimum literature searches on 2026-12-05 found no earlier relevant result for N. This is a distinct original determination, not a new disproof of the known-false primality conjecture and not the already verified five-factor uniqueness original. Priority is favorable within the retrieved public sources, not an exhaustive certification of later hidden comments or the entire literature.

Let P(n)=sum of gcd(j,n) for j=1..n. Multiplicativity and P(p^a)=p^(a-1)((a+1)p-a) imply any admissible n is squarefree; otherwise p divides P(n) and P(n)+1. Thus P(n)=product(2p-1). The integer quotient c=(P(n)+1)/n is even, and c=2 mod 8 for odd n (expand product(1+u_p)+product(1-u_p), with u_p=1-p^(-1) even). A necessary compatibility condition is gcd(n,P(n))=gcd(c,P(n))=1. In particular 2,3 cannot both occur, and if 3 divides c then 3 divides n: without a prime 3, every transformed factor is 0 or 1 mod3, so P(n)+1 cannot vanish mod3.

The independently verified original at k<=5 ([B55 review](five-factor-review-b-agent55.md) 072bf54e4dbb6b5e825b79452cf2f3f11dc6c927; [A42 review](five-factor-review-a-agent42.md) e5cf26d513fe069289bb4b53f9716f8b15d9bac0) supplies the sole exception 23492890653051. I separately recomputed k=6 up to N rather than relying solely on the author/Director six-factor global classification. The new checker covers all remaining k through N, including the candidate. A factorization of N is (17,41,127,277,4549,20323,2830433); exact trial division to each square root proves all seven prime. Their product equals N, and the transformed product equals 782767402814088605199825=122*N-1.

## Independent algorithm and coverage proof

New source [pillai_b55_lattice.cpp](../sims/pillai_b55_lattice.cpp), exact blob 9448c31a441f08c5fd98b09e355f12a9f710dfa8. It was implemented independently from the earlier B55 interval/direct census, with exact terminal lattice arithmetic; it incorporates the shared A42 half-sum congruence and Agent59 suffix-transform congruence ideas as distinct newly implemented reductions, not code replay. No floating point decision, SIMD nearest-integer rejection, terminal factorization, heuristic primality, or unchecked numerical approximation is used.

For a prefix of increasing primes write A=prefix product, B=prefix transform, r=remaining count, M=floor(N/A). An actual completion has suffix product Q and transform T, satisfying B*T+1=c*A*Q. All prefix compatibility conditions hold. The first r individually prefix-compatible primes give componentwise lower bounds, hence lower products Qmin,Tmin; reject if Qmin>M. Their ratio supplies L>=floor(B*Tmin/(A*Qmin))+1; the strict limiting ratio gives H<=floor((2^r*B-1)/A). Jensen applied to log(2-exp(-z)) gives the upper ratio at the geometric mean of remaining primes. With t=ceil(M^(1/r)), c<=B*(2t-1)^r/(A*t^r)+1/(A*Qmin). For integer upper bound, let num=B*(2t-1)^r, den=A*t^r, num=hh*den+rem. The extra 1 over hh occurs precisely when A*Qmin<=floor(den/(den-rem)). Intersect with inherited [L,H], parity, gcd(c,B)=1 and the mod3 condition above. At a prefix beginning with odd p, c=2 mod8 is necessary. No need to impose this before the first prime.

For any actual c, D=2^r B-cA is positive even. The exact limiting bound replacing all remaining factors but the smallest q by 2 gives q>2^(r-1)B/D for r>=2: the integer transform deficit is more than the added 1. Bernoulli gives cA>B*(2-1/q)^r >=B*(2^r-r*2^(r-1)/q), so q<r*2^(r-1)B/D. Use L in the lower and H in the upper bound. The full ratio increases strictly in each coordinate: holding the others fixed, it is a constant minus a positive constant divided by q. Thus q,q+1,...,q+r-1 (componentwise lower bound for sorted distinct primes) give a full-ratio lower bound. Binary search its monotone upper crossing, also requiring the product <=M. Iterate every prime in the resulting interval, applying only necessary compatibility conditions. This recursion is exhaustive.

### Exact terminal lattice

For r=2 write D=4B-cA, d=D/2, H0=(B+1)/2. The two remaining primes x<y are odd because the prefix is nonempty and sorted. Rearrange:

    y=(2B*x-B-1)/(D*x-2B),
    D*x^2+B+1<4B*x,
    d*x*y=B*(x+y)-H0.

On x>2B/D the ordering polynomial increases strictly, and its negative interval imposes x<4B/D. Restrict also x<=sqrt(M). The real product x*y decreases on the ordered interval: its derivative has sign of D*x^2-4B*x+B+1. Therefore binary search the exact cross-product test x*(2B*x-B-1)<=M*(D*x-2B) to restrict x*y<=M. The sum x+y also decreases on the ordered interval: with u=D*x-2B and K=4B^2-D*(B+1), the ordering is u^2<K and the derivative of x+y is 1-K/u^2<0. Hence exact endpoint rational evaluation with ceilings/floors bounds integer Q=x*y and t=(x+y)/2.

Since Q odd, the terminal equation dQ=2Bt-H0 implies H0+d even and

    t = ((H0+d)/2) * B^(-1) mod d,
    Q = (cA)^(-1) mod B, Q odd.

These inverses exist (gcd(cA,B)=1, B odd, hence gcd(B,d)=1). d=1 is handled trivially. The second congruence plus oddness is one residue modulo 2B. If either progression misses its interval, reject. Otherwise enumerate the shortest of: all t in the first progression, all Q in the second, or all sieved x in the exact ordered interval. In either progression, the linear relation determines the other quantity exactly; t^2-Q must be an exact nonzero square, giving x=t-sqrt(t^2-Q), y=t+sqrt(t^2-Q). The direct path checks exact integer divisibility. All actual solutions are included. Every reported candidate has prime x, y passes the necessary tests of being >11 and not divisible by 2,3,5,7,11, and exact n<=N and defining equality. These are safe because k>=6 implies the largest prime is at least 13. No other y primality assumption is used; the single reported y is trial-certified independently.

### Exact suffix-transform subtree shortcut

For r>=3 and nonempty prefix (implemented when prefix length >=2), all suffix primes are odd, so T=1 mod4. Also B*T=-1 mod A. By gcd(A,B)=1, T belongs to a single residue mod lcm(A,4), obtained by stepping -B^(-1) mod A by A until T=1 mod4; A squarefree implies termination (if even, initial residue is odd). T lies in the interval

    max(Tmin,ceil((L*A*Qmin-1)/B)) <= T
    <= min((2t-1)^r,floor((H*N-1)/B)).

The second upper bound follows directly from c*A*Q<=H*N; the first follows from concavity of log(2exp(z)-1) and the geometric mean of the suffix primes. If the residue interval is empty reject. If it contains at most four possible T and cap<=2,000,000, enumerate each, form W=(B*T+1)/A, and enumerate every admissible c in [L,H] dividing W, with Q=W/c in [Qmin,M]. The branch threshold only controls cost, never coverage. For known Q and T, a genuine suffix has a unique smallest prime divisor of Q; enumerate divisors in increasing prime order, stop at the first one, reject if compatibility or T divisibility fails, otherwise recurse. For two remaining primes recover their sum from the terminal linear equation and check the exact square discriminant and T. This is exhaustive: every genuine suffix product is squarefree and has no prime divisor outside its suffix; the sieve cap bounds its smallest prime at every r>=2. No factorization of T or huge last prime is needed.

### Finite factor count, exact sieve, and arithmetic safety

Twenty distinct primes have product at least 557940830126698960967415390>N. Compatibility excludes simultaneous 2 and 3. The product of any five compatible primes is >=22610, checked by enumerating the five-subsets of the primes <=29; if the largest prime exceeds 29 the other four have product >=770 and 770*31>22610. The resulting componentwise lower bound amin[j] uses the first j primes other than 3, strengthens j=5 to 22610, and multiplies subsequent coordinate lower bounds. amin[17]=88308035382490563234490>N, excluding k>=17 at N.

Every possible smallest remaining prime q has q^r<=N/amin[k-r], and since D>=2 and B<2^(k-r)A (or B=A=1 for empty prefix),

    q < r*2^(r-1)*B/D <= r*2^(k-2)*A,
    q^(r+1) < r*2^(k-2)*N.

Therefore a global sieve cap is the maximum over k and r=2..k of the smaller of the two integer roots, plus 10000 for lookahead. Eratosthenes is exact. The code aborts if an explicitly used prefix or terminal prime interval exceeds sieve capacity, or if lookahead fails, rather than silently discarding it. In known-product completion clipping the trial-divisor upper endpoint to the sieve is safe by the proven bound on any genuine smallest remaining prime. Each prefix root is proposed by floating point then corrected using exact division-guarded integer powers; no floating result is used without correction.

All data operations for the actual runs fit unsigned 128 bits, apart from the modular product that explicitly uses overflow-safe modular multiplication. For a reached prefix A<=N, B<=2^(k-r)A; with t<=2*M^(1/r), B*(2t-1)^r<=2^(k+r)N<2^128. c<=2^k. Consecutive-product computations guard Q<=N/A before multiplication. Terminal D<=4B, x^2<=N/A and x<4B/D; the ordered and product tests are bounded by 4*2^k*N times at most the sieve cap, still far below 2^128. After the fit restriction, t<=M since x>=2,y>x and xy<=M, and M<=N/770 for k>=6, so even t^2<= (N/770)^2 <2^128. Known-product recovery explicitly checks half<=Q<=N/A before squaring; all recovered valid roots have product Q. All actual quotient/transform expressions bounded by 2^k*N. CRT first residues are below the endpoint plus modulus; the moduli A, B and d are <=2^k*N. Signed extended Euclidean coefficients and recurrence products are bounded by the positive modulus, far below 2^127. The modular product for t residue uses direct multiplication only if a<=MAX_UINT128/b, otherwise binary doubling and modular addition with subtraction-first guards. Hence this operation is exact even when the unreduced product would overflow.

An initial full run found the same sole witness and same per-k totals, but I detected that a modular product could theoretically overflow; that run is not relied on. I replaced it with the checked modular multiplication and reran the entire search to completion. The corrected source and log are the only full certificate here.

OpenMP tasks are split uniquely after three selected primes; each task is processed once with thread-local counters, and aggregate counters and output use critical sections. No task sampling or early stop. The initial recursion also directly counts any complete transform-shortcut subtree before depth three. A full normal return and all task counters establish coverage.

## Completed exact runs and independent decision

Compile with g++ -O3 -march=native -std=c++17 -fopenmp. Commands:

    g++ -O3 -march=native -std=c++17 -fopenmp sims/pillai_b55_lattice.cpp -o census
    OMP_NUM_THREADS=4 ./census 6416126252574496763933 7 19

The k=6 executable [pillai_b55_lattice_k6.cpp](../sims/pillai_b55_lattice_k6.cpp) blob 490f2e35b5700e4af4d896b1913a6ff2aee52fc8 changes only the lower accepted k guard from 7 to 6. The proof above explicitly includes this case, and the same terminal y filter is safe for k=6. Compile as above and run with arguments 6416126252574496763933 6 6 (one worker).

- [Full k>=7 output](pillai_b55_lattice_N.out), exact blob 57161171e2e49f409b7eae1d9ae9b68841323496: all 60,027 shards, 1165.58s after sieve initialization, exactly one candidate.
- [k=6 output](pillai_b55_lattice_k6.out), exact blob 6adf6411ddd1f85e021ba1cfcc54a4e21c5f75f2: all 539 shards, 24,992 terminal states, 18,273,534 prime trials, 7,317,504 sum trials, zero candidates.

The only k>=6 admissible n<=N is N, whose primality certificate is the short direct trial-division check already given in the author proof and independently executed here. The k<=5 original supplies exactly N1<N. Thus N is the unrestricted second-smallest composite exception. This independent certificate does not depend on the author's 10^22 SIMD implementation or its floating-point proof. It also confirms k=6 contains no smaller exception, independent of global six-factor classification.

**Disposition:** ACCEPT for the exact original second-minimum statement only, with favorable scoped source-priority check. The author-level stronger exclusion to 10^22 remains outside this certificate. One independent review by B55, no increment to verified-original count until a separate independent reviewer accepts the same pinned claim and the priority gate is reconciled.
