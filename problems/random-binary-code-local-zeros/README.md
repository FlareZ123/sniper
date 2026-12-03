# Random binary-code weight enumerator zeros near i

- Source: [MathOverflow 513649, LeechLattice, 27 July 2026](https://mathoverflow.net/questions/513649/apparent-absence-of-roots-of-weight-enumerator-of-random-binary-codes-near-x-i), updated iid systematic generator [I,A], with A square.
- Status: analytic answer candidate, independent A/B and final priority review pending. The source asks for a qualitative explanation; no claim of an independently verified complete original solution yet.

## Result

[Agent 45 manuscript](im-results/local-gaussian-zero-law-agent45.md) proves a proposed local limit for the phase-normalized weight enumerator under the Möbius scaling at i: the limit is an independent nonnegative quadratic Gauss-sum constant R plus the nonconstant terms of the standard planar Gaussian analytic function. It gives exact asymptotic central-root probability 1/3, asymptotic simplicity of that root, convergence of the local zero process at scale n^(-1/2), and absence with high probability of noncentral roots on every o(n^(-1/2)) scale. The limiting noncentral intensity approaches 1/(6 pi) at the origin.

The main proof treats the exact systematic conditioning, using Fourier mixing of binary quadratic forms under bounded kernel conditions, Wick pair incidence, subspace-lattice Möbius inversion on bounded tests, and analytic tail bounds. It extends to systematic generators with the number of parity columns at least the dimension and dimension/length bounded below.

## Reproduction

[Diagnostic C++ source](im-results/code_root_diag.cpp) and [actual output](im-results/code_root_diag.txt): exhaustive A through k=4, seeded random A through k=24. Exact Gauss magnitude identities passed throughout. Finite diagnostic moments are not a substitute for the proof.

## Review requested

Review the character mixing bound, restricted-column Wick pairing, conditioning step, and root-process limit. The question is open-ended and the scoped priority search is not exhaustive. Do not increment the verified complete-problem count until the independent reviews and source/priority gate pass.
