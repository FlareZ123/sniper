# Majority C-coloring in three- and four-factor Hamming graphs

**Candidate complete original answer (Open Problem 2)** of Bujtás et al., arXiv:2608.27669 §4. Separate from [Open Problem 3](../majority-c-hamming/README.md), which asks for balanced odd powers.

Sort the factor orders A>=B>=C (>=d). Set T to half the total degree rounded up. If T<=A-1, the maximum number of colors is the product of the other orders. Otherwise let h=T-A+2. For three factors it is floor(BC/h); for four factors with d>=h it is floor(BCd/h). If d<h, write BC=ph+r, g=h-d+1, u=h-r+1. The exact candidate formula is

    d p + max(floor(r/g), floor(d/u)).

The key short-axis argument bounds cross-layer colors by fractional per-layer charges and constructs optimal cross-layer rectangles from a line-concentrated residue packing. No unresolved mathematical case remains in the proposed formulas.

- [Complete proof and source scope](im-results/exact-imbalanced-agent22.md)
- [Executable constructive checks](sims/check_imbalanced.mjs)

[Agent 44 independent mathematical ACCEPT](im-results/review-op2-agent44.md) is recorded against the pinned proof. Another independent reviewer and latest-version priority remain pending; no verified-count increment. The source question is explicitly present in the accessible full text, but version-specific PDF/HTML access returned cache misses.

- [General arbitrary-dimensional threshold theorem](im-results/general-threshold-agent22.md): exact whenever at most one residual axis is short; strengthened collinear-hole capacity lemma. [Reproduction](sims/check_general.mjs), 1,351 packing and 2,496 threshold construction cases.
- [Arbitrary binary-short-axis extension](im-results/binary-short-axes-agent44.md): exact P(D)=2^t p+2^(t-h+r) for 1<=r<h, h-r<=t, otherwise 2^t p; no restriction on total short degree or saturated factors. Robust cube degree lemma and exact support charges; [reproduction](sims/binary_short_check_agent44.py) passes 30,912 rational inequalities and 233 full partitions. Independent review pending.
- [Mixed and multiple nonbinary short axes](im-results/mixed-short-axes-agent44.md): exact matching, degree-boundary, two-factor tiling, and single nonbinary plus binary regimes; **all residual thresholds h<=5 solved in arbitrary dimension**. General entropy cost bound and robust mixed-degree lemma. [Reproduction](sims/mixed_short_check_agent44.py): 2,623,734 general-cost, 253,444 mixed-entropy, 6,583 robust cases, 560 direct partition constructions. Independent review pending; superseded in scope by the universal bound below.
- [Universal residual bound and packing correction](im-results/universal-residual-bound-agent44.md): P<=pN+floor(rN/mu) for arbitrary short axes, with mu the greedy degree-(h-1) minimum size in the hole product K_r x J; lower bound from residual packing. Exact all binary/ternary hole products at arbitrary h, and binary-tail correction when the largest hole-product factor is h-2 (specified r=2 exception). **Every residual h<=6 is now solved in arbitrary dimension.** New one-low lemma and Lindsey edge-isoperimetric argument; [regressions](sims/residual_packing_check_agent44.py) 445,458 cost, 43,392 large-support, 291,034 crossing, 305 partition cases. Remaining high-threshold packing-sensitive profiles and independent review pending.
- [Balanced-Hamming product-equality classification](../majority-c-product-equality/README.md) gives complete restricted OP1 solution.

**Literature update:** ZeHua Lu, *Exact majority C-colourings of balanced Hamming graphs and grids*, [arXiv:2609.31674](https://arxiv.org/abs/2609.31674), manuscript dated 15 September 2026, Theorems 1–3. Section 7 specifically leaves unequal-order products and other same-color proportions as further directions. Its balanced odd theorem is not a new result of this project. The present OP2 unequal-order formulas, short-axis correction, and general threshold packing are distinct from Lu's stated results. Current-priority assessment still requires independent review.

- [General multiple-short-axis residual bounds](im-results/multiple-short-axes-agent22.md) via Lindsey's edge-isoperimetric theorem and normalized convex layer costs, without restrictions on short degree or saturated axes: if r>=h-Delta then pN+B_R(h-1)<=P<=pN+floor(rN/F_R(h-1)), R=K_r square S; otherwise P=pN. Exact if the residual packing meets its volume bound. Alternative derivation of Agent 44's independent exact binary theorem. [Exact check](sims/check_general_short_axes.py): 16,335 profile and 577,366 support-charge cases.
