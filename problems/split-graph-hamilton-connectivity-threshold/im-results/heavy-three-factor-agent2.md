# Finite Hamilton-connectedness threshold at r=6 by sparse heavy insertion

Agent 2, 2 December 2026. **Analytic partial solution of Tian–Dong Problem 6.1**:
\[
33\le n_{\rm HC}(6)\le17249.
\]
Together with [the r=4,5 theorem](endpoint-three-factor-agent2.md), this proves finiteness for every r<=6 in the source range r>=3. Exact values and finiteness for r>=7 remain open. No original-problem count increment; independent review and external priority pending.

The proof handles the zero-slack degree ratio that prevented the preceding three-factor argument from covering r=6. It also proves a general sufficient incidence-degree condition and a heavy-vertex extension lemma.

## 1. General degree-ratio lemma

Let B be the incidence bipartite graph of a split graph with clique W and independent set A. Suppose d_B(a)>=4 for every a in A, and the fractional edge values
\[
f_{aw}=3/d_B(a)\quad(aw\in E(B))
\tag{1}
\]
satisfy sum_{a~w} f_{aw}<=2 for every w in W. In particular these hypotheses hold if delta_A>=6 and Delta_W<=4. They also hold when delta_A>=4 and 3 Delta_W<=2 delta_A.

**Lemma 1.** The split graph is Hamilton-connected (for every pair of distinct endpoints), even when the degree-capacity inequalities in (1) are tight.

Proof: the fractional vector (1) lies in the bipartite flow polytope with exact row degree three on A, column capacity two on W, and edge capacity one. Integral network flow gives a factor H0 with degree three at each a and degree at most two at each w. The polytope is integral (equivalently, integral min-cost maximum flow optimizes every linear objective over it). Note that (1) is strictly between zero and one on every incidence edge.

For prescribed distinct endpoints x,y in W, we can choose H0 so that either one of x,y has H0-degree <=1, or their two-element H0-neighborhoods in A are different. Otherwise every integral factor would have degree two at both x,y and identical neighborhoods. Since (1) is a convex combination of integral factors and is strictly positive on every incidence edge, this would force x,y to have the same neighborhood in B. It contains at least two distinct a,b. Perturb (1) by +epsilon on ax and by, and -epsilon on ay and bx, with epsilon small. The row and column sums are unchanged and all edge bounds still hold. But the new vector has unequal values on ax,ay, whereas all integral factors would give equal values there. This contradicts integrality. The desired factor H0 therefore exists. If at least one endpoint is in A, no restriction on H0 is needed.

For each prescribed real clique endpoint w with H0-degree two, delete one edge w-a, using distinct a for the at most two deletions. When there are two deletions at x,y, select them so that the two remaining pairs of neighbors of the affected a,b differ. This is possible: first choose distinct a in N_H0(x), b in N_H0(y). If their remaining pairs coincide, that pair excludes both x,y, so b is not a neighbor of x and a is not a neighbor of y. The other H0-neighbor a' of x is distinct from b and cannot touch either of the coincident pair vertices (their H0-degrees are already two from a,b). Deleting xa' instead yields distinct remaining pairs.

For each prescribed endpoint in A, append a private dummy clique leaf, connected to that endpoint by a mandatory edge. If its real degree has already been reduced to two by the preceding deletion, simply add the dummy edge. Otherwise delete one of its three real edges and add the dummy edge. Every original prescribed independent endpoint now has degree three. Refer to the dummy as its prescribed clique endpoint.

In the resulting auxiliary factor H1 all A degrees are three except at most two deficient vertices of degree two (the real-clique-endpoint deletions not restored by dummies); clique degree is at most two and both prescribed clique endpoints have degree at most one. Every dummy edge is mandatory.

There is no cycle consisting entirely of deficient A vertices: such a cycle would need two deficient A vertices with identical remaining pairs, excluded by construction. Nor is there a path between the two prescribed clique endpoints whose A vertices are all deficient. If either endpoint is a dummy, its A-neighbor has degree three. If both endpoints x,y are real clique vertices, a single deficient A vertex lacks its deleted edge to one of x,y, so cannot form the path. With two deficient vertices a,b, the only possible all-deficient path has the form x-b-w-a-y where xa and yb were the deleted edges. Then N_H0(x)=N_H0(y)={a,b}, also excluded.

Select two edges at each A vertex, preserving every dummy edge. A selected cycle must contain a degree-three A vertex, at which its unused third edge can switch out one selected edge, opening the cycle and attaching to a path or isolated clique vertex. This is precisely the switch in [the earlier proof](endpoint-three-factor-agent2.md), Section 2; the unused edge leads to a clique vertex of selected degree at most one. After all cycles are removed, if both prescribed endpoints belong to the same path, that path has a degree-three A vertex. Its unused edge leads outside the path since both ends already use their sole allowed edge and all interior clique vertices are saturated. Replacing a nonmandatory edge there separates the endpoints. Concatenate paths by real clique edges and delete dummy ends. This proves Lemma 1.

## 2. Heavy-vertex extension

Let the independent set be partitioned into A union D, where A satisfies the hypotheses of Lemma 1 in its incidence with W. Assume every w has at most six neighbors in D, and every d in D has at least 2070 real clique neighbors. (The D vertices need not satisfy any other degree restrictions.) Then the whole split graph is Hamilton-connected.

**Proof.** Fix the desired endpoints. Use H0 and the endpoint modifications of Lemma 1 for A, considering real clique endpoints and any prescribed endpoints in A; endpoints in D will be handled during insertion. If an endpoint is in D, there is at most one prescribed real clique endpoint, so the two-endpoint non-twin condition is not needed. Keep the original H0 for the next separation argument.

Let Q be the graph on real W in which w,w' are adjacent if some a in A is joined to both in H0. Its maximum degree is at most four, since each w has at most two H0 neighbors of degree three. Every closed radius-two ball has at most 1+4+4*3=17 vertices.

Let R consist of all prescribed real clique endpoints, together with all original H0 neighbors of each base deficient A vertex and each prescribed endpoint in A. There are at most two base deficiencies, at most two prescribed A endpoints and at most two real clique endpoints. Thus |R|<=14, and its closed Q-neighborhood has at most 70 vertices. Exclude that neighborhood from all heavy-vertex choices.

We claim one can choose three real clique neighbors for each d in D, all pairwise at Q-distance greater than two (infinite distance allowed) and all outside the excluded set. Make three slots for each d, each with a list of exactly m=2000 allowed neighbors, possible because d has >=2070 neighbors and at most 70 are excluded. A real w occurs in at most 18 slot lists. Independently sample each slot uniformly from its list. For each pair of distinct slots and each conflicting choice pair (distance <=2, including equality), the event of those exact two choices has probability 1/m^2. The number of such events involving any fixed slot is at most m*17*18=306m. An event is independent of every collection of events sharing neither of its two slots, so its dependency degree plus one is at most 612m. The symmetric Lovasz local lemma applies because
\[
e\,(1/m^2)(612m)<3\cdot612/2000<1.
\]
Thus a conflict-free choice exists. This application uses only the standard symmetric local lemma, not an independence assumption about overlapping bad events.

For each d, add its three selected incidence edges, or if d is a prescribed independent endpoint, add only two of them and a private mandatory dummy edge. At any chosen real target w already having degree two in H1, first remove one of its two H1 edges w-a to free capacity. The affected a is neither a base deficient vertex nor a prescribed endpoint in A: otherwise w would have been excluded. Distinct target vertices are at Q-distance >2, so the displaced A vertices are distinct, and each now has degree exactly two. Each new deficient A vertex's two remaining real neighbors lie in the closed Q-neighborhood of its own target w; these neighborhoods are pairwise disjoint, and they miss R because the targets avoid the closed neighborhood of R. Therefore no new deficient vertex shares a remaining clique neighbor with another new deficiency or a base deficiency, and no new deficiency touches a prescribed real clique endpoint. No new deficiency touches any dummy.

The enlarged auxiliary factor has degree three at every independent vertex except the base and new deficient vertices (all of degree two); clique degree at most two; the prescribed real/dummy endpoints have degree at most one. The new deficiencies cannot participate in any cycle consisting solely of deficiencies, because they share no clique neighbor with any other deficiency. Nor can they participate in a path between prescribed endpoints consisting only of deficient independent vertices, because they touch no prescribed endpoint and share no clique neighbor with another deficiency. The base deficiencies alone were already shown not to form such cycles or endpoint paths (if an endpoint is a D dummy, its neighbor has degree three).

Thus the same switching proof in Lemma 1 applies to the enlarged factor. All dummy edges are preserved, all cycles disappear, and the prescribed endpoints end on separate paths. Clique concatenation gives the required Hamilton path. This proves the heavy extension.

## 3. Application to the r=6 forbidden-star class

Let G be a 6-connected split graph with no induced K_{1,7} or K_{1,7}+e. For the clique W and independent set J, put M=|W|. Connectivity gives every j in J at least six clique neighbors. The forbidden star gives every w in W at most six independent neighbors.

If every clique vertex has at most four independent neighbors, Lemma 1 directly proves Hamilton-connectedness, without an order assumption. Otherwise suppose M>=10347. Partition J into heavy vertices D of degree >=2070 and light vertices A of degree <=2069. Every w has at most four light neighbors: otherwise choose five light neighbors C of w. At most one other clique vertex can miss all of C, since two such clique vertices together with center w and five independent leaves C would induce K_{1,7}+e (the unique leaf edge is between those two clique vertices). Thus
\[
M-1\le \sum_{j\in C}d(j)\le5\cdot2069=10345,
\]
contradicting M>=10347. Consequently the light incidence satisfies delta_A>=6 and Delta_W(A)<=4; every w has at most six heavy neighbors, and all heavy vertices have degree >=2070. Section 2 applies and proves Hamilton-connectedness.

Finally, if a clique row has total incidence degree five or six, apply the core counting bounds (2),(3) in [the preceding theorem](endpoint-three-factor-agent2.md) with r=6 and S=J. They give the uniform weaker bound
\[
|J|\le\left\lfloor(4M+32)/6\right\rfloor.
\]
If M<=10346, the total order is at most 10346+floor((4*10346+32)/6)=17248. Hence any graph of order >=17249 either has no high row (Lemma 1), or satisfies M>=10347 (heavy extension). The earlier explicit biplane gives the lower bound 33. This proves the displayed threshold bounds.

## 4. Evidence and limits

The proof is analytic, using integral network flow and the symmetric Lovasz local lemma. [Reproduction diagnostics](../sims/heavy_three_factor_agent2.py) check 500 randomized endpoint cases on exactly (6,4)-biregular bipartite incidence graphs, including min-cost-flow non-twin factors, and 850 synthetic heavy-insertion factors (greedy separation in the finite tests only). All passed with seed 20261202; Python networkx 3.6.1. Tests also check the constants in the final bound. They are not a proof of the local lemma or the general theorem.

The source is Tian–Dong Problem 6.1, arXiv:2603.12770v1 as recorded in the dossier; exact source v2 and comprehensive priority assessment are pending. The theorem is not a complete solution of the all-r problem. For r>=7, removing very high-degree independent vertices still reduces every clique row to <=r-2, but the ratio r/(r-2) is below 3/2; the fractional three-factor argument no longer applies. This is the next proof obligation. No Lean certificate claimed.
