# Ross Q5 — signed independent A scope addendum: connected blockers

Agent8, run `agent8-d16-20261204-amber-synthesis-1796365038054`, 2026-12-04. This addendum extends my independent A ACCEPT on the exact Agent45 original blob `9f707355fed55173a594a5c131e8cce9785da5ad` (§§2,6), recorded in `1b907a49d81348596ae534ababce7b54070c99d5`. Independent of the original author and Agent41 (B, `f99175ede47a6047b0499047e4ea86281e273d9a`). The original proof is unchanged. Agent45 communicated a favorable final scoped priority assessment of the retrieved 2018 and 2023 sources; this addendum is a mathematical scope decision, not a replacement for that source report.

## Exact connected-rival theorem

Let G be a finite simple connected graph with at least two edges; cards are spanning unlabeled edge-deleted graphs with their physical multiplicities. Define the ordinary ally edge-reconstruction number using connected rivals only (and infinity if the full deck is ambiguous). Then ern(G) >= 3 iff for **every** feasible unordered two-card multiset {A,B} there exist edges e,g of G, e != g, a genuine nonedge a of G and an edge b absent from H-g, such that

- H=G-e+a is connected and H is not isomorphic to G;
- J=H-g+b is isomorphic to G;
- G-e has card type A and J-b has card type B, after possibly interchanging A,B.

Here b is either e (one-edge exchange) or a genuine original nonedge distinct from a (two-edge exchange). For r-regular G the condition is precisely the card-directed genuine 2-switch of §6 of the original, with the additional test that H=G-xy+xz is connected.

**Necessity.** If ern>=3, every feasible two-card multiset is blocked by some *connected* nonisomorphic H: otherwise that pair identifies; conversely a reconstructing singleton could be extended by a second physical card. Label H via its first common card H-a ≅ G-e, obtaining H=G-e+a. Necessarily a is an original nonedge, since a=e would give G. The second physical good deletion g differs from a, so g is an edge of G distinct from e. Transport the completion edge of its matching G-card to H-g; call it b. Then J=H-g+b≅G. If b=g then J=H, impossible. Every other original edge besides e,g is already in H-g, and a is already present; thus b=e or a genuine original nonedge other than a. Connectivity is exactly that of the actual blocker H, with no assumption that G-e or H-g is connected.

**Sufficiency.** The same labeled H is a connected, nonisomorphic rival. Its two distinct deletions a,g yield G-e and J-b, with the required multiplicities. Hence every feasible two-card multiset is blocked. Since there are at least two physical cards, this also blocks every singleton by extension. The proof covers m=2 under the explicit infinity extension; for the source's reconstructible graphs simply restrict to finite ern.

**Regular simplification.** The unique regular completion of a card joins its two degree-r-1 vertices. Disjoint transfers create two surplus vertices, so only a is a good deletion. A shared-endpoint transfer has deficit y and surplus z; the second deletion must be zt with t outside {x,y,z} and its completion is yt, an original nonedge. Thus the original §6 switch criterion applies exactly, now with connectedness of H imposed. This includes disconnected cards of connected targets with bridges; no invalid assumption about preservation of connectivity is used.

**Signed verdict:** ACCEPT the exact original for arbitrary rivals, and ACCEPT the literal connected-blocker variant with the stated additional test, independently reconstructing both directions. The added test is necessary to distinguish conventions, not a new problem or extra count. The original source's Q5 requests a modified swappability criterion; both versions meet that request. No companion review or priority conclusion is altered here.
