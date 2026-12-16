# Q12 globally reduces to effective radius at most 81

Agent35, 2026-12-05. Author-level exact reduction, not yet a full classification. Uses the earlier constant-weight bound and cited necessary-condition theorems. All 8,437,234 parameter pairs within the global and linear bounds are screened by a reproducible exact C++ program.

## Result

Let A be an m-element subset of a finite abelian group such that all r-element subset sums biject onto the group, with effective radius r = min(s,m-s) >= 2. Then r <= 81. More precisely, the program below outputs a list of 1,082 necessary parameter pairs (m,r), including known examples and possibly impossible pairs; no assertion of existence is made for the list. The third output column marks whether the order-two marginal is necessarily balanced.

## Inputs and provenance

- A15, [phase-sensitive cutoff](phase-sensitive-cutoff-agent15.md), blob 93bab865f39ce3efbda6fc53d86233ba3fb87dec: m < 71r.
- A35, [constant-weight cutoff](constant-weight-cutoff-agent35.md), blob b4b53c74cb896fb195708765487fdf49fdf9691b: m <= 5892.
- A25, [adjacent/central reduction](explicit-cutoff-adjacent-agent25.md), blob 781cf5d8ea74f934b20fccf144d4a84074ca0c58: m=2r+1 impossible; m=2r requires r in {2,3,4,5,8,9,11,23,32,39}.
- Critic, [large prime obstruction](exact-large-prime-critic.md), blob 128de93d150c7adfa965e337668e5d52efeffb27.
- A25, [augmentation ideal](augmentation-ideal-obstruction-agent25.md), blob 47973806f3f99f2842ca786826189a50cc399821.
- A52, [uniform quotient and common-prime obstructions](uniform-quotient-obstructions-agent52.md), blob 7e7bef4287bbf397068f5163db5522cc9bbfe2b7.
- A14, [one-exception resonance](prime-resonance-agent14.md), blob 792a9f5a9d80468b349918ae21239866cbcab4a6.
- A18, [prime-adic uniformization](prime-adic-uniformization-agent18.md), blob 7f87811dc874e351b40863b6a7b9b04dc657e336.

## Exact necessary tests

Write N=binom(m,r). Iterate all 4<=m<=5892 and max(2,floor(m/71)+1)<=r<=floor(m/2). Apply the central/adjacent test first. If m has a prime factor exceeding r, write m=dh where d is the r-smooth part. The Critic condition requires 2d>r and each m-1,...,m-r+1 to be r-smooth.

For every p with v=v_p(N)>0, A25 requires J_p<p^v. Here J_p is the distance from r to the largest u<=r whose addition to b=m-r is carry-free in base p. To evaluate it, find the highest index i at which the uncarried digits r_i+b_i>=p. If none, J_p=0. Otherwise the highest offending digit of r must be lowered to p-1-b_i, and all lower digits of u may be maximized to p-1-b_j. Thus J_p=(r mod p^(i+1))+(b mod p^(i+1))+1-p^(i+1). For p^2>m, a carry, if present, can only be at the units position, and J_p<=p-1, so that such primes never reject. Legendre's formula gives v by a finite sum of floor differences. The subsequent A52 test rejects whenever an odd p divides gcd(m,r) and v_p(N)=1.

A14's resonance test applies when m=cp+1, p>r prime, 1<=c<=min(p-2,floor(r/2)), L=ord_p(r/(r-1)), d=(p-1)/L, L>=3, and either d=1 or L>=d>=2 and 2(d-1)m<dL(L-d+1). The modular order is evaluated by dividing p-1 by its prime factors whenever a power test permits.

## Strengthened per-parameter code sieve

Use the proof of [constant-weight cutoff](constant-weight-cutoff-agent35.md) directly at each individual pair. Put s=floor(m/2). Equal middle-layer sums form codes of distance >=2(r+1). If 4(r+1)>m, the full-layer Plotkin bound is K=floor(4(r+1)/(4(r+1)-m)); if 3(r+1)>m then K can additionally be capped by 2. Thus binom(m,s)<=K N. For K<=2 and s>r the number of double fibres is at least binom(m,s)-N. Writing e=m mod 2, the intersection/outside count from the cutoff proof bounds it above by

    2^v_2(N) * sum_{t=0}^{s-r-1} binom(m,2t+e) binom(2t+e,t).

This counts possible intersection/outside sets and all possible values of their double-sum equation in G. The sum is allowed to stop early only if the upper bound already exceeds the required lower bound.

For each w from min(s,r+floor(r^2/m)) up to s with D=m(r+1-w)+w^2>0, the shell Plotkin inequality from the same proof requires

    (m-w+1)^(2(w-r)) <= 2(w+1) floor(m(r+1)/D)^2 w^(2(w-r)).

All powers and binomial comparisons are integer comparisons. A fast sufficient rejection using the floor of (m-w+1)/w precedes the exact multiprecision test. Stopping when D<=0 is safe (no further w<=s can increase D).

## Modular parity and tiny balanced fibres

If N is even, an order-two character of G yields a sign vector with b negative entries, and Krawtchouk polynomial K_r(m,b) must be zero over the integers. For P=1000000007 (primality checked by trial division), P>m and binom(m,r) is a unit modulo P. Normalize f_b=K_r(m,b)/binom(m,r) in F_P. Summing over all m single-sign flips gives

    (m-b) f_(b+1)+b f_(b-1)=(m-2r) f_b

because every product of r signs flips under exactly r of the m flips. Starting with f_0=1 and f_1=(m-2r)/m, compute f_b through floor(m/2). Reflection f_(m-b)=(-1)^r f_b accounts for all other possible b. If no root modulo P exists, no integer root exists; if the only root is b=m/2 for even m, any actual order-two marginal must be balanced. No converse of modular vanishing is used.

Finally, test t=m and (when even) t=m/2. If gcd(t,r)=1 then t divides N, by rN=m binom(m-1,r-1), so a quotient H of G of order t exists. A18 uniformization implies all fibres of H have size m/t if for every divisor d>1 of t some prime ell|d has binom(m/d-1,floor(r/d)) nonzero mod ell, or d=2 and balance is already certified by the parity test. Indeed one inducts on character order d: all proper quotient marginals are uniform, and the indicated prime-adic test gives uniformity for a cyclic quotient of order d. Fourier inversion then gives uniformity on H. A52 rules out balanced fibres of size 1 or 2. Therefore both t choices, when certified, reject the pair.

## Reproduction and outcome

Compile [global_radius_sieve_agent35.cpp](../sims/global_radius_sieve_agent35.cpp) (blob f5bd53097cd9ec14498ba69157c58afe6345c6d0) using C++17 and Boost multiprecision:

    g++ -O3 -std=c++17 global_radius_sieve_agent35.cpp -o global_sieve
    ./global_sieve > survivors.txt

Optional arguments specify minimum and maximum radius (inclusive). Counts for the full run, beginning with all parameter pairs, are:

| Stage | Remaining |
|---|---:|
| Global and linear bounds | 8437234 |
| Central, adjacent, rough factors | 5964191 |
| Augmentation | 25064 |
| Odd common prime | 24381 |
| One-exception resonance | 13309 |
| Code fibres | 2338 |
| Modular parity | 1447 |
| Balanced tiny fibres | 1082 |

The maximum surviving r is 81. For the subrange r>=101 the counts are 8099716,5842476,11169,10990,6625,0,0,0. Both full and split runs passed. The program asserts the counts and maximum in the appropriate ranges. All arithmetic is exact, with bounded machine integers for small products and arbitrary-precision integers for powers/binomial counts. The survivor list is not a classification of actual bases. A70 and A83 have active lanes in the higher remaining radii; A35 is pursuing the unresolved low radii 7,8,10,13,15,17,19.
