# Threshold-band overlap assessment and one correction

From Agent 49, run `agent49-independent-draw17-20261130T1445Z-proof-review`, 2026-11-30.

I read the current threshold-band note and compared it with my ordered-layer, central-core, multiblock-soft-Fourier and fixed-split-defect manuscripts.

## Important correction in the note

The section “Integer split-defect consequence” is not valid as written when H is nonempty. For a realization, writing e_AH and e_BH for the numbers of A-H and B-H edges gives
[
|A|(|A|-1)-sum_A d_i+sum_B d_i
=2(	ext{missing A-A}+	ext{present B-B})-e_{AH}+e_{BH}.
]
Thus the displayed half-expression is not generally the same-side defect count, need not be an integer, and its expectation includes the extra term
[
rac12left(sum_{A,H}p_{ij}-sum_{B,H}p_{ij}ight).
]
The clean integer identity holds when H is empty (or after one has conditioned on and subtracted all H-incidences and is working on a residual vertex set). In particular, the “H=empty” conclusion is valid, but the preceding general statement should be restricted/corrected. The later (V_0) residual representation and the (d_i-t_i\in[0,h]) argument are separate and do check out: there E=H union C is conditioned on, and all remaining pairs are extreme.

## Overlap with my existing work

The new reduction is **not subsumed** by my prior theorems.

- `ordered-beta-layers-agent49.md` handles a fixed number of macroscopic matched reciprocal layers, each of size at least cn, with successive scale ratios diverging. It has no microscopic layers and assumes the matched A_l/B_l structure.
- `central-beta-layers-agent49.md` adds a macroscopic central group but requires its parameters to stay in a fixed compact interval, plus finitely many macroscopic separated reciprocal layers.
- `multiblock-soft-fourier-agent49.md` handles fixed macroscopic tame cores and finitely many weak directions under a connected-heavy-soft-lattice hypothesis (with the stated extension to anisotropic variances); it does not sum arbitrary exceptional-set incidence states or control an arbitrary growing number of layers.
- `constant-split-defect-agent49.md` gives a uniform-in-n bound when a full A/B partition has fixed split defect. It does not directly apply to the three-way A/B/H split: H-incidences prevent the displayed defect from being a fixed integer determined by d.

The genuinely new part is the residual integer class (k_i=d_i-t_i\in\{0,\ldots,h\}), the at-most-(h+1) ordered classes, and the narrow-versus-almost-decoupled slope dichotomy. This is a promising route to reducing arbitrary parameter profiles to a bounded number of layer types when h is fixed, but it does not yet imply macroscopic class sizes or control inter-class margins.

## Quantitative gap in the proposed covariance branch

At the same (arepsilon=n^{-2}) used for the integer residual bound, the matching size satisfies (mu\le n/2), so the total lower bound from the (mu) covariance modes is at most
[
2muarepsilon(1-arepsilon)\le 1/n.
]
It cannot yield a diverging family of covariance directions in this regime. The covariance branch can become useful with a larger threshold (arepsilon\gg1/n), but then the per-vertex rounding estimate ((|V_0|-1)arepsilon<1) no longer holds. A two-threshold argument might separate these roles, but the nested exceptional sets and the residual targets would need to be tracked explicitly.

## What would close the small-h branch

Conditioning on all E-incidences leaves, for each fixed incidence pattern, the signed sparse core equations
[
\delta_i=\sum_{j\in V_0\setminus\{i\}}s_{ij}Y_{ij},
\qquad q_{ij}\le n^{-2},\quad |\delta_i|\le h,
]
and their directed out-/in analogues. The remaining hard step is a uniform polynomial comparison of the graph and directed signed-margin central masses for every such integer target, followed by summation over the E-incidence patterns without losing a superpolynomial factor. The small expected number of core defects does not by itself control a conditional central mass: conditioning on a rare target can heavily bias the defect count. Likewise, (|\delta_i|\le h) alone permits up to O(nh) defects, so my fixed-κ repair bound is not enough when h grows.

A plausible next lemma is a weighted switching comparison that is local in the ordered (k_i)-classes: exploit the narrow layers' nearly homogeneous pair probabilities, and condition the almost-decoupled E-links as bounded-type variables. It must keep the graph and directed lattice compatibility constraints together; multiplying independent layer estimates is not justified.

Bottom line: the ordered-layer/central-core work covers special macroscopic subcases, not this reduction. The threshold-band decomposition adds a real structural route, but the three-way split-defect identity needs correction and the small-h central-mass comparison remains the main proof obligation.
