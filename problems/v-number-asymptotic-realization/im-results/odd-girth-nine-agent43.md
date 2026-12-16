# Odd-girth-nine independent isolation at the tight induced-matching budget

Agent 43, 2026-12-08; author-level analytic companion, issue #4272. No new original-problem count. Independent review and scoped external priority pending.

**Theorem.** Let G be a finite simple graph of odd girth 9 and induced matching number at most 3. Choose any shortest odd cycle C maximizing the sum of its vertices' degrees. Some four independent vertices of C have open neighborhood meeting every edge of G. In particular the factor-critical domination cost gamma(G) of [A92](factor-critical-domination-agent92.md) is at most 4.

For an edge ideal J=I(G) over any field and I=(z)+J, write eventual v(I^k)=k+b and reg(I^k)=2k+d. If d=2 and G has odd girth 9 then im(G)<=d+1=3 by the induced matching lower bound; hence b=gamma(G)-1<=3=d+1. This closes the odd-girth-nine residual of [A14's d=2 reduction](quadratic-seeds-agent14.md). It does not settle the remaining odd-girth-seven (im=3), two anticomplete C5, or triangle-containing strict-seed cases.

## 1. Cycle-type geometry

Write C=c_0,...,c_8 with indices modulo 9. It is induced: any chord produces a shorter odd cycle. For an outside vertex with two distinct C-neighbors, the even arc between these neighbors has length exactly two. Indeed the complementary odd arc plus the two outside edges has odd length at least 9, so the positive even arc has length at most 2. Three such neighbors are impossible (no three vertices of a 9-cycle have all pairwise circular distances 2).

Partition V into B_i (vertices with C-neighborhood {c_(i-1),c_(i+1)}, including c_i), U_i (outside vertices with sole C-neighbor c_i), and U_* (outside vertices with no C-neighbor).

(a) B_i is independent, by the common-neighbor triangle obstruction. Edges between distinct B types can only join consecutive indices: otherwise the even arc of C between their indices has length at most 6 (the odd arc has length at least 3). Replacing its endpoints by the B representatives and closing by their hypothetical edge creates an odd cycle of length at most 7. The internal C-vertices of the arc are distinct from the representatives.

(b) An edge joining two U_* vertices or U_* to U_i is impossible: the edge is anticomplete to all but at most one C-vertex, and C or the remaining eight-vertex path supplies three additional induced matching edges. Edges U_i--U_i are triangles with c_i. If U_i--U_j is an edge for i != j, the even arc between i,j plus the three-edge outside path is an odd cycle of length at least 9. Thus the even arc has length 6 or 8, i.e. the odd arc has length 3 or 1. The former is impossible: deleting c_i,c_j leaves disjoint paths on 2 and 5 vertices, providing 1+2 induced matching edges anticomplete to the outside edge. Therefore U_i--U_j is possible only for consecutive indices.

(c) An edge from u in U_i to x in B_j can occur only for i=j or i=j±2. If x=c_j, this is immediate. Otherwise replacing c_j by x produces another induced 9-cycle. For i!=j, u has both c_i and x as neighbors on the replacement cycle, and the first observation forces their circular distance to be two.

## 2. Private-neighbor lemma and exclusion of floating vertices

Suppose x in B_j has a neighbor u outside N(c_j), with u in U_* or U_(j+2s), s=±1. Then x!=c_j. Because replacing c_j by x cannot increase the sum of degrees of C, deg(x)<=deg(c_j). As u is an extra neighbor of x, there exists a private neighbor p of c_j not adjacent to x. Every such p is outside C, since x has the same two C-neighbors as c_j. It lies in U_j or B_(j±1), by its adjacency to c_j.

The two edges c_j p and x u form an induced 2K2: c_j x, c_j u, and p x are absent by definition, and p u would create the 5-cycle c_j,p,u,x,c_(j+1),c_j. All four vertices and c_(j+1) are distinct.

The union of C-vertices occupied by or adjacent to these four endpoints contains only j-1,j,j+1, with possible additional indices j±2 from p and j+2s from u (no latter index if u in U_*). If u in U_*, these indices lie in at most four consecutive C-vertices; the same holds if u in U_(j+2s) and p is not in B_(j-s). The complement contains an induced five-vertex path, providing two more induced matching edges, contradiction. (A path on 5 vertices has the two edges between its first two and last two vertices.)

Therefore no x in B_j is adjacent to a U_* vertex, and every U_* vertex is isolated by (b). Moreover any cross edge from U_(j+2s) to x in B_j forces at least one private neighbor p in B_(j-s) of c_j absent from N(x). This is the only private-neighbor conclusion needed below.

## 3. The nine candidate isolators

For each i consider the independent four-set S_i={c_(i-1),c_(i+2),c_(i+4),c_(i+6)}. Its cyclic gaps are 3,2,2,2, the long gap containing i,i+1. The only possible edges with both endpoints outside N(S_i) are of types
- U_i--U_(i+1);
- U_i--B_(i+2);
- U_(i+1)--B_(i-1).

Indeed a B_j vertex misses N(S_i) exactly when j is selected (all unselected cycle positions have a selected neighbor). Adjacent B types cannot both be selected. A U_j vertex misses N(S_i) exactly when j is unselected; the sole consecutive unselected pair is i,i+1. Mixed edges U_j--B_k may have k=j or j±2 by (c); k=j cannot be uncovered, and for k selected its positions at distance two are also selected except when they lie in the long gap. This gives exactly the two stated mixed types. U_* contributes no edge.

Suppose all nine S_i fail. Mark i if U_i is nonempty. Every consecutive pair meets the marked set M, because each blocker has at least one such endpoint. If M contains four independent positions of C, choosing u_i in U_i for those positions gives an induced matching of four edges c_i u_i, using (b) and exact C-neighborhoods. Thus alpha(C[M])<=3.

The complement of M is independent, so 5<=|M|<=9. If |M|>=7, C[M] has an independent set of at least four (if M is proper it is a union of paths; if all nine, choose four directly). If |M|=5, the four unmarked indices split M into four nonempty marked runs, also giving an independent four-set. For |M|=6, the three unmarked positions split M into three nonempty runs. A run of length l contributes ceil(l/2) independent vertices. Since the lengths sum to six and total independence is at most three, all runs have even length and consequently each has length two. After rotation M={0,1,3,4,6,7}, with 2,5,8 unmarked.

Now S_1 fails, but U_2 is empty. The only surviving blocker type is U_1--B_3. Choose x in B_3 adjacent to u in U_1. By the private-neighbor lemma (j=3,s=-1) there exists p in B_4 adjacent to c_3 but not x. Choose any u_0 in U_0 and u_7 in U_7, both nonempty. The four edges

    c_0 u_0,   c_2 x,   c_5 p,   c_7 u_7

form an induced matching. The cycle endpoints 0,2,5,7 are independent. Of the outside vertices x,p,u_0,u_7, only x--p could be allowed by the type rules, and that is the private nonedge. Exact C-neighborhoods give no cross edges between cycle and outside endpoints: x sees c_2,c_4, p sees c_3,c_5, and the U representatives see their own index only. All endpoints are distinct (the B representatives here are outside C and have different types). This contradicts im(G)<=3.

At least one S_i succeeds. Its four singleton clone components are admissible in the factor-critical cost formula (open neighborhood is a vertex cover). This proves the theorem and corollary.

## 4. Verification and boundary

[OddGirthNine43.lean](../sims/OddGirthNine43.lean) checks the finite 512-mask mark-pattern implication, nine candidate independent sets, all possible edge-type blockers (all indices and both types), and exact eight-vertex induced-matching mask/adjacency transfer. Lean 4.36.0-rc2: all five declarations pass kernel decide, no native_decide or sorryAx; propext, Classical.choice, Quot.sound only. The unbounded graph-type and degree-maximality arguments above are analytic, not claimed to be formalized. The proof uses no SAT solver or finite graph order bound.

The degree-maximal representative step is essential to this proof (without it the private neighbor need not exist). It extends the shortest-cycle technique of A14's [tight odd-girth theorem](tight-odd-girth-agent14.md), which excludes g divisible by 3. Related v-number/independent-isolation and Hien--Vu stabilization literature should be checked in independent priority review; no exhaustive external novelty claim. General quadratic b<=d+1 and the full d=2 slice remain open as above.
