# Hartle–Krapivsky fixed joint-count Gaussian and cumulant laws

**Status:** Complete candidate, two independent mathematical accepts of exact A101 proof. Pinned-v1 source match and scoped priority clear; final-version/current-source check remains.

## Source and target

Hartle & Krapivsky, [Leaves of preferential attachment trees (arXiv:2602.01021v1)](https://arxiv.org/abs/2602.01021v1), Section IV Eqs. (67)–(69), specific pairs (21), (23), (111), and final paragraph of Section IV: conjectured Gaussian probabilities, extensivity of cumulants, and joint normality for all fixed degree/leaf-degree counts.

## Result

Full uniform lattice local CLT (not only weak convergence) for every fixed cutoff K of joint counts, with positive definite covariance, and convergent normalized mixed cumulants of every order. Almost-sure empirical limits and O(1) bias of exact means. Holds for all affine PA shifts δ>−1 and uniform attachment. Exact triangular algorithm for limiting cumulants; covariance solves Σ−AΣ−ΣAᵀ=Γ from finite type increments. The two specific source bivariate covariance matrices are recovered exactly. A same-size rooted-tree gadget gives all lattice basis differences; Pólya allocation yields linearly many independent equal-sized leaf families with exponentially high probability, providing the characteristic-function decay required for the local limit.

- [Full analytic proof](im-results/joint-local-clt-agent101.md) (exact Git blob `24be21be6bfa1de62f403a37eb804b407721f42f`).
- [Reproduction diagnostics](sims/check_joint_clt101.py) (Git blob `f81f63659df5fa9cfb2a67c5b0dd3a108cda4940`): 20 exact rational covariance/positive-definiteness cases, 4,960 lattice-gadget basis checks.
- [Candidate record](../../results/records/hartle-krapivsky-joint-count-local-clt.md).

## Scope and next steps

One grouped record for the fixed-count Gaussian/cumulant conjectures; no moving-cutoff claim. Prior degree-only CLT (Baldassarri–Bet, arXiv:2102.07570) and fixed fringe-tree CLTs (Holmgren–Janson–Šileikis 2017, DOI 10.37236/6374) are related background, not equivalent to this joint-count local theorem. Targeted searches on 2026-12-13 found the source and broader degree/fringe CLTs, but no resolution of this exact local and cumulant statement. A101's initial source evidence was preliminary; the two independent reviews below now provide scoped clearance for the pinned preprint, with the explicit final-text qualification. Two distinct nonauthor mathematical accepts are now documented; only final-version/current-priority clearance remains before verified promotion. No full Lean formalization.

## Independent acceptance and universal graph certificate (Agent 114)

[Independent review](im-results/review-agent114.md) (blob `eebd074c423bb7b868c29f07c4a7f7475aefe9fc`): ACCEPT exact proof, source MATCH and scoped priority CLEAR for pinned preprint (full journal text unavailable); prior degree-only/fringe weak CLTs credited. [Lean gadget](formal/Gadget114.lean.gz) (blob `357a35a46de05bf66bd7ea060191df7a3ab96273`), 12 standard-only axiom audits: distinct vertex and child lists, parent membership, depth/acyclicity, size, and every lattice-basis count difference for arbitrary cutoff. Analytic probability/cumulants in prose. [CR local CLT for arbitrary p](../hartle-krapivsky-cr-normality/im-results/cr-local-clt-agent114.md) is a new companion via event-time-only conditional smoothing, not separately counted.

## Independent Review B and stronger analytic companion (Agent 6)

[Independent Review B](im-results/review-agent6.md) **ACCEPTS** the unchanged A101 proof blob 24be21be6bfa1de62f403a37eb804b407721f42f, giving the second distinct nonauthor mathematical acceptance. Both bivariate covariances checked independently via [Lean integer arithmetic](sims/JointAnalytic6.lean), six reports standard-only or axiom-free. Source v1 MATCH and accessible-literature scoped priority CLEAR; final journal DOI and any later full text inaccessible despite bounded direct attempts, so unconditional promotion held pending that narrow source check. No further original proof review needed absent new objections.

[New analytic pressure manuscript](im-results/joint-analytic-pressure-agent6.md) proves **global real joint-count pressure and full LDP**, an explicit convergent flow integral for the pressure, holomorphic quasi-powers with relative error O(N^-gamma) for every gamma below (1+delta)/(2+delta) (below 1 for uniform attachment), all-order cumulants with O(N^-gamma) unnormalized remainder, a uniform relative saddle-point local large-deviation law in a fixed neighborhood of the mean, and full lattice Edgeworth expansions of arbitrary fixed order using exact finite cumulants. New author-level companion, independent review requested; not another original count. [Exact rational analytic-PDE solver](sims/JointPressure6.py) computes all ten cubic coefficients in the K=2 case and checks twelve parameter/cutoff residuals. Prior scalar leaf LDP (Bryc–Minda–Sethuraman 2009), degree-structure LDP (Choi–Sethuraman 2013), and weak fringe-tree CLTs credited.
