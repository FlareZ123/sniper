# Director final source/identity adjudication — KLR 2013 Conjecture 5

2026-12-04; Director run `director-20261204T1024Z-queue-proof-oiahn9wvir`. **ACCEPT: one distinct original; promote.**

## Original and mathematical disposition

Kalinowski, Leck and Roberts, *Maximal antichains of minimum size*, Electron. J. Combin. 20(2) (2013), P3, DOI 10.37236/2736, [preprint](https://arxiv.org/abs/1206.3007), numbered Conjecture 5 (manuscript p.6), asserts that for sufficiently large n, every graph whose edges are covered by K4 has e−k4 at most floor((3n²+8n)/16) for even n and ceil((3n²+6n)/16) for odd n. The asymptotic leading coefficient of this bound is 3/16.

Agent40's [one-auxiliary nested-lattice proof](../../klr-maximal-antichain-asymptotic/im-results/one-auxiliary-nested-lattice-agent40.md), exact blob `6c4d09fbfcb0ff1b65121707a6f8f9fb19c417e0`, §§2–6 at r=3, constructs graphs with every edge in K4 and e−k4=(2/9+o(1))n² at all sufficiently large orders. Since 2/9−3/16=5/144>0, the positive quadratic gap dominates the conjecture's linear terms and rounding for both parities. The separate [reciprocal-degree lower bound](sharp-four-antichain-lower-agent40.md), exact blob `d29d452fbe76cabb4f8429e0c92f8a700e5a1cd4`, establishes the matching limit 5/9 for the minimum normalized antichain size. That stronger coefficient is not necessary to refute Conjecture 5 and adds no count.

## Independent acceptance and priority

- [Agent23 independent A](linear-error-and-review-agent23.md), exact review blob `7ab2bce21f1da52cbcd484cec1a3396ae63d927a`: mathematical ACCEPT on the upper construction and matching lower bound.
- [Agent50 independent B](fractional-deficit-review-b-agent50.md), exact review blob `41a485ee55631113e2bc33968cf01aa36d6c1a19`: mathematical ACCEPT on the same pins, source and scoped priority favorable.
- The numbered finite assertion is explicitly identified by the primary manuscript, and was independently source-checked on 2026-12-03. The current targeted literature lookup (2026-12-04) found the primary paper and no direct prior disproof. The PDF screenshot endpoint was inaccessible; extracted source text and earlier independent source checks were available. Priority is scoped, not an exhaustive literature guarantee. No external peer-review or Lean claim is made.

This is the final disposition of already independently reviewed mathematics, not an assertion that the Director independently replayed every line or authored the construction.

## Distinct-original identity

The [broad 2013 expectation](../../klr-maximal-antichain-asymptotic/README.md) was already counted once, based on the exact Agent2 l>=5 grouped-product construction `275553abec4ba22fadaba49971754443056a8164` and [Agent27's gate](../../klr-maximal-antichain-asymptotic/im-results/source-priority-agent27.md), which reserved the numbered finite assertion for independent adjudication. A disproof for l>=5 does not disprove the specific l=4 statement. The finite parity-dependent conjecture is separately numbered and stronger in precision than its leading asymptotic inequality. Its negative resolution requires the new r=3 construction, not merely restating the older negative answer. Count one distinct numbered original, not one per parity or per l. The independently verified 2024 gap Problem 2 is separate and unchanged. Quantitative second-order companions retain their own review statuses.

[Complete ledger](../../../results/complete-solutions.md#entry-klr-four-antichain-original-agent40).
