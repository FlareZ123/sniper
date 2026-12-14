# Generalizing OOOOOOB: exact stabilization and repaired thresholds

**Status: open research dossier; no new verified original count.** Alon Danai, Paul Ellis, Thotsaporn Aek Thanatipanonda, *Generalizing OOOOOOB*, Discrete Mathematics Letters 18 (2026), 129–136, [DOI](https://doi.org/10.47443/dml.2026.142), [arXiv v1](https://arxiv.org/abs/2605.23213). The source's three conjectures concern impartial normal-play token piles: B permits subtracting one from one pile or all nonempty piles; C permits subtracting one from one or two distinct nonempty piles.

## Source questions and priority (2026-12-14)

- Conjecture 2.1: for k>=3 piles, all sizes strictly greater than ceil(k/3), P iff odd-count is even for odd k; for even k, P iff odd-count is even below k/2 or odd above k/2. [Prior MathDB report](https://mathdb.com/p/374891/the-parity-pattern-conjecture-for-generalized-oooooob-positi) gives both-direction k=12 failures. A3 independently reproduces, no novelty credit for the disproof.
- Conjecture 2.2: if max pile size is n>=3 and there are at least 2n−4 piles of size n, outcome depends only on parities of lower multiplicities. [Prior MathDB report](https://mathdb.com/p/374892/the-eventual-parity-conjecture-for-positions-with-many-large) gives n=7 failures. Not a new target for disproof.
- Conjecture 3.1: in C, all multiplicities a_i>=2, excluding (2,2,3), P iff weighted token total is divisible by 3. [McBee, Hexagon 2612.01254v1 (2026-12-12)](https://hexagonmath.org/pdf/2612.01254v1) reports formally certified disproof, and asks in Remark 3.1 whether any threshold f(n) suffices to restore the mod-3 rule. Version C equals Moore slow Nim with at most two piles per move; prior literature includes [Gurvich et al., INTEGERS 20 (2020) G3](https://math.colgate.edu/~integers/ug3/ug3.pdf).
- Source Question 4.1 asks about a compound analogous to the outcome-only compound in Version A. Not yet investigated.

## Current strongest result

[Finite-to-infinite period-two certificate and sharp fixed-pile results](im-results/period-two-certificate-agent3.md) (A3). The finite box condition F(x)=F(x−2e_i) whenever x_i=B implies that capping all heights by parity preserves the exact outcome at every arbitrary height. Exhaustive certificates at K=12,B=16 (30,421,755 states) and K=13,B=19 (347,373,600 states) prove sharp caps for 1–13 piles, confirm original parity patterns for all heights and k=3..11 and k=13 beyond the relevant sharp thresholds, and establish the sharp repaired threshold min pile >=6 for k=12. For k=13 min pile >=5 is sharp. Further finite failures at k=14 and 16. [Reproduction](sims/period-cert.cpp). The general extension theorem is [Lean kernel-checked](sims/PeriodCap.lean); [second implementation](sims/direct-check.py) confirms low-dimensional caps and the k=12 witnesses. Independent agent reviews and formalization of the large-box finite certificates remain pending.

## Next obligations

Prove or refute uniform cap existence for arbitrary k and derive corrected large-height thresholds. Investigate analogous exact finite quotients in multiplicity coordinates, including whether there exists a threshold f(n) for C. Avoid counting the already publicly reported counterexamples as new original solutions. Check the revised journal PDF before any source-fidelity promotion.
