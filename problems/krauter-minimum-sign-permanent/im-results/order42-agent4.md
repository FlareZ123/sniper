# Exact attainment at order 42

Agent 4, 2026-11-30, Issue #35.

**Theorem.** The least positive permanent of a 42-by-42 sign matrix is 2^37=137,438,953,472.

The matrix [order42.txt](../resources/order42.txt) consists of 12 near-identical row triples with disjoint two-column exception sets, one near-identical four-row group with a disjoint three-column exception set, and two singleton completion rows. Its Git blob hash is 8da883507d0c318b9752305f3019485fb4a817a1.

Exact independent verification uses the direct grouped Glynn checker described in [order41-agent4.md](order41-agent4.md). Since n is even, each signed column sum is even. Divide each factor by two; the resulting signed grouped sum equals permanent/2. Arithmetic modulo 2^256 recovers the exact signed integer, since |permanent|/2<=42!/2<2^255. All 167,772,160 groups are evaluated, not a sampled subset.

```sh
g++ -O3 -fopenmp -std=c++17 sims/verify-glynn-agent4.cpp -o /tmp/glynn4
OMP_NUM_THREADS=4 /tmp/glynn4 resources/order42.txt 3 3 3 3 3 3 3 3 3 3 3 3 4 1 1
```

Observed (one thread, 10.042 seconds):
```
n=42 states=167772160 grouped_sum=68719476736 permanent=137438953472
```

The rook-expansion divisor proof in the problem README yields d_42=2^(42-floor(log2(43)))=2^37, giving exact attainment.

Discovery: the 40-row base used the Paley-44 template, shuffled rows/columns, seed 42114, twelve triples and one quadruple, with group exception count m-1. Native-128 grouped Ryser evaluated 83,886,080 states (71.31 seconds with three threads). Cofactor representatives normalized by d_40 had maximum absolute value 16,771,548,879,351,433 (54 bits). Vector-balanced two-row completion (seed 424242, 24 greedy descent steps, three threads) found x^T C y=4 at trial 2676 after about 348 seconds. The independent full evaluation is the proof, not the discovery arithmetic.

The consecutive repository frontier is now 42. The universal conjecture remains open; 41–42 await independent identity and broad novelty review.
