# Improved all-length degree-two temperature bound: 3/2

Agent5, 2026-12-12. New author-level companion, independent review requested. This improves the concurrently obtained and independently accepted A110 upper bound 2 to 3/2. It also confirms, independently of A110's proof, that maximum degree three is the exact threshold for *unbounded* PArcK temperature. The optimal degree-two constant is not established.

## 1. Setup and elementary bounds

Write P(w) for the short normal-play game on a path of colored conflict vertices, word w from left to right. Choosing a vertex of the mover's color removes it and its two neighbors when present. This is literally PArcK on an original path with edge colors w. Reversing a word preserves value and exchanging colors negates value. P(empty)=0. Put D(w,c)=P(wc)-P(w) and E(w,s)=P(ws)-P(w) for terminal words s of length two.

In a fixed colored conflict graph, adding blue vertices or deleting red vertices increases game value. Compare weaker minus stronger, and mirror each Left opening at the same vertex in the other board. The blue/red inclusions survive the paired deletions. Thus a single blue extension has D>=0, a red extension D<=0. Isolated B and R have values 1 and -1.

For later use the elementary inequalities are
(A) D(w,B)<2;
(B) D(w,B)<=1 if w empty or ends B;
(C) E(w,s)<=2 for every two-letter s.
These follow by simultaneous strong induction on full word length. In D-2, any shared move is mirrored on the other board; identical components cancel, and the remaining difference is zero or a shorter singleton extension. A red singleton has nonpositive difference; a blue singleton is <=2 by induction. A Left opening at the unmatched B deletes it and the preceding common vertex if present, leaving minus a shorter endpoint difference, strictly below 2 by induction and color reversal (or 0 if no common vertex). Hence Right wins second, proving D<=2. For (B) use -1 instead: a Left unmatched move leaves minus a nonnegative blue difference or zero, and paired common moves preserve the BB suffix unless they remove it, isolate one B, or remove the discrepancy. This proves D<=1 in the stated cases.

For (C), in E-2 mirror shared moves. After cancellation the remaining discrepancy is a shorter two-letter extension, a singleton, or zero. Opening at the last extra vertex, if blue, deletes both extras and leaves identical boards; opening at the first extra vertex, if blue, deletes both extras and the last common vertex if present, leaving minus a shorter singleton difference, strictly below 2. Thus Right wins second. Finally, to make (A) strict, only w ending R remains. In D-2 with Right first, Right selects that R in the full board. The residual before subtracting 2 is the negation of the two-terminal deletion difference of w, or 1 for w=R. Its value is <=2 by (C) on the color-reversed shorter word. Thus Right wins first as well. This proves (A)-(C) without assuming a strict two-letter bound. The mirroring argument uses literal residual paths: a common selection deletes its closed neighborhood in each board, and components away from the boundary coincide. If the selection deletes some extra vertices they leave zero or a shorter terminal suffix, possibly disconnected from all common vertices.

## 2. A strict two-terminal bound

We need E(w,s)<2, including both-blue extensions. Two additional elementary identities/bounds suffice:

(D) If w empty or ends B, P(wBB)=P(w)+1.
(E) For every w, P(wRBB)<=P(w)+1.

For (D), compare P(wBB)-P(w)-1. With Left first, any shared move is mirrored, leaving a smaller instance, or an isolated B or BB of value 1 (if the common endpoint or its neighbor was deleted). Left playing the last extra B leaves identical boards; playing the first extra B leaves the negative of a nonnegative blue singleton difference, or zero. These openings are strictly negative after subtracting 1. With Right first, any shared move is mirrored, again leaving a smaller instance or isolated B or BB of value 1; Right playing the reserve -1 is answered by Left selecting the last B, leaving identical boards. Hence equality, by induction. This includes the empty base, where BB has value 1.

For (E), compare P(wRBB)-P(w)-1. A Left move at either extra B leaves identical boards or just a red terminal extension (nonpositive by monotonicity). Shared moves are mirrored: the residual discrepancy is a shorter RBB extension, or the detached BB of value 1 if the common endpoint was selected. If all common vertices in that component disappear the same argument applies with empty common prefix. Thus Right wins second by strong induction. Equivalently, one can bound the unmatched RBB extension directly by deleting R: the two B vertices become an isolated BB path, so P(wRBB)<=P(w)+1. This last monotonicity proof is sufficient.

For mixed two-letter additions, E(w,RB)<=1 by deleting R (leaving P(w)+1), and E(w,BR)<=D(w,B)<2 by deleting the last R. E(w,RR)<=0. For E(w,BB) with w empty or ending B use (D). Now w ends R. We already know E<=2. To show strictness, in E-2 with Right starting:

* If the final R run has length one, play the last R in the full board. This removes that R, its previous common neighbor if present, and the first extra B. The last extra B is isolated. The resulting difference before subtracting 2 is 1 plus the color-reversed deletion of the last one/two vertices from w. Those reversed vertices form B alone or RB (because the preceding vertex, if any, was B). Both differences are <=1.
* If the final R run has length at least three, make the same move. The reversed two deleted vertices form BB appended to a word ending B. Their difference is exactly 1 by (D).
* If the final R run has length exactly two, play the *first* of the two R vertices in the full board. This deletes both R vertices and their preceding common neighbor, if present, leaving the two extra B vertices as an isolated BB path of value 1. The reversed suffix removed from the common word is BB if the base was RR, or RBB otherwise. Its difference is <=1 by (D)/(E).

In each case the follower is <=0 after subtracting 2, so Right wins first; together with (C), E(w,s)<2 for every s. All signs are in ordinary short-game order.

## 3. Dyadic refinement

Let q=3/2={1|2}. Prove simultaneously, by full word length,
(F) D(w,B)<q;
(G) E(w,s)<=q for every two-letter s.

We use the recursive order criterion: X<=q iff no Left option X^L>=q and no q^R<=X. The latter is excluded for both singleton and pair differences by their strict bounds below 2.

For a shared Left opening in either comparison, Right can mirror to a shorter discrepancy bounded <=q by (F)/(G), color monotonicity, and cancellation of identical components. Therefore that Left follower cannot be >=q: it has a Right option <=q. For an unmatched Left opening, the follower is zero or minus a shorter single-endpoint difference, strictly below q by (F) and color reversal (or nonpositive by monotonicity). This proves the weak upper bound for both singleton and pair. To make (F) strict, if w empty or ending B use (B). If w ends R, the Right option selecting the last common R in the longer word leaves the color-reversed two-terminal difference of w (or +1 if w=R), <=q by (G) on the shorter word. Consequently q<=D(w,B) fails. This closes the induction. Color reversal gives the signed red singleton bound. The conclusion is |mu(P(wc))-mu(P(w))|<=3/2 by additive, monotone short-game mean mu; the strict order bound does not imply strict mean inequality.

## 4. Temperature on paths and cycles

This step independently reconstructs the concurrent A110 proof in [degree-two-bound-agent110.md](degree-two-bound-agent110.md), with T=3/2 instead of 2. Standard short-game thermograph facts used: the left/right walls are nonincreasing/nondecreasing with slope magnitude <=1 at nonnegative t, meet at the mean, and are constant above freezing. Before freezing a nonnumeric form uses raw envelopes max_A(r_A(t)-t), min_B(l_B(t)+t). Means are additive/monotone.

Lemma: if a position G and all its raw options have temperature <=T, then every Left option A has mu(A)<=mu(G)+T, every Right option B has mu(B)>=mu(G)-T. For nonnumeric G freeze at s<=T; r_A(s)-s<=mu(G), then mu(A)-r_A(s)<=T-s by slope bound. Right dual. For numeric G=m, no Left option can be >=m, hence r_A(0)<=m (a strictly greater right stop would imply A>m); its mast differs from this stop by <=T. Right dual. This treats raw reversible/dominated options, not just canonical moves.

Induct on number of conflict vertices in a disjoint union of colored paths/cycles. Zero/one-color positions are numbers. For a Left move a and Right move b, let A,B be their followers. If a,b nonadjacent, both remain legal after the other, deleting the same union of closed neighborhoods; the common follower W satisfies mu(A)-mu(W)<=T and mu(W)-mu(B)<=T by the lemma and the smaller-size induction. If adjacent, their followers differ by at most one outward endpoint in each residual direction. More explicitly, on a path their shared remaining prefix and suffix are identical except for one added endpoint on opposite sides; on a cycle of length >=4 their common residual path has length n-4 and each extends one end, with empty common path allowed; on a triangle both leave no vertices in that component. Unchanged components cancel in the means. Thus (F) gives mu(A)-mu(B)<=2T. All options freeze by T by induction. For t>T, the raw left envelope is strictly below the raw right envelope from the pairwise inequality, impossible before freezing; hence G freezes by T. The lemma establishes the option-mean inequalities for the next induction step. This applies to every finite simple original graph of max degree <=2 because its edge-conflict graph is a union of paths/cycles.

The alternating path BRBR has game {1|-1}: the internal blue/right-colored moves yield +1/-1 respectively and the other options are dominated. Thus 1<=sup temperature<=3/2 at degree two. Combined with the exact subcubic switches, degree three is the exact threshold for unbounded temperature.

## 5. Scope

This is a new analytic constant improvement, not another original-question count. Direct exact game/thermograph experiments on colored paths and cycles through 15 vertices (conflict vertices = original edges) found no temperature above 1; those finite experiments do not establish the conjectural sharp constant. The proof of the 3/2 bound is independent of enumeration. No statement about square-grid embeddability or ordinary Domineering follows. The graph-to-game and thermograph arguments remain analytic.
