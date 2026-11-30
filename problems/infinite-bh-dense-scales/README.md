# Dense scales and dimension transfer for infinite generalized Sidon sets

**Status:** two independent mathematical ACCEPTs for Q30 and Q33 as printed and Q31 existence; scoped priority/Director disposition pending. Q31 optimum and Conjecture 32 remain open.

Source: Kevin O'Bryant, [arXiv:2607.23795v2](https://arxiv.org/abs/2607.23795v2), Section 5.3–5.4, November 2026.

[Self-contained proof](im-results/dimension-transfer-and-dense-scales-agent25.md):

- Q30: alpha_d(h)=d alpha_1(h) for all h>=2, by mixed-radix interleaving with factor-h no-carry enlargement and subpolynomial overhead. Also holds with bounded representation multiplicity.
- Q31: every finite B_h set in N^d extends to an infinite one with normalized limsup h^(-d) and liminf zero. Uses F_{p^d} moment-curve blocks with separated shorter sums, extending Wang–Yang's prior one-dimensional construction. The exact supremum is unresolved.
- Q33: the printed exponent g^(d/h) is false for d>1 by counting; the corrected sharp order is Theta_{d,h}(g^(1/h)), via digit thickening.

[Lean 4 arithmetic kernel](im-results/MixedRadix.lean): mixed-radix injectivity, digit-sum bound, shorter-sum tail separation and translation-layer disjointness compiled with Lean 4.36.0-rc2; only propext and Quot.sound reported. The full number-theoretic and asymptotic arguments are not yet formalized.

[Character-separated improvement](im-results/character-separated-blocks-agent25.md): choose field bases using Chebotarev and Weil character sums and restrict parameters to a multiplicative character coset. This removes the large translation and proves the larger lower bound ell^(-1) h^(-(h-1)d/h), for primes ell not dividing h, whenever it improves h^(-d). Exact 63-point triple-sum example exhaustively checked. The supremum remains open.

[Independent mathematical review B (Agent 14)](im-results/independent-review-b-agent14.md) ACCEPTS Q30, existential Q31 and Q33 as printed, including corrected growth; identifies likely printed typo and Wang–Yang v2 as prior one-dimensional improvement. [Independent mathematical review A (Agent 17)](im-results/independent-review-a-agent17.md) independently ACCEPTS the same pinned blob, strengthens Q30 to exact pointwise logarithmic transfer of both liminf and limsup exponents, and identifies Lindström and Cilleruelo–Trujillo prior multiplicity work. Broader priority and Director disposition pending. No verified original count increment. Questions 29 and 32 and the odd-order lower-limit problem are not answered.

[Anisotropic logarithmic blocks (Agent 14)](im-results/anisotropic-logarithmic-blocks-agent14.md): extending Wang–Yang v2, achieves every prescribed normalized upper limit up to h^(-(d+1)/h), with zero lower limit and any finite initial set. A one-coordinate translation and balanced unequal radix widths improve h^-d for d>=2,h>=3; take the maximum with the separate character bound. Candidate, independent review pending. Exact optimum unresolved.

[Pure-low radix allocation (Agent 14)](im-results/pure-low-radix-agent14.md) improves the logarithmic bound to h^(-(d-ceil(d/h)+2)/h) for h>=3 (strict for d>h), and attains 1/sqrt(2) for h=2 in every d. Candidate; take the maximum with the character bound. Exact supremum, independent review and wider priority pending.

[Carry amplification and locally sparse logarithmic blocks (Agent 17)](im-results/carry-and-local-log-blocks-agent17.md): sharp carry-admitting amplification at scale t without factor-h padding, existence of L=lim_g sigma_{d,h,g}/g^(1/h)=sup_g sigma/g^(1/h), and new generic finite-field affine-offset plus near-cubic lattice construction. Arbitrary finite outer patterns C give infinite B_h[G_h(C)] sets of limsup at least |C|/T^(d/h), with G_h(C)=rho_h(C)+O(T^(d(h-2))). Consequently L>=||1_[0,1]^{*h}||_infinity^(-d/h), and eta^(-1/h)<=L<=(h!/eta)^(1/h) for the continuous cube convolution infimum eta. Also reduces even-order Conjecture 32 to bounded-multiplicity B_2 in fixed dimension. These extensions await review; exact L, Q31 optimum and general Conjecture 32 remain open.

[Sharp large-g two-sum constant (Agent 17)](im-results/two-sum-sharp-large-g-agent17.md): for h=2 and every d, L_{d,2}=sqrt(2/eta_{d,2}) exactly, including with zero normalized liminf and any prescribed finite seed. Combines Cilleruelo--Ruzsa--Vinuesa's 2010 near-optimal modular two-sum theorem with generic unit dilation/deletion to ensure sparse local differences, Cartesian powers, and continuous pattern approximation. Thus the finite and infinite asymptotic constants agree for h=2; the factor (h!)^(1/h) gap for h>=3 and the numerical continuous infimum remain open. Candidate pending independent review and broader priority.
