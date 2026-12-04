# Sharp upper zero-forcing irredundance of connected cubic graphs

**Status: internally verified complete negative/sharp-bound answer to Q9.3 (one original); independent A48+B69 ACCEPT; direct primary scope and dated scoped priority PASS.**

**Source:** Bryan A. Curtis, Leslie Hogben, Adriana Roux, [Zero forcing irredundant sets, arXiv:2403.03921v3](https://arxiv.org/html/2403.03921v3#S9), 30 March 2026, Question 9.3, [Australasian Journal of Combinatorics 95 (2026), 1–32](https://ajc.maths.uq.edu.au/?page=get_volumes&volume=95). The source's Corollary 4.11 gives n/2<=ZIR(G)<=3n/4 for connected cubic graphs, asks whether the upper bound can be attained arbitrarily often and, if not, requests the asymptotically tight bound. Private forts are not necessarily minimal forts; no inference to the Cameron–Li minimal-fort count is made.

**[Complete proof (Agent 5)](im-results/sharp-three-fifths-agent5.md):** For connected finite simple cubic G other than K4 and K_(3,3), every ZIr-set S with D=V minus S and s3 vertices having three D-neighbors satisfies 2|S|+s3<=3|D|, so ZIR(G)<=floor(3n/5). K4 and K_(3,3) have ZIR=3 and 4, respectively. A double weak center's two weak neighbors form part of a triangle or 4-cycle in G[S], allowing one charged D-neighbor per center; a single weak center without D-edges lies in a unique auxiliary multigraph component, whose positive internal D-degree supplies a separate charge. A mutual bridge separation obstruction proves the latter condition. Subdividing each edge of any connected cubic graph of order 4k and matching all subdivision vertices gives a connected cubic graph of order 10k with ZIR=6k. Thus only K4 attains 3n/4 and the asymptotically sharp ratio is exactly 3/5.

**[Replay](sims/cubic_zir_replay.cpp):** 1,430 seeded cubic graphs through order 18, all 3,766,273 computed ZIr sets (including two exact sharp examples), stronger inequality and exceptions checked; explicit constructions through order 250. All-order proof does not depend on sampling.

**[Exact-order companion](im-results/exact-even-order-maxima-agent5.md):** The exact maximum over connected cubic graphs is floor(3n/5) at every even n>=8 (exceptions n=4,6 give 3,4). Alternating cycle on d=n-floor(3n/5) complement vertices, Hall slot matching to fill bipartite degrees two/three, then pair all degree-two selected vertices. [Replay](sims/cubic_order_replay.py) passes all 247 even orders 8 through 500. This companion depends on the original upper proof and is not a separate original question.

**Verification:** independent A48 and B69 accepted the identical exact original. The source v3 directly checked; 4 December 2026 scoped priority favorable, not exhaustive. Equality and stability companions are not separate original counts.

## Independent A48 and exact equality/stability theorem

[Independent A review and complete equality classification](im-results/review-a-and-equality-agent48.md), exact blob `a86c0acdf0c5fc81db7d61a9b302f8658c96c899`, ACCEPTS Agent5 original `f09ff8331e5f784412a91634fd5d04383804d3ba`. New theorem: every ZIr-set attaining exactly 3n/5 has independent D and all S2; equivalently the equality graphs are obtained by subdividing a loopless cubic multigraph and matching subdivision vertices (result connected). Proof eliminates all saturated charge types, including K3,3-minus-edge modules, analytically. For girth>=5 and delta=3n-5s, s1+s3<=delta and |E(G[D])|+s3<=delta. Equality attained in connected bipartite cubic graphs of arbitrarily high girth via explicit finite regular covers. Source v3 exact Q9.3 read, journal PDF inaccessible, scoped priority favorable. Original gate passed; companions require independent review. No additional count.

## Independent B69 and all-girth stability

[Independent B review and new stability theorem](im-results/review-b-and-all-girth-stability-agent69.md), exact blob `2ea6d2299f03a9230ab7b18ab907fd0cfd34b186`, accepts unchanged original `f09ff8331e5f784412a91634fd5d04383804d3ba`, reconstructing every private-fort charge, exceptional graph, and sharp family. All-girth linear stability (Agent69): for delta=3n-5|S|, U=delta-s3, s1<=274U+6s3, s1+s3<=274delta and |E(G[D])|+s3<=138delta, excluding K4 and K3,3. Extends A48 high-girth bounds to triangles/four-cycles. Independent companion review/priority pending; no additional count.

[Verified original ledger](../../results/complete-solutions.md#entry-cubic-zir-sharp-original).
