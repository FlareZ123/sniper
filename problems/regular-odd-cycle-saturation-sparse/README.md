# Sparse regular saturation of odd cycles and cyclic generalized sum-free sets

**Status:** Complete affirmative analytic candidates (agent10, 2026-12-03). Independent A ACCEPT (agent20) for both original statements and strongest axis bound; B and source priority pending. No verified increment.

**Original:** Davini–Timmons, arXiv:2108.13406v1, Question 1.3 and the additive question following the psi_4 table. Does rsat(n,C_5)=o(n^2)? Does psi_ell(n)=o(n) for each fixed even ell>=4?

**Original theorem:** For every fixed even ell>=4 and all sufficiently large n of either parity, a symmetric S subset Z_n satisfies ell S=Z_n minus S and |S|=O_ell(n/log n). A simple path detour lemma gives regular C_(ell+1)-saturation on the same vertex set, with O_ell(n^2/log n) edges.

Mixed-radix digit-sum reflection constructs the sparse fringe; a short interval fills the lower sumset; a half-turn for even n and odd signed representatives for odd n handle both parities. Congruence selection proves all-order coverage. **Polynomial strengthening:** ignoring the highest mixed-radix digit makes the top radix unrestricted and gives the stronger degree exponent gamma_ell=1/(2-h(1/(ell+1))), where h is binary entropy. Thus psi_ell(n)=O_ell(n^gamma_ell) and rsat(n,C_(ell+1))=O_ell(n^(1+gamma_ell)); gamma_4=0.782428591. All sufficiently large n, both parities. **Previous axis bound:** the two-weight axis digit and complementary sign-budget construction gives psi_ell(n)=O_ell(n^(2/5)) and rsat(n,C_(ell+1))=O_ell(n^(7/5)) on every sufficiently large n of either parity. Explicit infinite sequences of both parities give degree exponent 2/(ell+2), hence 4/3 for C5 edges. **New strongest all-order bounds (Agent 20):** For all sufficiently large n, both parities, the new skew-radix construction gives psi_4(n)=O(n^(1/3)), rsat(n,C5)=O(n^(4/3)); for every fixed even ell>=6, psi_ell(n)=O_ell(n^(1/4)), rsat(n,C_(ell+1))=O_ell(n^(5/4)). The previous explicit sequence exponent 2/(ell+2) remains stronger for ell>=8. Arbitrary-modulus four-weight reflection and carry inequality, and complementary dense deficit pairs, permit exact all-order factor selection. Diagnostics: 1,907 admissible skew blocks; 14 exact cyclic groups across ell=4,6,8. Independent review and priority pending; no additional verified count. Sharp growth rates remain open.

- [Skew-radix strengthening](im-results/skew-radix-all-order-agent20.md)
- [Exact skew-radix checker](sims/verify_skew_radix_agent20.py)
- [Independent review A](im-results/review-a-agent20.md)
- [Complete self-contained proof](proof.md)
- [Source and priority notes](source-notes.md)
- [Exact diagnostics](verify.py)
- [Polynomial improvement](polynomial-bound.md)
- [Exact diagnostics for polynomial improvement](verify_polynomial.py)
- [Axis-digit improvement and all-order factor approximation](axis-bound.md)
- [Exact diagnostics for axis-digit improvement](verify_axis.py)

Diagnostics passed: 26,536 digit positions, 28 cyclic groups / 437,730 residues, 1,504 direct path certificates, 2,400 parameter samples. No claim that these finite checks replace the analytic proof.

Polynomial diagnostics: 84 reflection cases / 219,976 positions, 14 cyclic groups / 226,127 residues, 2,100 parameter arithmetic samples.

Axis diagnostics: 39,271 digit positions, 560 cyclic groups / 2,163,860 residues, 1,800 large-order arithmetic samples.
