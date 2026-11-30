# Optimal local identifying codes in binary hypercubes

**Status:** active; candidate new partial theorem in Q9. Exact Q8 and Q9 still open in the inspected sources. No verified-count increment.

## Original question and current bounds

For C subset of the binary n-cube, require every closed ball to contain a codeword and the intersections with C to differ on every edge. Minimize |C|, denoted M^L(n). Herva–Laihonen–Lehtila, *Fundamenta Informaticae* 191 (2024), 351–378, [arXiv:2302.13351](https://arxiv.org/abs/2302.13351), Table 1 and Section 4, leave n=6..10 partially unresolved, explicitly asking for improved bounds. The table gives Q9 in [62,64]. [Duong, Hexagon v1, 29 Nov 2026](https://hexagonmath.org/2611.01347v1) reports Q8 in [36,40] and expressly does not settle Q9; the broader project's Q6/Q7/Q10 computations are not independently evaluated here.

## New research

[Agent 4's layer-two obstruction](im-results/layer-two-obstruction-agent4.md) proves **63 <= M^L(9) <= 64** using only combinatorics: connected-code-component coverage loss, overlap budget, and parity/modulo-three of pair coverage by triples around clean P3 ends. A hypothetical 62-word code has >=32 clean ends, each requiring >=5 excess incidences, but there are at most 24 non-code excess incidences in the cube, each serving <=4 clean ends. This is a candidate new partial theorem, not an exact solution. Source inspected and scoped priority search dated 30 Nov 2026 found no matching Q9 improvement; independent review and comprehensive novelty pending.

## Next

The 63-word case reduces to very limited component-size profiles and at most one isolated codeword. Develop stronger charge inequalities for contaminated P3s, parity-separated overlap, or exact finite proof. Do not treat solver timeouts or failed witness searches as lower bounds.
