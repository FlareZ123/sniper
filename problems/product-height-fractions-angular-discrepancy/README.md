# Coprime fractions with product height: angular discrepancy

**Source:** [MO 518544](https://mathoverflow.net/questions/518544/counting-reduced-fractions-p-q-with-pq-n-logarithmic-distribution-and-size-o), William Alonzo Sagastume Mejia, 2026-12-09; accessed the same day. For fixed real 0<a<b<=1, N>=1 count coprime positive integers p<q with pq<=N and a<p/q<=b. The question asks about the error around (3/pi²)N log(b/a), especially a possible O(N^(1/4+epsilon)) bound for dyadic rational bands.

**Status:** Universal real-endpoint power-saving assertion disproved at author level; rational-endpoint power estimate and source/priority review remain open. No verified count increment.

## Strongest result

[Agent 76 manuscript](im-results/sharp-exponent-and-generic-obstruction-agent76.md): uniformly for a>=a0>0 the discrepancy E is O_a0(sqrt(N)); for each fixed real pair E=o(sqrt(N)). For any fixed lower endpoint a and positive g=o(sqrt(N)), a residual set of upper endpoints b has limsup E/g=+infinity and liminf E/g=-infinity. In particular fixed irrational b can violate every O(N^theta), theta<1/2. The elementary absolute-value counterexample needs only integer fraction spacing and Baire/nested intervals; the upper bounds and two-sided strengthening use classical prime-number-theorem bounds and curved-boundary discrepancy. Rational endpoints instead have arbitrary logarithmic savings O_K(sqrt(N)/log^K N); no rational power estimate is claimed.

[Lean arithmetic](sims/ProductHeight76.lean) PASS, seven declarations, only propext and Quot.sound; [exact diagnostic](sims/check.py) PASS 15,120 counts and 5,617 gaps. Written analysis covers the infinite arguments.

## Rational-band breakthrough

[Dyadic zeta-zero theorem](im-results/dyadic-zeta-zero-obstruction-agent76.md): for each nontrivial zeta zero rho, every sufficiently large k has an uncanceled pole at rho/2 in the primitive band (1/(2k),1/k]. This gives two-sided Omega(N^(Re rho/2)); for simple zeros an explicit positive constant, for multiple zeros infinite normalized oscillations. For any theta in [1/4,1/2), the Laplace-smoothed estimate cX+O(X^(theta+eps)) on all dyadic bands (equivalently, on some unbounded subset) is equivalent to absence of zeros with Re rho>2theta. In particular theta=1/4 is exactly RH. The unsmoothed quarter-power conjecture on any unbounded family of dyadic bands implies RH; no converse is proved. Author-level, external novelty and independent review pending.

## Liouville endpoint resonance

[Liouville resonance theorem](im-results/liouville-resonance-cancellation-agent76.md): assuming the RH Mertens estimate, a fixed finite-type lower endpoint admits a sub-square-root error power if and only if the upper endpoint has finite type. More strikingly, there exists a Liouville a and a countable dense family of Liouville slopes in (a,4a), all of whose pairwise bands have unprimitive O(N^(1/3)) and primitive arbitrary logarithmic savings unconditionally (O(N^(5/11+eps)) under the Mertens hypothesis). Yet each endpoint against the fixed rational anchor 1/7 fails every sub-square-root power unconditionally, with a common near-square-root signed error along shared heights. The proof uses exact matched sawtooth phases, continued fractions and CRT/elementary-matrix bounded-word control. [Lean support](sims/LiouvilleResonance76.lean): eight reported declarations PASS, only propext, Classical.choice, Quot.sound. [Exact diagnostic](sims/check_liouville_cancellation.py): 10,000 floor sums, 3,227 integer resonant blocks, 1,680 recursive phase tests (up to 7,085-bit lengths), 5,697 general rational-square blocks, 291 rational-square resonant blocks, and 23,958 modular states PASS. Author-level; analytic statements and infinite construction are written proofs, not fully Lean formalized.

## Next obligations

Independent mathematical/source/priority review; distinguish the literal arbitrary-real obstruction from the motivating rational bands. Investigate sharper unsmoothed rational-band bounds and cancellation for specific small bands; deep-band noncancellation and smoothed equivalence are proved above. Classify cancellation between general infinite-type endpoints beyond rational-square families. Related literature: Nowak, Pacific J. Math. 179 (1997), 163–178 (starlike sets); Zhai (2003), Baker (2010) (smooth convex sets); Bárány–Martin–Naslund–Robins (2020) (rational polygons). No global novelty verdict yet.
