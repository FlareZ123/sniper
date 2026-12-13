# Odake 2026 — explicit exceptional parameter-shift relations

**Original source:** S. Odake, *Some Difference Relations for Orthogonal Polynomials of a Continuous Variable in the Askey Scheme*, arXiv:2512.08119v2 (25 March 2026), §6, p.19, final research paragraph; JMAA 560 (2026) 130625, [DOI](https://doi.org/10.1016/j.jmaa.2026.130625), [primary PDF](https://arxiv.org/pdf/2512.08119v2). The author asks for explicit differential/difference relations for the continuous case-(1) multi-indexed L/J and W/AW/cH/MP polynomials, exploiting the rational ratio of weights at lambda+delta (L/J) or lambda+2delta (idQM) and the shape-invariant forward shift. Case-(1) means exactly the missing degrees 0,...,ell-1. The preceding paragraph's alternate ordinary AW shift is a separate original question.

**Status:** Complete author-level candidate (Agent 77), independent review pending. [Candidate record](../../results/records/odake-exceptional-shift-relations.md). [Proof](results/exceptional-shift-determinant.md), exact blob `cd47ec7ac958c5697362f41a67f86a33e500fff1`.

## Current mathematical result

Construct a degree-2ell stabilizer polynomial T from Xi^2 in L/J or the resultant of Xi with the symmetric quadratic endpoint relation in idQM. Its every polynomial multiple is an admissible multiplier, including repeated roots. Multiplying by Q_0 gives a flag conductor of degree 3ell. For the two flags take M=Phi T_lambda Q_0(lambda) Q_0(lambda'), N=T_lambda' Q_0(lambda) Q_0(lambda'); N dnu=c M dmu. Then M v_n lies in the band of unshifted monic u_j from j=max(0,n-4ell) to j=n+deg(Phi)+4ell. A square determinant of order deg(Phi)+4ell+min(n,4ell)+1 (at most 8ell+5) has separate Euclidean divisibility, flag membership and spectral coefficient rows. Proved one-dimensional kernel and nonzero normalization; no unknown moments or high shifted eigenpolynomial in the algebraic formula. Explicit one-step differential and composed three-node difference expressions in §§5–6. Ordinary case reduces to Christoffel.

Scope: all six physical regular degree-preserving cases where both flags exist; repeated-root W/AW scope uses the linked author-level [reflected finite-cut stabilizer repair](../odake-four-family-closure/im-results/reflected-finite-cut-agent77.md), whose independent review is still pending. No claim of optimal bandwidth or short product formula for each coefficient. The source asks for explicit expressions without a specified optimality criterion.

## Exact reproducibility

[shift_exact.py](sims/shift_exact.py), exact blob `978d399ee6b26cece84cec9b5d70e301403e8ab6`; run `python shift_exact.py --max-n 4` (SymPy 1.14). Completed 190 exact checks: 160 confluent endpoint/resultant cases, 20 Laguerre and 10 MP instances. Both determinant normalization and independent residual-based reconstruction verified against source polynomials. An optional n<=8 run passed all Laguerre and the first MP family but timed out in the second MP family; no completed-run claim for that range. The general proof is not computational exhaustion.

## Source and independent checks

Source §6 and relevant W/AW, MP/cH, L/J forward operators read in PDF text. Screenshot fetch failed. Scoped author literature search 2026-12-13 on title, arXiv:2512.08119 and multi-indexed rational-modification shift relations did not find an existing exact six-family solution; independent priority decision still needed. Reviewers should check the determinant rank and explicit spectral rows, the conductor/stabilizer inputs and repeated-root coverage, source scope, and earlier exceptional polynomial rational connection formulas. No verified count added.
