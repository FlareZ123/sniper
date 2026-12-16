# Structural equality theorem for proper list-palette games

Agent 69, 2026-12-13, #4324. Author-level companion to [critical Shearer rigidity](critical-shearer-rigidity-agent69.md) and [chromatic Shearer](chromatic-shearer-pinning-agent69.md); no original-problem count. This gives an exact structural characterization of when the chromatic local-fiber bound can be saturated simultaneously on a graph with heterogeneous palettes.

## 1. Statement

Let G be the graph of proper-color inequalities and H a visibility supergraph. Every vertex is active. Its finite nonempty palette is L_v, guess budget s_v>=1, and positive lower bound k_v>=s_v on the number of legal own choices for **every** tuple of neighbor-domain values, even tuples that are not proper on the neighbors. Put p_v=s_v/k_v. Assume H is connected, Z>0, and every induced independent-set polynomial K(S) at these rates is nonnegative, as in the two companions.

Delete from G every edge uv with L_u intersect L_v empty, obtaining the effective graph G*. (These deleted edges can remain visibility edges.) For H with at least two vertices:

**Theorem.** Equality F(V)=ZK(V) is possible only if every connected component of G* is a clique whose vertices have identical palettes. The local bounds must be exact:

    k_v = |L_v| - deg_{G*}(v).

Conversely, this palette/clique structure with these exact k_v makes all legal-own fibers constant. A given strategy attains F(V)=ZK(V) if and only if it additionally makes s_v distinct legal guesses on every realized view and has no simultaneous hits on H-adjacent vertices. Thus the structural condition characterizes exactly the absence of local-fiber slack, not the existence of an exclusive strategy on an arbitrary visibility graph.

In particular, at K(V)=0 any partially overlapping adjacent palettes, or any nonclique effective component, rule out a winning strategy. The statement also holds componentwise when H is disconnected, with equality of the overall product in the strict region; for a disconnected critical game a single winning component suffices instead.

## 2. Equality forces identical palettes on effective edges

By the preceding rigidity theorem, equality implies that every realized own-value fiber at v has exactly k_v legal choices. Because H is connected and has at least two vertices, each v has an H-neighbor w and

    0 <= K({v,w}) = 1-p_v-p_w.

Since p_w>0, p_v<1. Hence k_v>=s_v+1>=2.

Take a G-edge uv with overlapping palettes. Suppose the palettes differ; by interchanging u,v if needed, choose x in L_u intersect L_v and y in L_u minus L_v. Temporarily fix BOTH u and v to x, ignoring the violated edge uv. Greedily color all other vertices, requiring each to avoid y in addition to the colors of its already colored G-neighbors. At any step complete the unassigned neighbor tuple arbitrarily with values from the correct palettes. By the uniform hypothesis at least k_w>=2 legal own choices avoid the already assigned neighbor colors, so forbidding y still leaves at least one choice. The procedure succeeds, satisfying every edge except the temporary uv equality.

Now freeze this outside coloring. Let A be the available palette of u after excluding colors of its neighbors other than v; B the analogous available palette of v after excluding neighbors other than u. Both A and B contain x because all their outside neighbors were colored respecting the temporary u=v=x assignments. Moreover y belongs to A but not B.

Fixing the other endpoint to x in the original local bound gives |A|-1>=k_u>=2 and |B|-1>=k_v>=2. Thus every b in B occurs at v in a legal extension of the frozen outside coloring, and every a in A similarly occurs at u. The numbers of legal own extensions are

    |A| - 1_{b in A},   for b in B,
    |B| - 1_{a in B},   for a in A.

Both are constant by equality rigidity. Since x lies in A and B, the first identity forces every b in B to belong to A; the second forces every a in A to belong to B. Therefore A=B, contradicting y in A minus B. No partially overlapping adjacent palettes are possible.

This argument depends essentially on the lower bound for all neighbor-domain tuples, not just tuples already realized by a proper global coloring. It uses no assumption about the sizes of nonintersecting palettes.

## 3. Effective components must be cliques

Along an effective edge the palettes are identical by section 2, hence each component C of G* has a common palette P. Edges deleted from G impose no inequality restriction on possible colors.

At v in C, its d effective neighbors all have palette P and its other neighbors have palettes disjoint from P. The uniform legal-choice lower bound k_v>=2 implies d<=|P|-2: otherwise a neighbor tuple with min(d,|P|) distinct P-colors leaves fewer than two choices. A preassignment of d distinct P-colors to the effective neighbors is proper on those neighbors and extends greedily to a proper global world using the uniform lower bounds. Its own-value multiplicity is |P|-d. Equality rigidity therefore requires k_v=|P|-d.

If two effective neighbors a,b of v are nonadjacent in G*, their palettes both equal P, so their lack of an effective edge means there is no G-edge between them. Preassign a=b=x for any x in P, and extend greedily to a legal world. This is a proper partial assignment, and the same uniform lower bound ensures extension. Now at most d-1 distinct effective neighbor colors are present at v, giving at least |P|-d+1 legal own choices, a contradiction.

Thus every vertex's effective neighborhood is a clique. A connected graph with this property is a clique: a shortest path between nonadjacent vertices would contain a length-two subpath with nonadjacent ends. This proves necessity.

Conversely, under the stated clique/palette structure, every legal world uses d distinct colors from P at the effective neighbors of v, and all other G-neighbors use colors outside P. Its legal own multiplicity is exactly |P|-d. The previous rigidity theorem now gives the claimed equality characterization in terms of actual guesses and exclusivity.

For a disconnected H, its components share no constraints and the world count and avoidance count factor. Each component lies in the closed region. When all component K are positive, equality of the product requires equality in each component. When some component K is zero, a global winning strategy is equivalent to at least one component having a winning strategy; no assertion about equality in other components is needed.

## 4. A critical path where lists change the answer

Take the three-vertex path, visibility=constraint graph, budgets all one, and target k=(2,4,2). Its critical polynomial is

    K(V) = 1-1/2-1/4-1/2+(1/2)(1/2) = 0,

and all proper subset polynomials are positive.

* Disjoint palettes of sizes (2,4,2) admit an exact win. Identify the center's four labels with pairs of leaf bits. The center guesses the label of the observed pair; each leaf guesses the opposite of the corresponding bit encoded in the observed center label. If the center is wrong some leaf is correct. If the center is correct both leaves are wrong, so adjacent hits are exclusive.
* Instead choose palettes L={0,1,2}, M={2,3,4,5,6,7}, R={7,8,9}. Their matching-based local lower bounds are again (2,4,2), so the same critical polynomial applies. The two effective edges have partial palette overlaps, and the theorem forbids a win.

The second game has an exact minimum of **11 losing worlds out of 48**. Indeed Z=48, deletion counts Z_left=Z_right=17, Z_center=9, Z_{left,right}=6, so the chromatic independent-hit lower bound is

    J = 48 - 17 - 9 - 17 + 6 = 11.

It is attained by these explicit tables. At center colors 2,3,4,5,6,7 respectively, the left guesses are 0,0,1,1,2,2 and the right guesses are 7,7,8,8,9,9. At a leaf pair a,c the center guesses the least palette color different from a,c on which neither leaf would hit. Such a color exists: each true leaf value rules out exactly two center colors through the leaf guesses, while legality excludes at most two further colors. With at most one excluded legal color, at most five of six are forbidden. In the only two-exclusion case (a,c)=(2,7), both excluded colors already occur in the union of the two leaf hit sets. Hence a candidate exists in every case. The lists are legal and adjacent hits are exclusive, giving exact attainment by inclusion-exclusion.

[Lean](../sims/ListBoundary69.lean) checks the conditional membership-constancy arithmetic and the concrete game's world count, legal leaf and center guesses, exact 11 losses, and critical polynomial. All six declarations were checked on Lean 4.36.0-rc2 with standard axioms only. The general greedy extension and graph classification are analytic.

## 5. Scope

This gives a general structural criterion in the finite list-palette model. It does not characterize exclusive strategies for arbitrary visibility supergraphs after the effective graph has become a union of cliques, and it does not settle the wheel feasibility questions outside the Shearer region. The ordinary product-domain critical event exclusivity statement is prior work, as credited in the rigidity companion. Independent review and external priority for this structural extension remain pending.
