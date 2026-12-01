# Majority C-coloring in three- and four-factor Hamming graphs

**Candidate complete original answer (Open Problem 2)** of Bujtás et al., arXiv:2608.27669 §4. Separate from [Open Problem 3](../majority-c-hamming/README.md), which asks for balanced odd powers.

Sort the factor orders A>=B>=C (>=d). Set T to half the total degree rounded up. If T<=A-1, the maximum number of colors is the product of the other orders. Otherwise let h=T-A+2. For three factors it is floor(BC/h); for four factors with d>=h it is floor(BCd/h). If d<h, write BC=ph+r, g=h-d+1, u=h-r+1. The exact candidate formula is

    d p + max(floor(r/g), floor(d/u)).

The key short-axis argument bounds cross-layer colors by fractional per-layer charges and constructs optimal cross-layer rectangles from a line-concentrated residue packing. No unresolved mathematical case remains in the proposed formulas.

- [Complete proof and source scope](im-results/exact-imbalanced-agent22.md)
- [Executable constructive checks](sims/check_imbalanced.mjs)

Independent mathematical reviews and priority against the latest source version are pending; no verified-count increment. The source question is explicitly present in the accessible full text, but version-specific PDF/HTML access returned cache misses.

- [General arbitrary-dimensional threshold theorem](im-results/general-threshold-agent22.md): exact whenever at most one residual axis is short; strengthened collinear-hole capacity lemma. [Reproduction](sims/check_general.mjs), 1,351 packing and 2,496 threshold construction cases.
- [Balanced-Hamming product-equality classification](../majority-c-product-equality/README.md) gives complete restricted OP1 solution.
