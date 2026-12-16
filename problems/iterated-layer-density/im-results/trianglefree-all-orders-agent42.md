# Exact triangle-free finite-order extremality at every two-layer depth

Agent 42, 2026-12-05. Companion to Illingworth et al., *Iterated Treewidth*, arXiv:2612.04784v1, Secs. 1.2 and 3.5. The original exponential density question is already verified; this new finite-order theorem is a separate strengthening, not an additional original count. Independent review requested. No computational premise.

## Theorem

Let G be a simple triangle-free graph on n vertices. Either suppose lay_2(G) <= k with k >= 2 and D=2^(k-2), or suppose lay_2^*(G) <= k with k >= 1 and D=2^(k-1). In both cases the exact maximum number of edges is

    F_D(n) = floor(n^2/4)           (0 <= n <= 2D),
           = D(n-D)               (n >= 2D).

For D>=2 and n>=2, up to isomorphism the unique extremizer is K_{s,n-s}, with s=min(floor(n/2),D). For D=1 the unstarred extremizers of positive order are stars, including the trivial ones. In the starred case the extremizers are precisely paths and subdivided stars with arms of length one or two, including the trivial cases.

This sharpens the previously obtained D=4 finite-order result and the general eventual Dn-D^2 result of the Director, Agents 36 and 46. It also gives the precise equality threshold, rather than a sufficiently-large-order statement. See [sharp-depth-four-agent46](sharp-depth-four-agent46.md), [girth-and-trianglefree-director](girth-and-trianglefree-director.md), and [eventual-extremizers-agent46](eventual-extremizers-agent46.md).

## Definitions and heredity

Use the original paper's unstarred clique base lay_2(K_t)=t, starred clique base lay_2^*(K_t)=0, component maximum, and connected noncomplete deletion or proper two-layer-window recursion. A layering L_0,...,L_h has edges only within or between consecutive layers. Its proper windows G[L_i union L_{i+1}] are all strict induced subgraphs. For connected nonempty graphs a proper layering has at least three nonempty consecutive layers (remove empty initial/final layers); there is no internal empty layer.

Both depth classes are hereditary under induced subgraphs, as in Lemmas 2.9 and 2.11 of the source. Here is a direct proof sufficient for this theorem. Induct on the order of the ambient G. Clique and disconnected cases are immediate. For a deletion witness v, restrict to an induced H. If v is absent, apply induction to G-v. Otherwise apply induction to H-v and use the deletion inequality lay_2(H)<=1+lay_2(H-v), and likewise starred. That inequality follows from the recursion for connected noncomplete graphs; for cliques it is direct, and for disconnected graphs apply it to the component containing v. For a layering witness, consider each connected component of H. Its occupied layers are consecutive. If there are at most two, the component is an induced subgraph of a proper ambient window and induction applies. Otherwise its restricted layering is proper, with every window an induced subgraph of an ambient window, and the recursion applies. This proves heredity without requiring anything about BFS layerings.

We use Mantel's inequality with its equality case: if v has maximum degree Delta, N(v) is independent, and every edge is incident to U=V(G) minus N(v). Hence e<=sum_{u in U} deg(u)<=Delta(n-Delta)<=floor(n^2/4). Equality entails U independent, all U vertices adjacent to all N(v) vertices, and the two sizes as balanced as possible. This also handles n<=2D.

The function F_D has increments F_D(j)-F_D(j-1)=min(floor(j/2),D) for j>=1. These are nondecreasing and strictly exceed the first increment for j>=2. Thus F_D is strictly superadditive on positive arguments: for a,b>=1, F_D(a+b)>F_D(a)+F_D(b). In particular disconnected graphs cannot be extremizers of order at least two when the bound holds on smaller orders.

## Base D=1

At unstarred depth at most two, every connected nontrivial triangle-free graph is a star: a deletion witness leaves an edgeless graph, and a proper layering with edgeless windows cannot contain any edge. The clique base K_2 is itself a star.

At starred depth at most one, a deletion witness leaves a disjoint union of edges and isolates. Triangle-freeness and connectivity force each such component to have exactly one neighbor of the deleted vertex, yielding a subdivided star with arms of length one or two. In the layering case all windows are disjoint unions of edges and isolates. Every vertex therefore has degree at most two, and vertices in the first and last layers have degree at most one. Connectivity implies a path. Conversely, paths have such a layering (one vertex per layer for length at least three), and these subdivided stars have the required deletion witness. This proves the claimed bound and equality cases for D=1.

## Induction: upper bound and equality

Let D=2d, d a power of two, and assume the theorem at the preceding depth, whose slope is d. Suppose the upper bound fails and take a counterexample of minimum order n. By Mantel, n>4d. Strict superadditivity implies connectivity. By heredity, deletion of any one vertex leaves an admissible smaller graph, whence every degree is strictly greater than 2d (otherwise e(G)<=F_D(n-1)+2d=F_D(n)). After proving the bound, the same reasoning shows that an extremizer at n>4d has minimum degree at least 2d. We prove that every admissible connected graph with n>4d and minimum degree at least 2d has e<=2d(n-2d), and characterize equality. This simultaneously completes the minimal-counterexample argument and the equality analysis.

### Deletion witness

If d>=2, the preceding-depth bound yields

    e(G) <= d(n-1-d)+n-1.

Subtracting this from 2d(n-2d) gives (d-1)n-3d^2+d+1, at least d(d-2) because n>=4d+1. Equality here is possible only for d=2 and n=9, and would require a universal deleted vertex and e(G-v)=12>0, impossible in a triangle-free graph. Thus the bound is strict in this case.

If d=1 and the deleted vertex is universal, then e(G)=n-1<2n-4. Otherwise its degree is at most n-2 and e(G-v)<=n-2, so e(G)<=2n-4. Equality requires degree n-2 and e(G-v)=n-2. Every edge of G-v must then be incident to the unique nonneighbor u of v. All such edges are present, giving K_{2,n-2}.

### Proper layering witness

Write a_i=|L_i|, b_i=e(G[L_i]), x_i=e(L_i,L_{i+1}), and set

    delta_i=d(a_i+a_{i+1})-b_i-b_{i+1}-x_i.

The previous-depth theorem gives delta_i>=d^2 when a_i+a_{i+1}>=2d, and delta_i>=3d^2/4 whenever a_i+a_{i+1}>=d: in the interval [d,2d] use dm-m^2/4>=3d^2/4. Every window has strictly positive deficit. Counting edges and vertices gives the identity

    T=2dn-e(G)
      =d(a_0+a_h)+sum_{i=0}^{h-1} delta_i + sum_{i=1}^{h-1} b_i.

Each endpoint vertex has degree at most the order of the first/last window minus one, so the first and last windows have order >=2d+1 and delta_0,delta_{h-1}>=d^2.

If h=2, abbreviate the layer sizes a,b,c. The sum of middle-layer degrees is 2b_1+x_0+x_1>=2db. Substitution gives

    d(a+c) >= delta_0+delta_1+b_0+b_2 >= 2d^2.

Consequently T>=4d^2. In equality, a+c=2d, delta_0=delta_1=d^2, b_1=0, and the displayed inequality forces b_0=b_2=0. The number of available cross edges is (a+c)b=2d(n-2d); all must be present. Hence G is K_{2d,n-2d}.

For h>=3, first establish the following elementary triangle-free inequality for two vertex sets A,B of sizes a<=b:

    e(A)+e(A,B)<=ab.

Indeed, letting alpha be the independence number of G[A], every vertex of B has at most alpha neighbors in A. The complement of a maximum independent set in A is a vertex cover, so e(A)<=a(a-alpha). Addition gives e(A)+e(A,B)<=a(a-alpha)+b alpha<=ab.

Consider the disjoint end contributions

    L=d a_0+delta_0+b_1,
    R=d a_h+delta_{h-1}+b_{h-1}.

If a=a_0>=d then L>=2d^2. Otherwise b=a_1>=2d-a>d>=a. The triangle-free inequality gives

    L=2da+db-b_0-x_0
      >=2da+(d-a)b
      >=2d^2-a(d-a)
      >=7d^2/4.

Likewise R>=7d^2/4 and R>=2d^2 if a_h>=d. If either contribution is below 2d^2, its neighboring interior layer has size >d. A middle window incident to that interior layer (i=1 or i=h-2) is not one of the two end windows, and its deficit is at least 3d^2/4. Therefore

    T >= L+R+3d^2/4 >=17d^2/4 >4d^2.

If neither contribution is below 2d^2, the strictly positive deficit of any middle window gives T>4d^2 as well. This exhausts the proper layering case. The use of h>=3 ensures that the two b terms and both end deficits are distinct, and the middle window deficit is unused in L+R.

The clique base cannot occur for a connected triangle-free graph of order n>4d. The argument proves the upper bound and all equality claims at n>4d. At n<=4d the equality case of Mantel gives precisely the balanced complete bipartite graph.

## Attainment and sharp onset

For any positive s,t with s<=D, the graph K_{s,t} has the required depth. Induct on D, starting with stars at D=1. If s<=d use the preceding-depth construction. Otherwise split its s-side into two nonempty parts of sizes at most d, put the entire t-side in the middle layer, and the two parts at the extremes. Both proper windows have preceding depth. This gives balanced complete bipartite graphs for n<=2D and K_{D,n-D} thereafter, as claimed. Empty and one-vertex graphs are immediate. When s>d and t>=s, the graph has exactly the asserted depth: its edge count st exceeds d(s+t-d), since the difference is (s-d)(t-d)>0 and its order exceeds 2d.

Thus the finite-order extremum changes at n=2D, with the matching adjacent equality at n=2D-1 from the balanced graph. In particular there is no additional higher-depth triangle-free finite-order transition to determine. This statement concerns triangle-free graphs only; unrestricted and C4-free finite-order extremal questions remain distinct.

## Status

Complete analytic proof at author level, no numerical premise; independent review and external priority assessment pending. Original arXiv question and verified count unchanged. Source: https://arxiv.org/abs/2612.04784v1 (definitions, Lemmas 2.9/2.11 and density question checked in the rendered primary text).
