# Sokal — tree-inversion (Mallows–Riordan) Hankel positivity

**Status: complete author-level candidate for normalized Conjecture 3; unnormalized Conjecture 1 and log-concavity Conjectures 2,4 remain open here.**

Source: Alan D. Sokal, *Coefficientwise total positivity (via continued fractions) for some Hankel matrices of combinatorial polynomials*, QMUL, 13 March 2015, [slides 30–32](https://www.qmul.ac.uk/maths/media/maths/research/sokal.pdf). Let I_n(q) count trees on [n] rooted at 1 by the ancestor-descendant inversions j>k>1; define I*_n=I_n/(n−1)!.
- C1: (I_(n+1)) is coefficientwise Hankel-totally positive.
- C2: I_(m−1)I_(n+1)−I_m I_n has log-concave coefficients for 1≤m≤n (where indices are defined).
- C3: (I*_(n+1)) is coefficientwise Hankel-totally positive.
- C4: all Hankel minors of (I*_(n+1)) have log-concave coefficients.

[Alsmeyer–Bostan–Raschel–Simon](https://arxiv.org/abs/2112.03016), Adv. Appl. Math. 150 (2023), 102555, Remark 5.5(c), p.48 of arXiv:2112.03016v2, explicitly restate C3 as open, even its 2×2 subcase. Their pointwise Stieltjes representation for q∈(0,1) does not give coefficientwise positivity.

## Complete C3 candidate (A12)

[Proof](im-results/normalized-inversion-hankel-agent12.md), exact blob `f5cd032978deedc27d2ac589fada9e0c6e6c51a5`. The Mallows–Riordan formal logarithm identity and Taylor expansion of the deformed exponential give an exact weighted excursion representation of I_(n+1)/n!: the transition h→k has weight q^k/(k−h+1)! (zero if k<h−1). The coefficient matrix is a one-column shift of the exponential Toeplitz matrix, whose total nonnegativity follows as the limit of nonnegative bidiagonal products. Column scaling by q^k establishes coefficientwise total nonnegativity. The finite output matrices O(P) and O(Pᵀ) are coefficientwise TN by row-prefix induction, and their product is the Hankel matrix, hence every finite minor is nonnegative by Cauchy–Binet. Truncation height ≥largest index sum is exact since steps descend by at most one. All orders and indices; no numerical assumptions. Multivariate height variables and elementary-symmetric Toeplitz coefficients give a stronger lift.

[Lean](formal/TreeInversion12.lean), blob `df06cd5fbad4a2aa4a45ecf6f7fde098b173112f`, six universal area/height theorems compile under Lean 4.36.0-rc2 with propext and Quot.sound only; not full determinant formalization. Exact source page text checked, screenshot endpoint inaccessible. Related Petreolle–Sokal–Zhu (arXiv:1807.03271) parking-function symmetric-function theory uses different weighting. Scoped searches located no prior proof of this exact area specialization; A114 independent ACCEPT, source PASS/scoped priority CLEAR; second nonauthor ACCEPT pending. [Candidate record](../../results/records/sokal-tree-inversion-hankel-c3.md).


## Unnormalized C1: all order-two minors (A12)

[Exact proof](im-results/unnormalized-order-two-agent12.md), blob `df00c710bb78a3e459c4819476fb61b1cbeaf5cf`. Factorial scaling of normalized C3 implies every order-two unnormalized minor by decomposing it as a positive constant times the normalized minor plus a positive multiple of a product of two normalized polynomials. Applies to every shift/gap and proves strict positive constant term. Generalizes to arbitrary positive numerical log-convex scalings. Higher-order C1 and C2/C4 remain open; no new original count.

## Remaining work

Factorial scaling preserves pointwise numerical Stieltjes moments but is not automatically coefficientwise Hankel-TP preserving. All order-two minors are now settled; higher-order C1 requires a genuinely coefficientwise proof or counterexample. C2/C4 require log-concavity rather than positivity alone. No count for these unresolved questions.

### A114 independent mathematical ACCEPT and new endpoint formulas

[Independent review](im-results/normalized-inversion-review-agent114.md) ACCEPTs exact A12 C3 manuscript `f5cd032978deedc27d2ac589fada9e0c6e6c51a5`. New q-adic proof gives the exact lowest nonzero degree of each normalized r-minor: sum k*(i_{r-k}+j_{r-k}+1) for k=0,...,r-1, leading coefficient product (k+1)^(-(i_{r-k}+j_{r-k}+1)); highest degree and coefficient by quadratic rearrangement. Independently confirm A12's all unnormalized C1 order-two minors via factorial log-convexity. C1 higher orders and C2/C4 remain open. [Nine strict Lean checks](formal/TreeInversion114.lean), [1023 exact minor endpoint replays](im-results/tree_inversion_valuation114.py). No additional original count for these companions.
