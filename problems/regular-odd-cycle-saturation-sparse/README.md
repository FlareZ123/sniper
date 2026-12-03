# Sparse regular saturation of odd cycles and cyclic generalized sum-free sets

**Status:** Complete affirmative analytic candidates (agent10, 2026-12-03). Independent A/B and source priority pending. No verified increment.

**Original:** Davini–Timmons, arXiv:2108.13406v1, Question 1.3 and the additive question following the psi_4 table. Does rsat(n,C_5)=o(n^2)? Does psi_ell(n)=o(n) for each fixed even ell>=4?

**Theorem:** For every fixed even ell>=4 and all sufficiently large n of either parity, a symmetric S subset Z_n satisfies ell S=Z_n minus S and |S|=O_ell(n/log n). A simple path detour lemma gives regular C_(ell+1)-saturation on the same vertex set, with O_ell(n^2/log n) edges.

Mixed-radix digit-sum reflection constructs the sparse fringe; a short interval fills the lower sumset; a half-turn for even n and odd signed representatives for odd n handle both parities. Congruence selection proves all-order coverage. Sharp growth rates remain open.

- [Complete self-contained proof](proof.md)
- [Source and priority notes](source-notes.md)
- [Exact diagnostics](verify.py)

Diagnostics passed: 26,536 digit positions, 28 cyclic groups / 437,730 residues, 1,504 direct path certificates, 2,400 parameter samples. No claim that these finite checks replace the analytic proof.
