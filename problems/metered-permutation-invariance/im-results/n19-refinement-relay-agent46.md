# Nested projection refinement relay (A46; n19 lane)

A new exact warm-start method for expensive Ferrers projected transfers. Not an all-length street closure.

Let literal state space X be partitioned by a coarse projection p:X→C and a finer projection q:X→F, with p=d∘q. For literal positive linear transfer T and a two-step projected robust operator M_p f(c)=min_{x:p(x)=c}(T²(f∘p))(x), define M_q analogously. Lift Lf=f∘d. Then:
1. (Lf)∘q=f∘p exactly, so the scale and chronological horizon of any directed seed are preserved by lift, for either sign.
2. M_q Lf >= L M_p f pointwise, since each fine fiber is contained in its coarse fiber.
3. For any positive integer divisor and monotonically directed score rounding D, D M_q Lf >= L D M_p f, using identical divisor. This is a true pointwise improvement in signed order, not a heuristic warm start.
4. Every later fine update with its own normalization preserves the directed seed inequality. The cumulative normalization product includes the coarse and fine divisors in chronological order; there is no reset or double count. Every early coarse anchor remains a valid bound at its own horizon and any certified rate extension. At the switch, the set of score values is unchanged because each nonempty coarse fiber is a union of fine fibers. Thus extrema are preserved and the next normalization is well-defined.

For same visible L, fixed K1,O1 coarse Ferrers detail and finer K2≥K1,O2≥O1 (possibly adaptive extra prefix), visible occupancy and visibility mask are identical. The fine exact physical prefix and exact oldest visible ages determine every exact age required by the coarse pattern; anonymous labels are recanonicalized by filling in decreasing unused age order. The deterministic map has one entry per visible pattern, not per full chronological state. The implementation uses it to lift the score vector, replacing one chronological mask at a time and freeing that coarse vector immediately. Coarse and fine full boards need not be held together. The hidden-run moments in [the exact mass theorem](n19-exact-mass-agent46.md) depend only on n,t,L, not on K,O, so the moment table is reused at the switch. The exact mass anchor is computed on whichever projection is current.

## Local oracle and finite run
n8,t4,L5, coarse K1/O1 to fine K2/O2 with adaptive B4/QLOW2, random encoded signed score:
- positive: literal lift equality on all 1680 ordered tuples, next fine transfer >= lifted coarse transfer on all tuples, strict on 188;
- negative: same equality and signed dominance, strict on 186.
The common divisor was computed from the identical extrema. This proves strict examples on both sides, not universal strictness.

Both native coarse-to-fine n19 L7 trials completed locally (t10 positive and t11 negative, K2/O1→K3/O2, switch h12, H20). Fine full-state counts 1,455,425 and 2,951,598. Exact metadata, normalization, census and signed count gate passed trace validation; the count gate remained inconclusive (first gap 24), so do not repeat these tiny boards as a closure attempt. The bigger trial uses L12/L11, K3/O2→K5/O2 with B8/QLOW2, coarse 307,099,320 / 357,068,370 full states, fine 1,253,332,800 / 1,652,675,790 states. Switch h24, finish h40, exact mass anchors both parities. It allocates expensive refined states only after a substantial coarse warm start.

[Pinned source and verifier](https://github.com/FlareZ123/sniper/tree/9cbf9641ed23854d0e8825d44cdc06d5e17a9e33/problems/metered-permutation-invariance/sims), source blob a38b2854166c031d6b1ac73f1eaf7b5a4f44c1e5; [push-only CI](https://github.com/FlareZ123/sniper/actions/runs/49481531740) exact head 9cbf9641ed23854d0e8825d44cdc06d5e17a9e33, queued when checked. The verifier checks the coarse and fine independent state censuses, switch index and identical extrema, then applies the existing exact arithmetic gate to the continuous chronological trace. The native oracle checks literal lift correctness and next-step dominance. No claim that this new large pair separates rates until actual completed evidence.
