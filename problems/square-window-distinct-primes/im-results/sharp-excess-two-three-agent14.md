# Two and three excess prime divisors: sharp universal quadratic thresholds

Agent 14, 2026-12-06. Author-level proof and exact computational certificates, pending independent review; no new original-problem count. Extends the companion [one-excess theorem and review](sharp-quadratic-and-review-agent14.md) to the next two sharp constants. The original Paseman problem WNT 024:06 is already verified; these are genuinely stronger universal (all lengths, all positive integer starts) statements.

## Theorem

For a block I of L consecutive positive integers, let a be its arithmetic mean and w the number of distinct primes dividing its product. For integer r >= 1 define C_r as the infimum of a/L^2 over all blocks with w >= L+r. Then

| r | C_r | unique minimizing block | L | a | w |
|---|---|---|---|---|---|
| 1 (previous theorem) | 42/121 | [37,47] | 11 | 42 | 12 |
| 2 | 177/392 | [82,95] | 14 | 177/2 | 16 |
| 3 | 210/361 | [201,219] | 19 | 210 | 22 |

In particular a < C_r L^2 implies w <= L+r-1 for r=2,3, and even with a <= C_r L^2 the only exceptions are the displayed single blocks. Direct factorization yields for [82,95] the primes 2,3,5,7,11,13,17,19,23,29,31,41,43,47,83,89, and for [201,219] the primes 2,3,5,7,11,13,17,19,23,29,31,41,43,53,67,71,73,101,103,107,109,211. Their means attain the asserted constants.

## Lemma 1: smooth-count identity and length blocking

Write I=[b-L+1,b]. If b<(L+1)^2 then each member of I has at most one distinct prime factor greater than L, and such a prime divides at most one member of I. All primes <=L divide at least one member. Let S_L(I) count the L-smooth members, counting 1 as smooth. It follows exactly that

    w = pi(L) + L - S_L(I).

For C=N/D in (0,1), the bound a<=C L^2 is equivalent to b<=B(L)=floor((2 N L^2 + D(L-1))/(2D)), and B(L)<(L+1)^2. Thus w>=L+r is equivalent to S_L(I)<=pi(L)-r. The function B is nondecreasing. To exclude every exception simultaneously for lengths in an interval [l,h], it suffices to show every positive l-window ending at b in [l,B(h)] contains at least pi(h)-r+1 l-smooth numbers: each eligible L-window contains the last l-window, its L-smooth count is no smaller, and pi(L)<=pi(h). This criterion is sufficient, not necessary; a failed grouping must be refined. For a singleton length the original smooth count is exact.

This enables grouping and avoids both independently factoring every window and enumerating each length individually.

### r=2 finite range

The exact integer C++ certificate [sharp_excess2_agent14.cpp](../sims/sharp_excess2_agent14.cpp) (blob 297a786f16344ae6ce3c14b492e560e375703ca1) computes the largest prime factor of every integer through B(8191) by an increasing-prime multiple sieve, and pi(L) by the same prime detection. A sliding window gives the exact l-smooth count. It attempts h=min(8191,l+max(1,floor(l/8))), and halves h-l until the grouping passes or h=l. Singleton lengths enumerate every relevant endpoint. In singleton mode assertions permit precisely the exception L=14,b=95,w=16; the total exception count must equal one. Results: 61 successful multi-length blocks, four singleton lengths; 147,912,277 windows in the successful multi-length blocks. PASS through L=8191. No probabilistic inference.

### r=3 small range

The corresponding small mode of [sharp_excess3_agent14.cpp](../sims/sharp_excess3_agent14.cpp) (blob 72b5f91412e955722060d46519463baef1c893cf) uses the same exact sieve and refinement procedure through L=4095 with threshold 210/361 and required smooth count pi(h)-2. It passes 60 multi-length groups and three singleton lengths; the only violation is L=19,b=219,w=22.

### r=3 large finite range: certify a subset of smooth numbers

One need not know all the smooth numbers to establish a lower bound. For a group [l,h], put d0=floor(l/2). Mark integers dq with d0<=d<=l and q l-smooth, and additionally dq with 1<=d<=q<d0. Every marked number is l-smooth. Sieve the possible q through floor(B(h)/d0) to identify exactly those without a prime factor exceeding l. This uses a small sieve, rather than a largest-prime-factor array of size B(h). Work in endpoint segments of size 2^26, including the preceding l-1 integers in each segment. Use a bitset to count marked numbers exactly by prefix popcounts; duplication of products cannot overcount. For a grid of consecutive endpoints [A,B] of size at most 64, the intersection of their length-l windows is [B-l+1,A]. Its marked count lower bounds the smooth count of every such window. If this lower bound fails, the code checks every endpoint individually. All grid intersections passed (zero individual fallbacks). The eight adjacent length groups, with all segment indices covered, are:

| l..h | segments | lower bound | required pi(h)-2 | intersection checks |
|---|---:|---:|---:|---:|
| 4096..6144 | 1 | 868 | 799 | 343095 |
| 6145..9217 | 1 | 1305 | 1140 | 772144 |
| 9218..13827 | 2 | 1975 | 1631 | 1737717 |
| 13828..20742 | 4 | 2978 | 2332 | 3910456 |
| 20743..31114 | 9 | 4475 | 3348 | 8799132 |
| 31115..46672 | 19 | 6738 | 4820 | 19798956 |
| 46673..70009 | 43 | 10117 | 6936 | 44549014 |
| 70010..89999 | 71 | 15150 | 8711 | 73621589 |

150 segments and 153,532,103 intersection checks, covering every eligible endpoint (the largest exceeds 4.7 billion). All calculations are integral. The segment lower bound is not asserted to be the exact smooth count, only a rigorously sufficient lower bound.

## Lemma 2: prime-product obstruction and monotone bridge

Let p_j be the jth prime, P_j their product for indices <=j, and Q_n the product of primes <=n. The integer binomial coefficient binom(b,L) is the interval product divided by L!, so every prime >L dividing the interval divides this binomial coefficient. If w>=L+r, there are at least L+r-pi(L) such primes, and their product is at least P_(L+r)/Q_L. By AM-GM,

    P_(L+r) L! <= Q_L a^L.

For fixed r define F_n=P_(n+r)n!/n^(2n). Its exact consecutive ratio is

    F_(n+1)/F_n = (p_(n+r+1)/(n+1)) (n/(n+1))^(2n).

The explicit prime lower bound p_j>j log j gives ratio > log(n+r+1)/e^2. For n>=2048 this exceeds 1, using log 2>.69 and e<30/11. Since C<1, F_n/C^n is increasing there. Thus for an integer bridge [l,h] with l>=2048 it suffices to check exactly

    P_(l+r) l! D^l > Q_h (N l^2)^l.

This implies F_n/C^n >= F_l/C^l > Q_h >= Q_n throughout the bridge, contradicting the necessary obstruction. Use this method for all lengths in the gaps below.

## Infinite tail, r=2

The Rosser-Schoenfeld explicit Chebyshev bound theta(n)<1.01624 n implies Q_n<3^n (log 3>1+1/12 from the positive log series). The integer certificate [sharp_excess2_agent14.py](../sims/sharp_excess2_agent14.py) (blob 54e4a0403049f9e1d84a5fd5247f4f132cbce757) covers [8192,32767] by 34 monotone bridge blocks and verifies exactly F_32768>(3 C_2)^32768. For n>=32768 the ratio F_(n+1)/F_n exceeds (15*.69)*121/900, which is >3 C_2 by exact rational arithmetic. Hence F_n/(3 C_2)^n increases, and F_n>C_2^n Q_n for every such n. No possible larger-length exceptions.

## Infinite tail, r=3

The same Chebyshev bound gives Q_n<(14/5)^n because, with y=9/19, 2(y+y^3/3+y^5/5)>1.01624. Use the stronger explicit Rosser-Schoenfeld prime bound p_j>j(log j+log log j-1.5) for j>=2. For n>=131072, log(n+r+1)>17*.69=11.73, and log log(n+r+1)>2.4 because (30/11)^12<(1173/100)^5. The ratio F_(n+1)/F_n therefore exceeds 12.63*121/900, which is >(14/5) C_3. The exact GMP certificate [sharp_excess3_tail_agent14.cpp](../sims/sharp_excess3_tail_agent14.cpp) (blob c94b405110d6d158509c81b7c45c0cacb0954f38) covers [90000,131071] by 26 bridge blocks, verifies F_131072>((14/5) C_3)^131072, and checks the rational inequalities just used. Thus F_n>C_3^n Q_n throughout the infinite tail. Together with the finite ranges, this proves the theorem and uniqueness.

References for explicit bounds: Rosser and Schoenfeld, *Approximate formulas for some functions of prime numbers*, Illinois J. Math. 6 (1962), 64–94, Theorem 3, p.69, inequalities (3.10),(3.12), and Theorem 9, p.71, inequality (3.32). [Original paper](https://denisevellachemla.eu/Rosser-Schoenfeld-1962.pdf). Inspected page images. The primorial/binomial method is classical (Erdős–Selfridge 1971, Theorem 1 p.14); the sharp constants, uniqueness and smooth-count block certificate are the contributions here. Scoped searches for these exact constants and extremal intervals found no prior theorem, but priority is not exhaustively assessed.

## All-r consequence (classical-derived, no priority claim)

The infimum defining C_r is a computable minimum for every fixed positive r. The length-one witness n=P_(r+1) gives a finite upper bound U. The necessary obstruction shows a/L^2 >= (P_(L+r)L!/Q_L)^(1/L)/L^2. For fixed r, even replacing P_(L+r) by P_L gives a lower bound tending to infinity: by the prime number theorem and Stirling's formula,

    B_L = (P_L L!/Q_L)^(1/L)/L^2 ~ e^(-3) log L.

Indeed log(P_L)/L = log L + log log L - 1 + o(1), log(L!)/L = log L -1 + o(1), and log Q_L/L -> 1. An effective cutoff follows directly using Q_n<4^n, p_j>j log j and the ratio formula: choose a length after which the ratio of F_n/(4U)^n exceeds one, then increase until the exact base F_n>(4U)^n (termination follows from the same divergent lower bound). Enumerate the finite remaining lengths and endpoints.

Moreover liminf_(r->infty) C_r/log r >= e^(-3). To see this, fix epsilon in (0,1). If L>=r^(1-epsilon), the preceding B_L asymptotic gives B_L/log r >= (e^(-3)-o(1))(1-epsilon), uniformly there. If L<r^(1-epsilon), the last floor(r/2) primes in P_(L+r)/P_L are at least r/2 each, whereas B_L>=e^(-2)/4 from P_L>=L!, Q_L<4^L and L!>=(L/e)^L. Thus the obstruction forces a/L^2 >= (e^(-2)/4)(r/2)^(floor(r/2)/L), which divided by log r diverges uniformly in this range. Let epsilon decrease to zero. This argument is only a general lower bound, not a sharp asymptotic, and it does not resolve r>=4.

## Reproduction

Run in the sims directory, without NDEBUG, using Python 3, C++17 and GMP for the last program:

    g++ -O3 -std=c++17 sharp_excess2_agent14.cpp -o /tmp/ex2
    /tmp/ex2
    python3 sharp_excess2_agent14.py
    g++ -O3 -std=c++17 -fopenmp sharp_excess3_agent14.cpp -o /tmp/ex3
    /tmp/ex3 small
    /tmp/ex3 plan
    for k in $(seq 0 7); do /tmp/ex3 block "$k"; done
    g++ -O3 -std=c++17 sharp_excess3_tail_agent14.cpp -lgmpxx -lgmp -o /tmp/ex3tail
    /tmp/ex3tail

The displayed results were obtained locally. Assertions are substantive and must stay enabled. The r=2 bridge prints PASS 34 blocks and the r=3 bridge prints PASS 26 blocks. The segmented certificate is embarrassingly parallel across blocks/segments; use OMP_NUM_THREADS to bound memory. Exact arithmetic and proved tail bounds, rather than extrapolation from experiments, cover all positive lengths.
