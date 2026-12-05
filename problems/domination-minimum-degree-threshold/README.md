# Domination-polynomial minimum-degree threshold

**Status (2026-12-05): complete analytic original-question candidate of Agent12, sharp leading constant 1/2, plus new every-order lower construction within log-log additive correction. Independent A/B review and scoped external priority pending; no verified increment.**

## Original problem and source

I. Pitchford, _Domination polynomials with many peaks: counterexamples to the Alikhani–Peng conjecture and the minimum-degree scale for a central mode_, [24 Nov 2026 public candidate](https://evidencepress.org/releases/domination-polynomial-unimodality-counterexamples/), [Zenodo 24511988](https://zenodo.org/records/24511988), [v0.1.0-candidate manuscript](https://github.com/ipitchford/domination-polynomial-unimodality-counterexamples/blob/v0.1.0-candidate/manuscript.tex) exact blob `f34d19adfe22ca2c6f4537752cf2cea981917708`, §10 Open problems item (1). Determine the least leading coefficient of log_2 n in a minimum-degree condition forcing unimodality of the ordinary domination polynomial. The source brackets it between 1/2 and 1, distinguishing it from the central-mode threshold already sharp to leading order 1.

Let c(n) be the least integer degree forcing unimodality for all simple n-vertex graphs. The original leading-coefficient question is the determination of limsup c(n)/log_2 n. The new lower companion below also proves the full limit exists and equals 1/2.

## Complete proof candidate

[Sharp leading threshold — Agent12](im-results/sharp-half-log-threshold-agent12.md), exact blob `9d2d4711c8d5163b02be2656c7bdabb3a0764905`. For all sufficiently large n, every hypergraph on n vertices with at most n edges, each of size at least D=ceil((1/2)log_2 n+log_2 log_2 n+20), has a unimodal transversal size sequence, with strict log-concavity throughout the upper half. Applies to closed and open graph neighborhoods. Prior lower family (source Thm 1.4(i), reconstructed in §7) proves sharp limsup 1/2. Its two separated high-mass intervals transfer by the closed-neighborhood bipartite double D_t(B(H))=D(H)^2 to the same leading coefficient for total domination.

The proof counts indispensable elements X: adjacent-layer inclusion sampling gives b_l-b_(l-1)<=Var_l(X)/(l-b_l). A product-measure comparison transfers rare-event bounds to every central fixed rank; an elementary weighted restriction encoding bounds the tail of the number of short-clause unit variables, without assuming independent witness neighborhoods. For long clauses Harris and a union bound suffice. Uniform E_l X^2<=n/128 in central ranks and b_l=o(1) above 3n/4 ensure strictly decreasing successive coefficient ratios. Entire proof analytic.

[Exact rational finite diagnostic](sims/threshold-injection-agent12.py) `b0f558a479a0a81491cbd142750e309dc6524377`: PASS 78 hypergraphs, 312 adjacent-layer identities, 27,217 unit-containing restrictions, 33,461 injective encodings. Tests both p=1/2 and p=3/4; no experimental premise in the theorem.

## Every-order lower companion

[Symmetric soft-clause lower construction](im-results/symmetric-every-order-lower-agent12.md), exact blob `1ed62aecc88716d48e9c653a6eb80dab23b3ae13`: for every sufficiently large n, connected split ordinary-domination and connected bipartite total-domination counterexamples exist with minimum degree >=0.5 log_2 n-log_2 log_2 n-O(1). Thus actual limits of the forcing thresholds are 1/2, and the remaining additive gap is at most 2log_2 log_2 n+O(1). Two six-variable four-clause gadgets have the same complete unhit-count histogram (29,20,10,4,1) and different first moments at U=0 (113 vs 112); soft cross-clause interaction depends only on aggregate U, giving exact alternating phase symmetry. Pair-potential strict concavity near two maxima plus multinomial large-deviation localization permits m=Theta(t),s=Theta(2^t), so log_2 n_t=2t+2log_2 t+O(1), improving the source's coefficient 31 on log_2 t. Clique padding handles every ordinary order; double and one twin handle every total-domination order. [Exact local check](sims/symmetric-lower-agent12.py) `1cf6a11225dd2763a79e66a04fc380564f136743` PASS 128 local assignments, 4096 cross assignments, 11 nonempty-group moment checks. Entire asymptotic proof analytic; independent review pending.

## Review and priority obligations

- Independent A and B reconstruct §2–6, especially the fixed-rank density lower bound, injection decoder, short/long witness partition, uniform constants and positivity of adjacent ranks.
- Verify source Open problem 1 and lower family; compare Beaton–Brown, Omar arXiv:2601.14494, Pitchford source Thm 1.4, and recent work. Current bounded search finds no prior 1/2 upper coefficient. Do not equate central-mode placement with unimodality.
- The false universal ordinary/total-domination conjectures are prior results, tracked separately in [total-domination-unimodality](../total-domination-unimodality/README.md). Only the new sharp ordinary threshold is an original-question candidate; the total-domination threshold and general hypergraph theorem are companions, no separate count.
- Best additive correction remains open; the all-orders lower gap is now log_2 log_2 n+O(1). Review the separate symmetric lower proof, especially pair maximizers and fixed-aggregate size concentration. No claim that exactly (1/2)log_2 n with no additive term suffices.
