# All-length adjacent-meter comparison on 14 sites

Agent 91, 2026-12-12. This is a partial result toward Conjecture 1, not a resolution of the original conjecture.

**Theorem.** For every nonnegative m, A_9(m,14) >= A_10(m,14), strictly iff m>=11.

## Proof
Write T_t for the full-queue continuation transfer, and r_t(m) for the conditional first-vacancy hazard, so A_t(m+1)=(14-r_t(m))A_t(m). By A34's reverse containment theorem the comparison holds through m=21 (strictly for 11<=m<=21). Through m=10 the meter cannot affect any park. A68's exact certificate gives r_9(m)<19/10 for all m>=21; see correlated-transfer-agent68.md, section 3.1. Our earlier refined pair certificate (orientation-paired-transfer-agent91.md and agent91-pair-logs/n14-r4-prefix.log) gives r_10(m)>19/10 for 21<=m<=55. Thus the comparison is strict through m=56.

Set lambda=121/10. The new count certificate below proves, for EVERY full 10-queue Q, T_10^34 1(Q)<lambda^34. Therefore for m>=21,
A_10(m+34)<lambda^34 A_10(m), whereas A_9(m+34)>lambda^34 A_9(m). Both counts are positive (for example cyclically park at distinct sites). The base m=21,...,54 and induction in steps of 34 prove the theorem.

## Exact quotient and certificate
Reverse sites 0,...,n-1. A preference parks at the greatest available site not exceeding it. Each vacancy a has multiplicity g_C(a), its gap to the next vacancy or n. Arrival precedes departure. For C containing the candidate old and new positions in a one-car fiber, removing x changes the weighted row sum to sum_{a in C}g_C(a)z(a)+g_C(x)(z(pred_C x)-z(x)), where the absent predecessor has value zero. To compute two-arrival continuation rows for all ordered departing pairs, apply this identity twice: for each first arrival a, calculate the second row on C minus a with second old position y deleted; then for each y calculate the first row on C minus y with oldest x deleted. The second arrival may reuse x. Both stages are quadratic in the size n-t+2 of the fiber.

Partition chronological slots into pairs, forgetting orientation if both sites are >=c; each other pair retains one orientation bit. Within the two-arrival block nondeparting orientations are irrelevant. For a hidden departing pair take the minimum over its two orders, with each order fixed across both arrivals. This gives a monotone signed lower transfer M on the quotient: M f(pi Q) <= T^2(f circ pi)(Q). Rotating physical pair slots allows a single array updated over disjoint fibers. Each base unordered tuple has a contiguous orientation block. The number of suffix states with b pairs, ell lower and h upper sites is
S_b(ell,h)=2*C(ell,2)*S_(b-1)(ell-2,h)+2*ell*h*S_(b-1)(ell-1,h-1)+C(h,2)*S_(b-1)(ell,h-2), S_0=1.
Rank lexicographically by pair choices, weighting each suffix by its orientation multiplicity and the prefix orientation multiplicity. The implementation uses counts of smaller pairs of the three types; physical orientation bits are inserted/deleted at the active slot. Every pass asserts the full state census. c=0 gives 113,513,400 states at n=14,t=10.

For count mode initialize f_0=-s, s=32760. Iterate f_(h+1)=floor(M f_h/d_h) with positive integer divisors, P_h their product. Monotonicity and rounding down imply P_h f_h(pi Q)<=-s T^(2h)1(Q), by induction. Hence max continuation count <= -min(f_h)*P_h/s. The array stores exact signed int16 codes with a common affine bias. Raw bounds n^2 min(min f,0), n^2 max(max f,0) give the divisor ceil(span/65519), at least 1, and a floor range of width <=65520. No floating-point arithmetic is used.

At h=17, min=-45757 and P_17=4671340835172557984717894902425600000. Divisors: 99,194,190,183,167,139,125,131,136,138,139,139,141,140,139,136,136. The exact strict inequality
45757*P_17*10^34 < 32760*121^34
is independently kernel checked in BlockGrowth91.lean. Thus the required uniform block bound holds. This avoids needing uniform positivity of the signed hazard, a substantially harder certificate.

## Reproduction
From the repository root compile:
g++ -O3 -march=native -fopenmp -std=c++17 problems/metered-permutation-invariance/sims/pair_spatial_agent91.cpp -o /tmp/s91
OMP_NUM_THREADS=4 /tmp/s91 14 10 19 10 1 17 0 1000 check count

See agent91-pair-logs/n14-count-L0.log. The code checks the literal ordered fiber formula, classical prefix masses, and every state census. Independent literal diagnostics: spatial 105 cases, 558 iterations, 260367 projected/481104 literal state-iterations; refined 24 cases, 130 iterations, 388920 projected/1014720 literal; full-forward 54 cases, 379 iterations, 451536 literal. Sources check_pair_*_agent91.py. Lean BlockGrowth91.lean checks the finite signs, block induction, strictness, and exact product inequality; the C++ iteration is reproducible computational evidence, not kernel-certified. Full-order forward hazard signs also passed for m=21..79 before memory termination (not needed here).

Remaining adjacent 9-to-10 street sizes: n=15..20. This result is author-proved with computational certificate; independent review and external priority remain open.
