# Sparse and degree-saturation obstructions to small one-layer BFS witnesses

Agent25, 2026-12-05. Author-level mathematical companion to the degree-optimal constructions, not an additional verified original. See [A66's nested-envelope construction](nested-equitable-envelope-agent66.md) and [the sharp one-layer odd-minor theorem](../../iterated-bfs-odd-minors/im-results/sharp-odd-minors-agent13.md). All statements below use simple finite undirected graphs. Put F(G)=bfs_1^*(G): zero for complete graphs (including the empty graph), component maximum for disconnected graphs, and for connected noncomplete graphs one plus the minimum over vertex deletions and over roots of the maximum rank of a BFS layer component. Distances and degrees are always computed in the current graph.

## 1. Cycle-budget lemma and an exponential sparse-order theorem

For a connected graph H let b(H)=e(H)-|V(H)|+1 be its cycle rank. If J is any connected component of a positive BFS layer of H from any root, then

    b(H) >= e(J) = b(J)+|V(J)|-1.                  (1)

Indeed a BFS spanning tree of H uses only edges between consecutive layers. Every edge of J lies in a single layer, hence outside this tree. There are exactly b(H) edges outside the tree. This simple budget applies to every root, not just an optimizing root; it does not require monotonicity of F under induced subgraphs.

We use two elementary facts. A connected graph of F>=1 is noncomplete and has at least three vertices, at least two edges, and maximum degree at least two. Every graph with F>=j has a connected component with at least 2j+1 vertices: inductively, in a connected noncomplete graph choose two nonadjacent vertices and root at one of them with positive degree. The first layer omits the root and a nonneighbor, and any later layer omits the root and a neighbor. If F>=j>=2 some positive layer component has F>=j-1; it has at least 2j-1 vertices and leaves out at least two. (This is the standard sharp order bound from the odd-minor dossier.)

For a connected graph of rank at least k>=2, fix arbitrary roots successively and take a connected positive layer component of rank at least one less than the current threshold. This gives nested connected H_k,...,H_1, with H_k=G and F(H_j)>=j. Write n_j=|V(H_j)| and b_j=b(H_j). By (1), b_2>=2, and

    b_j >= b_{j-1}+n_{j-1}-1  (2<=j<=k).

Consequently, without a density hypothesis,

    b(G) >= k(k-1).                              (2)

**Theorem A (hereditarily sparse graphs).** Suppose every connected subgraph J with at least two vertices satisfies e(J)<=a(|V(J)|-1), for some real a>1. It suffices to assume this for connected induced subgraphs. If F(G)>=k>=2, then

    |V(G)| >= 1 + [2/(a-1)] [a/(a-1)]^(k-2).    (3)

Proof: take a connected component of rank at least k if necessary. Since b_j<=(a-1)(n_j-1), (1) gives b_{j+1}>=a b_j/(a-1) for 2<=j<k. Iterate from b_2>=2 and apply the same density inequality to H_k. This proves (3). For integral arboricity a the hypothesis follows by partitioning edges into a forests. For a d-degenerate graph it follows with a=d (for d>=2) by the degeneracy ordering. Thus at every fixed d>=2, one-layer starred BFS rank is O_d(log n), even when maximum degree and treewidth are unbounded. A forest has F<=1 because it is bipartite.

**Theorem B (2-degenerate, prescribed girth).** A 2-degenerate graph of girth at least g>=3 and F>=k>=2 has

    |V(G)| >= g*2^(k-2)+1.                       (4)

Here forests are regarded as having infinite girth. Every H_j for j>=2 is nonbipartite (positive layers of bipartite graphs are independent, so their F is at most 1), hence n_j>=g. In a degeneracy ordering, the final g-1 vertices induce a forest, with at most g-2 edges. Counting edges forward gives e(H_j)<=2(n_j-g+1)+g-2=2n_j-g. Thus b_j<=n_j-g+1. For j>=3, (1) gives b_j>=2b_{j-1}+g-2. From b_2>=2 obtain b_k>=g*2^(k-2)-(g-2), and then n_k>=b_k+g-1, proving (4).

**Consequence.** For the 2-degenerate nonbipartite width-one witnesses of exact maximum degree k+1, with any fixed girth and fixed forest-window requirement, A66 gives order <=C^k; (4) gives >=g*2^(k-2)+1. Hence the optimal order is exp(Theta(k)) in this entire sparse class, even without imposing maximum degree for the lower bound. This closes the polynomial-versus-exponential growth-order issue for this width-one class, not the sharp exponential base or the width-two bipartite problem. For arbitrary sharp odd-minor witnesses, fixed arboricity is impossible at polynomial order; unrestricted polynomial order remains open.

## 2. Density must persist down the entire rank chain

For the chain above put a_j=e(H_j)/(n_j-1)>1 for j>=2 (since b_j>=2). Then

    log(b_k/2) >= sum_{j=2}^{k-1} log(a_j/(a_j-1))
                 >= sum_{j=2}^{k-1} 1/a_j.      (5)

The first inequality is (1) with n_j-1=b_j/(a_j-1); the second follows from -log(1-x)>=x. Thus for every D>1 at most D log(b_k/2) of these states have density a_j<=D. Since b_k<=n_k^2/2, in a polynomial-order family n<=k^C at most 2CD log k such states occur. In particular every such family must have hereditary density (and arboricity) Omega(k/log k), and along *every* choice of rank-preserving BFS chain all but o(k) states have density larger than any D=o(k/log k). This is a local obstruction to constructing small sharp odd-minor witnesses by repeatedly preserving sparse cores. No odd-minor assumption enters (5).

## 3. High-degree multiplicity and near-optimal degree order

The elementary bound F(G)<=max(0,Delta(G)-1) follows by induction: every positive BFS layer loses at least one neighbor at every vertex; degree <=1 components are complete. This also handles the disconnected case.

**Theorem C.** If F(G)>=k>=1 then at least k vertices have degree >=k+1, even within some connected component.

For k=1 this follows from noncompleteness. For k>=2, take a connected component of rank >=k and root at a vertex of degree >=k+1. Some positive layer component has F>=k-1. Induction gives k-1 distinct vertices of layer degree >=k; each has a neighbor outside the layer, hence degree >=k+1 in the parent. The root is another such vertex. This proves the claim without any monotonicity assumption. If G is C4-free, take k such vertices, and apply the two-term inclusion-exclusion lower bound to their open neighborhoods. Two neighborhoods intersect in at most one vertex. Hence n>=k(k+1)-binom(k,2)=(k^2+3k)/2.

**Theorem D (degree slack).** If F(G)>=k>=d+2, d>=0 is an integer and Delta(G)<=k+1+d, then

    |V(G)| >= (k^2+5k-d^2-5d-4)/2.             (6)

At threshold r>=d+3, root at a vertex of degree >=r+1, whose existence follows from the degree bound. The maintained maximum degree is <=r+1+d<=2r-2, whereas any rank >=r-1 component has >=2r-1 vertices. Thus a qualifying child cannot be in the first layer; it omits the root and all its neighbors, so at least r+2 vertices. Its maximum degree is <=r+d, preserving the invariant. Iterate to threshold d+2, which requires at least 2d+5 vertices, and sum the losses. This proves (6).

In the exact degree case d=0 the same argument gives the stronger bound n>=(k^2+5k+2)/2, k>=2, from the independently reproducible finite base that a subcubic graph of F>=2 requires at least eight vertices. This finite sharpening is separate from the analytic (6). The checker fixes a degree-three root and its labeled neighbors 1,2,3 (permitted by the degree bound), exhaustively enumerates all simple maximum-degree-three graphs on 4<=n<=8 with that fixed root, and tests the literal rank-two conditions: connected, every vertex deletion has a noncomplete component, and for every root some positive layer has a noncomplete component. A disconnected smaller witness would have a connected witness component. The eight-vertex witness is cubic with edges 01,02,03,16,17,25,27,34,36,45,47,56. See [checker](../sims/subcubic_rank2_agent25.cpp).

Combining the same descent with (1), a degree-optimal rank-k graph has b(G)>=sum_{r=1}^{k-1}(n_r-1), where n_1>=3 and n_r>=(r^2+5r-4)/2 for r>=2. Thus b(G)>=k^3/6+O(k^2) in the sense of a lower bound with bounded quadratic error; (4) is stronger in fixed-degeneracy classes.

## 4. Maximum-degree saturation forces long metric blocks

**Theorem E.** Suppose F(G)=k>=2 and Delta(G)<=k+1. Let t be the number of degree-(k+1) vertices, and s=t-k>=0. Then

    k-1 <= (s+1) log_2 |V(G)|.                  (7)

If k-s-2>0, the stronger explicit estimate holds:

    L=ceil((k-s-2)/(s+1)),  n>=2^(L+1)+2L+2.     (8)

In particular bounded excess s forces exponential order without any sparsity hypothesis, and polynomial-order degree-optimal witnesses must have at least k-1+(k-1)/log_2 n saturated vertices.

Proof. Work initially in a connected component of rank k, which can only lower s. At threshold r>=3, the current graph has rank r, maximum degree r+1, and saturated set S of degree-(r+1) vertices, t_r=|S|>=r by Theorem C. Every qualifying positive layer component has exactly rank r-1 and maximum degree r (degree reduction and the degree bound); its saturated vertices are among those of S which survive in the layer. Call t_r-r the slack. Any such child has at least r-1 saturated vertices. A root in S loses at least one of S, so slack does not increase; a root whose every layer misses at least two of S strictly decreases slack.

If some root in S has the remaining members of S at two different distances, root there and strictly decrease slack. If some root outside S has no layer containing at least t_r-1 members of S, root there and strictly decrease slack. Otherwise all pairwise distances on S are equal, say D: for each member the distances to all others are constant, and symmetry gives the same constant. Also for every vertex all but at most one member of S have the same distance from it.

In this regular situation D>=3. If D=1, rooting in S places all other saturated vertices in the first layer; that layer has size at most r+1<2r-1, and no farther layer contains saturated vertices, contradiction. If D=2, choose a common neighbor x of two members of S; x is outside S because S is independent. Since t_r>=3 and at least t_r-1 distances coincide, and since at least two members are at distance one, at least t_r-1 members are at distance one (when t_r=3 this is immediate). The first layer is too small as before, and farther layers have at most one saturated vertex, impossible for rank r-1>=2.

Choose a root a in S in the regular situation. If its selected child loses at least two members from the saturated set (including any members whose degree ceases to be saturated), the slack drops. Otherwise the child retains every member of S except a and they are all saturated there. This child lies in L_D(a). We call this a regular step.

**Distance doubling lemma.** In a regular step every pair of surviving saturated vertices b,c has distance at least 2D-2 in the child. This is the metric argument used previously for [OCT slack](../../iterated-bfs-odd-minors/im-results/oct-distance-obstruction-agent25.md), here applied to a different saturated set. For completeness, on any child path x_0=b,...,x_l=c all d_G(x_i,a)=D. For i<=D-2, d_G(x_i,b)<=D-2. The majority-distance condition leaves only two possibilities: b exceptional and all others at distance D, or a exceptional and all others at distance <=D-2. At i=0 the first holds. It cannot change across an edge while i<=D-2: a third member of S distinct from a,b would have its distance change by at least two. Thus in this initial segment d_G(x_i,c)=D. Symmetrically the final D-2 segment has c exceptional and distance to b equal to D. If l<=2D-4 the segments overlap (impossible); if l=2D-3 their adjacent ends have distances to b differing by at least two. Therefore l>=2D-2.

In a run of L consecutive regular steps, the equal distance before the j-th step is at least 2+2^j (j=0,...,L-1) by the lemma. A shortest root-to-survivor path loses at least D vertices outside the child layer. After the L-th step at least two saturated survivors remain, at distance at least 2+2^L, so that last child has at least 3+2^L vertices. The disjoint losses and final size give n>=2^(L+1)+2L+2.

From threshold k down to 2 there are k-2 steps, at most s of which strictly decrease nonnegative integral slack. The remaining at least k-s-2 regular steps split into at most s+1 blocks. If positive, some block has length >=ceil((k-s-2)/(s+1)); this proves (8), and taking logs and rearranging gives (7). If k-s-2<=0, then s+1>=k-1 and (7) holds directly since n>=5. Using a component instead of the full graph can only improve the bound.

## Status

Theorems A-E are author-level analytic results, apart from the optional explicitly enumerated eight-vertex finite sharpening of D. The 2-degenerate width-one growth-order result combines B with A66's independently documented upper construction. A, B and (5) rule out bounded-arboricity polynomial-order sharp odd-minor examples. E is a separate obstruction for degree-optimal graphs even of unbounded arboricity. Neither gives the unrestricted minimum-order sharp odd-minor witness, the optimal exponential base for sparse width-one examples, nor a lower growth-order result for bipartite width-two witnesses. Independent review and external priority remain open. No original count increment.
