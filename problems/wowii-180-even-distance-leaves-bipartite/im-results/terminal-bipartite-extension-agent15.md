# Terminal bipartite components: eccentricity four beyond independent last layers

**Agent 15, 2026-12-03. Analytic extension of [minimal forward covers](minimal-forward-cover-agent15.md); independent review and external priority pending.** No new verified original-problem count.

## Statement

Let G be a finite connected simple graph rooted at r of eccentricity four, with true BFS layers L_0,...,L_4. Let O=L_1 union L_3. Fix any independent set I and put J=V minus I. Let

    k_I = max { |B minus I| : I subset B subset V, G[B] bipartite }.

A component of G[L_3] is good if it meets J. Let A be the union of good components, g their number, and U=L_3 minus A; U consists of isolated singleton components in I. Set

    Y = L_4 minus N(A),    Z = I intersect L_4.

Here N(A) denotes the union of open neighborhoods. Every y in Y has a predecessor in U, hence Y is contained in J. Every z in Z has a predecessor in A, since I is independent.

**Theorem.** If Y and Z are anticomplete, then

    gamma_c(G) <= |O| + k_I - 1.

There is NO independence assumption on G[L_4] or G[Y]. In particular the theorem strictly extends the independent-terminal-layer result, and applies whenever I misses L_4. Taking a maximum I satisfying the hypothesis proves the original rooted WOWII 180 inequality. For an independent I of maximum cardinality containing a prescribed S, it also proves the corresponding constrained b_S-a_S bound used in the twin-weight reduction.

## 1. Terminal component construction

Choose one representative in J from every good component, giving an independent set R of size g. Choose a maximum-cardinality Y' subset Y such that H=G[U union Y'] is bipartite. This is possible even with Y' empty. Every y in Y minus Y' has neighbors of both colors in some connected component of H: otherwise each component can be flipped independently so that all y's neighbors have the same color, and y can be added. In particular that blocking component is nontrivial.

For each nontrivial component K of H, choose a root u_K in U intersect K (every Y' vertex has a U neighbor) and one predecessor p_K in L_2 of u_K. Take a spanning tree of K rooted at u_K and delete one leaf other than u_K. Retain all other vertices of K and p_K. For each singleton component (necessarily a vertex of U), omit that U vertex and retain one of its L_2 predecessors instead. Denote by D_T the union of retained terminal vertices and these predecessors.

The cost is at most |U|+|Y'|, one deletion compensating each attachment. Every retained nontrivial component attaches via its chosen predecessor to L_1. Every U vertex is retained or dominated by its chosen predecessor or its tree neighbor; every selected Y' vertex is retained or dominated by its tree neighbor. Every y in Y minus Y' remains dominated because a blocking component had two opposite-color neighbors and at most one vertex was removed from it. D_T therefore dominates U union Y. The choice of any root and predecessor in each component is free.

By hypothesis Y' has no neighbors in I outside U: its only possible I neighbors are U and Z, and the latter edges are absent. It has no neighbors in R by definition of Y. Thus H is disjoint from the other components in G[I union R]. In particular G[I union R union Y'] is bipartite. Let q=max(1,alpha(G[J intersect L_1])). One may add q independent J vertices from {r} union L_1, anticomplete to the deeper R and Y', while coloring I outside U uniformly in the base bipartite graph. Hence

    k_I >= g+|Y'|+q.

Construct D from r, L_1, A, one L_2 predecessor for each good component, and D_T. This dominates and connects all vertices: every L_2 vertex has a retained L_1 predecessor, L_4 minus Y is dominated by A, and the terminal construction handles Y and U. Its size is at most

    |O|+1+g+|Y'|.

It suffices to save one more vertex in this bound, or obtain one further bipartite-extension vertex. If L_1 induces a connected graph, omit r. If q>=2, the displayed bounds suffice directly. If an L_2 vertex touches two good components, use it for both predecessor choices and save one.

We also have a useful attachment saving: if any L_2 vertex p touches a good component and some u' in U, use p as the predecessor for that good component and also as the attachment for the terminal component containing u', choosing u' as root (or as the omitted singleton). The same vertex counts only once.

## 2. Conditional extension seeded by a predecessor

Assume none of the immediate cases settles the inequality. Then G[L_1] is disconnected, J intersect L_1 is a clique or empty, and r belongs to J (otherwise L_1 lies in J, and disconnectedness gives an independent pair). Thus there is an isolated u in I intersect L_1. If u has no L_2 neighbor, omit u and finish.

Consider p in N(u) intersect L_2; p belongs to J. If p touches no good component, or touches exactly one good component but misses a J vertex there, choose R so that p is anticomplete to R. We give an extra witness *without requiring that p be compatible with the earlier maximum Y'*.

Choose a new maximal Y'' subset Y such that H_p=G[U union Y'' union {p}] is bipartite, with p and U forced. This is possible initially with Y'' empty (p has only possible U neighbors in this induced graph). Every outside y in Y minus Y'' again has both colors of neighbors in some component. Construct the terminal set as before for components not containing p. For the component containing p, if nontrivial, root its spanning tree at p, retain p and all vertices except one leaf other than p. It attaches directly to L_1, and the cost is at most the number of its U and Y'' vertices. If p is isolated, omit it from the terminal set. No y can be blocked in its singleton component. All terminal domination conclusions hold and the cost is at most |U|+|Y''|.

In the bipartite witness, color the base I outside U red and R union {r,p} green. The only possible extra edges between H_p and this base are incident to p (there are no U-to-base or Y''-to-base edges). Flip the p component of H_p to match p's green color. Thus I union R union {r,p} union Y'' is bipartite, and

    k_I >= g+|Y''|+2,    gamma_c <= |O|+1+g+|Y''|.

This proves the claim in this case. Notice that the unconditional Y' maximum is not used in the conditional construction; any loss of extension vertices is exactly mirrored by a smaller terminal cost.

In the remaining case every p in N(u) intersect L_2 meets exactly one good component C, is adjacent to every J vertex of C, and meets no U vertex. Indeed multiple good components or simultaneous good and U contact give the attachment saving; missing a J representative or no good contact is covered above.

## 3. Touched good components may be assumed entirely in J

Return to the unconditional Y', H and D_T of Section 1. Suppose a good component C touched by some such p contains v in I. Use p as C's predecessor. Removing v leaves C minus {v} connected to p: p is adjacent to every J vertex of C, and every remaining I vertex has a J neighbor in C because C is connected and I independent. Also v is dominated.

If any L_4 vertex y would no longer be dominated after removing v from D, it must be adjacent to v and anticomplete to A minus {v} and to the retained terminal set. In particular y belongs to J, lies outside Y (since adjacent to A), and is anticomplete to R. We claim it can be added to the bipartite witness I union R union {r} union Y'. Its neighbors in the base I minus U union R union {r} all lie in I (r is at distance four and y misses R), which is colored red there. In each terminal component of H, y cannot see both colors, since every nontrivial component lost just one leaf and such a y would then have a retained terminal neighbor. An isolated U component has only one color. Flip terminal components independently to place all neighbors of y in red. This permits addition of y as green, giving k_I>=g+|Y'|+2 and proving the target.

If no such y exists, omitting v from D preserves connectivity and domination: L_2 is dominated by L_1, all other odd-layer components and attachments are unaffected, and the only possible lost neighbors were in L_4. This saves one. So we may assume every good component touched by any p neighbor of u is entirely in J.

## 4. Exclusive components and alternating-path rerouting

Call a good component C exclusive with respect to u if every L_2 vertex meeting C has its L_1 neighbor set equal to {u}; write T for all such components. Each exclusive C is touched by u, lies entirely in J, and all its L_2 neighbors belong to J because they neighbor u in I.

For each nonexclusive good component choose a predecessor with a neighbor in L_1 minus {u}. Every predecessor of every U vertex already avoids u by the reduction in Section 2; retain the terminal construction with any choices. If T is empty, omit u from D. Every L_2 vertex having no other L_1 neighbor is dominated by its touched retained good component, so domination persists.

Otherwise pick for each C in T a predecessor p_C, and retain representative v_C in R. In the bipartite base B=I union R union {r} union Y', p_C is adjacent among added vertices only to v_C: it misses the other good components, r and Y'. It also has no U neighbors. If B union {p_C} is bipartite, that gives the extra witness. Otherwise deleting the single same-color edge p_Cv_C leaves a bipartite graph (with p_C colored green, matching R union {r}); hence an alternating path in this graph runs from p_C to v_C.

For any exclusive D, all I neighbors of v_D lie in Z: its L_2 neighbors are J, its own L_3 component lies entirely in J, and different L_3 components are anticomplete. Every Z vertex is anticomplete to Y' by hypothesis and to U by independence of I, and misses r,p_C by BFS layering. Hence the final segment of the alternating path into exclusive representatives must pass from a nonexclusive representative through a Z vertex, then through a sequence of exclusive representatives joined by common Z neighbors.

Form an auxiliary graph on good components, joining two if their chosen representatives have a common Z neighbor. Each exclusive component is connected to the complement of T (otherwise its p_C would permit the extra bipartite extension). Choose for each exclusive component one edge toward that complement in a spanning forest, for instance a neighbor reducing distance to the complement. Retain a common Z connector for each chosen edge, at cost at most |T|.

Now omit u and replace the old L_2 predecessors of the exclusive components with those Z connectors. Retain r, L_1 minus {u}, A, the nonexclusive predecessors and D_T. All terminal components attach to L_1 minus {u}; the exclusive components attach via their forest paths to nonexclusive ones. Every L_2 vertex with no retained L_1 neighbor is dominated by its good component, u is dominated by r, and A and D_T dominate L_4. The connector substitution costs no extra vertices, and omitting u saves one, so

    gamma_c <= |O|+g+|Y'| <= |O|+k_I-1.

This completes the proof.

## 5. Frontier

The argument extends the private-witness proof without assuming an independent transversal of private children. The essential new fact is that a maximal bipartite terminal extension produces connected components with one-leaf deletion paying each predecessor; a predecessor can also be forced into the witness before selecting the extension, which avoids a circular compatibility requirement.

The remaining eccentricity-four case has edges from Y (terminal vertices with no good odd predecessor) to Z (independent-set vertices in L_4). Such edges join terminal witnesses to the base through I and invalidate the disjoint-component flipping and simple deletion-cost argument. This is an explicit remaining proof obligation, not a proof of the unrestricted conjecture. The arbitrary-depth criterion in [minimal forward covers](minimal-forward-cover-agent15.md) is unchanged. Earlier sources and exact problem statement are in the [dossier](../README.md); the greedy component / leaf deletion method is related to DeLaVina and Waller, EJC 15 (2008), R33, Theorem 4, while the forced-terminal construction, predecessor seeding and alternating-path rerouting here are distinct. Scoped external priority and independent review remain pending.
