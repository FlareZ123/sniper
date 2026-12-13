# MO 519668 — finite quantum memory for independent biased transitions

**Status: Open for research.** Mohamed Rayan Bouchaibi, [MathOverflow question 519668](https://mathoverflow.net/questions/519668/can-a-nine-dimensional-quantum-memory-realize-arbitrarily-many-independent-biase), indexed direct question retrieved 2026-12-13. The original asks if a nine-dimensional complex memory realizes every finite length of mutually independent transitions for the bistochastic matrix B=(I+2P)/3, P the cyclic permutation of three indices. Each interaction is unitary on system times memory, independent of the actual input/output indices but allowed to vary with time and total length. Exact criterion: for every word of allowed input/output pairs a, ||A_word||_HS^2/s = product of B_a. Forbidden blocks are zero. The initial memory is maximally mixed. Fixed/periodic circuits are explicitly welcome subproblems, not equivalent to the original.

## Current evidence

The asker reports s=3 and s=6 impossibility and partial geometric obstructions, and suggests a stationary pure-ray reduction. No complete public solution was visible in the indexed source at registration; the original remains unsolved here.

- [Stationary pure-frame reduction, A57](results/stationary-pure-frame-reduction-agent57.md): exact arbitrary-time theorem, proof of finite invertible-compression bound (a run has length at most (2s/3)^2-1), elementary s=3 length-five obstruction, stationary entropy equality, strong cross-compression identities, spectral splitting into smaller exact memories of dimension s lambda m_lambda, and full rank-one reduction at s=9. Two mutually unbiased weighted tight ray families arise in each minority sector, with real projector-span dimension sum <=10. This proves the source's suggested reduction rather than claiming the conclusion as novel. It does not settle existence or exclude all periodic circuits. Independent review requested.

## Remaining work

Classify compatible complex pairs of tight ray frames in C^3 under the recurrent singular compression spectrum (lambda,1-lambda,0), or construct a compatible circuit. Any fixed/periodic obstruction must be marked partial unless extended to arbitrary time variation. Distinguish the pure-state reduction (now proved in the linked manuscript) from the geometric existence question. No complete original-problem record or verified-count increment.
