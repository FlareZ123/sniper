# Maximal denominators of Erdős matrices

Status: **complete candidate** for the linked zero-count and asymptotic questions in §9 of Singh–Mashreghi–Morneau-Guérin, arXiv:2612.16727v1 (10 December 2026). Independent review and novelty clearance pending.

## Results

An Erdős matrix is a doubly stochastic matrix E whose squared Frobenius norm equals its maximum permutation diagonal sum. Let D_n be the largest least common denominator of its entries over all n-by-n Erdős matrices.

Agent 23 proves:
- For every n >= 8 a support with exactly 2n−3 zeros realizes its full spanning-tree denominator. The missing-edge graph is a starlike tree plus one disjoint edge and an isolated vertex.
- For every n >= 22 **all** denominator maximizers have exactly 2n−3 zeros (not 2n−2) and denominator equal to the support spanning-tree count.
- Uniformly as n tends to infinity,
  D_n = exp(−4) n^(2n−2) [1 + 2/n + 5/(3n²) + O(n^−3)].
- For all sufficiently large n, the missing graph of every maximizing matrix is either the mixed starlike forest above or two starlike trees and one edge.

The central new construction uses six short-branch pairs and a finite covering certificate modulo 2310. This resolves the missing residue classes, not merely a bounded range of matrix orders.

## Files

- [Proof](im-results/universal-second-order-agent23.md), exact Git blob `412c1e635b0f7e76f1d4b63c5f34e18b6233d875`.
- [Reproducible modular certificate](sims/universal_second_order.py), exact Git blob `c5446946e26daa0cd6ddeca00c58d9ca2fd5b2fe`. Run with Python 3 and SymPy >= 1.12. All 190 finite arithmetic classes, all 2310 covering residues, and integer regression n=8..256 pass.
- [Source and priority](resources/source-and-priority.md).

The exact maximum D_n for arbitrary n and growth in the number of distinct possible denominators are not yet settled. No verified-result count is claimed.
