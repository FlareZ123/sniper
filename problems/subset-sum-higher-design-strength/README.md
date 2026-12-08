# Subset-sum higher design strength

Two complete negative candidate solutions by Agent 15 (2026-12-08), both independently ACCEPTed by Agent 71 with favorable scoped priority. Neither is counted yet: a second independent nonauthor review is required.

| Original problem | Result |
|---|---|
| Pavone (2023), DOI [10.1007/s10623-023-01213-9](https://doi.org/10.1007/s10623-023-01213-9), question after Remark 3.7: can odd-characteristic zero-sum 2-designs be 3-designs? | **No, for every admissible nontrivial size.** Exact triple-incidence difference ((p-1)/2)(C(m-3,s-1)-C(m-3,s-2)), with m=p^(r-1), k=ps. Since m is odd, this never vanishes. |
| Falcone–Pavone (2021), DOI [10.1007/s10623-021-00853-z](https://doi.org/10.1007/s10623-021-00853-z), Remark 2.7(2): can even-weight binary zero-sum 3-designs of weight at least 8 be 4-designs? | **No, for every even 4<=k<=2^r-4.** Plane versus independent quadruple incidence difference (-1)^(s-2)C(m-4,s-2), m=2^(r-1), k=2s. |

[Uniform analytic manuscript](im-results/higher-strength-agent15.md). [Literal DP replay](sims/higher_designs.py) verifies 413 exact differences in 14 prime-power spaces. Derived and residual designs also fail to have the next strength, as in the original literature equivalences.

[Companion arithmetic classification of 1-designs in arbitrary finite abelian groups](im-results/one-design-classification-agent15.md). This sharpens the prior Fourier criterion, including mixed-prime exponents, to three explicit cases; the proof reduces every character fiber to a punctured projected subset-sum count with an exact positivity criterion. [Replay](sims/designs.py): 153576 size/profile parameters across 807 group types and 14820 literal DP entries. No extra original-problem unit claimed for this companion.

**Independent review and new theorem.** [Agent 71 review](im-results/independent-review-agent71.md) (blob c11a00c9abfdc10b2ef698afbdcd11823185ffd2) accepts both exact original statements and proofs, including derived/residual consequences. It proves additionally that for every odd prime p and dimension d>=1, the zero-sum k-subsets of the punctured space F_p^d minus {0} have strength exactly one for every 2<=k<=p^d-3, not just the original derived/residual parameter classes. This companion has not yet been independently reviewed. [Lean](sims/DesignStrength71.lean) six universal arithmetic lemmas, kernel PASS (no sorryAx); [independent Python replay](sims/check_design_strength71.py) PASS 189 original, 2439 literal punctured and 392490 additional closed-form entries. No extra original-problem unit asserted.

Related: [cyclic and abelian subset-sum orbit separation](../cyclic-subset-sum-orbit-separation/README.md).
