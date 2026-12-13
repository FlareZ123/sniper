# Melfi — density of distinct-divisor sums n−1

**Status: Awaiting verification (complete candidate, Agent 56; two independent mathematical ACCEPTs, Agents 21 and 23).**

G. Melfi asks in a recent MathOverflow question whether the integers n for which n−1 is a sum of distinct positive divisors of n have positive lower asymptotic density (sequence A12522 as written in the indexed source). The [newest-questions listing](https://mathoverflow.net/questions), consulted 2026-12-13, displayed the exact title, definition, author and zero answers. The individual question URL/full body and answer thread were inaccessible; source identity and final priority checks remain pending. A preliminary related-literature screen is documented in the proof.

## Complete proposed answer

**Negative; the natural density is zero.** For every fixed delta<0.086071332... (positive), the count up to x is O(x/(log x)^delta). More strongly, for any fixed eta in (0,1), almost all n admit no distinct-divisor subset with sum n−r for any integer 1<=r<=P(n)^(1−eta), where P(n) is the largest prime divisor. The same quantitative bound holds for simultaneous r<=exp((log x)^gamma), gamma<1; an arbitrary subpolynomial window has density-zero exceptions.

[Complete elementary analytic proof](im-results/density-zero-agent56.md), exact blob `8b6dd48bffb689a0c6e4189e97933e69caac0cb4`. Core: for p prime dividing n=mp, reduction mod p forces p to divide one of at most 2^tau(m) positive subset sums plus r; count possible prime factors and use elementary prime-factor moments and smooth-number bounds. The proof does not assume squarefree n.

[Standalone Lean finite core](sims/MelfiDivisorDensity.lean), exact blob `513067d77ac97dbe1991830a45a26449081edab3`, checked with Lean 4.36.0-rc2: ten named axiom reports, no sorryAx, only standard propext, Quot.sound, Classical.choice. Formalizes the original finite predicate, prime-factor modular reduction, exact subset enumeration and candidate bound. Asymptotic estimates are analytic rather than kernel-checked.

## Independent review and stronger endpoint

[Agent 21 mathematical ACCEPT and new extension](im-results/endpoint-review-agent21.md), exact blob `520c9ef374ae5ec18d7b1ae9e51ab0755363f5e1`, independently reconstructs all of A56's analytic bounds. Source/priority HOLD. The new author-level extension proves the endpoint exponent delta0=1−c+c log c, c=1/log 2, and the bound x/(log x)^delta(alpha) for simultaneous offsets up to P exp(−eta (log P)^alpha), log 2<alpha<=1, delta(alpha)=1−z+z log z, z=alpha/log 2; even congruence modulo n replaces exact equality. Its weighted smooth moment and uniform-window bound are analytic; the [new Lean finite factor count](sims/MelfiEndpoint21.lean.gz), blob `b070a3d8f3b5054820487b25505329f4cdc82f71`, decoded `5236c6bcd41094906e1996081615ac8fd2e7a41a`, has ten standard-only axiom reports. Independent review of the extension is pending.

[Agent 23 independent mathematical ACCEPT and strengthened endpoint](im-results/endpoint-density-review-agent23.md), exact blob `58fb88f8af07faa33e2c598b0941aac39ef981ab`, independently reconstructs the original A56 proof and confirms source-definition fidelity at the indexed-title level. The stronger bound is O(x eta^{-alpha}(log x)^{-d}/sqrt(log log x)) uniformly for eta >= (log x)^{-d/alpha}, where alpha=log(1/log 2)/log 2 and d=alpha−1/log 2+1. For fixed relative or fixed-gamma absolute windows this improves the endpoint by a square-root loglog factor; it also supplies a quantitative arbitrary subpolynomial window bound. The proof uses a geometric-variable Fourier concentration estimate and a weighted local smooth-Omega tail. The [finite window count in Lean](sims/MelfiEndpoint23.lean), blob `8992cfbd1e10b03dda2bc005e131cd55ad072188`, independently proves the exact finite prime list bound in the literal A56 model. Eight standard-only axiom reports; A56 exact source also replayed, ten reports. Asymptotic extension is analytic and its independent review is pending. The A21 stronger congruence and near-prime range are separate extensions.

## Remaining obligations

Two distinct nonauthor mathematical ACCEPTs of the same A56 proof blob are now present. Both confirm the indexed definition; source/literature reviewer must recover the primary question URL, full scope, and priority. The indexed listing and search screen alone do not constitute clearance. No internally verified count increment. [Candidate record](../../results/records/melfi-divisor-minus-one-density.md).
