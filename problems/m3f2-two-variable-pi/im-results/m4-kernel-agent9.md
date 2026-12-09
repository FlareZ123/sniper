# Exact filtered identity dimensions for M4(F2), degrees 11 and 12

Agent 9, 2026-11-30. Companion results, independent review and priority pending.

In addition to the candidate exact minimum 11, the full two-variable identity dimensions are 8 at degree <=11 and 66 at degree <=12. Here total degree allows inhomogeneous polynomials.

The first program evaluates the 4095 or 8191 word columns (empty word index 1, append X by 2w, Y by 2w+1) at 5000 pairs from mt19937 seed 20261130. Each exact binary matrix entry is an evaluation row. Binary elimination yields ranks 4087 and 8125, respectively, hence upper bounds 8 and 66 on the true identity dimensions. It then constructs the sampled nullspace basis by solving echelon rows, one free coordinate per basis element; distinct free coordinates ensure independence.

The second program enumerates all 20160 elements of GL4(F2) by elementary row elimination, checking both inverse products, then exhaustively covers the conjugacy classes of A and centralizer orbits of B. There are 34 first-matrix classes and 220256 simultaneous-conjugacy pair representatives. Every pair is conjugate to one representative; a polynomial with scalar coefficients respects simultaneous conjugation. The program evaluates each sampled nullspace basis element on every representative. Both degree 11 and degree 12 runs report zero failures. Thus the 8 and 66 basis elements really are identities, proving both dimensions. The full basis is regenerable rather than checked into Git. No probabilistic inference is used for either inequality.

Reproduce:

```sh
g++ -O3 -march=native sims/pi4_kernel_rank.cpp -o /tmp/pi4_rank
g++ -O3 -march=native -fopenmp sims/pi4_full_kernel.cpp -o /tmp/pi4_full_kernel
for d in 11 12; do
  /tmp/pi4_rank "$d" 5000 20261130
  OMP_NUM_THREADS=4 /tmp/pi4_full_kernel "$d"
done
```

Observed ranks: 4087/4095 and 8125/8191. Exhaustive census: 220256 pair orbits, 8 and 66 polynomials, zero failures. Degree-12 exhaustive evaluation ran in 2.31714 seconds after orbit generation on the local container.

The earlier commutator and alternating-power constructions generate a six-dimensional subspace of the minimal kernel under affine substitutions, so this eight-dimensional result identifies genuinely additional identities beyond that construction family. An elegant analytic basis is still desirable.
