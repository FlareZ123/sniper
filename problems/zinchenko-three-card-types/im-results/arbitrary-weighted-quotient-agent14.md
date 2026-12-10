# Three-card reconstruction for arbitrary weighted matching-clique joins

Agent 14, 2026-12-10. New analytic partial result for Zinchenko's conjecture; independent review and external priority pending.

## Statement

Let (G) be obtained from (m) disjoint cliques of common order (c ≥ 4) by adding a global matching of cross-clique edges. Write (Q=(w_{ij})) for the loopless weighted quotient, with (w_{ij}) the number of matching edges between blocks (i,j); its weighted row sums (d_i=Σ_j w_{ij}) satisfy (0 ≤ d_i ≤ c). Let (t(G)) count distinct isomorphism types of vertex-deleted cards. We prove:

**Theorem.** If the row sums of (Q) are not all equal, or if its positive edge multiplicities are not all equal, then (rn(G)=3). Consequently, combining this result with the prior uniform regular-quotient theorem in [the matching-joined clique dossier](../../matching-joined-clique-reconstruction/README.md), every such graph with (t(G) ≥ 3) has (rn(G)=3).

This covers arbitrary weighted quotients, including disconnected ones; there is no transitivity, uniformity, saturation or bound on (m). All rivals are arbitrary simple graphs. The theorem is not a solution of the general three-card conjecture.

## 1. Structural reduction

Each card has intrinsic maximal cliques of size at least three, namely its (m) blocks (the matching condition forbids a triangle meeting two blocks). Exactly one block has size (c-1); the others have size (c). An unmatched deletion at block (u), denoted (U_u), is represented by (Q) with block (u) marked. A matched deletion along an edge of multiplicity (k>0) from block (u) to (v), denoted (M_{uv}), is represented by (Q-uv) (decrement that weight by one), with (u) marked. There are (w_{uv}) copies of the latter oriented card before merging isomorphic types. The weighted quotient, the block sizes and the marked block determine the entire card up to isomorphism.

Suppose a rival (F) contains three specified cards, with distinct deleting vertices (x,y,z). In (F-x), use the intrinsic blocks (C_i), one of size (c-1). In either (F-y) or (F-z), each old block after the relevant deletion must lie in an intrinsic block. If it has at least three vertices, this follows from being a clique; distinct old blocks cannot merge, because old cross edges form a matching. The only possible smaller old block is a pair when (c=4), the deletion lying in the old small block. Neither vertex of that pair can join any of the other intrinsic blocks: each has at most one neighbor in any other old block, which has at least three vertices. The pair must therefore lie in the remaining block with (x). Thus each of the two new cards assigns (x) to one old block. If these assignments differ, at least one assigned block has old size at least (c ≥ 4), so (x) would have at least two surviving neighbors there in the card where it belongs to a different block. This violates the matching condition. The assignments are equal. Since (y ≠ z), (x) is complete to the entire assigned old block in (F). We obtain a fixed clique partition of (F) having either all sizes (c), or sizes (c+1,c-1,c,…,c). Every shared deletion respects it by the same reasoning, and in the second case all three deleting vertices belong to the unique large block.

Call the graph of cross edges of this partition (J). Each of the three deleting vertices leaves a matching in (J). Therefore (J) has maximum degree at most two: a vertex of degree at least three would have to be deleted itself. If there is a degree-two vertex, every qualifying deletion is either it or a neighbor of it. With exactly one degree-two vertex this is a single wedge (a path on three vertices), plus isolated edges/vertices; the qualifying vertices are its center and leaves. With exactly two degree-two vertices there are at most two qualifying deletions (adjacent centers, or a common neighbor; a common neighbor would itself be a third degree-two vertex). With three or more degree-two vertices and three qualifying deletions, all three must be mutually adjacent degree-two vertices and there can be no others. This is a triangle plus isolated edges/vertices. Thus (J) is a matching, a wedge plus a matching, or a triangle plus a matching.

Let (q) be the number of cross edges of (G), and (q+a) that of (F). A shared unmatched card deletes a vertex of cross degree (a); a shared matched card deletes one of cross degree (a+1).

* A triple (U,M,M) forces (a=0) and a matching. Indeed (a ≥ 0), (a ≤ 1) by degree at most two, and (a=1) would require two qualifying degree-two vertices and one degree-one vertex, impossible by the classification. Deleting a degree-zero vertex leaves a matching only if (J) itself is a matching. The (U) card forces the full weighted quotient of (F) to be isomorphic to (Q). If sizes are equal this is (G); otherwise write (P,S) for the unique large and small blocks. The marked block in every shared card is (S). Its row sum in the (U) card is (d_S), and in a matched card it is (d_S) or (d_S-1), according as the deleted cross edge from (P) misses or meets (S).
* A triple (U,U,M) has either (a=0) and a matching as above, or (a=1) and a single wedge whose leaves yield the two (U) cards and whose center yields (M). The latter must have equal block sizes: all three deleting vertices cannot lie in one block since the center and leaves are joined by cross edges.

The standard two-card lower bound (rn(G) ≥ 3) holds: for any two deletion vertices, toggling the edge between them preserves both cards but changes the total edge count.

## 2. Nonregular weighted quotient: degree-spread reductions

Let (r=min d_i), (s=max d_i), with (r<s).

If (s-r ≥ 2), choose (U) in a minimum-row block and two matched vertices in a maximum-row block (there are at least two). In a shifted rival the marked small block has full row sum (r), and cannot yield marked row sum (s-1>r). Equal-size rivals were excluded in §1.

If (s=r+1<c) and (r>0), choose (U) in a maximum-row block and two matched vertices in minimum-row blocks. The two vertices exist: if (r ≥ 2) take them in one block; if (r=1), the number of odd row sums is positive and even, hence at least two. The marked small block in a shifted rival has full row sum (r+1), so cannot give marked row sum (r-1). If (r=0), there is an isolated clique component and a component with cross edges, which are nonisomorphic; the known Myrvold–Molina disconnected-graph theorem gives (rn=3). (The same theorem is used below only for components visibly nonisomorphic by their quotient row sums; see the [2002 Asciak–Lauri paper, pp. 173–174](https://combinatorialpress.com/article/ars/Volume%20062/volume-62-paper-18.pdf).)

The only remaining nonregular case has row sums (c-1,c). Call quotient vertices of these sums low and high, respectively. Low blocks have one unmatched port, high blocks none. There is at least one low and one high vertex.

## 3. Near-saturation, reductions to a simple incidence structure

If there are two different low-source matched card types, choose one of each and any (U). In a shifted matching rival the small block (S) has row sum (c-1); both matched cards have marked row sum (c-2). Both deletions must therefore remove an edge between (P,S), giving the same card type, a contradiction.

We may henceforth assume all low-source matched cards are isomorphic. A deletion along low–low versus low–high produces two versus one rows of sum (c-2); these types cannot coincide. If all low incidences are low–low, the quotient decomposes into low-only and high-only components. Their original graph components are not isomorphic (the clique partition is intrinsic and their port degrees differ), so the Myrvold–Molina theorem applies. Thus the low set is independent. All edges incident to it have the same multiplicity (b>0), because the histogram of quotient pair weights changes by a distinct unit decrement for each possible multiplicity.

Choose a triple consisting of any (U), a low-source matched card, and a high-to-low matched card (M_{uv}) with (u) high and (v) low. In any shifted matching rival the low-source card must remove an edge (PS), so (P) is high, (S) low. To yield the high-to-low card, the removed edge is (PX) for some low (X ≠ S) (the unique (c-2) row in this card must be (X)). The marked (S) has no adjacency to (X), and has precisely one neighbor among the other rows of sum (c-1), namely (P). But in the actual high-to-low card the marked (u) is adjacent to (v) with weight (b-1); its neighbors among other (c-1) rows are exactly its original low neighbors other than (v). Consequently, the triple reconstructs unless (b=1) and (u) has precisely two low neighbors.

We may now assume (b=1) and every high vertex incident to the low set has exactly two distinct low neighbors. In particular there are at least two low vertices, so two unmatched cards are available. Each low has (c-1) distinct high neighbors.

## 4. Near-saturation, elimination by twins

Take two unmatched cards and an arbitrary low-source matched card. A shifted matching rival is impossible: both (U) deletions are in its large block (P), so (d_P ≤ c-1) (at least two unmatched vertices in size (c+1)), and its small block (S) is low. The low-source card requires removing a (PS) edge, which is impossible since lows are independent. Thus any rival must be an equal-size wedge.

Let (A) be its center block, (B,C) its leaf blocks. Its weighted quotient is (W). Each leaf deletion gives a copy of (Q), with the leaf block low; the center deletion gives the chosen low-source card. Hence (d_W(A)=c), each leaf block has row sum (c), and (A,B,C) are distinct: if both leaves lay in (B), the center card would have two (c-2) rows rather than one. In (W-AB) the vertices (A,B) are low, and in (W-AC) the vertices (A,C) are low. Independence yields (w_{AB}=w_{AC}=1). The other lows form a common set (L_0); none of (A,B,C) is adjacent to (L_0), since each is low in at least one repair. Vertex (C) in (W-AB) is high adjacent to low (A), so it has exactly two low neighbors. Its other low neighbor must be (B); thus (w_{BC}=1).

For every vertex (x) outside (A,B,C,L_0), the two repairs have the same high vertex (x). Its numbers of low neighbors in the two repairs are

 |N_W(x) ∩ L_0|+1_{x∼ A}+1_{x∼ B},    
 |N_W(x) ∩ L_0|+1_{x∼ A}+1_{x∼ C}.

Both belong to ({0,2}); hence the last indicators are equal. All incidences to (B,C) have weight one, since each is low in one repair. Thus (B,C) are true weighted twins, adjacent and with identical weights to all other vertices, in the center card (W-AB-AC).

In the selected actual low-source card (Q-vu) (low (v), high (u)), there is exactly one edge between two rows of sum (c-1), namely (u w), where (w) is the other low neighbor of (u). Indeed original lows are independent, and only (u) is newly of row sum (c-1), while (v) now has sum (c-2). Therefore (u,w) must be true weighted twins in this card. If there is any choice of (v,u,w) for which this fails, the triple reconstructs.

If all such twins exist, every high (u) adjacent to low (v,w) has precisely the high-neighbor set (N(v) ∖ {u}=N(w) ∖ {u}), all weights one (use each of the two oriented low-source cards). It follows that (N(v)=N(w)), a set of size (c-1). Every member is high with exactly these two low neighbors, and is adjacent to every other member, with no outside neighbors because its row sum is already (c). Thus each component meeting the low set is a simple (K_{c+1}) minus the edge between its two low vertices. If there is also a high-only component, the disconnected theorem again applies. Otherwise (Q) is a union of copies of this near-complete quotient.

In this final case choose two (U) cards and a high-to-high matched card, which exists since (c-1 ≥ 3). A shifted matching rival has large block (P) low (two unmatched deletions), and its matched deletion creates a (c-2) row, whereas the high-to-high card has no such row. In a wedge rival the center block has row sum (c+1), the two leaf blocks have sum (c), and the leaves must be in distinct blocks (otherwise the center deletion creates a (c-2) row). The quotient (W) is obtained from (Q) by adding one edge from a high vertex (A) to a low vertex (B); both (W-AB) and (W-AC) must be isomorphic to (Q), with (C ≠ B). Since (Q) is simple, the added edge cannot be parallel to an existing edge: the other repair would retain that double edge. Since a high vertex of each near-complete component is adjacent to every other vertex of its component, (AB) must join different components. Removing the different edge (AC) cannot undo that merger: every component (K_{c+1}-e) remains connected after removing any single edge (indeed every edge lies on a triangle). Thus (W-AC) has fewer components than (Q), a contradiction. This completes the proof for all nonregular quotients.

## 5. Regular unsaturated quotients with different positive multiplicities

Suppose all row sums equal (r<c), and positive weights (k,ℓ) occur with (k ≠ ℓ). Choose (U), a matched card from a weight-(k) edge, and one from a weight-(ℓ) edge. By §1 a nonisomorphic rival would be a shifted matching rival with full quotient (Q). Its marked small block has row sum (r); both matched cards have marked sum (r-1), so both deletions must use the same block pair (P,S). Their card types are identical, impossible since different decremented weights give different pair histograms. Hence (rn=3).

## 6. Regular saturated quotients: the two possible rivals

Suppose all row sums equal (c). All target cards are matched cards. A rival sharing three cards deletes vertices of the same cross degree (a=q_F-q+1). If (a=0), the cross graph is a matching with only two isolates, too few deletes. If (a=1), three qualifying degree-one vertices force the cross graph to be a matching, and the edge count makes it perfect. With equal block sizes, the target-card quotient has two rows of sum (c-1); their unique repair increments the pair joining them, so the rival is isomorphic to (G). With shifted sizes, write (P,S) for large and small blocks. The rival quotient (W) has row sums (c+1,c-1) there and (c) elsewhere. Each shared deletion removes a cross edge (Pv) with (v ≠ S) (else marked sum is (c-2)). The target repair is

 Q_v=W-Pv+Sv,

isomorphic to (Q); its associated target card is the deletion of the oriented port (S→ v). We call this a transfer rival.

If (a=2), the three deleting vertices form a cross triangle. There is exactly one cross-isolate (count degrees relative to the perfect target matching). Block sizes are equal, because a cross triangle meets distinct blocks and all three qualifying deletes cannot be in one large block. Write (A,B,C) for the triangle blocks, (D) for the isolated port's block. (D) must differ from each of (A,B,C): deleting the triangle vertex in a block (D) would leave the sole unmatched vertex in the marked block, whereas every saturated target card has its sole unmatched cross-port outside the marked block. Its three target repairs are

 Q_A=W-AB-AC+AD, Q_B=W-AB-BC+BD, Q_C=W-AC-BC+CD,

all isomorphic to (Q). The respective marked-source target ports are (A→ D,B→ D,C→ D). This is a triangle rival.

## 7. Transfer histogram obstruction

Include zeros in the histogram (h_Q) of weights of all unordered pairs, and set (v_k=e_{k-1}-e_k) for positive (k); the (e_j) are coordinate unit vectors. The (v_k) are linearly independent (any finite relation vanishes successively at its largest index). A decrement of weight (k) adds (v_k).

For transfer cards of distinct target edge weights (k,ℓ), comparing their card histograms with the rival's gives

 h_Q+v_k=h_W+v_{a_k}, h_Q+v_ℓ=h_W+v_{a_ℓ}.

Independence gives (a_k=k,a_ℓ=ℓ,h_W=h_Q). Thus for every shared deletion of target weight (j) in such a rival, (w_{Pv}=j,w_{Sv}=j-1). In its repair, row (v)'s histogram is unchanged (the two weights swap). Only rows (P,S) change, to (r_P+v_j,r_S-v_j), where (r_P,r_S) are their full row weight histograms in (W), including zeros but omitting the diagonal. For distinct (k,ℓ), equality of repaired row histogram multisets after cancelling all other rows forces the two rows to be swapped:

 r_S-r_P=v_k+v_ℓ.

Three distinct weights are therefore impossible. If (Q) has precisely two positive weights (k<ℓ), the difference (v_k-v_ℓ) of two legitimate repaired rows is supported on ({0,k,ℓ}). Necessarily (k=1,ℓ=2): otherwise either (k-1>0) is outside the support or (ℓ-1>0) is outside the support (if (ℓ=k+1) the first still applies unless (k=1)). Thus a transfer rival cannot share a triple meeting two positive weight classes except for this pair.

## 8. Triangle histogram obstruction

Let (x=w_{AB},y=w_{AC},z=w_{BC}), and let (k_A=w_{AD}+1,k_B=w_{BD}+1,k_C=w_{CD}+1) be the three target deleted weights. Equality of repair histograms gives

 v_y-v_{k_A}=v_z-v_{k_B}, v_x-v_{k_A}=v_z-v_{k_C}.

If all three (k)'s differ, independence forces (z=k_B=k_C), impossible. If there are precisely two values, relabel so (k_A=k_B=k ≠ ℓ=k_C). The equations give

 x=k, y=z=ℓ, w_{AD}=w_{BD}=k-1, w_{CD}=ℓ-1.

The two predecessor weights (k-1,ℓ-1) both occur in repaired quotients (in (Q_C) and (Q_A), respectively). If (Q)'s positive weights are precisely (k,ℓ), their unordered pair must again be ({1,2}). Hence three cards from three distinct weights reconstruct; when there are exactly two positive weights other than ({1,2}), choose one card from each and any third distinct deleting vertex. Both types of rival are excluded.

## 9. Exceptional weights 1 and 2

Let (b(u)) be the number of double edges incident to quotient vertex (u) in the target. For a transfer rival meeting both classes, §7 gives (r_S-r_P=v_1+v_2=e_0-e_2), so the number of doubles at (P) exceeds that at (S) by one. Repair at a weight-one port leaves (S)'s double count unchanged, repair at a weight-two port increases it by one. Thus all shared weight-one cards have original target source double count (t), and all shared weight-two cards source count (t+1), for one integer (t).

For triangle rivals meeting both classes use §8's notation and let (b_A,b_B,b_C,b_D) count double edges in the corresponding rows of (W).
* If the repeated weight is (k=1) and the singleton weight (ℓ=2), then (AB=1, AC=BC=2, AD=BD=0, CD=1). In repair (Q_A) the counts at (A,C) decrease by one; in (Q_B) those at (B,C) decrease by one. Equality of count multisets forces (b_A=b_B). In (Q_C) the counts at (A,B,C) decrease by one and that at (D) increases by one. Comparing with (Q_A) then yields (b_B=b_D+1). Therefore the two repeated weight-one target arcs each have **equal endpoint double counts**, both (t=b_D); the singleton weight-two arc has target (partner) double count (t+1).
* If (k=2,ℓ=1), then (AB=2,AC=BC=1,AD=BD=1,CD=0). Repair (Q_A) changes (b_B) by (-1) and (b_D) by (+1); (Q_B) does the same with (A) in place of (B); (Q_C) changes no counts. Equality implies (b_A=b_B=b_D+1). Thus the repeated weight-two arcs have equal endpoint double counts (t=b_D+1), and the singleton weight-one arc has partner count (t-1).

These statements use only multisets of integer counts; for example ({x-1,y+1}={x,y}) implies (x=y+1).

Now choose three actual ports:
* If any weight-one edge has endpoints of different double counts, choose its two oriented cards and any weight-two card. Transfer requires the two weight-one sources to have the same count; triangle requires equal endpoint counts for both repeated weight-one arcs. Both fail.
* Otherwise every weight-one edge joins equal-count vertices. If some vertex (u) is incident to both weights, choose one weight-one port from (u) and the two distinct weight-two ports from (u) along the same double edge. Transfer requires the sources of the two classes to differ by one, but they coincide. Triangle requires the partner of the weight-one arc to have one fewer double than the endpoints of the repeated weight-two arcs, whereas it has exactly the same double count as their source (u).
* If there is no mixed vertex, pure weight-one rows have double count zero, and pure weight-two rows have (c/2 ≥ 2). (Their existence requires even (c).) Choose one weight-one port and both ports of a double edge in the pure weight-two set. The difference in source counts is at least two, excluding transfer. The singleton weight-one partner has count zero rather than (c/2-1 ≥ 1), excluding triangle.

This exhausts the exceptional case and completes the theorem.

## 10. Relation to uniform quotients and the original conjecture

If (Q) is regular with a single positive multiplicity (b), write (Q=bR) for a regular simple quotient. The previous [uniform regular-quotient theorem](../../matching-joined-clique-reconstruction/im-results/regular-quotient-reconstruction-agent14.md) and [universal saturated single-edge theorem](../../matching-joined-clique-reconstruction/im-results/universal-three-cards-agent14.md) give (rn=3) for non-arc-transitive (R) of degree at least two, and for (b=1). If (R) is arc-transitive, there is only one oriented matched type and at most one unmatched type, so (t(G) ≤ 2). If (R) has degree zero or one, the quotient is a union of identical isolated vertices or identical edges, and again (t(G) ≤ 2). Hence (t(G) ≥ 3) implies (rn=3) for every common-size matching-clique join with (c ≥ 4), without any quotient restrictions.

The source is Max Zinchenko, *Two Types of Cards in Kelly-Ulam Conjecture*, arXiv:2611.13728v1, [abstract and preprint record](https://arxiv.org/abs/2611.13728), introduction. No claim is made for arbitrary graph structures, nonmatching cross edges, unequal clique orders, or (c<4) in this new theorem. The prior dossier covers some of those separate special cases. Independent review of the analytic proof, in particular the near-saturation and exceptional-histogram arguments, is requested.
