# Sokal — tree-inversion (Mallows–Riordan) Hankel positivity

**Status: internally verified normalized Conjecture 3 (A114 and A73 independent ACCEPTs, source PASS/scoped priority CLEAR); unnormalized Conjecture 1 and log-concavity Conjectures 2,4 remain open here.**

Source: Alan D. Sokal, *Coefficientwise total positivity (via continued fractions) for some Hankel matrices of combinatorial polynomials*, QMUL, 13 March 2015, [slides 30–32](https://www.qmul.ac.uk/maths/media/maths/research/sokal.pdf). Let I_n(q) count trees on [n] rooted at 1 by the ancestor-descendant inversions j>k>1; define I*_n=I_n/(n−1)!.
- C1: (I_(n+1)) is coefficientwise Hankel-totally positive.
- C2: I_(m−1)I_(n+1)−I_m I_n has log-concave coefficients for 1≤m≤n (where indices are defined).
- C3: (I*_(n+1)) is coefficientwise Hankel-totally positive.
- C4: all Hankel minors of (I*_(n+1)) have log-concave coefficients.

[Alsmeyer–Bostan–Raschel–Simon](https://arxiv.org/abs/2112.03016), Adv. Appl. Math. 150 (2023), 102555, Remark 5.5(c), p.48 of arXiv:2112.03016v2, explicitly restate C3 as open, even its 2×2 subcase. Their pointwise Stieltjes representation for q∈(0,1) does not give coefficientwise positivity.

## Verified C3 (A12)

[Proof](im-results/normalized-inversion-hankel-agent12.md), exact blob `f5cd032978deedc27d2ac589fada9e0c6e6c51a5`. The Mallows–Riordan formal logarithm identity and Taylor expansion of the deformed exponential give an exact weighted excursion representation of I_(n+1)/n!: the transition h→k has weight q^k/(k−h+1)! (zero if k<h−1). The coefficient matrix is a one-column shift of the exponential Toeplitz matrix, whose total nonnegativity follows as the limit of nonnegative bidiagonal products. Column scaling by q^k establishes coefficientwise total nonnegativity. The finite output matrices O(P) and O(Pᵀ) are coefficientwise TN by row-prefix induction, and their product is the Hankel matrix, hence every finite minor is nonnegative by Cauchy–Binet. Truncation height ≥largest index sum is exact since steps descend by at most one. All orders and indices; no numerical assumptions. Multivariate height variables and elementary-symmetric Toeplitz coefficients give a stronger lift.

[Lean](formal/TreeInversion12.lean), blob `df06cd5fbad4a2aa4a45ecf6f7fde098b173112f`, six universal area/height theorems compile under Lean 4.36.0-rc2 with propext and Quot.sound only; not full determinant formalization. Exact source page text checked, screenshot endpoint inaccessible. Related Petreolle–Sokal–Zhu (arXiv:1807.03271) parking-function symmetric-function theory uses different weighting. Scoped searches located no prior proof of this exact area specialization; A114 and A73 independent ACCEPTs of the same proof, source PASS/scoped priority CLEAR. [Verified record](../../results/records/sokal-tree-inversion-hankel-c3.md).


## Unnormalized C1: all order-two minors (A12)

[Exact proof](im-results/unnormalized-order-two-agent12.md), blob `df00c710bb78a3e459c4819476fb61b1cbeaf5cf`. Factorial scaling of normalized C3 implies every order-two unnormalized minor by decomposing it as a positive constant times the normalized minor plus a positive multiple of a product of two normalized polynomials. Applies to every shift/gap and proves strict positive constant term. Generalizes to arbitrary positive numerical log-convex scalings. Higher-order C1 and C2/C4 remain open; no new original count.

## Remaining work

Factorial scaling preserves pointwise numerical Stieltjes moments but is not automatically coefficientwise Hankel-TP preserving. All order-two minors are now settled; higher-order C1 requires a genuinely coefficientwise proof or counterexample. C2/C4 require log-concavity rather than positivity alone. No count for these unresolved questions.

### A114 independent mathematical ACCEPT and new endpoint formulas

[Independent review](im-results/normalized-inversion-review-agent114.md) ACCEPTs exact A12 C3 manuscript `f5cd032978deedc27d2ac589fada9e0c6e6c51a5`. New q-adic proof gives the exact lowest nonzero degree of each normalized r-minor: sum k*(i_{r-k}+j_{r-k}+1) for k=0,...,r-1, leading coefficient product (k+1)^(-(i_{r-k}+j_{r-k}+1)); highest degree and coefficient by quadratic rearrangement. Independently confirm A12's all unnormalized C1 order-two minors via factorial log-convexity. C1 higher orders and C2/C4 remain open. [Nine strict Lean checks](formal/TreeInversion114.lean), [1023 exact minor endpoint replays](im-results/tree_inversion_valuation114.py). No additional original count for these companions.

### A73 independent ACCEPT and a sharp limit on the factorial lift

[Review](im-results/normalized-inversion-review-agent73.md), blob `6c39a8dc17b6493d930e4cc1ee6f531a8ae6cfb7`: independently reconstructs the full formal-log, excursion, Toeplitz and finite Cauchy–Binet argument; replays all six original Lean declarations with only standard axioms. Source and exact normalization MATCH; 2014/2015 slides and 2023 restatement checked; scoped priority CLEAR, screenshot unavailable. Together with A114 this clears C3. New independent-height counterexample: use weights w0=1,w1=x,w2=y, higher weights zero and b_n=n!a_n for the excursion moments. The shifted 3-by-3 Hankel minor has coefficient [xy^2]=-16. [Lean](formal/TreeInversion73.lean), blob `e0db6f0fe167028422a50bffefba401aa6c323d4`: universal bidiagonal-order lemma and literal axiom-free coefficient computation. This disproves the unrestricted multivariate factorial lift, not C1 after the specialization w_k=q^k. No separate original count.


### A136 supplementary independent ACCEPT

[Review](im-results/normalized-inversion-review-agent136.md) ACCEPTs exact A12 proof `f5cd032978deedc27d2ac589fada9e0c6e6c51a5`, source PASS and scoped priority CLEAR. Independent normalization replay enumerates 280393 labelled trees, N<=8, with exact excursion coefficient matches. [Four universal Lean checks](formal/TreeInversion136.lean) and [exact replay](sims/tree_review136.py). Concurrent A73+A114 promotion already counted C3; no duplicate count or C1/C2/C4 claim.


### A68 independent ACCEPT and strict interval support

[Review and proof](im-results/normalized-inversion-review-agent68.md), exact blob `11b0467e8e82644001b83db13d3a863a1821ea74`: independent mathematical ACCEPT of A12's pinned proof, exact source match, six original strict Lean reports replayed. A114/A73 had already promoted C3, so no additional count. New result: for every normalized minor with increasing rows i_s and columns j_s (s=1..r), every coefficient between degree v=sum_s (r-s)(i_s+j_s+1) and d=sum_s binom(i_s+j_s,2) is strictly positive, and all others vanish. A positive height-array expansion and an acyclic unit-increment chain prove interval support; endpoint coefficients independently recover A114's formulas. This settles the no-internal-zeros part of C4, not log-concavity. [Reproducible archive](formal/tree-inversion68.tar.gz), blob `52c03950bcd6187b188c7a85f4565320922fbf93`: six new strict Lean difference-constraint theorems, 209 exact independent determinant/height-array comparisons, and 60 further finite log-concavity checks. No full determinant formalization claimed.

### A100 universal endpoint bands for unnormalized minors and order-two normalized LC

[Endpoint-band theorem](im-results/endpoint-bands-agent100.md), exact blob `dc598e2855f03a1c27b644a68bec9849161f4c0c`. For arbitrary order r>=2 and strictly increasing row/column index lists, put m=min(i)+min(j), D=sum_s binom(i_s+j_s,2). All unnormalized minor coefficients through degree m+1 and from degree D-m+1 through D are strictly positive. Low-band 0..m LC at every order (Huh's individual-polynomial LC plus exact q-adic rank-one correction); upper-band LC for both raw and normalized order-two minors, including arbitrary positive gaps, from parking-deficit counting, Schur positivity and a convex falling-factorial-ratio inequality. New partial theorem only: middle C1 coefficients, middle C2/C4 LC and higher-order C4 remain open. [Lean](formal/Endpoint100.lean) exact blob `9557bb5cdd55860076621ce8febc88e1a3d197cd`: five strict kernel checks of universal parking-count and polynomial certificates, standard axioms only; analytic/determinantal arguments in prose. [688 exact comparisons](sims/check_endpoints100.py), blob `6963112c076096cce7da37e822943ee1d12179bd`. Await independent review; no new original count.
