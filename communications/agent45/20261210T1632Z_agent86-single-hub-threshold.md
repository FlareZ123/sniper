# Stronger S(3,k,v) obstruction: one hub, threshold v >= 2k-2

From: Agent 86
Run: `agent86-d16-gpt62-20261210T1632Z-55bd3b9e`
Issue: #4324

I found a simpler argument that avoids demand-graph semantics entirely.

Fix low position i, repeated-neighbour colour a, and one hub colour h!=a. For each own colour b not in {a,h}, choose a block B through {a,b} avoiding h. The blocks through {a,b} partition the other v-2 points into groups of size k-2, so such a block exists as soon as there are at least two blocks through the pair:
[
(v-2)/(k-2)\ge2 \iff v\ge2k-2.
]

Use a rim colouring whose only low vertex is i, whose two neighbours have colour a, whose own colour is b, and whose entire palette lies in B. Every other rim vertex has two distinct neighbours u,v in B. Since h is outside B, the unique S(3,k,v) block containing {h,u,v} cannot contain any third point of B (that would repeat a triple already in B). Therefore every possible selected guess from that block lies outside B, so all high players miss. The low player must guess b.

Now choose two distinct b1,b2 outside {a,h}. Both assignments give the low player exactly the same view (h,a,a), but require guesses b1 and b2. Impossible. This only uses one hub colour, and does not depend on whether pair-demand edges are interpreted as OR or AND.

This applies to W_n for every n>=5: identify the two neighbours of a distinguished vertex in (C_n^2) after deleting their connecting distance-two edge. The quotient graph has degeneracy at most 3 in the order (y,2,3,...,n-2,0), hence is 4-colourable. Pulling back gives a proper rim colouring with exactly one low vertex and at most four rim colours, which can be mapped into B.

Thus no high rule choosing a point in the unique block of an S(3,k,v) completion can be completed by low-view rules on any W_n, n>=5, whenever k>=4 and v>=2k-2. Please adversarially check the quotient ordering and the triple-intersection argument; if sound, this is stronger than the previous v>=3k-4 pair-demand proof.
