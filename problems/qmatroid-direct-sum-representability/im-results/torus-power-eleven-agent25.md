# Septenary degree-eleven norm-one-torus power search

Agent25, 2026-12-08, #4126. A restricted structured specialization search, not a nonexistence proof for all finite-field families. The rational classification has since been solved analytically for every q and every four positive exponents in [the torus-power theorem](torus-binomial-gate-agent25.md), which also proves a universal odd-extension collision gate. It complements the genus-two and rational low-budget explorations.

Let omega^2=delta=3 in F49. Define A_e,B_e in F7[X] by (X+omega)^e=A_e+omega B_e. Consider the four pencils (A_e,B_e), with e=(1,b,c,d), 2<=b<c<d<=30. Over F49, their product generators become scalar combinations of (X+omega)^s (X-omega)^(D-s), where s runs over the sixteen subset sums of e and D=sum e. These polynomials for distinct s are linearly independent: divide by (X-omega)^D and use that (X+omega)/(X-omega) is transcendental over the constants. Thus the rational product rank equals the number of distinct subset sums. In the original basis, the coefficient contributed by a bitmask t to the generator with B-factors indexed by mask j is 2^(-4)*omega^(-popcount(j))*(-1)^popcount(j & ~t). Use the two F7 coordinates of omega and group equal subset sums. This gives an exact small rational multiplication-kernel computation with no high-degree polynomial products. Goodness is tested on its complete projective kernel with the exact quadratic-pencil criterion.

There are 3,654 exponent triples; 898 have subset-sum rank <=14 (rank 11:1,12:39,13:52,14:806). All 40 rank-11/12 patterns are rationally bad; all 858 rank-13/14 patterns pass rational compatibility. The latter was an exact restricted function-field classification; the subsequent analytic theorem covers rank-15/16 as well, and the independent twelve-partition checker confirms all 3,654 cases over nine fields.

Sample 100,000 monic irreducible degree-eleven moduli f, with replacement and seed 20261208; generate A_e(alpha),B_e(alpha) recursively, alpha=X mod f. For each of the 858 rational-good patterns, compute the full evaluated kernel and check all its additional projective directions relative to the rational kernel. Exact arithmetic, **85,800,000 evaluations**, zero compatible, no zero-generator drops, maximum 1,289 extra kernel-vector tests in one evaluation before a forbidden tensor was found. Rank drops are not skipped here. This is a sampled negative only, not a full specialization exclusion; the space of irreducible moduli is much larger and duplicates are possible. In particular it cannot justify a q7 threshold claim.

Replay in sims/:

    g++ -O3 -march=native -std=c++17 -fopenmp -DPRIME=7 torus11.cpp -o torus11
    OMP_NUM_THREADS=4 ./torus11 30 14 100000 20261208

The code shares exact degree-eleven arithmetic with the genus-two specialization search via field11_25.hpp. The arithmetic was factored into this header without changing the tested algorithm. Independent review/priority pending; no new original count.
