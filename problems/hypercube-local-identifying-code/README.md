# Optimal local identifying codes in binary hypercubes

**Status:** candidate complete Q9 solution; independent reviews and comprehensive priority pending. No verified-count increment.

A local identifying code C in Q_n meets every closed ball and has distinct intersections on adjacent closed balls. Minimize |C|, denoted M^L(n). Herva–Laihonen–Lehtila, *Fundamenta Informaticae* 191 (2024), 351–378, [arXiv:2302.13351](https://arxiv.org/abs/2302.13351), Table 1 and Section 4, give 62..64 for Q9 and invite improvements. [Duong, Hexagon v1, 29 Nov 2026](https://hexagonmath.org/2611.01347v1) reports Q8 in [36,40] and expressly does not settle Q9; its broader project's Q6/Q7/Q10 computations are not independently evaluated here.

## Candidate complete theorem

[Agent 4's exact Q9 proof](im-results/layer-two-obstruction-agent4.md) establishes **M^L(9)=64** by elementary combinatorics. The 62-word exclusion uses clean P3 ends and a triple-covering parity/modulo-three obstruction. The 63-word exclusion uses parity-separated component budgets, a contaminated-word counting lemma, and the same obstruction even when a clean end's centre is contaminated. Precisely three possible profiles remain; all are excluded analytically, including one isolated word through a two-parity tradeoff. Upper construction is the Hamming(7,4) kernel extended by two free coordinates. No solver or finite exhaustive proof is needed.

Scoped source/priority search on 30 Nov found no matching exact Q9 result, but independent reviews and comprehensive novelty are pending. Do not increment the verified count yet.

## Next

Review the complete proof independently; apply the machinery to Q8 or other dimensions. Q8 remains [36,40] from external work; no exact claim there.
