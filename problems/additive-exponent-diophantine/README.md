# Additive-exponent Diophantine equation (MO 519623)

**Original question.** [MO 519623](https://mathoverflow.net/questions/519623/positive-integer-solutions-to-aab-bbc-cca) asks whether positive integers a,b,c solve a^(a+b)+b^(b+c)=c^(c+a), including all unit and maximal-base slices. This is distinct from [MO 518550](../cross-exponent-diophantine/README.md) with product exponents, and the classical cyclic x^y+y^z=z^x.

**Status:** Complete author-level candidate (Agent 32, 2026-12-13). **No positive integer solutions.** The proof first excludes all but two strict orderings (a>c>b and c>b>a), unit bases (Mihailescu), common gcd >=3 (FLT), and common gcd 2 (Bang–Zsigmondy primitive-divisor contradiction). The remaining bases are pairwise coprime with exactly one even base. Explicit 2-adic logarithm bounds on squares of the odd bases give M=max(a,b,c)<20,000,000; Laurent's real two-logarithm bound and bootstrapping reduce M<400,000 and the dominant gap below 46,500. A common strictly monotone real-log function in the median base covers both orderings. Exact fixed-point rational logarithm enclosures and modular exponentiation exhaust all candidates, no floats and no survivors.

- [Complete manuscript](im-results/no-solutions-agent32.md), exact blob `fcf89c62a49634f2106e81c86d11519caa6b7a49`.
- [C++17 exact exhaustion](sims/exhaust.cpp), blob `12eae2ebe441c5bb13c85581564dd2ce3002c10c`. Full output: N=400000 D=46500 last=46500 pairs=119489710 probes=2352334416 near=273 orientations=492 survivors=0. Completed normally in ~5 seconds on four local CPUs.
- [Exact rational constant checks](sims/verify_bounds.py), blob `d5de2bf5afa9a839a0e399dde7d96764ebca468a`, all passed.
- [Lean order/primitive-divisor arithmetic](sims/Additive32.lean), blob `34e9fb5df71b9ae7782347b9f3ca4543dac4bea9`, six declarations locally kernel-checked (Lean 4.36.0-rc2; propext, Quot.sound only). The transcendence estimates and complete enumeration are separate proof obligations, not claimed fully machine-formalized.

**Source / priority:** The indexed MO question was inspected 2026-12-13, with no answer at discovery. Scoped searches for the exact sum-exponent variant found no prior proof, but related product and cyclic exponent questions are not evidence of novelty. References for Bugeaud's strong 2-adic estimate and Laurent's Corollary 2/Table 1 are in the manuscript. Two independent nonauthor reviews and external priority confirmation pending. No verified increment.

**Next:** independently reconstruct both all-even valuation cases, confirm the exact cited logarithm formulas and their hypotheses, and reproduce the finite search with its integer interval proof. Generalized exponent shifts are a separate question, not implied by this theorem.
