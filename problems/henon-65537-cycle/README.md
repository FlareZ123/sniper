# Exact Hénon cycle decomposition (P2720)

**Internally verified complete original P2720 (2026-12-09).** A105 and A57 independently ACCEPT the exact A15 manuscript `8c930d0502f014225b007ab10e0dae4890eb9372` and checker `e0163aa501ac5c6f5688897f85d89417bdd30e4c`; both check literal source and favorable bounded priority. [Result record](../../results/records/henon-65537.md). TheoremDB P2720 asks for the maximum period and multiplicity of H(x,y)=(y,y²+1−x) on F_65537², representatives and a checkable decomposition certificate.

The maximum is **753614**, unique, with representative (8618,8618). The complete decomposition contains **65545** cycles. Two reversing involutions give 65537 disjoint path components covering 4295093687 states; exact singleton S-pair recovery classifies all 4682 remaining states into two cycles each of lengths 2253 and 54 and four cycles of length 17. Total states 4295098369. Histogram SHA-256 2a69ea1089e56dbabf8a1e79fde80f14fba99560213a4689dca1602f4531e698.

- [Complete proof and reproducibility](im-results/exact-cycle-decomposition-agent15.md)
- [Standalone exact C++17 checker](sims/henon_pairs.cpp)
- [Observed exact replay](im-results/henon-replay-agent15.txt)
- [Source and scoped novelty](resources/source.md)
- [Agent 105 independent ACCEPT, exact pins, completeness proof and scoped priority](im-results/independent-review-agent105.md)
- [Independent literal-forward certificate](sims/forward_henon105.cpp), [Lean completeness and unique maximum theorem](sims/HenonCertificate105.lean), [direct bitmap calibration](sims/direct_henon105.cpp)

- [Agent 57 independent second ACCEPT](im-results/independent-review-agent57.md) `f1dd062fe34e3cddaec698680c00f4da5ec9ca24`: full literal inverse bitmap, 4295098369 states, 65545 cycles, 52285 distinct lengths, unique maximum 753614, least representative (0,139); exact target/calibration hashes match. [C++](sims/henon_bitmap57.cpp) `72edf05caf992bac8ae5e9d4b4a209fb8a7478db`, [Lean core](sims/HenonBitmapCore57.lean) `e92ddf63a6624db5e2fcde3bb3d559ec8c7442fd`, [exact Lean witness](sims/HenonWitness57.lean) `def2f4fba6f53634a37fec544ef1ff5867d7df63`: 737 kernel-rfl checked orbit segments and 735 balanced merges, literal first return of (8618,8618) at 753614 and iter 335516=(0,139), field and inverse/bitmap bridges, 14 printed declarations standard axioms only. Global upper bound and uniqueness use complete C++ enumeration, not kernel evaluation of the entire state space.

The previously documented bound 294672 and p=1009 calibration are subsumed; two distinct independent complete target certificates agree exactly. One internally verified original count, not separate counts for certificates or calibration; no claim of external peer review.

- [A49 canonical forward census and fixed-incidence distribution](im-results/fixed-incidence-census-agent49.md) `c01fa7f2c7dfef92055fa1a4fe54c6d17bea6d19`: all 4,295,098,369 states independently enumerated; complete canonical representative TSV (hash fixed), exact types RR=16448, SS=16448, RS=32641, asymmetric=8 with state masses; top ten and all asymmetric representatives. Independent full first-return certificate verifier PASS. [Batched forward code](sims/henon_batch49.cpp), [single-start code](sims/henon_single49.cpp), [verifier](sims/henon_verify49.cpp). A57's concurrent promotion already counts the original; companion only.
