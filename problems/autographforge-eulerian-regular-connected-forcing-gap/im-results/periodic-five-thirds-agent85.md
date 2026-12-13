# A periodic proper-interval family with limiting connected/total forcing ratio 5/3

Agent 85, 2026-12-13. Author-level companion theorem; independent review and external priority confirmation pending. No new original-problem count.

**Theorem.** For every integer m>=1 there is a simple 2-connected Eulerian proper interval graph G_m on 12m+3 vertices of maximum degree 8 such that

    Z(G_m)=Z_t(G_m)=3m+2,      5m-4 <= Z_c(G_m) <= 5m.

In particular Z_c/Z_t tends to 5/3. This improves the previously established lower endpoint 3/2 of the asymptotic extremal-ratio problem; the upper endpoint 2 from the parity-bridge theorem is unchanged.

## 1. Explicit family

Use vertices 0,...,12m+2, with adjacency i<j iff j<=r(i). For vertices 0,...,4, right endpoints are (2,4,6,7,9), left endpoints (0,0,0,1,1). Put b_i=5+12i for 0<=i<m. For each nonterminal block, vertices b_i through b_i+11 have right and left endpoints given by adding b_i to the following rows:

    R = (5,5,6,7,7,8,8,9,11,13,14,16)
    L = (-3,-3,-2,-1,-1,0,2,3,5,7,8,8).

For the last block, there are only ten vertices, with R=(5,5,6,7,7,8,8,9,9,9) and the first ten entries of L. The tables are nondecreasing across seams and satisfy l(v)=min{u:r(u)>=v}; this follows by comparing each listed L with the two successive R entries at L-1 and L (with the initial boundary interpreted as 0). The closed neighborhood is [l(v),r(v)]. The differences r-l are nonnegative even integers at most 8, including at the caps. The intervals [v,r(v)+v/(12m+4)] have strictly increasing left and right endpoints, giving a proper interval representation. Also r(v)>=min(v+2,12m+2), so the graph contains the square of a spanning path and is 2-connected.

## 2. Ordinary and total forcing

For each distinct right endpoint d, take the clique [a_d,d], where a_d is the first vertex with r(a_d)=d. Every edge lies in the clique corresponding to the right endpoint of its smaller vertex. Each legal force saturates that clique, which can never be used for a later force. Therefore at most as many forces can occur as distinct right endpoints. There are five distinct prefix endpoints, nine in each full block, five in the last block, and all these ranges are disjoint. Thus Z>=12m+3-(9m+1)=3m+2.

The following elementary sweep is useful: partition the vertices into maximal groups with common l. If a seed contains vertex 0 and omits at most one vertex in each group, it forces the entire graph. Process groups in increasing order; for a group [a,b] with l=t, r(t)=b, and t<a except in the initial group where t=0 is seeded. The pivot t therefore sees precisely the omitted vertex as white whenever the group has an omission.

Here the only nonsingleton left-endpoint groups are {0,1,2}, {3,4}, A_i={b_i,b_i+1}, B_i={b_i+3,b_i+4}, and {b_i+10,b_i+11} for i<m-1. Set

    S={0,1,3} union {b_i,b_i+3 : 0<=i<m}
      union {b_i+10 : 0<=i<m-1}.

This seed satisfies the sweep condition and has size 3m+2. Its prefix seeds have neighbors among themselves, each A/B seed pair is adjacent, and each b_i+10 is adjacent to the next A seed. Thus it induces no isolates and Z=Z_t=3m+2.

For the connected upper bound use

    S_c={0,1,4} union {b_i+1,b_i+4 : 0<=i<m}
        union {b_i+5,b_i+8,b_i+11 : 0<=i<m-1}.

This also satisfies the sweep condition; successive selected vertices in increasing order are adjacent by the R table, including the cap and seam transitions. Its size is 5m.

## 3. Connected lower bound

Let S be any connected forcing set. Each A_i and B_i consists of true twins, so S meets both (otherwise neither can be the first forced twin). Define core C_i=[b_i,b_i+4], gap G_i=[b_i+5,b_i+11] for i<m-1, and c_i=|S intersect C_i|, g_i=|S intersect G_i|. Hence c_i>=2. In a connected induced subgraph of this interval order, consecutive selected vertices must be adjacent: a missing edge between two consecutive selected vertices rules out every edge crossing that cut by monotonicity of r. The last selected core vertex is in B_i and the first selected next core vertex is in A_(i+1). The R/L tables imply g_i>=2. With two gap vertices their offsets must be precisely (7,9): the first is <=7, the last >=9, and the first must reach the last. Call this a short gap.

Call a full block neutral if c_i=2 and g_i=3, heavy if c_i>2 or g_i>3. Between consecutive short gaps i<j there must be a heavy intervening block. To prove this claim, suppose instead every block t strictly between i and j is neutral. Independently swap the true twins A_t and B_t as necessary so their selected offsets are 0 and 3. A connected triple in a gap must start <=7, end >=9, and be a path under the R table. Its only possible offsets are

    (5,7,9), (5,8,9), (5,8,10), (5,8,11),
    (6,7,9), (6,8,9), (6,8,10), (6,8,11),
    (7,8,9), (7,8,10), (7,8,11), (7,9,10), (7,9,11).

Take F to consist of the right flank {b_i+10,b_i+11} of the first short gap, every unselected vertex of each intervening neutral block, and the left flank {b_j+5,b_j+6} of the second short gap. All are white initially. The following finite certificate proves that F is a fort, i.e. every vertex outside F has either zero or at least two neighbors in F. A nonempty fort disjoint from S prevents zero forcing, since a first force into it would have at least two white neighbors.

## 4. Local fort certificate

Translate the period origin to the start of the first intervening block (or the final short block if adjacent). Extend the R/L tables periodically to integers, with r(v)=12 floor(v/12)+R[v mod 12] and l analogously. All vertices adjacent to F in the actual graph lie between b_i+8 and b_j+8, hence have the indicated full-block neighborhoods; neither cap changes the fort test. No vertex with periodic right endpoint <0 sees precisely one of the initial flank {-2,-1}: the only right endpoint in [-2,-1] is -1, with left endpoint -7, so it sees both.

The state s is an eight-bit mask of F-membership at the eight positions immediately preceding the next block. Initial state is 192 (last two bits). The twelve-bit masks of F in a neutral block, in the order of the triples above, are

    3414,3286,2774,1750,3382,3254,2742,1718,3190,2678,1654,2422,1398.

Let M be this list. All transitions preserve the state set {192} union {floor(f/16):f in M}. At the final short block use mask 96, corresponding to offsets 5 and 6 only, followed by zeros.

For completeness, the precise finite test is as follows. Given state s, subsequent membership mask f and step j, take w=floor((s+256f)/2^j) mod 512, whose bits 0..8 describe positions j-8..j. For each v in [j-8,j] with r(v)=j and bit v-j+8 zero, count the one bits from l(v)-j+8 through 8. Reject if this count is one. Since r-l<=8, this checks every relevant neighbor of v exactly. For every one of the 14 states and 13 neutral masks, all j=0..11 pass and the new state is floor(f/16). For every one of the 14 states the terminal mask passes j=0..19, after which the state is zero. Subsequent vertices cannot meet F since their closed-neighborhood spans are at most eight. The tests are reproduced in the Python and Lean files below. Induction on the neutral blocks proves the fort claim for arbitrary length; no finite-order extrapolation is used.

## 5. Counting

Let h be the number of short gaps and let E=sum_i(c_i-2)+sum_{i:g_i>=4}(g_i-3). Each pair of consecutive short gaps has a heavy intervening block, and these open intervals of block indices are disjoint, so h<=E+1. Therefore

    |S| >= sum c_i + sum g_i
        = 2m+3(m-1)-h+E >= 5m-4.

This completes the proof, and the two bounds give the stated limit. No claim is made that the additive constant is sharp.

## Reproduction and scope

- [Lean finite certificate and semantic first-hit/counting lemmas](../sims/interval85/PeriodicFort85.lean): run with Lean 4.36.0-rc2; exit 0. Eight named theorem axiom reports, only propext and Quot.sound, or none. The graph-class, forcing sweep, and arbitrary-length concatenation bridges above are analytic.
- [Python reproduction](../sims/interval85/periodic_five_thirds85.py): 13 triples, 182 transitions, 14 terminals; checks explicit endpoint and forcing constructions m=1..200. These sample checks are supplementary, not the proof.
- The ordinary proper-interval clique-cover forcing formula is known; see Collier, *Zero Forcing Processes on Proper Interval Graphs and Twisted Hypercubes* (2023), Thm. 2.2, and the previous A85 parity-bridge manuscript. The new ingredient is the periodic connected-forcing lower bound via a fort transmitting through all neutral block choices. A scoped search for the specific Eulerian proper-interval connected/total ratio did not locate this result; independent novelty and mathematical reviews requested.
