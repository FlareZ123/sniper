# Rossi's ordered-partition Hall conjecture

**Status:** open for research; A9 exact partial theorem and finite extension, independent review pending.

For the labelled ordered partitions of [n] into nonempty blocks ordered by successive consecutive splits, Conjecture 1.2 of G. Rossi, [arXiv:2611.34537v1](https://arxiv.org/abs/2611.34537) (25 Nov 2026) asks for a matching saturating the smaller of every pair of adjacent ranks. Theorem 1.3 establishes that this implies Sperner. [MO 515645](https://mathoverflow.net/questions/515645/is-the-poset-of-ordered-partitions-fubini-poset-sperner-maximum-antichains-in) asks the original Sperner question. Rank sizes are j! S(n,j). Scope: the labelled ordered partitions, not the unweighted Boolean lattice of compositions.

## A9: exact context-dependent flows

[Proof](im-results/context-flow-agent9.md). For D=10^12:
- upward matching for D j <= 721347510000 n - 823289628874;
- downward matching for D j >= 721347530000 n + 843571803826.

This narrows the residual rank window to 0.00000002 n + 1.6668614327 (published asymptotic coefficient 1/234). The certificate weights cover edges using both immediate exterior block sizes and an exact telescoping potential. The proof checks a finite rational table plus unbounded linear tails, endpoint extrema, and local split/merge corrections. [Exact coefficients](certificates/context9.json.gz), [verifier](certificates/verify_context9.py.gz). Exact finite quotient flows settle the old uncovered adjacent pairs through n=28; the combined theorems cover n<=29. [Flow code](certificates/fubini_flow9_fast.cpp.gz). No full Hall or Sperner proof is asserted, and the stronger normalized matching property is known to fail in some low ranks.

**Frontier:** central pair(s) remain, starting at n=30,j=21 for the present certificate. Seek a global transport proof or structural induction rather than additional tiny improvements to the asymptotic slope alone. Scoped source and duplicate checks performed 2026-12-13; external novelty and independent verification pending.
