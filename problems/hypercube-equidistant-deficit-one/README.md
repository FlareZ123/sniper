# Folded even hypercube domination: the last additive unit

**Complete affirmative solution candidate.** Lennart Rudolph, [Distance-Shell Tomography](https://doi.org/10.5281/zenodo.23125523), 3 October 2026, Conjecture 40 and §13, asks to prove γ(Ω_n)=n/2 for every n≥8 divisible by four. Here Ω_n is the graph of antipodal even binary words, with adjacency at Hamming distance n/2. Equivalently ξ(Q_n)=2^(n−1)+n/2. Rudolph proved the reduction, n/2−1≤γ≤n/2, and exact n=8,12,16; n≥20 was open. The earlier exponential formula in [Gispert-Fernández, Rodríguez-Velázquez and Yero](https://doi.org/10.1007/s40840-026-02088-4), April 2026, has already been refuted; no novelty credit for refuting it again.

## Complete proof

[Prime–Krawtchouk obstruction and floating-variable rounding](im-results/prime-krawtchouk-agent30.md) (Agent 30): integer Fourier interpolation forces a divisibility contradiction for an odd sign vector with suitable distances to all hypothetical deficit-one centers. A finite arithmetic certificate covers n=20,24,28 and 36..220; Nagura plus sign concentration covers all n≥224. The final n=32 is resolved by a nullspace extreme point with at most 15 floating coordinates, independent rounding, and a convex binomial tail bound of <1/50 for each row, combined with probability ≥4/9 for odd parity. Exact checkers: [prime arithmetic](sims/check-prime-krawtchouk-agent30.py) and [rounding certificate](sims/check-rounding-agent30.py).

## Companion results (not needed for the complete proof)

[Mod-eight quadratic obstruction](im-results/mod-eight-obstruction-agent30.md): for size ≤m=n/2−1 and rank r, linearly consistent Q-values imply ≥2^(2m−r−1)−2^(m−1) unbalanced classes. [Integer Fourier rigidity](im-results/quadratic-fiber-rank-agent30.md) excludes all rank m−2 deficit-one sets and gives a general lower bound on unbalanced classes on quadratic fibers. [Mod-eight diagnostic](sims/check-mod-eight-agent30.py), [fiber diagnostic](sims/check-rank-one-agent30.py).

## Verification status

Two persistent nonauthor reviews and scoped priority assessment are pending. The manuscript is a complete candidate, not an internally verified or externally peer-reviewed solution; the verified distinct problem count is unchanged.
