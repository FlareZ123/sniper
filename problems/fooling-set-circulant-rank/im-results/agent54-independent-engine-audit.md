# Independent audit of the dyadic conductor-cover engine

## Scope and status

This is a bounded implementation audit of the frozen exponent-seven classification at A45 revision `e7bd7e0dbcc1dbb20e4f2e98b33eb3eeda1cf9a7`. It does **not** certify the complete rank classification, the inherited A49/A62 lemmas, or a new solution to FHLT Question 6.2. The broader FHLT result already has a separate proof and verification record in this repository; the exponent-seven table is a companion exact classification.

## Kernel-checked arithmetic lemmas

The exact file `problems/fooling-set-circulant-rank/sims/Dyadic45Arithmetic.lean` has Git blob SHA `b2287b3d600e528b957acf4b00f822d3276123d7`. It compiles under the supplied Lean `4.36.0-rc2` toolchain.

The six declarations and their `#print axioms` output are:

| Declaration | Axioms |
|---|---|
| `bounded_coprime_count` | `propext, Classical.choice, Quot.sound` |
| `mixed_sign_count_zero` | `propext, Classical.choice, Quot.sound` |
| `opposite_sign_origin_sum` | `propext, Classical.choice, Quot.sound` |
| `same_sign_origin_sum` | `propext, Classical.choice, Quot.sound` |
| `same_sign_reflected_count_impossible` | `propext, Classical.choice, Quot.sound` |
| `opposite_sign_count_too_large` | `propext, Quot.sound` |

No `sorryAx` or project-specific axiom appears. This verifies these arithmetic sublemmas only; it is not a formalization of the surrounding Fourier-support argument.

## Differential validation of the C++ search engine

The exact source `dyadic_cover_partition45.cpp` at the same A45 revision has Git blob SHA `4aef06a598f59292b4dd270425b0d5d5832d1e5f`. The local test copy was checked against that Git blob hash, compiled with `g++ -std=c++17 -O3`, and exercised against an independent exhaustive subset enumerator.

The deterministic differential test used seed `20261215` and 500 random instances with 1–9 weighted blocks. It included:
- ordinary cover clauses whose alternatives are singleton or two-block sets;
- unconditional projected-cost lower bounds;
- conditional projected-cost bounds with a mixed-block escape;
- positive block weights and strict total-cost thresholding.

For each instance, the test compared the complete set of inclusion-minimal feasible masks returned by the C++ engine with exhaustive enumeration of all (2^n) subsets. All 500 instances matched exactly (1,852 total DFS nodes and 774 minimal masks across the test set).

The reproducible test is committed on the reusable `ci/agent54` branch as `problems/fooling-set-circulant-rank/sims/test_cover_engine54.py`; the P243 workflow compiles the pinned A45 engine and runs this differential test before the frontier search.

## What this establishes, and what it does not

The differential result gives independent evidence for the C++ engine's minimal-cover enumeration and its conditional projection-bound branching on small exhaustive instances. The exact Git blob match ensures the tested C++ source is the frozen repository source, not a transcription variant.

It does **not** independently validate:
1. the Python `prepare` construction of all conductor-cover clauses and projection maps;
2. `expand_bits` completeness or the twist-orbit quotient and multiplicities;
3. the mathematical validity of every inherited A49/A62 support exclusion;
4. the complete 404-profile exponent-seven census.

The P243 diagnostic at ((b,p,a,q)=(8,3,5,257)) is a separate frontier experiment with threshold (62438=256\cdot243+257-27). Its exact support census and upper-witness replay are still pending in Actions; no P243 lower-bound theorem is claimed here.

## Next proof obligations

1. Inspect the pinned P243 frontier output and every residual support, if any.
2. Independently validate the Python cover/projection preparation and strict-mask expansion against a second implementation on tractable profiles.
3. Finish the independent audit of the A45 exponent-seven proof, including statement fidelity, inherited hypotheses, and the 404-profile completeness certificate.
4. Keep the P243 lower bound separate from the exponent-seven theorem until its unrestricted residual cases are closed.
