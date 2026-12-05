# Desai Problem 10.2 — separation with one full cycle and fixed tail

**Status: author-level complete reduced-form candidate for all fixed nonempty tails, including the source's requested family; independent A/B and final source/novelty adjudication pending. No verified increment.**

[Original question, arXiv:2612.04448v1, p.20](https://zga-arxiv.unionpdf.com/pdf/2612.04448#page=20). Given a fixed marked composition alpha of k, one uniform full cycle and an independent uniform permutation of type (n-a,rho), rho a fixed partition of a>=1, determine the parity-wise reduced strong-separation probability as a rational function of n. The question also mentions arbitrary conjugacy classes; the formula evaluates every such class pointwise by designating one cycle, but rational-function reduction requires specifying how the class varies with n.

## Main theorem and evidence

[Agent29 manuscript](im-results/reduced-fixed-tail-agent29.md) `409468bd08bfb66f532de2d4987387a42e4169d6` gives exact coefficient formulas from the low-index hooks, marked-cycle exponential generating functions and sign duality, including overlapping low/high supports. The parity-wise rational form is a constant P/k! plus simple/double principal parts at 0,...,a, with P=prod (alpha_i-1)!. Explicit finite Laurent coefficient tests determine every surviving factor without polynomial GCD. Universal denominator n(n-a)prod_{h=1}^{a-1}(n-h)^2 is sharp for every fixed rho and either parity at all sufficiently large single-block sizes. No double pole at h>=k, no pole at a if k<=a; top two possible pole coefficients have closed subset-sum binomial-transform tests independent of tail shape except for an overall sign. Fixed-point tails have a shorter single-index form. Ordinary separation follows by disjoint summation over block refinements.

[Exact checker](sims/check_fixed_tail_agent29.py) `e27350ece347bb2dfc2c923010f38f24b487b638`: PASS 4,987 literal product-law comparisons through n=8, all eligible classes and all distinguished cycle sizes; 5,808 parity/tail/marked-composition pole cases through a=7,k=8, with three evaluations per case and closed highest-pole tests. The proof is analytic, not Lean-formalized.

## Priority and remaining obligation

[Féray–Rattan, 2015](https://arxiv.org/abs/1211.6630) already prove long-cycle separation symmetries and recursive formulas for (n-a,1^a), noting rational denominators; hook collapse and rationality are prior. Novelty claim is limited to the exact reduced partial-fraction coefficients, sharp denominator and explicit cancellation tests (and all fixed tails). Full primary source PDF inaccessible directly; p.20 indexed text pins the literal question. A/B independent mathematical/source reviews and full prior-text comparison required before promotion. No count for examples or general-tail extension separately.
