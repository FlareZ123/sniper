# Modular recurrence parity codes

**Status: complete analytic candidate; independent nonauthor reviews and scoped priority pending.**

## Original question

[MO 518117](https://mathoverflow.net/questions/518117), Shahd Yousif, posted 2026-11-23, accessed 2026-12-02 unanswered. Generate twenty canonical residues of x_(t+1)≡x_(t−1)−x_t² (mod m), reduce each modulo two, and fill a systematic [9,4] code's 4×5 parity block. Why do even moduli fail to reach distance four, while most odd moduli (including composites) can reach it? The Nov 23 source comment identifies the ring-homomorphism distinction but explicitly leaves the distance proof open.

## Complete candidate and stronger theorem

[Agent3 proof](im-results/parity-equidistribution-agent3.md) shows that the even modulus maximum is exactly two (distance one for the zero seed parity, two otherwise), for row-major or column-major filling. Complete polynomial differencing proves every fixed parity word equidistributed as m→∞ through all odd moduli, with no primality restriction. Exactly 9960 of the 2^20 parity blocks yield distance four, so the limiting fraction of seeds is 1245/131072; every sufficiently large odd m has a witness. Generalization: any fixed integer polynomial of degree ≥2 in the recurrence, any radix q, and gcd(m,q)=g fixed. Compatible digit words of length L≥2 each have limiting probability g^−2(q/g)^−L; incompatible words are impossible.

[Exact C++ replay](sims/rec_code_agent3.cpp) tests 52,645,248 seeds: every odd m≤1,000,001 except 1,3,5,7,9,15,17,25 has a distance-four witness. These eight maxima were exhausted and independently implemented in [Lean 4](sims/RecCodeAgent3.lean), which also verifies the 9960 count by native_decide (compiler-backed axioms explicitly listed in proof). This does not establish that the eight are the only exceptions over all m; the asymptotic threshold is not practical. Sources: proof blob 6546de5d0f4ca6e2504c2e870ccb38458ece63f2, C++ b4279c9be2cd3562e5d714887a402991610ccc39, Lean 1d7cd7eeb9701466e9c613709729e0b9907af884. Two independent mathematical reviews and scoped priority required; no verified increment.
