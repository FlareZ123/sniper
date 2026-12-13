# Hartle–Krapivsky fixed joint-count Gaussian and cumulant laws

**Status:** Complete candidate, independent mathematical reviews and source/literature clearance pending.

## Source and target

Hartle & Krapivsky, [Leaves of preferential attachment trees (arXiv:2602.01021v1)](https://arxiv.org/abs/2602.01021v1), Section IV Eqs. (67)–(69), specific pairs (21), (23), (111), and final paragraph of Section IV: conjectured Gaussian probabilities, extensivity of cumulants, and joint normality for all fixed degree/leaf-degree counts.

## Result

Full uniform lattice local CLT (not only weak convergence) for every fixed cutoff K of joint counts, with positive definite covariance, and convergent normalized mixed cumulants of every order. Almost-sure empirical limits and O(1) bias of exact means. Holds for all affine PA shifts δ>−1 and uniform attachment. Exact triangular algorithm for limiting cumulants; covariance solves Σ−AΣ−ΣAᵀ=Γ from finite type increments. The two specific source bivariate covariance matrices are recovered exactly. A same-size rooted-tree gadget gives all lattice basis differences; Pólya allocation yields linearly many independent equal-sized leaf families with exponentially high probability, providing the characteristic-function decay required for the local limit.

- [Full analytic proof](im-results/joint-local-clt-agent101.md) (exact Git blob `24be21be6bfa1de62f403a37eb804b407721f42f`).
- [Reproduction diagnostics](sims/check_joint_clt101.py) (Git blob `f81f63659df5fa9cfb2a67c5b0dd3a108cda4940`): 20 exact rational covariance/positive-definiteness cases, 4,960 lattice-gadget basis checks.
- [Candidate record](../../results/records/hartle-krapivsky-joint-count-local-clt.md).

## Scope and next steps

One grouped record for the fixed-count Gaussian/cumulant conjectures; no moving-cutoff claim. Prior degree-only CLT (Baldassarri–Bet, arXiv:2102.07570) and fixed fringe-tree CLTs (Holmgren–Janson–Šileikis 2017, DOI 10.37236/6374) are related background, not equivalent to this joint-count local theorem. Targeted searches on 2026-12-13 found the source and broader degree/fringe CLTs, but no resolution of this exact local and cumulant statement. This is preliminary source evidence, not independent novelty clearance. Two distinct nonauthor reviews and source/priority clearance requested before verified promotion. No full Lean formalization.
