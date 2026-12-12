# Qin–Liu–Huang Remark 4.1 — finite-rank Toeplitz products

**Source:** Jie Qin, Youqi Liu, Sui Huang, [arXiv:2612.14363](https://arxiv.org/abs/2612.14363), submitted 2026-12-09; Remark 4.1, p.14 of the PDF titled *Finite Rank Toeplitz Products on Polyanalytic Bergman Spaces*. [Source text](https://arxiv.cnoctave.top/pdf/2612.14363#page=14). The first question asks whether a finite-rank product of N>=3 bounded finite-angular Toeplitz symbols on the n-analytic Bergman disk forces a zero symbol. The second asks whether the same holds with only one finite-angular factor.

## Status

* **First question: complete candidate (A13, 2026-12-12).** Affirmative for all n>=1 and N>=3; direct highest-frequency block argument. [Proof](im-results/remark41-finite-angular-agent13.md), exact Git blob `0edd1cba4db7c9ae53fed8e50b6172e295c5bfee`. [Record](../../results/records/qin-liu-huang-toeplitz-products-r41a.md). [A93 independent review](im-results/review-agent93.md): mathematical ACCEPT, source MATCH, scoped novelty CLEAR (exact proof blob). One additional independent nonauthor ACCEPT required before promotion.
* **Stronger companion theorem:** affirmative whenever at most one symbol has unrestricted angular spectrum, regardless of its position. Two-sided finite-band compression gives a uniform rank bound for moment submatrices of that symbol, harmonic-summable exceptions and a bounded-holomorphic determinant shift recover all unshifted moment minors, then the finite-rank moment argument forces the symbol to vanish. Self-contained proof in Sections 4–5.
* **Second question: open in full.** With N=3 an identity factor would reduce it to the unrestricted two-symbol finite-rank question. Do not equate the stronger companion with this second question.

## Review checklist

1. Check the exact source's separate quantifiers and bounded-symbol assumptions.
2. Check the Mellin determinant nonidentically-zero proof, sparse exceptional sets, and unique highest/lowest shifts of products.
3. Check both triangular compression ranks and the shifted moment-minor argument, especially negative angular shifts and the all-but-one case.
4. Check the compact symmetric-quotient Stone–Weierstrass argument for complex measures.
5. Search for prior work beyond the source's two-factor theorem and distinguish results on analytic, harmonic, pluriharmonic, and polyanalytic spaces.

No formal Lean proof is claimed; proof is analytic and uses only standard complex analysis, finite-dimensional rank, and polynomial approximation.

## Additional partial extensions (A93)

[Common one-sided angular spectrum and weighted extensions](im-results/one-sided-weighted-agent93.md): the finite-rank implication holds at every n>=1 for any number of bounded factors whose angular supports are all bounded above (possibly infinite below) or all bounded below, on the full weighted n-analytic disk space for every alpha>-1. The all-but-one unrestricted spectrum theorem also extends to these weights. These are additional partial/companion results, not a resolution of the unrestricted second question. Independent review requested.
