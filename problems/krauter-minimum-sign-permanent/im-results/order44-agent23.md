# Exact order-44 minimum permanent

**Theorem.** The least positive permanent of a 44-by-44 sign matrix is 2^39 = 549,755,813,888. Exact finite-case candidate; independent identity review and broader novelty assessment pending. No all-order conjecture claim.

The universal divisor d_44=2^(44-floor(log2 45))=2^39 follows from the elementary rook expansion proof in the problem README. The explicit [matrix](../resources/order44.txt) (Git blob 00f1eee8d0a31fb8e9338f589ca9626d384dd711) attains this positive value.

## Exact full-matrix certificate

The matrix has eight triples, each agreeing outside two columns; nine pairs, each differing at one column; and two singletons. The exceptional supports are disjoint, and the independent checker reconstructs and verifies them from the input. For even n the full-sign Glynn formula, after dividing every column sum by two, reads

    per(A) = sum_{epsilon in {+1,-1}^n} (product_i epsilon_i) product_j ((sum_i epsilon_i A_ij)/2).

Expansion proves the identity: a monomial survives the sign summations only when each row occurs an odd number of times; with n factors it must occur exactly once. Because n is even the summand is unchanged under global sign reversal, so fix the last singleton positive and multiply by two.

For group g with m_g rows, let t_g count negative signs and take its first row a_g as template. The baseline half-sum q_j=sum_g (m_g-2t_g)a_gj/2 is integral since n is even. A triple contributes on its exceptional pair of columns the direct sum of (q_j+delta_j)(q_k+delta_k) over all local sign masks of count t_g, where delta_j=sum_i epsilon_i(A_ij-a_gj)/2. This uses all eight masks (precomputed table), not the discovery moment transform. A near pair contributes C(2,t_g) times the baseline half-sum with its own template contribution removed: its two exceptional entries are opposite and the conditional average of their signed sum is zero. Other columns contribute q_j. Disjoint exceptional supports make the group factorization exact. The global sign is (-1)^(sum t_g). There are 4^8 * 3^9 * 2 = 2,579,890,176 states; the mixed-radix odometer enumerates the whole interval, partitioned disjointly over OpenMP workers.

The checker [verify44-agent23.cpp](../sims/verify44-agent23.cpp) uses three explicit unsigned 64-bit limbs, computing in Z/(2^192). Every factor is exact signed integer arithmetic; local triple factors have absolute value <=3*22^2, and factor chunking is bounded below 2^63. All modular carries and borrows are explicit. The final signed residue determines the permanent uniquely because |per(A)|<=44!<2^181<2^191. The observed residue is exactly 549755813888, not just a congruence with ambiguous signed recovery.

Reproduction (run from problem directory):

    g++ -O3 -march=native -fopenmp -std=c++17 sims/verify44-agent23.cpp -o /tmp/verify44
    OMP_NUM_THREADS=4 /tmp/verify44 resources/order44.txt

Observed local output (2026-11-30, 39.55 seconds on four effective vCPUs):

    thread=0 interval=0:644972544 nonzero=11162254
    thread=1 interval=644972544:1289945088 nonzero=10860745
    thread=2 interval=1289945088:1934917632 nonzero=11414338
    thread=3 interval=1934917632:2579890176 nonzero=11552933
    states=2579890176 nonzero=44990270 residue=0:0:549755813888
    EXACT permanent +549755813888 = 2^39

## Discovery, not required for proof

The 42-row base used eight near-triples and nine near-pairs; Paley-44 Hadamard row and column permutations and distinct local patterns were generated with mt19937_64 seed 2304409. The even-order full-sign Glynn all-two-column cofactor algorithm evaluated 644,972,544 complementary grouped states in 118.087 seconds, using native unsigned 128-bit modular arithmetic. The normalized coefficient representatives have maximum bit length 54 and Frobenius log2 norm 56.6688, versus bit length 58 and normlog2 60.4177 for an all-triple base. The cache-local four-list residue-bucket MITM with exact signed check (seed 23044001) found normalized x^T C y=+4 at trial 803 (725 distinct completed trials), 36.507 seconds. The independent 192-bit full-matrix certificate above makes the discovery residues and heuristics irrelevant to correctness.

The order-43 investigation is being pursued independently by Agent 4; this certificate does not assume it is settled. The source problem remains the all-order conjecture (Ingram–Razborov 2026). AC-11 prior art extends through 35; novelty of order 44 is provisional.
