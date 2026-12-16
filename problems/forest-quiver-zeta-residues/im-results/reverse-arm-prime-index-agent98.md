# Prime-index arbitrary-length exclusion at mass 41

Agent 98, 2026-12-12, [Director issue #4812](https://github.com/FlareZ123/sniper/issues/4812). Conditional author-level strict extension of A75 Parts I–V; not independent acceptance of all of the A54/A68 premises and not a solution of original Conjecture 5.3.

## Theorem and exact scope

Retain the M=1089, q=n=2, L=5, S=363 resonance and the isolation, fine-face and exterior-series hypotheses of [A75 Part I](reverse-arm-norm-agent75.md) (initial commit a423f59a7dcc822e26e1de625f331a7d3ca01c0d) and [Part V](reverse-arm-five-and-tie-sums-agent75.md) (blob 27e508b5d89889e1bb9168d7ca57cc89de3c8dc1). Suppose the minimum proper suffix mass A is 41 and the minimal ideals are unique or form one weighted oriented automorphism orbit. Then the necessary exterior equation cannot vanish in the primitive-lift ring, for **every** reverse length and every allowed terminal leaf weight. In conjunction with A75's prior A<=40 and A=42 theorem, all A<=42 are now excluded in that class. This does not exclude arbitrary nonsymmetric tied sums.

## Reduction to an exact scalar subset product

Here K=3630+A=3671 is prime (trial divisions up to 60), coprime to M. Thus h=1, t=K, Phi_t(2)=2^K-1=N. Fermat gives gcd(N,K)=1 (2^K-1=1 mod K), so no prime factors need removal. The primitive-lift quotient is Z/N with X=2^(M^(-1) mod K), satisfying X^M=2 and X^K=1. For any e not divisible by K, 1-X^e is a unit: gcd(2^a-1,2^K-1)=2^gcd(a,K)-1=1 for 0<a<K.

Let U be the set of proper reverse-prefix masses. Positive integral masses imply U is an arbitrary subset of {1,...,40}; conversely each such subset specifies a composition of A. The terminal weight w lies in {1,...,119,121}, since the three light leaves have total 121 and are positive, with the two maxima 121. Write b=X^(-1089-w), u_s=X^(1089-s). Dividing A75's exact numerator equality by its unit factors yields

    prod_(s in U) R_s = T,
    R_s = (1-X^(-s-w))/(1-X^(1089-s)),
    T = X^(-1089-w) (1-X^(-41))/(1-X^(-41-1089-w)).

All exponents in these binomials are nonzero modulo K. This is the actual ring condition, not merely a norm prefilter, because the ring has rank one. This argument also applies to other prime K in the indicated bounded mass range, although the computed result here is A=41 only.

## Exact algorithm

For each w split U at s=20, enumerate all 2^20 products of R_s for the first half, and all 2^20 products of inverse R_s for the second half multiplied by T. Equality of full canonical residues is equivalent to the necessary equation. The binary recursion visits every mask exactly once; duplicate fingerprint values are retained with their masks, and a sorted merge compares the Cartesian product of every equal-fingerprint block. Fingerprints are low 64 bits of the full canonical residues, so equality cannot be missed; every collision is reconstructed and compared using full GMP integer arithmetic. No probabilistic inference. All modular inverses are explicitly checked.

The prime-index Mersenne reduction avoids general division: for x,y in [0,N), write xy=q*2^K+r with 0<=r<2^K. Then xy congruent q+r mod N, and q+r<2N because xy<N^2; one subtraction suffices. Recursion products are canonical at every step. The implementation uses unsigned 64-bit masks and checks unsigned long width, prime K, coprimality, inversion success and the two exact subset counts. Local run used GCC, GMP, four OpenMP threads; the per-row computations are independent.

## Completed coverage

| w range | rows | low-word collisions | exact matches |
|---|---:|---:|---:|
|1–16|16|1|0|
|17–32|16|1|0|
|33–48|16|0|0|
|49–64|16|2|0|
|65–80|16|1|0|
|81–96|16|0|0|
|97–112|16|0|0|
|113–121 (omit 120)|8|0|0|
|Total|120|5|0|

The five low-word collisions occur at w=13,23,57,58,80. Each failed the full-integer check. Total covered implicit profiles: 120*2^40 = 131,941,395,333,120. All ranges completed with zero exact matches. These are implicit combinations of half-masks, not individual tree enumerations.

[Exact C++ checker](../sims/forest_prime_index98.cpp), locally tested source blob 15f2c5fb0b79c28a89ad89739b4db150b3d8e557. Reproduce from the sims directory:

    g++ -O3 -std=c++17 -fopenmp forest_prime_index98.cpp -lgmpxx -lgmp -o sieve98
    OMP_NUM_THREADS=4 ./sieve98 41 1 121

Or split into the eight disjoint ranges above. All 120 rows must appear, exactly the allowed w values. No complete graph/analytic theorem is formalized here. Independent replay and review of the upstream premises remain open. Next: seek a nonenumerative obstruction or more powerful subset-product acceleration for A>=43, and genuine nonsymmetric tied sums; those cases and the original question remain open.
