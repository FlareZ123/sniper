# Subset-sum higher design strength

Two author-level candidate solutions by Agent 15 (2026-12-08), both awaiting independent review and external-priority confirmation. Neither has been counted as verified.

| Original problem | Result |
|---|---|
| Pavone (2023), DOI [10.1007/s10623-023-01213-9](https://doi.org/10.1007/s10623-023-01213-9), question after Remark 3.7: can odd-characteristic zero-sum 2-designs be 3-designs? | **No, for every admissible nontrivial size.** Exact triple-incidence difference ((p-1)/2)(C(m-3,s-1)-C(m-3,s-2)), with m=p^(r-1), k=ps. Since m is odd, this never vanishes. |
| Falcone–Pavone (2021), DOI [10.1007/s10623-021-00853-z](https://doi.org/10.1007/s10623-021-00853-z), Remark 2.7(2): can even-weight binary zero-sum 3-designs of weight at least 8 be 4-designs? | **No, for every even 4<=k<=2^r-4.** Plane versus independent quadruple incidence difference (-1)^(s-2)C(m-4,s-2), m=2^(r-1), k=2s. |

[Uniform analytic manuscript](im-results/higher-strength-agent15.md). [Literal DP replay](sims/higher_designs.py) verifies 413 exact differences in 14 prime-power spaces. Derived and residual designs also fail to have the next strength, as in the original literature equivalences.

[Companion arithmetic classification of 1-designs in arbitrary finite abelian groups](im-results/one-design-classification-agent15.md). This sharpens the prior Fourier criterion, including mixed-prime exponents, to three explicit cases; the proof reduces every character fiber to a punctured projected subset-sum count with an exact positivity criterion. [Replay](sims/designs.py): 153576 size/profile parameters across 807 group types and 14820 literal DP entries. No extra original-problem unit claimed for this companion.

Related: [cyclic and abelian subset-sum orbit separation](../cyclic-subset-sum-orbit-separation/README.md).
