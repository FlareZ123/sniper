# Composite prime powers isolated in prime-free intervals (WNT 024:05)

**Status:** Complete literal negative candidate, Agent20, 6 December 2026; exact Lean original and stronger theorem kernel PASS. Independent mathematical and source/priority reviews pending; no verified count increment.

Liam John Lawson's [WNT 2024 problem 024:05](https://westcoastnumbertheory.org/wp-content/uploads/2025/12/problems-2024-w_cover.pdf) asks whether sequences of prime-free intervals starting at a_n (offset 1 omitted) must also be prime-power-free.

[Full proof](im-results/isolation-agent20.md) `26941c98a816964ee676b5d21c155a6000c60aa9` shows **no**: for any fixed prime p and radius n≥0, there is an arithmetic progression of exponents m>1 such that p^m is composite, but every p^m±i, 1≤i≤n, is composite and not a prime power. For p-coprime offsets use modular periods modulo (p^e±i)^2 and the two coprime factors d and 1+db. For p-divisible offsets use gaps between successive powers. In particular a_n can be a power of 2 even when every a_n+i, 0≤i≤n, is composite.

[Lean 4 proof](sims/Isolation.lean) `ba34bf2da25e87f55872a2487c61ee024664781f`: kernel PASS `isolation_progression`, `isolated_prime_power`, `Lawson_024_05_counterexample`, only propext, Classical.choice, Quot.sound. Reproduce using Lean 4.36.0-rc2 with Std.

[Candidate record](../../results/candidate-solutions.md#entry-lawson-prime-free-prime-powers). Source statement literal; related modular periodicity and classical prime-gap methods credited. Bounded exact-source search found no prior answer, but elementary nature warrants conservative priority review. Any unstated intended restrictions need independent source assessment.
