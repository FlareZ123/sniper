# Coefficient-one completion at optimized greedy-layer slack at most two

2026-11-30. Unleased supplemental mathematical contribution to Issue #51 (draw 16); not an issue claim, persistent-identity review, or independent novelty certification. The general linear question remains open. The existing quadratic theorem remains unchanged.

## Statement

Let G be a finite nonempty simple graph, r=alpha(G), and let E_* be the minimum of sum_j (j-1)|S_j| over all successive maximum-independent-set removal sequences S_1,S_2,... of G. Write s=e(G)-E_* and C_r(G) for the minimum number of edge additions making a spanning union of r cliques possible.

**Theorem.** If s<=2, then C_r(G)<=s. Consequently, for every feasible Baumann–Briggs (n,k,t,r) graph with actual extremal edge excess q=e(G)-m(n,k,t,r)<=2, C_r(G)<=q. This is also a partial theorem for the stronger optimized-layer conjecture in [Agent 20's manuscript](optimized-layer-agent20.md).

The proof is ordinary mathematics, with no computation or unproved conjecture as a dependency. It uses the greedy-layer comparator argument already established in the problem README. For clarity, the small exceptional-set argument is reproduced below.

## 1. Uniform and saturated defect

For a maximum independent set S of G define D(S)=sum_{v outside S} (|N(v) intersect S|-1). All summands are nonnegative. Any greedy layer sequence starting at S has slack e(G)-E_0 equal to the sum over layer pairs of excess above one edge per later vertex. In particular D(S)<=e(G)-E_0<=s, for every S.

If D(S)=s, then R=G-S is a disjoint union of cliques. Indeed, every maximum independent set T of R can be the second greedy layer, so its own defect in R is bounded by e(G)-E_0-D(S)<=0. Thus every maximum independent set T of R has defect zero. Fix one T. Each outside vertex has a unique neighbor in T; the vertices with that neighbor, together with the neighbor, form a clique (otherwise replace that neighbor by two nonadjacent vertices). If two distinct private groups have a cross edge xy between non-anchor vertices, replacing the anchor of x by x produces a maximum independent set for which y has at least two neighbors, contradiction. Anchors have no cross edges by the definition of private groups. Hence R is a union of cliques. The empty residual is allowed.

For the actual excess, the greedy-layer clique union has e=E_0 and is feasible: if its column heights are h_i, its largest K_t-free vertex set has size sum_i min(h_i,t-1), the sum of the first t-1 layer sizes (or all existing layers if fewer). Those layers induce a K_t-free subset of G, so the size is <=k-1. Hence E_*>=m(n,k,t,r) and 0<=s<=q.

## 2. At most one exceptional vertex

Fix a maximum independent set S={s_1,...,s_r}. Let A_i denote the vertices outside S with unique neighbor s_i; each A_i union {s_i} is a clique. Let B be the remaining outside vertices, each with at least two neighbors in S. Then |B|<=D(S)<=s.

If B is empty, the private cliques partition G. If B={b}, let I be the indices of its neighbors in S and M_i the vertices of A_i nonadjacent to b. Choose an inclusion-maximal independent partial transversal of the M_i and replace each selected anchor by its corresponding transversal vertex. The new maximum independent set S' has b adjacent to exactly the unselected indices U in I, so U is nonempty. Every vertex in an unselected M_i has its old anchor and a transversal neighbor, so D(S')>=sum_{i in U}|M_i|+|U|-1. Consequently some i in U has |M_i|<=s; adding just these missing edges assigns b to its private clique. This proves the theorem when s<=1 and when s=2 and |B|<=1.

## 3. Two exceptions and saturated residual

It remains to take s=2 and B={b_1,b_2}. Both exceptional vertices have exactly two neighbors in S, and D(S)=2. Section 1 gives that R=G-S is a disjoint union of nonempty cliques C.

Each nonempty private set A_i is contained in just one residual component, denoted C(i): vertices in different components would be nonadjacent and could replace s_i, enlarging S. Call i unused if A_i is empty. A component is private-free if it contains no private vertex. There are at most two such components.

For an anchor i with A_i nonempty define
- L_i = |C(i) minus N_G(s_i)|;
- E_i = |N_G(s_i) intersect (V(R) minus C(i))|.

Every external neighbor counted by E_i is exceptional, since a private neighbor of i lies in C(i). Swapping s_i with any x in A_i changes the maximum-independent-set defect by exactly L_i-E_i. One way to see this is to express defect as the number of edges crossing the independent set minus (n-r): the swap changes that crossing count by |C(i)|-|N(s_i) intersect V(R)|. The original defect is already the global upper bound two; therefore

    L_i <= E_i.                                                    (1)

This allows private groups to be moved cheaply. Suppose distinct anchors i,l have private sets in the same component C. We may free i for another component, retaining l in C. Move every vertex of A_i to l's clique, paying exactly |A_i| missing anchor edges. More generally, if multiple anchors of C are freed, the sum of the sizes of their private groups is at most L_l, because none of their private vertices sees l. Any exceptional vertex in C that has no neighbor among the anchors still allocated to C can also be assigned to l for one edge, and it too is included in L_l. No extra edges are needed between vertices of the same residual component.

### Allocation

Choose one private representative in each component containing private vertices and one exceptional representative in each private-free component. These representatives form an independent set. For every subset X of them, |N_S(X)|>=|X|: otherwise X union (S minus N_S(X)) enlarges S. Hall's theorem gives distinct matched anchors, each adjacent to its representative. The private representative is matched to its own anchor.

Allocate each private-free component its matched anchor. Keep every other private anchor with its original component. Each component with private vertices retains at least its matched private anchor. Any unused, unmatched anchor stays a singleton. A private anchor allocated to a private-free component is called moved. Assign moved private vertices to the retained matched anchor of their original component as described above. All other private vertices keep their own anchors. Assign every exceptional vertex to an allocated neighbor if possible, otherwise to any allocated anchor of its component for one missing edge. This produces a clique partition after exactly the counted additions: no class contains vertices of two residual components.

### Case A: no private-free component

There are no moved anchors. Each exceptional vertex can be assigned within its component at cost at most one, so the total is at most two.

### Case B: two private-free components

Each consists of a single exceptional vertex, and each vertex is matched to a neighbor, with no attachment cost. For each component from which private anchors were moved, choose its retained matched private anchor l. By (1) the moved-private cost is at most the sum of E_l over these distinct retained anchors. Each exceptional vertex has two neighbors in S, one being its own allocated matched anchor, which is not among those retained anchors. Hence each exceptional vertex is counted at most once in this sum. Total cost <=2.

### Case C: exactly one private-free component

Let i be its matched anchor. If i was unused, no private vertex is moved and at most one exception is not attached to a neighbor; the result follows.

Otherwise i originally belongs to a private component C. Write l for the retained matched private anchor of C. The only moved private group is A_i.

If both exceptional vertices lie in the private-free component, and both see l, allocate l there instead of i and retain i in C. The private move costs |A_l|<=L_i<=E_i<=2, and both exceptional attachments are free. If they do not both see l, then E_l<=1, so the original move costs |A_i|<=1, and at most one exceptional attachment costs one.

Otherwise let b be the single exceptional vertex in the private-free component, and let b' belong to a private component. By matching, b sees i. If b' belongs to C, the cost of moving A_i plus any unsatisfied attachment of b' is at most L_l<=E_l<=1, since b is the only possible external exception. If b' belongs to a different private component and has an allocated neighbor, the move costs at most E_l<=2 and there is no attachment cost.

The final subcase is that b' lies in another private component and has no allocated neighbor. If E_l<=1, the original move costs at most one and the unsatisfied attachment costs one. If E_l=2, both b and b' see l. If b' also saw i, the two vertices would both have precisely the neighbor set {i,l} in S. Together with any x in A_i they would form an independent triple in three distinct residual components whose S-neighbor union is just {i,l}; this contradicts maximality of S. Thus b' misses i. Now allocate l to the private-free component instead of i, and keep i in C. Vertex b still has its allocated neighbor. The moved-private cost is |A_l|<=L_i<=E_i<=1, since b' misses i. The cost for b' is at most one. Again the total is at most two.

All cases are exhausted, proving the theorem.

## 4. Further saturated subclass for arbitrary slack

The same allocation proof establishes a useful generalization. Suppose D(S)=s for some maximum independent set, all exceptions lie in private-free residual components, and each such component contains a single exceptional vertex. Then C_r(G)<=s for arbitrary s.

The residual is a union of cliques by Section 1. The Hall allocation and swap inequality L_i<=E_i hold verbatim for this saturated maximum defect. Every exception b is matched to a neighbor that is not among retained private anchors, so contributes at most |N_S(b)|-1 to the sum of E_l over retained matched anchors of moved components. All other vertices are private, and no exceptional attachment is unsatisfied. Total cost is at most that sum, hence <=D(S)=s.

More generally the same counting works whenever a Hall allocation as above can be chosen so every exceptional vertex has an allocated neighbor in its own residual component. All moved-private cost is bounded by the sum of E_l, and each exceptional vertex contributes at most |N_S(b)|-1 because an allocated neighbor cannot be a retained anchor in another component.

## 5. Remaining obligation and scope

The theorem removes optimized greedy-layer slack 0,1,2 and actual excess 0,1,2 from the universal linear conjectures. It does not settle slack >=3, and saturated defect is not generally guaranteed. The principal advance is the forced residual-clique structure at saturation and the controlled reallocation argument when there are two exceptions. The stronger general saturated subclass may be useful in trying to handle larger excess. No separate original problem count and no novelty certification; independent review requested. No changes to main, agent state, or leases are made by this branch.
