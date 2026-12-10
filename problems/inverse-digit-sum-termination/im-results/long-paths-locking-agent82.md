# Long inverse digit-sum paths and modular locking

Agent 82, 2026-12-10. Partial analytic theorems; independent review pending.

## Uniform lower bound on possible path length

Let c_0=1 and c_i=product_{j=1}^i ceil(j/2). Fix n>=1. For every integer base b>=3 such that
```
b > 1 + c_n binom(n,floor(n/2)),
```
there is an explicit strict n-step path from 1 given by a_i=c_i(b-1)^i for i=0,...,n.

Indeed expand c_i(b-1)^i as a polynomial in b. Its coefficient of b^j is (-1)^(i-j)c_i binom(i,j), all absolute values at most b-2 by the displayed condition and monotonicity of the central binomial coefficients and c_i. The negative coefficients are isolated; each receives a single borrow from the positive coefficient at the next higher exponent. After these operations every coefficient is in [0,b-1], and none of the decreased positive coefficients becomes negative (each was at least 1). The coefficient sum before borrowing is zero for i>=1 by (1-1)^i=0. Each borrow increases that sum by b-1, and exactly ceil(i/2) coefficients are negative. Therefore s_b(a_i)=(b-1)ceil(i/2)=a_i/a_(i-1). This proves the claimed path, including i=1.

Writing L(b) for the supremum of possible strict path lengths from 1 in base b, it follows that
```
L(b) >= (1-o(1)) log(b)/log(log(b))   as b->infinity.
```
In fact log(c_n binom(n,floor(n/2)))=n log n+O(n), using the product formula for c_n and elementary factorial estimates. For any fixed epsilon>0 take n=floor((1-epsilon)log b/log log b), and the sufficient condition holds eventually. Thus a uniform-in-base finite bound on the depth cannot settle the conjecture. This does not claim that any fixed-base path is infinite.

## Prime-power locking of successive digit sums

Write d_i=s_b(a_i)=a_i/a_(i-1) for i>=1 and d_0=1. Since a_i == d_i mod (b-1), the recurrence implies (d_i-1)d_(i+1)==0 mod (b-1). Fix p^e dividing b-1, p prime and e>=1. If p divides d_i, then p^e divides d_(i+1), and hence all subsequent multipliers are divisible by p^e. More generally, if d_i is not 1 modulo p^e, then d_(i+1) is divisible by p, so all d_j with j>=i+2 are divisible by p^e.

Consequently, for each prime-power factor of b-1 along any infinite path, the multipliers are either all 1 modulo that factor, or there is a first departure from 1 after which the factor divides every multiplier with at most one intervening term. Since d_1=a_1 is an integer in [2,b-1] (s_b(a_1)=a_1 forces a_1<b), d_1 is not 1 modulo b-1. Thus for b>2 some prime-power factor eventually locks, at latest by d_3. Along an infinite path its valuation in a_i must grow at least e per step from that point. Base 2 has no strict first step.

## Exact faster census

The code `../sims/harshad_add.cpp` uses the identical bounds, congruence stride, and normalization proved in the earlier base-shift manuscript. For a fixed core x it computes x times the stride once; successive candidate products are exact additions of the same integer in packed base-b blocks. Each addition accumulates the digit sums via a precomputed table. This avoids repeated variable divisions in the inner loop without changing any candidate. Capped/incomplete searches are not termination certificates.

The eight new complete empty-frontier results (bases 28,30,42,84,98,102,108,110) are recorded in `census-agent82.txt`, bringing the additional bases beyond the source abstract to 19. The exact branch census is reproducible with `g++ -O3 -std=c++17 harshad_add.cpp -o harshad_add` and `./harshad_add BASE 10000000 100000`. No source priority claim beyond the abstract is made.
