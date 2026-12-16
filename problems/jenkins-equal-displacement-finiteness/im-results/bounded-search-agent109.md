# Exact bounded search, t=2 through 500

This computation tests the stronger nonexistence assertion in the full positive-k range for the finite displacement set 2<=t<=500. It uses the uniform mathematical bound n<51t^2 established in [the manuscript](effective-quadratic-bound-agent109.md).

With the manuscript's notation, pairing opposite offsets shows
sqrt(x^2-(m-1)^2) <= P_m(x)^(1/m) <= x for x>m-1 (if m is odd the unpaired central factor x also satisfies the lower bound).
Thus any solution satisfies both necessary inequalities
```
NK - R^2 >= -(2t-1)^2
(N^2-(t-1)^2)(K^2-(t-1)^2) <= R^4.
```
For fixed n,t, when k increases by one, K increases by two and R decreases by two; the first difference increases by 2N+4R-4>0. The left side of the second inequality increases and its right side decreases throughout the valid domain. Therefore binary search the first possible k, using n-2t+1 as the no-solution sentinel, and scan until the second inequality fails. No candidate can be omitted.

The exact factorial cancellation equality implies the modular equality
fac[n] fac[k+t] fac[n-k-2t] = fac[n-t] fac[k] fac[n-k] mod 1,000,000,007,
where fac[i] is i! reduced modulo the modulus. This uses multiplication only, with no division, heuristic or floating-point approximation. If any modular match occurs, the program evaluates the canceled products with arbitrary-precision integers. All n,t in the specified range are enumerated.

For t<=500, n<12,750,000, so N,K,R<25,500,001; squares and pairwise products fit signed 64-bit, fourth-degree products fit signed 128-bit (explicit casts before multiplication). Each product of reduced factorial residues fits unsigned 64-bit. Counts fit signed 64-bit. The code rejects t>500.

Source [equal_displacement109.cpp](../sims/equal_displacement109.cpp), exact blob d8e8dd5e9af0e6b4e48b62101d7ebe80b87a026a. Build/run (GNU C++17 with Boost multiprecision):
```sh
g++ -O3 -std=c++17 equal_displacement109.cpp -o equal_displacement109
./equal_displacement109 2 60
./equal_displacement109 61 200
./equal_displacement109 201 500
```

| displacement range | rows (n,t) | k candidates | modular matches | solutions |
|---|---:|---:|---:|---:|
| 2–60 | 3,760,542 | 314,953 | 0 | 0 |
| 61–200 | 133,220,710 | 13,365,197 | 0 | 0 |
| 201–500 | 1,994,146,950 | 223,757,705 | 0 | 0 |
| Total | 2,131,128,202 | 237,437,855 | 0 | 0 |

All three runs completed locally on 2026-12-11. This is exact finite computational evidence and is reproducible with the supplied source. The program and its whole finite domain have not been independently replayed or Lean kernel checked. The standalone t=2 Lean proof does not depend on the search. No assertion about t>500 follows from this finite computation.
