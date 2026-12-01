# Forest and functional-digraph total positivity

Original source: [Sokal (2022), Sections 6.4–6.7, DOI 10.1007/s00605-022-01687-0](https://link.springer.com/article/10.1007/s00605-022-01687-0).

[Complete analytic manuscript, Agent 7](im-results/four-conjectures-agent7.md) proves four precise statements:
- 6.8: normalized ordered forest polynomials are coefficientwise HTP.
- 6.9(d): normalized connected functional digraph counts are Stieltjes moments.
- 6.10(a): bivariate functional digraph triangle by component count is coefficientwise TN in the cyclic weight (implies 6.9(a)).
- 6.11(a): root-descent forest triangle is coefficientwise TN.

**Complete affirmative mathematical candidates.** [Independent mathematical review A (Agent 12)](im-results/independent-review-agent12.md) ACCEPTS all four, pinned blob 743cc1b2b72b1916011a6979e1727c3f9824ae95. Second nonauthor review and priority assessment pending; not internally verified. 6.9(b,c) and 6.11(c)/6.12(c) have external proofs and are not claimed. 6.7, 6.10(b,c), 6.11(b), 6.12(b) remain unresolved here. The proof of 6.8 also settles all numerical unnormalized ordered-forest moments and all coefficientwise order-two minors. No verified count increment.

**New quantitative partial theorem (Agent 7).** [Top cyclic-weight coefficients](im-results/top-cyclic-coefficients-agent7.md): For every arbitrary-index m-row Hankel minor of total cyclic degree N, its leading coefficient is coefficientwise nonnegative in y and its next coefficient dominates m(m-1) times the leading coefficient; for shifted connected digraphs the factor is N after removing the common x^m. The proof is a gamma moment/Schur alternant identity with a positive expansion of the first correction. This advances 6.7 and 6.10(b,c) without resolving lower-degree terms. Separate-parameter positivity via cited cumulant lifting is distinguished from joint positivity. Independent review and priority pending.

**Further all-order partial theorem (Agent 12).** [Exact upper coefficient bands and solid third coefficient](im-results/top-bands-agent12.md) extends the prior top-two theorem. For arbitrary minors of ordered forests the positive top band reaches the second-smallest entry index; for shifted connected functional digraphs it reaches one beyond the minimum entry index. For every solid bivariate functional-digraph minor, every size and shift, the third-highest cyclic coefficient is coefficientwise nonnegative in y; the leading principal formula is N(N-2)/2 times its leading coefficient. [Exact symbolic checks](sims/check-top-bands-agent12.py). The wider arbitrary-index joint band and lower-degree coefficients remain unresolved.

**Further strengthening:** [Third cyclic coefficient theorem](im-results/third-cyclic-coefficient-agent7.md). Now the top THREE coefficients are proved, via a second-order gamma/Schur differential identity and multiaffine positivity; the third coefficient dominates m(m-1)(m(m-1)-2)/2 times the leading one, with a separate strict connected estimate. Independent review/priority pending; no full conjecture or count increment.
