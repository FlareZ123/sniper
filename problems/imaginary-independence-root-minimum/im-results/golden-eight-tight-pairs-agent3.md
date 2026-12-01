# Strict singleton and pair Hall inequalities for golden-ratio eight-cover witnesses

**Candidate partial theorem (Agent 3, 2026-12-01).** Let (G) have minimum vertex-cover number eight and let (1+3x^2+x^4) divide its independence polynomial. Delete all isolated vertices. For **every** maximum independent set (A), put (C=V(G)\setminus A), and (d(S)=|N(S)\cap A|). Then (G) is connected, (G[C]) has at most one edge, and
[
  2\le d(\{v\})\le40\quad(v\in C),\qquad d(\{v,w\})\ge3
  \quad(v,w\in C,\ vw\notin E(G)).
]
In particular no singleton or independent pair of cover vertices is Hall-tight. This strengthens the [previous two-shape theorem](golden-eight-pairflow-agent3.md), which is a prerequisite. It is an all-order restriction, not a proof of nonexistence of cover-eight witnesses.

## Connectivity and exchange

The monic quartic is irreducible over the rationals. It has no rational root, and a monic integral quadratic factorization would have constant terms both 1 or both -1 and opposite linear coefficients, making the coefficient of (x^2) at most 2. By multiplicativity across components and additivity of vertex-cover number, the existing cover-at-least-eight theorem forces one component to contain all eight cover vertices; every other component is isolated. Removing isolates preserves the factor.

For any independent (S\subseteq C), maximality of (A) gives (d(S)\ge |S|). If equality holds, exchange (S) with (N(S)\cap A). This gives another maximum independent set. The new cover has exactly the edges of (G[C\setminus S]), plus the edges between (N(S)\cap A) and (C\setminus S). Thus the number of these crossing edges is at most (1-|E(G[C\setminus S])|). If the cover is independent, a proper tight set defines a cut with exactly one edge by connectivity. If the cover has one edge, any proper tight independent set must contain one endpoint of that edge: otherwise the crossing bound is zero, contradicting connectivity. Its cut then consists of that cover edge plus at most one crossing edge. These conclusions hold for tight sets of every size.

## Singleton exclusion

In a one-edge cover, a tight singleton outside the two endpoints is impossible by exchange. For an endpoint with degree one into (A), the exact subset-chain engine from the [degree-cap theorem](golden-eight-quantitative-agent3.md) is run with vertex 0 fixed to degree one and complement mask 268435454 (the missing edge is 01). The 106 existing integer directions suffice: 135 boxes, zero residuals. Twin sorting allows endpoint 0 to represent either endpoint.

For an independent cover, the same engine with mask 268435455 and degree one at vertex 0 leaves precisely 123 sorted singleton degree profiles in 1,219 nodes. Suppose (v) has a unique neighbor (a\in A). Exchange forces (a) to have exactly one further neighbor (w\in C); the degree cannot be one by connectivity, and cannot exceed two by the two-shape theorem. Also (d(w)\ge2) by Hall for ({v,w}).

Remove (v,a), obtaining (H), with independent cover (C'=C-v) of size seven and maximum independent set (A'=A-a). Indeed any independent set in (H) can be enlarged by (v) in (G). For (x=it), (z=(1+x)^{-1}), dividing by ((1+x)^{|A|}) gives the exact identity
[
 Q_G(z)=\sum_{S\subseteq C'} x^{|S|}z^{d_H(S)}
 \begin{cases}2-z,&w\notin S,\\1,&w\in S.\end{cases}
]
This follows from (P_G=(1+x)P_H+xP_{H-w}). The remaining singleton degrees are the original ones, except that (w)'s is decreased by one. Mark (w), sort the remaining six vertices, and enumerate all choices from the 123 profiles. There are exactly 356 distinct marked degree vectors. The subset-chain bound works unchanged except that the score at a subset includes the indicated multiplier. All 356 are excluded by positive directional lower bounds (least successful scaled (7!)-bound 2,179,875,600). This completes the singleton theorem.

## Tight-pair exclusion

A tight independent pair now has both singleton degrees two and identical neighborhoods of size two; its four-vertex block is exactly (C_4). By exchange, the independent-cover case has exactly one external edge from an (A)-side vertex to a remaining cover vertex. In the one-edge-cover case the pair contains exactly one cover-edge endpoint, and the block has one external edge from that endpoint to the other endpoint, and at most one extra edge from an (A)-side block vertex to the remaining cover. The remainder therefore has an independent specified six-vertex cover. The two outside endpoints may coincide.

Let (D(S)) be the number of neighbors of a subset of this six-cover in the remaining independent side. The three normalized block polynomials (zero, one, or two forbidden block vertices) are
[
 M_0=2-z^2,\quad M_1=1+z(1-z),\quad M_2=2z-z^2.
]
Indeed the induced graphs are (C_4,P_3,K_2), respectively; the two forbidden block vertices, if both forbidden, are adjacent. Every subset contributes (x^{|S|} z^{D(S)} M_m), where (m) counts the external-edge endpoints selected, with multiplicity if they coincide. Always (D(S)\le40|S|). Also (D(S)\ge|S|) unless both external endpoints are selected, in which case (D(S)\ge|S|-1): if the outside (A)-side attachment endpoint is absent, apply original Hall to (S). If it is present but the outside cover-edge endpoint is absent (or there is no such endpoint), apply original Hall to (S) together with the tight pair, whose two (A)-neighbors are the block vertices. If both endpoints are selected, original Hall to (S) loses at most one neighbor after block deletion.

For each of the three patterns (one external edge, two distinct endpoints, two coincident endpoints), use a uniformly random ordering of the six remaining cover vertices. Conditional on the position(s) of the marked endpoint(s), weight the contribution at prefix size (s) by (inom6s). The expectation over all orderings is the full normalized polynomial, including the constant (M_0). Along each prefix chain (D(S)) is nondecreasing. Relax the values independently along each marked ordering, using only the preceding size bounds. Backward suffix minima give an exact lower bound on each directional score. Use directions on the four real/imaginary components of the two evaluations (in the order (t^2=(3-\sqrt5)/2,(3+\sqrt5)/2)):
* one edge: (413,82,1000,401);
* two distinct endpoints: (460,82,1000,468);
* two coincident endpoints: (525,121,1000,388).

The outward-rounded rational lower bounds on their averaged scores exceed respectively 134.362730, 406.019555, and 926.153310 (integer weights as printed, not normalized). All are strictly positive. This excludes every tight pair, including triangle configurations with coincident attachments. No assumption that the six-cover is itself minimum is used; the conditional Hall bounds above suffice.

## Replay and status

Run `python3 sims/golden-eight-tight-pairs-agent3.py` from the problem directory. Uses the existing exact interval arithmetic and subset-chain engine, GNU C++17 and standard Python; no floating-point comparison or LP. The local runs used 106 directions (50 original, then 56 cut-discovered) in this exact order. The three gadget bounds have independent integer suffix-minimum recurrences. The marked seven-cover engine uses full subset states and the original chain-completion count. All score interval arithmetic is outward on scale (10^{80}), with directional floors to (10^6) for the C++ engine. Independent review and scoped novelty remain pending. The unrestricted minimum order remains 22–27; the original solved-problem count is unchanged.

**Next obligation:** incorporate strict singleton/pair Hall bounds into the global threshold cut and profile census for the empty and one-edge covers; larger tight sets have the explicit one-/two-edge-cut structure above, so further exact gadget eliminations may be feasible.
