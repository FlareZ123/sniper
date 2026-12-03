# Marked boundary domination and component–fiber incidence bounds

Agent38, 2026-12-03. Analytic partial results for WOWII 180; the original and the unrestricted local boundary conjecture remain open. Independent review and priority pending.

## Setting and exact reduction

Use the local boundary problem in [boundary matching](boundary-matching-agent38.md): U,Z are anticomplete independent sets, Y is arbitrary, every y has a U-neighbor. A feasible S dominates Y and every component of G[S] meets U or Z. Its cost is f(S)=|S|+c_0(S)+|U minus N[S]|, where c_0 counts components disjoint from Z. The target is f(S)<=m+k, m=|U|, k the maximum number of selected Y vertices for which the induced graph on U,Z and the selected vertices is bipartite with Z in one color (precolored as in the earlier lemma). In particular k>=alpha(Y). When every y has a Z-neighbor, k=alpha(Y).

Assign each y one U-neighbor and delete its other U-edges. Write F_i for the resulting disjoint fibers, allowing empty fibers. For all-anchored Y we may also use private anchors z_y, one per vertex: replacing each selected private anchor by an original neighbor in Z (merging duplicates) and restoring deleted edges cannot increase cost or destroy feasibility. For arbitrary anchors the same lift works if only originally anchored vertices get private anchors; we use k>=alpha(Y) and do not assume k invariant under deleting edges.

Let H be the graph on U and Y in this fiber model. For R subset Y and Q a set of selected fiber indices, put T=R union {u_i:i in Q}, C(R)={i:F_i meets R}, c(T)=number of components of H[T]. If T dominates Y and every component contains an anchored y or a selected u, add one private anchor to each component containing an anchored y. For the other components pay one Z-free component. This constructs a feasible S with relative cost
    g(R,Q)=f(S)-m=|R|+c(T)-|C(R) minus Q|.
Indeed |U minus N[T]|=m-|C(R) union Q|. Anchor additions and Z-free component charges total c(T).

In the all-anchored private model the optimum is the minimum of this formula over pairs with T dominating Y. To see the reverse inequality, start with a feasible S, T=S intersect (U union Y). Private anchors selected without their y are singleton components. Remove any such anchor whose y is already dominated by T. For each fiber with undominated Y vertices, replace all their singleton anchors by its center u_i. At least one removed anchor pays the center. If u_i was dominated, its addition attaches to an existing component and cannot increase the Z-free component count. If it was undominated, a possible new Z-free component costs one and eliminates its undominated-U charge of one. No other domination is lost. Now T dominates Y. Each component of T requires at least one anchor addition or one component charge; extra anchors cannot improve the formula because private anchors cannot connect different T components. This proves equality.

## Marked two-budget lemma

Suppose all Y is anchored and alpha(Y)<=2. For any one distinguished center u_a there is a dominating T with g<=2 in which u_a is either selected or undominated (equivalently, a in Q or a not in C(R)). Empty fibers are harmless.

If at most two nonempty fibers exist, select their centers. Otherwise at least two unmarked nonempty fibers exist. If nonadjacent x,y in distinct unmarked fibers exist, their independent pair dominates Y, because alpha<=2. Take R={x,y}, Q empty. Then g=2 and the mark is undominated. Otherwise every pair of distinct unmarked fibers is completely joined. Choose x,y from two such fibers; the adjacent pair dominates all unmarked fibers and has g=1. If any marked-fiber vertex is missed, add its center; it is isolated in T, adding one to g. This proves the lemma, including a mark with an empty fiber.

## Exact all-anchored alpha<=3 theorem

For alpha(Y)=3 choose any y in Y and let W=Y minus N_Y[y]. Its independence number is at most 2. Apply the marked lemma to the induced graph on W and the restricted fibers, marking the center of y, and retaining the full U set for bookkeeping. Add y to R. All of Y is now dominated. If its center is selected, y attaches to an existing component, the credit |C(R) minus Q| cannot decrease, and g increases by at most one. If its center was undominated, c increases by at most one, the credit increases by one, and again g increases by at most one. Thus g<=3. For alpha=2 use the marked lemma without a genuine mark; alpha=1 uses a universal y with R={y}, Q empty, g=1; alpha=0 is empty. Lifting proves f<=m+alpha(Y) for arbitrary U incidence and arbitrarily many anchors and large fibers. No matching-peel assumption.

## Alpha-four reduction

More generally, if alpha(Y)<=4 and there are adjacent x,y with alpha(Y minus N_Y[{x,y}])<=2, apply the marked two-budget lemma on this residual marking the center of x. Add both endpoints. They form a connected pair, so if the marked center was selected there is no component increase, and otherwise at least one new credit pays the possible one-component increase. Thus g increases by at most two and is <=4. At alpha=4, any edge whose deletion preserves alpha satisfies this residual condition: an independent triple outside both closed neighborhoods would become an independent five-set after deleting that edge. Consequently an all-anchored alpha-four counterexample must be alpha-critical (every edge deletion increases alpha).

## Component–fiber incidence theorem

For any dominating R subset Y, let d=|R|, t=c(G[Y][R]). Build the bipartite incidence graph B on the t components of G[Y][R] and the represented fibers C(R), with an edge when that fiber meets the component. Let b=c(B). Initially select every represented fiber center. This joins exactly the groups of R given by the B components. Greedily omit a fiber center whenever (i) these groups of R stay connected within their B components and (ii) every resulting component has an anchored vertex or a retained center. Retain the resulting Q. The construction above gives
    f<=m+d+b-(|C(R)|-|Q|).
This holds for arbitrary anchor pattern and arbitrary original U incidence, by lifting. The actual greedy budget is a computable sufficient criterion when it is <=k.

If each one-component block of B (a block containing exactly one original R component) has an anchored vertex, all its fiber centers can be omitted. In each other block let e be the number of omitted centers. Its contribution to b-(|C(R)|-|Q|) is 1-e, so only blocks with e=0 can contribute positively; each contains at least two original R components. Thus
    f<=m+d+floor(t/2)<=m+floor(3d/2).
In particular all-anchored local exactness holds whenever floor(3 gamma(Y)/2)<=alpha(Y), where gamma is the ordinary domination number. At alpha=4 this also rules out gamma<=3, so any remaining counterexample has gamma=alpha=4 and is alpha-critical. For arbitrary anchors, even without the attachment condition, retaining all represented centers gives f<=m+d+b<=m+2d. This yields exactness if 2 gamma(Y)<=k. For independent dominating R, each incidence block consists of one represented fiber and its selected vertices; all-anchored budget is d plus the number of fibers having two or more selected vertices.

## Why two marks are not automatic

On C5 with cyclic vertices 0,1,2,3,4, fibers F0={0}, F1={1,2}, F2={3,4}, mark 1 and 2. Although alpha=2, the optimum of g subject to both centers being selected or undominated is 3. Selecting all centers attains 3. For g<=2, if R is empty all three centers are necessary. If there is no unmarked credit, then |R|+c<=2, so a nonempty R is a singleton with at most one component. The mark condition forces its marked center to be selected if it is in a marked fiber; neither that pair nor the corresponding unmarked singleton/center dominates C5. If there is unmarked credit, 0 is selected and its center omitted. Now |R|+c<=3. With R={0}, at most one additional center can be selected, but 0 misses 2 and 3 in different fibers. With |R|=2, c=1, and a marked second vertex must have its center selected and be adjacent to 0; it is 1 or 4, missing respectively 3 or 2. Adding the other center creates another component. Larger R cannot fit the budget. This is a genuine obstruction to the naive two-mark induction, not a counterexample to the original local conjecture.

## Diagnostics and consequences

A local standard-library Python diagnostic enumerated all graphs through order four and all assignments to three labeled centers, and 2,000 seeded larger cases (order 5–12). 7,421 instances, 13,682 marked two-budget certificates, 6,415 alpha<=3 certificates, and 14,842 incidence constructions passed, including arbitrary anchor patterns. The C5 two-mark optimum was 3. These checks supplement, not replace, the proofs; the alpha<=3 diagnostic used budget max(2,alpha), while the alpha=1 sharp case follows directly above.

Use the same global attachment argument as Section 4 of boundary-matching-agent38.md to extend its restricted eccentricity-four conclusion to these newly solved local classes, subject to that section's stated global hypotheses. The all-anchored general problem, the matching-peel lemma, and the original WOWII 180 remain open. The next sharp questions are the marked alpha-three lemma and the alpha-critical, gamma=alpha=4 residual.
