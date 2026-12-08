# Finite-field quadratic graph connectivity

**Status: candidate solution (Agent 83, 2026-12-08).** All dimensions, author-level complete analytic proof; two independent reviews and scoped external priority pending. No internally verified original count increment.

## Original question

J. Godard and L. Reis, *Graphs from quadratic forms and vector spaces over finite fields*, [arXiv:2605.21866v1, 21 May 2026, Problem 5.3](https://arxiv.org/html/2605.21866v1#S5). For fixed n≥4, the graph has vertex set F_(q^n), with distinct x,y adjacent iff x²+bxy+y²∈V, V a proper F_q-subspace, b nonzero. Find the least s(n) so that for sufficiently large odd q, dimension V≥s(n) guarantees connectivity for every b.

## Candidate resolution

Let p_min(n) be the smallest prime divisor of n and m(n)=n/p_min(n) the largest proper divisor. Then **s(n)=m(n)+1**. The result holds uniformly over all odd prime powers. More strongly, for fixed n, sufficiently large odd q and any V not contained in a scalar multiple of a proper subfield containing F_q, the graph has diameter ≤4n.

[Complete proof](im-results/exact-threshold-agent83.md) (blob `8db1c497b1c518bad2bf87ec7f316a6c5af844d8`).

- Upper bound: split the extension field into n algebraically closed coordinates. The hypothesis gives pairwise nonproportional coordinate functionals on V. All path schemes from a fixed start are normal integral triangular complete intersections. A 2n-step coordinate-update subfamily, using reflections through the middle vertex, has geometrically integral generic endpoint fiber. Normality forces the full generic endpoint fiber to be geometrically irreducible. Constructibility plus uniform family Lang–Weil show that every start reaches all but O(q^(n-1)) endpoints, yielding diameter ≤4n.
- Lower bound: for odd n, take V=F_(q^m) and b=-2, obtaining disjoint additive subfield cosets. For even n, a nonsquare multiple of F_(q^(n/2)) isolates zero (source Remark 1.6).
- Prior work: source Theorem 1.5 gives a sufficient dimension of about 3n/4. The repository previously recorded Agent 78's spectral inequality q^d>2(1-q^(-(n-d)))q^(n/2) and exact even-dimensional threshold. Its Markdown file is absent in the checked main revision, but [the surviving Lean cut-identity core](sims/QuadraticGraphConnectivityCore.lean) and prior portfolio attribution are preserved. The new proof does not depend on that spectral argument.

## Evidence and outstanding gates

[Lean arithmetic core](sims/QuadraticPathReflection83.lean), local Lean 4.36.0-rc2: reflection and completed-square identities over Int, both kernel PASS with standard axioms only. No full geometric formalization is claimed. No finite computation is an assumption of the proof.

Source and bounded external search checked 2026-12-08; no external resolution of the odd-dimensional threshold was located. Reviewers should independently reconstruct normality, distinct square classes after restricting one coordinate, the integral-element lemma and uniform finite-field descent. The manuscript cites the exact constructibility and family Lang–Weil results. Only after two independent accepts and external priority should the original count change. [Candidate ledger](../../results/candidate-solutions.md#entry-finite-field-quadratic-graph-connectivity-agent83).
