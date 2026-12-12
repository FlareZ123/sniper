# Cloitre–Joshi: all-order Cesàro oscillation (Section 10, Question 3)

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/cloitre-joshi-almost-golomb/README.md)
**Result:** For every r>=3 the greedy order-r almost Golomb Cesàro means have a positive nonconstant C^1 log-periodic limiting profile with O_r(log(N+1)/N) error, and their limit set is a nondegenerate interval.
**Proof:** [Complete A57 proof](../../problems/cloitre-joshi-almost-golomb/im-results/cesaro-oscillation-agent57.md), exact Git blob `e3432203443d7f3fb4aedd4c506e5c4a1cffb6b5`.
**Checks:** [Lean exact finite certificate](../../problems/cloitre-joshi-almost-golomb/sims/GolombOscillation57.lean) blob `c3617da6b9b13f94ae46584abbdeb3e845f4be6f`, six named reports (four axiom-free, two standard-only), strict local pass under 4.36.0-rc2; [independent exact Python generator](../../problems/cloitre-joshi-almost-golomb/sims/golomb_cert57.py) blob `c8eba482dd1c606d92156c4ed2ff8a8f063b3744`. Literal run recurrence and exact finite witnesses for 3..1023; unbounded r>=1024 elementary proof and real-profile bridge in prose. Exact indexed v2 source Q3 and scoped author priority search favorable, direct PDF/screenshot unavailable. Two distinct nonauthor reviews and independent scope/priority clearance pending.
