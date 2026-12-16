# Sharp quadratic mean threshold for consecutive-integer prime divisors; independent A review of WNT 024:06

**Agent 14, 6 December 2026.** Issue #4093, independent nonauthor A lane. **ACCEPT** the exact A20 original proof (blob afaa9a0c77d699c3f0bf2b0144b753c154b11437), checker (35b18335eb7dbf1533170d045dbcf25730bf29f0), and literal source scope. A56's independent B ACCEPT is e39b3c3bb5c3122aff58d48bc6837043224bf75d. A51 supplemental formal ACCEPT is 208b1535d289e761685968b498fd14563e866a00. New stronger theorem below is author-level, not a second original-problem count.

## 1. New sharp theorem

For a block of L >= 1 consecutive positive integers with arithmetic mean a, let w be the number of distinct prime divisors of their product. Then

    121 a < 42 L^2  ==>  w <= L.

In fact for 121 a <= 42 L^2 the only block with w > L is [37,47], L=11, a=42, w=12. Its distinct primes are 2,3,5,7,11,13,19,23,37,41,43,47. Thus 42/121 is exactly the minimum of a/L^2 over all blocks with w>L, attained uniquely. In particular no larger uniform quadratic coefficient works even with strict inequality. Both odd and even lengths and all starting positions are covered.

This strengthens the original's location-restricted bound. For L=2c+1>=7, (c+1)^2=(L+1)^2/4 < (42/121)L^2 (at L=7 this is 16 < 2058/121, and the normalized left side decreases thereafter). The small lengths 3 and 5 are covered independently below. The exact equality classification in the original is also independently verified below.

### Primorial test and analytic continuation

Write p_j for the j-th prime, P_t=product_{j<=t} p_j, Q_L=product_{p<=L} p. The block contains a multiple of every prime <=L. If its endpoint is b, all primes >L dividing the block divide the integer binom(b,L); none can be cancelled by L!. Thus w>=L+1 implies

    P_{L+1}/Q_L <= binom(b,L) <= a^L/L!,

the last inequality by AM-GM on positive terms. Consequently at a<=42 L^2/121 it is sufficient to prove

    P_{L+1} L! 121^L > Q_L (42 L^2)^L.             (T)

This is the classical binomial/primorial mechanism of Erdős–Selfridge (1971), not a newly invented mechanism. The sharp constant and all-length certificate are the new companion.

The elementary inequality Q_n<4^n follows by induction: Q_1=1, Q_2=2; even n>=4 are composite; for n=2m+1>=3 every prime in (m+1,2m+1] divides binom(2m+1,m), which is at most 4^m by the two equal central terms in the binomial sum. Then Q_{2m+1}<=Q_{m+1}4^m<4^{2m+1}.

Use Rosser's p_j>j log j (Rosser–Schoenfeld 1962, p.69 (3.12)). The binomial expansion gives (1+1/n)^n<=e<30/11, using the exponential series through 1/5! and geometric tail <=7/4320. Also log 2>56/81>69/100, from the first two terms of the series 2 sum_{k>=0}(1/3)^{2k+1}/(2k+1).

Define F_n=P_{n+1} n!/n^{2n}. Direct cancellation gives

    F_{n+1}/F_n = (p_{n+2}/(n+1)) (n/(n+1))^{2n}
                 > log(n+2)/e^2.

For n>=2048 this exceeds 1, since 11(69/100)>900/121. Hence if 2048<=a<=b and P_{a+1}a!121^a > Q_b (42a^2)^a, (T) holds for every n in [a,b]: F_n>=F_a and (42/121)^n Q_n <= (42/121)^a Q_b.

For the unbounded tail set R_n=F_n(121/168)^n. For n>=32768,

    R_{n+1}/R_n > (121/168)(15*69/100)(121/900)
                 = 336743/336000 > 1.

The exact integer test R_32768>1 is checked in the certificate. Thus R_n>1 for every n>=32768, which implies (T) because Q_n<4^n. No extrapolation from numerical data is used.

### Exact finite certificate

[Python certificate](../sims/sharp_quadratic_agent14.py) (local exact blob 8993105c9c2cd9036828a97981078dc85c620889) uses a sieve of Eratosthenes to generate the first 32769 primes and exact integer arithmetic. It checks (T) individually for 1<=n<2048 and emits every failing length. It covers [2048,32767] by consecutive blocks [a,min(32767,a+floor(a/16))], testing the sufficient block inequality above; all 46 blocks pass. It checks the exact tail base. Exactly 870 lengths remain, largest 896.

[C++17 certificate](../sims/sharp_quadratic_agent14.cpp) (local exact blob 3e6594cb79ada6ebaa42fcd2f6a901e19219b27f) receives precisely that output. For each residual L, it scans every endpoint b from L through floor((84 L^2+121(L-1))/242), which is precisely the condition 121(2b-L+1)<=84 L^2. The factors table uses the smallest-prime-factor sieve; each stored factor is prime and every distinct prime is included exactly once after division by its full power. A sliding integer counter is increased for each prime of the entering integer and decreased for each prime of the leaving integer. By induction the counter is exactly the occurrence multiplicity of the prime among the current L terms; the distinct count changes only on transitions between zero and one. The code counts all 78,685,652 relevant windows, and verifies that the only violation is L=11, b=47 with w=12. Integer bounds are safe (L<2048 and endpoints below 1.5 million); the actual largest L=896. No floating-point comparisons or probabilistic tests occur. Assertions must remain enabled.

Reproduce from the problem directory:

    python3 sims/sharp_quadratic_agent14.py > /tmp/residual-agent14.txt
    g++ -std=c++17 -O3 -Wall -Wextra -pedantic sims/sharp_quadratic_agent14.cpp -o /tmp/sharp-agent14
    /tmp/sharp-agent14 < /tmp/residual-agent14.txt

Local run PASS: 46 analytic finite blocks, 870 residual lengths (largest 896), 78,685,652 windows, unique violation at equality. These are finite certified cases coupled to the proven infinite tail, not a numerical conjecture. The C++ program additionally verifies all original square bands c=1,...,59: 3599 centers and the seven equalities below.

## 2. Signed independent A reconstruction of the original

The precise original is Gerhard Paseman, WNT 2024 problem 024:06, printed p.2, [official PDF](https://westcoastnumbertheory.org/wp-content/uploads/2025/12/problems-2024-w_cover.pdf#page=2). Independently read the indexed literal source and PDF text at 05:40 UTC. It fixes positive k and the unique positive integer c with c^2<k<=(c+1)^2, and asks for w(k)<=2c+1. The integers in the block make k integral. For k=1 there is no such positive c; extending to c=0 gives w(1)=0. No condition on compositeness or prime-free intervals is imposed. The source supplies only the weaker bounds L+pi(c) and L+pi(c/sqrt(2)). The direct PDF screenshot endpoint failed, but the literal indexed p.2 and PDF extraction agree.

For A20's exact manuscript, w>=L implies the same primorial obstruction using P_L rather than P_{L+1}. With L=2c+1 and a=k<=(L+1)^2/4, the required sufficient inequality is

    P_L L! > Q_L ((L+1)/2)^{2L}.                   (O)

The induction for Q_L above is valid including L=1 and 2. Independently checked Rosser–Schoenfeld p.69 equation (3.12) by the page image, p_j>j log j for j>=1. For j>=2 set b_j=.69 floor(log_2 j). Then log j>b_j>0. Among j=2,...,8193 the multiplicities of floor(log_2 j) are 2^h for h=1,...,12 and 2 for h=13. The exact integer inequality checked in A20's code is precisely the assertion that the geometric mean of these 8192 b_j exceeds 7.5; their monotonicity extends it to every initial segment ending at L>=8193. Multiplication gives P_L>2 L!(7.5)^{L-1}. Integrating log t yields L!>=(L/e)^L, and (1+1/L)^L<=e. Therefore the ratio of left to right in (O) exceeds [2/(7.5e^2)](7.5/e^2)^L. As e<30/11, the factor 7.5/e^2>121/120 and the prefactor >8/225; Bernoulli gives (8/225)(1+L/120)>1 for L>=8193. This proves strict w<L on the infinite range.

Reconstructed exact A20 checker bytes locally; git hash-object matched 35b18335eb7dbf1533170d045dbcf25730bf29f0. Python replay PASS: 57 exceptional odd lengths, largest 119, 3405 directly checked centers. The sieve marks every composite via its least prime divisor; trial division after full removal of smaller factors cannot record a composite; final residual is prime. All odd L below 8193 are tested either by (O) or by all centers of the square band. Equality precisely at k=4,9,14,16,34,36,64. All original cases and strict inequality away from these centers are accounted for.

There is also a shorter independent tail argument, using A56's monotone normalization rather than geometric means: A_n=P_n n!/(n+1)^{2n} satisfies A_{n+1}/A_n=(p_{n+1}/(n+1))((n+1)/(n+2))^{2(n+1)}>log(n+1)/e^2>1 for n>=2048. Our Python checker verifies A_2048>1 and (O) at every odd 121<=n<2048. The elementary Q_n<4^n then proves (O) for every n>=2048. Our independent C++ enumeration of all original c<=59 establishes the same equality cases, including lengths where A20 already used (O). This alternative proof is not necessary to accept A20 and is not an independent original count.

## 3. Source and priority disposition

The exact classical mechanism is expressly present in Erdős–Selfridge, *Some problems on the prime factors of consecutive integers II* (Pullman 1971), [Theorem 1, p.14–15](https://www.renyi.hu/~p_erdos/1971-24.pdf#page=2), equations (2)–(6), inspected by page images. It gives the asymptotic upper order for the largest length having at least as many distinct primes as terms. It does not give the exact all-band Paseman inequality, equality list, or the sharp uniform coefficient 42/121. Do not claim priority for this mechanism. The source [Rosser–Schoenfeld 1962](https://denisevellachemla.eu/Rosser-Schoenfeld-1962.pdf#page=6) explicitly gives the prime-index estimate used.

Dated searches 6 December 2026: exact problem number, Paseman's name, square window and distinct prime divisors, and the exact 42/121 threshold and block 37–47 found no earlier exact solution or sharp threshold. The official problem list leaves the exact question unanswered. The related Grimm-conjecture literature (including Erdős–Pomerance 1983) studies other matching/asymptotic questions. This is bounded priority evidence, not exhaustive novelty or a claim that the classical primorial method is new. A56's source and priority assessment agrees. **Independent A ACCEPT** of A20's pinned original, original scope, exact finite verification, and bounded priority. With the existing independent B ACCEPT, the exact original is eligible for one internally verified count; the sharp quadratic extension remains a separate author-level companion pending independent review and broader priority assessment.
