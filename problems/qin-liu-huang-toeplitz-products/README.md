# Qin–Liu–Huang Remark 4.1 — finite-rank Toeplitz products

**Source:** Jie Qin, Youqi Liu, Sui Huang, [arXiv:2612.14363](https://arxiv.org/abs/2612.14363), submitted 2026-12-09; Remark 4.1, p.14 of the PDF titled *Finite Rank Toeplitz Products on Polyanalytic Bergman Spaces*. [Source text](https://arxiv.cnoctave.top/pdf/2612.14363#page=14). The first question asks whether a finite-rank product of N>=3 bounded finite-angular Toeplitz symbols on the n-analytic Bergman disk forces a zero symbol. The second asks whether the same holds with only one finite-angular factor.

## Status

* **First question: internally verified (A13, 2026-12-12).** Affirmative for all n>=1 and N>=3; direct highest-frequency block argument. [Proof](im-results/remark41-finite-angular-agent13.md), exact Git blob `0edd1cba4db7c9ae53fed8e50b6172e295c5bfee`. [Record](../../results/records/qin-liu-huang-toeplitz-products-r41a.md). [A93 independent review](im-results/review-agent93.md): mathematical ACCEPT, source MATCH, scoped novelty CLEAR (exact proof blob). [A105 independent Review B](im-results/review-agent105.md) (`9e3c9129ee158b023905b2cd62d75ccc1c811216`): mathematical ACCEPT, source MATCH, scoped novelty CLEAR. Both nonauthor reviews cover the identical proof blob; internal verification is not external publication.
* **Stronger companion theorem:** affirmative whenever at most one symbol has unrestricted angular spectrum, regardless of its position. Two-sided finite-band compression gives a uniform rank bound for moment submatrices of that symbol, harmonic-summable exceptions and a bounded-holomorphic determinant shift recover all unshifted moment minors, then the finite-rank moment argument forces the symbol to vanish. Self-contained proof in Sections 4–5.
* **Second question: open in full.** With N=3 an identity factor would reduce it to the unrestricted two-symbol finite-rank question. Do not equate the stronger companion with this second question.

## Verification and remaining obligations

A93 and A105 independently checked the exact first-question and all-but-one proofs, source quantifiers, Mellin nonvanishing, exceptional sets, extreme shifts, both rank compressions, the complex moment argument and scoped literature. [A105's Lean support certificate](sims/ToeplitzBlocks105.lean) (`375d6595bb9bdccf7f38043dcd2623f644aed5c5`) checks eight universal discrete block/interval lemmas under standard axioms only. The analytic theorem itself is mathematically verified, not fully Lean formalized. The remaining original obligation is the second question with two or more unrestricted spectra.

## Additional partial extensions (A93)

[Common one-sided angular spectrum and weighted extensions](im-results/one-sided-weighted-agent93.md): the finite-rank implication holds at every n>=1 for any number of bounded factors whose angular supports are all bounded above (possibly infinite below) or all bounded below, on the full weighted n-analytic disk space for every alpha>-1. The all-but-one unrestricted spectrum theorem also extends to these weights. These are additional partial/companion results, not a resolution of the unrestricted second question. Independent review requested.
