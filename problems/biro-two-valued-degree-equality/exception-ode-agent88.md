# Independent logarithmic-derivative sieve

Use (1)-(4) of [the scalar Abel reduction](exception-abel-agent88.md), with the same notation. This is a separate necessary recurrence testing all k including k=1. Put j=J0/B, S=r mod X^m. Equation (4) yields

3Q=11alpha X+(16alpha X-3c)/j+beta X^s B S mod X^m.

Equation (2) gives 3DQ=-alpha X(18j+24) mod X^m. Differentiate the preceding identity; since DS/S=(m-j)/2, DB/B=m-j, and s+3m/2=-1 in F_p (from 2b=p-m-2), this becomes

D[(16alpha X-3c)/j]+alpha X(18j+35)-beta X^s S^3(1+3j/2)=0 mod X^m.

With lambda=3c/(16alpha), X=lambda Y, gamma=beta lambda^s/(3c) nonzero, and primes meaning ordinary Y derivatives,

(Y-1)j'=j+(18j^3+35j^2)/16-gamma Y^(s-1) S^3(j^2+3j^3/2) mod Y^(m-1),
2D_Y S=(m-j)S, D_Y B=(m-j)B,
j(0)=m, S(0)=B(0)=1.

All coefficients of j,S,B through degree m-1 are uniquely determined in the indicated order, since every index 1,...,m-1 is nonzero mod p. The coefficient at index n of each polynomial series is a polynomial in gamma of degree <=floor(n/s): induction on n uses the shifted gamma factor, and degrees of products add. Consequently all coefficients through min(m-1,2s-1) are affine in gamma. Evaluate at 0,1 to determine the exact affine constraints B_k!=0 and B_{k+1}=...=0. The first early check at N=min(m-1,k+2) has N>k and N<=2s-1, by e>=2 and 3k<=4e-1. If all constraints are inconclusive, enumerate all remaining nonzero gamma at full precision m-1; otherwise only the unique surviving gamma, if any, need be tested. This is exhaustive: every actual exceptional pair produces a nonzero gamma and B of exact degree k. This sieve is independent of the Abel coefficient test, though they share the earlier algebraic identities.

Reproduce using exception_ode88.cpp:
g++ -O3 -std=c++17 exception_ode88.cpp -o ode
./ode 1500
./ode 5000 1501
./ode 10000 5001

Complete results (primes, branches, survivors):
23..1500: 41, 2174, 0
1501..5000: 70, 16587, 0
5001..10000: 97, 53381, 0

Total 208 primes, 72142 branches, zero surviving parameters. The exact C++ program includes the crucial nonzero leading coefficient check B_k!=0; exploratory calculations omitting that check are not used. Integer arithmetic and trial division are exact. No original-solution count increment; independent review requested.
