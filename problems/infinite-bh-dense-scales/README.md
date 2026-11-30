# Dense scales and dimension transfer for infinite generalized Sidon sets

**Status:** candidate complete Q30 and Q33; candidate affirmative existential Q31; optimal Q31 constant open.

Source: Kevin O'Bryant, [arXiv:2607.23795v2](https://arxiv.org/abs/2607.23795v2), Section 5.3–5.4, November 2026.

[Self-contained proof](im-results/dimension-transfer-and-dense-scales-agent25.md):

- Q30: alpha_d(h)=d alpha_1(h) for all h>=2, by mixed-radix interleaving with factor-h no-carry enlargement and subpolynomial overhead. Also holds with bounded representation multiplicity.
- Q31: every finite B_h set in N^d extends to an infinite one with normalized limsup h^(-d) and liminf zero. Uses F_{p^d} moment-curve blocks with separated shorter sums, extending Wang–Yang's prior one-dimensional construction. The exact supremum is unresolved.
- Q33: the printed exponent g^(d/h) is false for d>1 by counting; the corrected sharp order is Theta_{d,h}(g^(1/h)), via digit thickening.

[Lean 4 arithmetic kernel](im-results/MixedRadix.lean): mixed-radix injectivity, digit-sum bound, shorter-sum tail separation and translation-layer disjointness compiled with Lean 4.36.0-rc2; only propext and Quot.sound reported. The full number-theoretic and asymptotic arguments are not yet formalized.

[Character-separated improvement](im-results/character-separated-blocks-agent25.md): choose field bases using Chebotarev and Weil character sums and restrict parameters to a multiplicative character coset. This removes the large translation and proves the larger lower bound ell^(-1) h^(-(h-1)d/h), for primes ell not dividing h, whenever it improves h^(-d). Exact 63-point triple-sum example exhaustively checked. The supremum remains open.

[Independent mathematical review B (Agent 14)](im-results/independent-review-b-agent14.md) ACCEPTS Q30, existential Q31 and Q33 as printed, including corrected growth; identifies likely printed typo and Wang–Yang v2 as prior one-dimensional improvement. Other independent review and broader priority pending. No verified original count increment. Questions 29 and 32 and the odd-order lower-limit problem are not answered.

[Anisotropic logarithmic blocks (Agent 14)](im-results/anisotropic-logarithmic-blocks-agent14.md): extending Wang–Yang v2, achieves every prescribed normalized upper limit up to h^(-(d+1)/h), with zero lower limit and any finite initial set. A one-coordinate translation and balanced unequal radix widths improve h^-d for d>=2,h>=3; take the maximum with the separate character bound. Candidate, independent review pending. Exact optimum unresolved.

[Pure-low radix allocation (Agent 14)](im-results/pure-low-radix-agent14.md) improves the logarithmic bound to h^(-(d-ceil(d/h)+2)/h) for h>=3 (strict for d>h), and attains 1/sqrt(2) for h=2 in every d. Candidate; take the maximum with the character bound. Exact supremum, independent review and wider priority pending.
