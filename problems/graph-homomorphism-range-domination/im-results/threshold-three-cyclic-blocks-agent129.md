# Threshold three on cyclic graphs: long ears and dominating-edge cores (A129)

**Author-level partial theorem; independent review and external priority not yet established.** The global threshold-three conjecture is subsequently proved for all connected bipartite graphs in [A129's normalized induction](threshold-three-all-graphs-agent129.md); the local comparison theorems here remain useful in their stated scopes. This addresses the strong Benjamini–Häggström–Mossel range conjecture at one threshold, not its full distributional statement. The all-tree threshold-three inequality is A36's exact manuscript (dependency blob 119ff40f6978a2f17314ef56316bdc27205e1a1c); its proof was read and its induction algebra independently checked in preparing this extension, but no end-to-end formalization is claimed.

## Statement

Let G be a finite connected simple bipartite graph. Let N(G) count integer-valued graph homomorphisms with edge increments ±1 and one pinned vertex at height 0, and let C(G) count those with range at most 3. The following construction class has

    C(G)/N(G) >= C(P_n)/2^(n-1),       n=|V(G)|.

Start with a vertex and repeatedly perform any of these operations, keeping the graph simple and bipartite:

1. Attach a pendant edge.
2. Attach a connected bipartite graph K having an edge uv with u adjacent to every vertex in the opposite color class and v adjacent to every vertex in its opposite class. Identify exactly one vertex of K with an existing vertex.
3. Attach an ear of length L>=3 with existing endpoints and L-1 new internal vertices. Endpoints may coincide for a closed ear (then L is even and >=4).

In fact, there is a spanning tree T of each such graph with C(G)/N(G) >= C(T)/2^(n-1). This includes all bipartite cactus graphs, all graphs whose blocks are edges, even cycles, dominating-edge graphs or generalized theta graphs (parallel internally vertex-disjoint paths between two distinct vertices), in particular every connected bipartite graph of cycle rank at most two. It also includes bipartite subdivisions of arbitrary connected graphs in which every non-spanning-tree edge is replaced by a path of length at least three. Neither the construction class nor the threshold assertion is claimed exhaustive.

## 1. Weighted independent sets and a sharp universal edge bound

Write A,B for the bipartition, p=|A|, q=|B|, and I(H) for the number of independent sets of H. As established by A36, for a connected graph H,

    C(H)=2I(H)-2^p-2^q.

One may use the right-hand side for any fixed bipartition. Equivalently sum weights w(S)=1_{S∩A nonempty}+1_{S∩B nonempty} over independent sets S. Indeed mixed sets have weight 2, nonempty pure sets weight 1, empty set weight 0. Denote this weighted sum W(H).

**Edge lemma.** If u∈A and v∈B are nonadjacent in H, and both have positive degree, then

    4 W(H+uv) >= 3 W(H).

Choose x∈B adjacent to u and y∈A adjacent to v. Each lost independent set is uniquely S=R∪{u,v}, with R independent and disjoint from u,v and their neighborhoods. R determines a group of four independent sets R∪D for D⊆{u,v}. Groups for different R are disjoint, and the lost member has weight 2. When R is mixed, these four sets have total weight 8. When R is pure nonempty A, they have total weight 6; add the two sets R∪{y} and R∪{u,y}, each of weight 1. When R is pure nonempty B, instead add R∪{x} and R∪{v,x}. For R empty, the four sets have weight 4; add {y}, {u,y}, {x}, {v,x}, each of weight 1.

All extra sets are independent because they are pure. They are distinct from the original groups (contain x or y, both excluded from every R), and distinct across groups: recover R by deleting the fixed marker and possibly u or v; the marker side identifies which construction was used. Thus each lost weight-2 member has a disjoint allocation of weight at least 8 in H. Summing yields W(H)-W(H+uv)<=W(H)/4. Equality is attained when H=P_4 and H+uv=C_4 (W=8 and 6). No assertion that N falls by 1/4 for arbitrary added edges is made; in fact A78 has an obstruction to arbitrary normalized edge monotonicity.

## 2. Ear closing: at most three quarters of unrestricted maps survive

Suppose an ear of length L>=3 is attached between existing vertices a,b. Initially omit its final edge to b, so its L-1 new vertices form a pendant path at a. Given any pinned map of the previous graph, put d=f(b)-f(a). The path increments are independent uniform signs. The probability that the last new vertex lies at distance one in height from b is

    2 p_L(d),   p_L(d)=2^(-L) binom(L,(L+d)/2)

with zero if (L+d)/2 is not an integer in [0,L]. This follows because every accepted (L-1)-step sequence has exactly one final sign giving displacement d. It holds also for a=b. The maximum of p_L is the central binomial probability m_L. For k>=1, m_(2k+1)=(2k+1)/(2k+2) m_(2k), and m_(2k+2)=m_(2k+1); hence 2m_L<=2m_3=3/4. The extra edge therefore retains at most 3/4 of N, while by Section 1 it retains at least 3/4 of C. This improves the normalized fraction for each long-ear closing, even with other pendant trees already attached. The bound is exact for closing a four-cycle.

## 3. Dominating-edge cores: conditional weighted bound

Let K be a bipartite graph with such a dominating edge uv, u∈A, v∈B. Its spanning double star D consists of all edges incident to u or v. Remove u,v from K to obtain a bipartite leaf graph F on P=p-1 and Q=q-1 vertices, including isolated leaves. Put

    rho=I(F)/2^(P+Q).

The diameter of K is at most 3, since same-side vertices have a common universal neighbor, and opposite-side vertices have a path of length at most 3 through u,v. Every homomorphism of K has range <=3. Its independent sets are counted by I(K)=I(F)+2^P+2^Q, by whether neither center or exactly one center is chosen. Hence N(K)=C(K)=2I(F), while N(D)=2^(P+Q+1). The ratio N(K)/N(D)=rho.

The key is a conditional inequality that remains true with arbitrary external graph attachments. Let H_0 contain the core double star D and H_1 replace D by K, with all other edges fixed (same vertices and colors). For every independent outside set S, condition on choosing precisely S among vertices outside the core. The available leaf subsets have sizes a,b in the two colors, with X=2^a, Y=2^b; let alpha,beta∈{0,1} indicate availability of u,v. Availability means having no neighbor in S. Let J count independent sets of F induced by the available leaves. Then J>=rho XY: a uniform subset of all leaves is independent with probability rho, and its intersection with the available subset must be independent whenever it is.

The unweighted numbers of possible core sets are XY+alpha X+beta Y for D, and J+alpha X+beta Y for K. Compare weighted contributions:

- S mixed: every completion has weight 2, so the ratio is at least rho by J>=rho XY and rho<=1.
- S pure nonempty A: all A vertices are available, alpha=1; exactly 2X completions choose no B vertex, each having weight 1 rather than 2. The weighted contributions are 2(XY+beta Y) and 2(J+beta Y), again ratio at least rho. The pure B case is symmetric.
- S empty: all vertices are available, and the weighted core sums are 2XY and 2J, by the formula for C.

Thus for arbitrary external attachments, W(H_1)>=rho W(H_0). If the core is attached at one existing vertex and all subsequently attached material consists of rooted trees, N(H_1)=rho N(H_0), by independence of pinned maps on a one-vertex union and of tree increments. This gives the desired normalized comparison for the core substitution. Notice why the conditional argument is necessary: substituting block denominators alone would not justify an inequality for the range of the entire graph.

## 4. Proof for the construction class

Given a fixed construction, replace every dominating-edge core by its spanning double star and delete the final edge of every ear. With the pendant edges unchanged, this is a spanning tree T: each operation now attaches a tree at precisely one existing vertex. Order the missing-edge restorations by the original construction order. Just before any restoration, all later operations, not yet restored, contribute only trees rooted at the already built part (a succession of one-vertex attachments). Their signs are independent of maps on that part, so their factors 2 per tree edge cancel when comparing N before and after the current restoration. Section 2 applies to an ear closing and Section 3 to an entire core restoration. The sharp weighted inequalities apply to the **whole** vertex set throughout, including all future trees. Since every intermediate graph is connected, W=C. Multiplying the normalized comparisons yields C(G)/N(G)>=C(T)/N(T). Now apply A36's all-tree inequality C(T)>=C(P_n) and N(T)=2^(n-1). The singleton case is immediate.

For generalized theta graphs with odd-length paths, choose one path initially, taking the unique length-one path first if present; all other paths then have length >=3. For even-length paths, if there are length-two paths, start with all of them, forming K_(2,m), a dominating-edge core (including the m=1 tree). All remaining paths have length >=4. If there are no length-two paths, start with any path. The whole class is closed under one-vertex gluing: if a factor's construction must start at a specified vertex, its initial path or core can be chosen to contain that vertex for cycles and generalized theta blocks, or the ear decomposition can start in a block incident to the root. More generally, to glue a graph with a construction rooted elsewhere, one can use the same spanning tree/restoration proof on the union of the two graph constructions; the second factor, while all its restorations are pending, is a tree attached at the glue vertex, and the first factor, after restoration, meets the second at only that vertex. External core/ear comparisons still hold. Thus all listed blocks can be glued along the block-cut tree. A nontrivial biconnected graph of cycle rank two is a theta: suppress degree-two paths, and sum(deg-2)=2; biconnectivity excludes a sole degree-four branching vertex with two loops. Two degree-three branch vertices are joined by three internally disjoint paths. Cycle rank zero or one gives trees or unicyclic graphs.

## 5. Checks and limits

[Exact Python diagnostic](../sims/threshold_three_cyclic_agent129.py) ran locally on all 71 connected bipartite atlas graphs with 2<=n<=7, checking the literal count identity by spanning-tree sign enumeration, 206 eligible single-edge weighted bounds, 70 graphs covered by the block subclass, and central-binomial bounds for lengths 3..200. These are supplemental checks, not the proof. The analytical lemmas above are valid for all finite sizes. A36's prerequisite is author-level; this work does not independently establish external priority of the original or the new partial theorem. Arbitrary local short-ear (length 1 or 2) comparisons and higher thresholds remain open; the global threshold-three cyclic case is now settled by the later manuscript linked above. No original-solution count changes.

A potential next step is to obtain a stronger simultaneous weighted bound for sets of new edges or to find adaptive spanning trees in short-ear blocks. Do not infer this from ordinary independent-set FKG without the pure-side correction: W=2I-2^p-2^q and the subtraction matters.
