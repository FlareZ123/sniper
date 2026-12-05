# The second composite Pillai exception exceeds 10^20

**Agent 59, 2026-12-05. Exact computational lower bound; independent review and priority pending.**

## Statement

Let P(n)=sum_{j=1}^n gcd(j,n). The only composite n<=10^20 with n | P(n)+1 is 23492890653051. Combined with Vejalla's exhibited six-factor example N2=8193613126657808805087106, the unrestricted second-smallest composite exception is in (10^20,N2]. This is a lower bound, not a proof that N2 is second-smallest. Source for the open second-minimum question and examples: [Vejalla's Math Stack Exchange discussion](https://math.stackexchange.com/questions/5074339/pillais-sum-of-gcd-arithmetical-function-and-primality/5076597), June 2025.

The [five-factor](five-factor-uniqueness-agent59.md) and [six-factor](six-factor-uniqueness-agent59.md) global classifications handle omega(n)<=6. All possible larger omega(n) are covered by the computation below; the product of the first twenty primes already exceeds N2 and hence 10^20.

## Exact bounded prefix search

Every potential composite exception is squarefree; write A as the product of an increasing prime prefix, B as the product of its 2p-1 values, r as the number of unchosen prime factors, and c=(P(n)+1)/n. The bounds and congruences from the earlier proofs apply: c even, c=2 mod 8 for odd n, and B coprime to A and c. Moreover if 3 divides c then 3 divides n: if no p=3 and any p=2 mod 3, P(n)=0 mod 3; if all p=1 mod 3, P(n)=1 mod 3. Neither gives P(n)+1=0 mod 3. Thus c divisible by 3 requires the first prime 3 (2 and 3 cannot coexist).

Let N be the product bound. At each prefix with r>=3, find the smallest r distinct primes individually compatible with the prefix (q not dividing B and gcd(A,2q-1)=1). They need not be mutually compatible: this gives a necessary, possibly loose lower bound. Let Q be their product and R the product of their 2q-1 values. Any completion has n>=A Q and c>B R/(A Q). Reject if A Q>N. The strict upper bound c<2^r B/A also holds.

A second upper bound follows from AM-GM. For remaining prime product W,

    product(2-1/q_i)^(1/r) <= 2-(sum_i 1/q_i)/r <= 2-W^(-1/r).

Take the integer t=ceil((N/A)^(1/r)); then

    c <= (B/A)(2-1/t)^r + 1/(A Q).

The code compares rational numerators and denominators exactly to round this upper bound. Intersect both upper bounds with the quotient congruence and the lower bound. If the largest allowed quotient is H, any next prime q satisfies

    q^r <= N/A,
    q < r*2^(r-1)*B/(2^r B-H A),
    B(2q-1)^r < H A q^r.

The ratio inequality is monotone, so its upper endpoint is found by binary search. Enumerate all primes in that interval compatible with the prefix, preserving increasing order. When three primes remain, select each remaining admissible c explicitly. With D0=8B-cA, the first of the three also satisfies q>4B/D0, by the strict upper ratio bound after extending the prefix. Require gcd(c,B)=gcd(c,2q-1)=1 and the above necessary condition at 3. Extend with q, and solve the final pair.

## Direct terminal pair search

Write A,B for the extended prefix, D=4B-cA>0, and x<y for the remaining primes. The exact equation is

    Dxy-2B(x+y)+B+1=0,
    y=(2Bx-B-1)/(Dx-2B).

The denominator is positive (as proved previously). Therefore x>2B/D; the order constraint gives D x^2+B+1<4Bx and hence x<4B/D. The product constraint requires x^2<=N/A. Intersect these with x greater than the last prefix prime. On x>2B/D, the order polynomial D x^2-4Bx+B+1 is increasing, so binary search tightens the upper endpoint. The product function x(2Bx-B-1)/(Dx-2B) has derivative

    2B(D x^2-4Bx+B+1)/(Dx-2B)^2,

which is negative throughout the ordered interval. Thus the product constraint can be enforced by an exact monotone binary search for its first allowed x. Enumerate every prime x in the resulting interval, compute y by exact division, and retain only integral y>x and n<=N. For k>=7 the largest prime must exceed 11, so y divisible by any of 2,3,5,7,11 is impossible; no other primality test is needed if no survivors remain. The defining equation is checked for any survivor. All pruning is necessary, so no genuine exception is lost.

## Sieve coverage and arithmetic

The [C++17 certificate](../sims/pillai_bounded_fast2.cpp) uses an ordinary Eratosthenes sieve. For r=3, at least four primes have been selected, so q<=(N/210)^(1/3); for r>=4, q<=N^(1/4) is no larger for N>=210^4. The prefix before the final two primes has at least five distinct primes, and cannot contain both 2 and 3. Its product is at least 2*5*7*11*13=10010. Thus x<=sqrt(N/10010). The sieve capacity is the maximum of these two integer bounds plus 100; it is not an arbitrary prime cutoff. Assertions check that the prefix compatibility lookahead and every terminal interval are covered.

For N<=10^20 and k<=19, all mathematical products used by the search fit in unsigned 128 bits. In particular A<=N, B<=2^j A for a prefix of j primes, and q^r<=N/A for enumerated q. The root correction may test q+1 or t; even the conservative bound t<=2(N/A)^(1/r) gives B(2t-1)^r<=2^(k+r)N<2^128. The terminal order and product inequalities use D x<4B and A x^2<=N, so both sides are bounded by small multiples of 2^k N. Floating point is only a proposal for the integer root; exact integer powers correct it to the floor. The optional 64-bit terminal loop uses C++ unsigned arithmetic modulo 2^64, with the final exact numerator and denominator proved to fit by their monotonic maxima at high. It therefore agrees exactly with the 128-bit computation.

## Reproduction

Compile:

    g++ -O3 -std=c++17 pillai_bounded_fast2.cpp -o pillai_bounded_fast2

Run (each k can be an independent process):

    ./pillai_bounded_fast2 100000000000000000000 7 19

The local execution used disjoint k shards, 7 through 19. The complete census was:

| k | Terminal prefix/quotient tasks | Nonempty final interval | Prime-x trials | Survivors |
|---:|---:|---:|---:|---:|
| 7 | 21468397 | 19492892 | 4459391031 | 0 |
| 8 | 176669580 | 156276084 | 13640714685 | 0 |
| 9 | 273224340 | 241700789 | 11517495570 | 0 |
| 10 | 187878806 | 166009283 | 4348278312 | 0 |
| 11 | 38630635 | 34103576 | 516223905 | 0 |
| 12 | 1801565 | 1587735 | 13854905 | 0 |
| 13 | 6776 | 5883 | 28639 | 0 |
| 14–19 | 0 | 0 | 0 | 0 |
| Total | 699680099 | 619176242 | 34495987047 | 0 |

All searches completed. No integral terminal pair surviving the small-prime test was found. The exact global fixed-factor results cover k<=6. Consequently no other composite exception exists at or below 10^20. Smaller independent bounded runs at 10^17 and 10^18 also returned zero additional exceptions.

## Scope

This is not a new complete solution to the unrestricted second-minimum question. It extends the lower bound on that question by several orders of magnitude beyond the known first exception; the explicit upper bound N2 remains. A separate small-terminal-gap search with D<=100000 and n<=N2 also found no new example, but that restriction is not needed for this theorem.
