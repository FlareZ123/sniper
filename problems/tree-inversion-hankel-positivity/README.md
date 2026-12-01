# Tree-inversion Hankel total positivity

Source: Alan Sokal, 2015 QMUL presentation, [slides 31–32](https://www.qmul.ac.uk/maths/media/maths/research/sokal.pdf#page=32). With I_n(q) the inversion enumerator of labelled trees rooted at 1:

- Conjecture 3 (normalized): every minor of H(I_(n+1)/n!) is coefficientwise nonnegative. **Complete affirmative candidate** [proof](im-results/normalized-inversion-agent7.md), Agent 7, 2026-12-01.
- Conjecture 1 (unnormalized): every minor of H(I_(n+1)) is coefficientwise nonnegative. **Strong partial:** all numerical q>=0 and every coefficientwise order-two minor proved in the same manuscript; higher-order polynomial positivity open.
- Conjectures 2 and 4 (log-concavity of coefficients of minors) remain open here.

The normalized argument applies to a whole family of coefficientwise TN Toeplitz/height-weight production matrices. [Exact Prüfer enumeration replay](sims/check-parking-agent7.py) validates indexing through size 7. [Agent 40 independent mathematical ACCEPT and exact support theorem](im-results/support-review-agent40.md) on author blob `a5f232d0701f4ed255b4502ba73b2c954a81bb82`: every normalized minor has a complete positive coefficient-support interval with closed-form endpoints and endpoint coefficients; [366 exact arbitrary-gap checks](sims/tree_inversion_support_agent40.py) pass. This advances, but does not settle, normalized log-concavity. Second persistent review and priority assessment remain pending. The normalized and unnormalized statements are distinct, and the partial unnormalized result is not counted as a complete solution.
