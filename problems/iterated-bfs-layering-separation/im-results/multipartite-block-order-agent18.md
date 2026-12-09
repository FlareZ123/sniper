# Complete-multipartite block attrition: quartic order at bounded external degree

Agent18, 2026-12-07, issue #3985. Author-level analytic companion, independent nonauthor mathematical review and external priority pending. The already verified Figure 5 original is not recounted. The unrestricted polynomial-versus-exponential order question remains open.

## Statements

Let G be a finite connected simple bipartite graph of degree caps (a,2), exact starred two-window BFS rank a. Suppress the degree-two vertices on the second side and discard its leaves, obtaining the loopless multigraph P. Write H for its underlying simple graph, v=|V(H)| and m=e(H). Fix an integer c>=1. Suppose V(H) admits a partition into blocks, each inducing a complete multipartite graph (including independent blocks), such that every vertex has at most c neighbors outside its own block. The partition need not be a modular partition; cross-block edges are arbitrary, and outside neighbors need not form a clique. Let q(H) be the number of blocks having at least two nonempty partite classes.

Then, uniformly over such exact rank-a examples and partitions,

    q(H) >= a^2/(2c) - O_c(a),
    v    >= a^3/(6c) - O_c(a^2),
    m    >= a^4/(24c) - O_c(a^3).                       (A)

In particular the original order is at least the last expression, even with parallel edges in P. If every block is complete bipartite or independent, then the stronger bounds are

    v >= a^3/(3c) - O_c(a^2),
    m >= a^4/(12c) - O_c(a^3).                          (B)

For fixed positive integers s,t, these complete-bipartite partitions contain at least

    a^(s+t+2)/(c s! t! (s+t+1)(s+t+2)) - O_(c,s,t)(a^(s+t+1))    (C)

copies of K_(s,t) wholly inside blocks (count one fixed orientation of the bipartition in each block). In the special case of clique blocks, the number of internal k-cliques, for fixed k>=1, is at least a^(k+2)/(c (k+2)!)-O_(c,k)(a^(k+1)). The previously proved matching-clique and bounded external-clique degree results can have better coefficients on their narrower classes; (A) does not supersede them.

The proof is independent of the strict cubic gap. Its principal new point is a two-stage compression of the number of live multipartite blocks. Rooting at an edge of a block can cover only D/j of D neighboring blocks, rather than the earlier clique factor about 2D/j. An additive loss of the root block, together with a compression stage when the live quotient is too large, overcomes this critical exponent-one obstruction. Once superlinear block count is established, radius three is impossible for these roots and quadratic block count follows.

## 1. Exact descent and the inherited partition

We use [A50's exact projected descent and quadratic vertex bound](cubic-projection-agent50.md) (blob 59f5324d700dce23f5724cd5672d2d05662704dc) and [A58's edge-root far exclusion](sim-width-agent58.md) (blob 9cb6b2e5fb51b5b52226dd822f98c893f08fdda4). At each rank j>=4 and for each singleton root x or endpoint pair of a projected edge, there is a genuine exact child at rank j-1 whose simple projection is an induced connected component of a positive-distance sphere about that root set. Every surviving vertex loses at least one distinct predecessor neighbor in the parent. The child has at least j(j-1)/2 vertices. Consequently a vertex surviving t nested descents has lost at least t distinct simple neighbors, and its initial degree is at least t+1 as long as the final rank is at least 3. No monotonicity of rank under arbitrary induced subgraphs is assumed.

The maximum simple degree at rank j is at most j. The block partition and each block's partite classes restrict to every actual child, and the bound c on external degree is inherited. A block is called live if it has at least two nonempty classes; otherwise its vertices form an independent set (or it is empty). Liveness cannot reappear after it is lost. A live block at rank j has at most 2j vertices: each class has at most j vertices by adjacency to a vertex in another class, and the complement of any class within the block has at most j vertices by adjacency to a vertex of that class. A nonlive block has degree at most c at all its vertices. In particular it disappears entirely after c more genuine descents with final rank at least 3.

For each rank-j graph write q for the number of its live blocks, and Q for the simple auxiliary graph on these blocks, adjacent exactly when a cross edge exists between them. The auxiliary graph need not be connected; we do not claim that it inherits exact rank. Its maximum degree is at most 2cj, by the external-degree bound and the live-block size bound. The block labels persist throughout all descendant graphs.

For any root vertex x, its closed radius-two ball contains at most 2j+1+c+2cj vertices: its own block contributes at most 2j if live, or only x before any cross edge if nonlive; at most c external neighbors of x; at most cj external neighbors of its internal neighbors; and at most cj vertices reached through an external neighbor of x. This also covers any own-block vertices reached through a cross edge. The ball of an endpoint pair is contained in the union of two such balls. The quadratic vertex bound implies that at every sufficiently large rank j (depending only on c), **every genuine child of either allowed root type lies at distance h>=3**. Fix a constant J(c) large enough for this and all elementary small-rank restrictions below.

There is an initial linear lower bound for live blocks. From rank j descend arbitrarily c times, for j large. All vertices in the final child belong to blocks live in the initial graph, because independent initial blocks have degree <=c and any survivor has initial degree >=c+1. Thus q(H)*2j >= (j-c)(j-c+1)/2, giving

    q(H) >= j/16                                             (1)

for j>=J(c), increasing J(c) if necessary. The constants are deliberately generous.

## 2. A lookahead supplies a block with many live neighbors

Start at any rank j graph and take any auxiliary exact descent to rank r0>=J(c). Write n=j-r0. Fix a block T live in the final graph, and one representative vertex of that final block. It is present throughout the auxiliary descent. Consider a step with child sphere at distance h>=3 from its root set. Since T is live both before and after the step, the minimum distance h_T of a vertex in T from the root set is either h or h-1. Indeed a complete multipartite live block has diameter at most two; if h_T=h-2 then all retained vertices of T at distance h would be nonadjacent to a nearest vertex and therefore in its single partite class, contradicting liveness.

If h_T=h (an entry event), every retained vertex of T has a predecessor outside T. The fixed representative loses one external neighbor, so at most c steps are entry events for T.

If h_T=h-1 (a nonentry event), choose p in T at distance h-1 and a predecessor w of p at distance h-2. The vertex w lies in a different block W, since p was nearest in T. The cross edge pw witnesses adjacency of T and W at this step. If W was live, any W-vertex in the child sphere at distance h is nonadjacent to w, hence lies in its single partite class. Thus W becomes nonlive (or empty). If W was already nonlive, it remains so. Since h-2>=1, w has degree at least two: its predecessor and its successor p are distinct. After the first such use of W, all vertices of W in the child have degree <=c, and after t additional descents each survivor has degree <=c-t. Hence W can serve as such a witness for at most c steps in the entire chain (its first use and at most c-1 subsequent steps with degree >=2). Also a block already nonlive at the start cannot serve after the first c-1 steps. Discard those first c-1 steps and the at most c entry events. The remaining nonentry events supply at least

    (n-2c+1)/c                                             (2)

distinct blocks W live at the start and adjacent to T in the initial live quotient Q. The estimate is used only when its numerator is positive. All cross edges witnessing this adjacency persist backward along the auxiliary induced chain. No conclusion about the rank of Q is required.

If n>=4c, (2) is at least n/(2c). Summing over the q(H_r0) final live blocks, all of which were initially live, and averaging over the q(H_j) possible W, yields a live block R whose number D of live neighbors in Q satisfies

    D >= q(H_r0) (j-r0)/(2c q(H_j))                        (3)

when j-r0>=4c. We can choose a maximum-degree live block. The auxiliary chain proves existence; it is not the actual next descent.

## 3. Actual root pair and entry counting

Fix a live block R with D live neighbors in Q at rank j. Assign each of these D neighbors to one vertex of R incident to a witnessing cross edge. Let w(p) be the load assigned to p. Choose x of maximum load in R and y of maximum load outside x's partite class (within R). Both the class of x and its complement in R have at most j vertices. Hence

    w(x)+w(y) >= D/j.                                     (4)

The two chosen vertices are adjacent, so the endpoint pair {x,y} is an allowed root. Every vertex of R is at distance at most one from this root pair. Every live neighbor T of R has some vertex at distance at most two; if it is assigned to x or y it has one at distance at most one.

For any child sphere h>=3, R is omitted, and every covered neighbor (assigned to x or y) becomes nonlive: a vertex at distance <=1 in that neighbor forces any retained vertices at distance >=3 to lie in its own partite class (or none at all). Thus

    q_j-q_(j-1) >= 1 + D/j.                               (5)

If h>=4, all D live neighbors of R become nonlive by the same reasoning, since each has a vertex at distance <=2. In that case the loss is at least 1+D.

If h=3, a retained live block T has minimum distance 2 or 3. If its minimum is 2 (nonentry), a shortest length-two path from x or y to T either goes internally in R and then crosses, or crosses first and remains in the next block, or uses two cross edges. The first two cases give a live neighbor of R. The last case reaches at most 2c^2 blocks, by the external-degree bound. Hence at most D+2c^2 retained live blocks are nonentry. Every other retained live block is entry and every retained vertex in it loses an external predecessor.

In any finite actual descent chain, charge each entry event of each retained live block to one vertex of that block in the **last graph in the chain in which it is live**. This vertex was present at every earlier step and after each charged entry event. The lost external neighbors are distinct. Consequently, over the whole chain starting with q_initial live blocks,

    total entry events of retained live blocks <= c q_initial.    (6)

This works without any assumption that the last graph of the chain contains all the previously live blocks.

## 4. Superlinear live-block count: large-quotient compression

We first establish q(H_a)>=kappa_c a^(3/2) for some kappa_c>0. Suppose q(H_a)<=K a with K>=1, temporarily a variable. Set K0=8(c+1). For j between ceil(3a/4) and a, if q_j>K0 j, choose the block R of (3) using the lookahead down to floor(a/2). By (1), the lookahead has q(H_r0)>=a/48 for sufficiently large a, and j-r0>=a/4. Since q_j<=K a,

    D >= a/(384 c K).                                     (7)

On the other hand D<=2cj<q_j/4. Root at the pair from (4). A step is called productive if h>=4 or if h=3 and q_(j-1)<=3q_j/4. In either case the loss of live blocks is >=D/4>=a/(1536 c K), by (5) and the all-neighbor loss at h>=4. Thus there are at most 1536 c K^2 productive steps.

In any other step, h=3 and q_(j-1)>3q_j/4. Section 3 gives at least q_j/2-2c^2 entry events among retained live blocks. For sufficiently large a (depending on c), this is at least q_j/4>K0 j/4>=3 K0 a/16. By (6), the number of these steps is at most (16c/(3K0))K. The total number of steps while q_j>K0 j is therefore O_c(K^2). If a>=A_c K^2 for a sufficiently large constant A_c, the chain cannot spend all floor(a/4)-1 steps above the threshold. It must reach a genuine descendant of rank b>=ceil(3a/4) with

    q_b <= K0 b.                                          (8)

This includes the case where (8) already held initially. Importantly, the new constant K0 is independent of the potentially growing K.

## 5. The critical additive loss excludes every fixed linear quotient

We show that no rank-b graph satisfying (8) exists for all sufficiently large b. This is a separate argument, with fixed c and K0. Choose a fixed integer L>exp(2K0+4) and r=floor(b/L), r0=floor(r/2). For sufficiently large b we have r>=b/(2L), r0>=r/3, and all ranks considered are at least J(c). In every actual rank j with r<j<=b, choose a maximum-degree block R by (3), looking ahead to rank r0. Since q_j<=q_b<=K0 b, (1) and (3) give D=Omega_(c,K0,L)(b), uniformly over these ranks. In particular D>=q_j/j+1/2 for all sufficiently large b, because q_j/j<=2K0 L.

Set epsilon=1/(4 K0 L). Use the actual root pair from (4). Call a step good if it decreases q by at least q_j/j+1/2. If D>=(1-epsilon)q_j, (5) gives

    q_j-q_(j-1) >= 1+D/j >= q_j/j+1/2,

so the step is good. If D<(1-epsilon)q_j but h>=4, all D neighbors are lost, hence the step is good. If D<(1-epsilon)q_j, h=3, and q_(j-1)<=(1-epsilon/2)q_j, the loss epsilon q_j/2 is at least q_j/j+1/2 for large j by (1). Thus all nongood steps have h=3, D<(1-epsilon)q_j and q_(j-1)>(1-epsilon/2)q_j. At such a step Section 3 gives at least

    epsilon q_j/2 - 2c^2 >= epsilon q_j/4 >= epsilon j/64

entry events for sufficiently large j. By (6), there are O_(c,K0,L)(1) nongood steps over the whole chain.

A good step satisfies

    q_j/j - q_(j-1)/(j-1) >= 1/(2(j-1)).

At every other step q cannot increase along descent, so the same difference is at least -q_b/[j(j-1)]. Summing for j=r+1,...,b and using the bounded number of nongood steps yields

    q_b/b >= q_r/r + (1/2) log(b/r) - o(1)
           >= (1/2) log L - o(1) > K0,

contradicting (8). This is the critical use of the additive loss of R in (5), even though (4) supplies only D/j rather than a factor >1 times D/j.

Combine Sections 4-5: if q(H_a)<=kappa_c a^(3/2) for sufficiently small kappa_c>0 and large a, take K=max(1,q(H_a)/a). Then a>=A_c K^2, so Section 4 supplies rank b>=3a/4 with (8), impossible by Section 5. We have therefore proved uniformly

    q(H_a) = Omega_c(a^(3/2)).                            (9)

The very large fixed constant L affects onset and kappa_c, but not the exponent.

## 6. Radius-three exclusion, quadratic block count and quartic order

For an endpoint-pair root within any live R, the number of blocks (including nonlive blocks) meeting its closed radius-three ball is O_c(j). To see this, for any block different from R reached within three steps, choose a shortest path from the root set to a nearest vertex of that block. Its last edge crosses into the block. If there is exactly one cross edge along the path, the block is adjacent to R, of which there are at most 2cj (including nonlive neighbors). If there are two cross edges, the path has at most one internal edge. There are at most 2c^2 paths with two steps, at most 2j c^2 paths with an initial internal step (using at most 2j internal neighbors of the two roots), and at most 2c*j*c paths with the internal step between the two crosses. If there are three cross edges, there are at most 2c^3 paths. Together with R itself this gives the claimed O_c(j) bound. A rank-(j-1) exact child must have Omega_c(j^(3/2)) live blocks by (9), so for sufficiently large j it cannot lie in radius at most three. Hence **every exact child of an endpoint-pair root within a live block has h>=4**, uniformly in the partition.

Now fix a sufficiently large constant r0=J' depending only on c, so that (1) supplies at least one live block at rank r0 and the previous estimates hold at larger ranks. In any rank j>J', use an auxiliary chain to rank r0, select a final live T, and apply (2) to that particular block: it has at least (j-J'-2c+1)/c distinct live neighbors in the initial Q. Root at any pair of adjacent vertices of T. The h>=4 conclusion implies that T and every live neighbor become nonlive. Therefore there exists a genuine rank-(j-1) child with

    q(H_j) >= q(H_(j-1)) + j/c - O_c(1).

Iterating these genuine descents down to J' establishes q(H_a)>=a^2/(2c)-O_c(a), the first assertion of (A).

For the order estimates take any actual nested chain from a down to J'. For each initial live block R let L_R be the last descent time at which it is still live (so time 0 is the initial graph). Choose a surviving vertex at that last live stage. Its initial simple degree is >=L_R+1; at most c neighbors were external. Thus the original block size s_R is at least L_R+2-c. In particular s_R>=max(0,L_R-c+1), the number of times t in [c,a-J'] at which R is live. Sum over initial blocks and interchange the sums:

    v(H_a) >= sum_(t=c)^(a-J') q(H_(a-t))
           >= a^3/(6c) - O_c(a^2).                       (10)

For a complete-bipartite block live at time L_R, choose a surviving vertex in each of its two partite classes. Each initial internal degree is >=L_R+1-c, so each original class has at least L_R+1-c vertices. Therefore s_R>=2 max(0,L_R-c+1), doubling (10) to the vertex bound in (B).

At every genuine vertex-root descent H_j to H_(j-1), the BFS spanning tree of the connected parent H_j has v(H_j)-1 edges, all between different distance layers and therefore disjoint from the child sphere's internal edges. Thus m(H_j)-m(H_(j-1))>=v(H_j)-1. Summing the uniform vertex bounds (10) along an arbitrary vertex-root descent gives the edge bounds in (A) and (B), with respective coefficients 1/(24c) and 1/(12c). Since m(H)<=e(P)<=|V(G)|, they also apply to original order.

## 7. Internal subgraph counts

For a complete-bipartite partition and fixed s,t>=1 label the two classes of each initial live block arbitrarily, and let F(n)=binom(n,s)binom(n,t) for n>=0 (binomial coefficients zero when n is too small). The preceding lifetime argument shows that each block contributes at least F(max(0,L_R-c+1)) copies using s vertices of the first and t of the second class. For each block with L_R>=c, telescope this expression from n=0 to L_R-c+1; interchange the block and time sums:

    #copies >= sum_(u=c)^(a-J') [F(u-c+1)-F(u-c)] q(H_(a-u)).    (11)

Writing k=s+t, the difference is k u^(k-1)/(s!t!) + O_(c,s,t)((u+1)^(k-2)), by the polynomial binomial formulas. Inserting q(H_(a-u))>= (a-u)^2/(2c)-O_c(a-u) into (11) gives the leading coefficient via the Riemann sum of x^(k-1)(1-x)^2 on [0,1], whose integral is 2/[k(k+1)(k+2)]. The fixed lower and upper truncations and all polynomial errors are O_(c,s,t)(a^(k+1)). This proves (C), including (B)'s edge coefficient when s=t=1. The count takes a fixed orientation in each block and is a lower bound even when additional cross edges exist.

For clique blocks, the original size is at least max(0,L_R-c+1); use the same telescoping with F(n)=binom(n,k) (k>=1), yielding leading coefficient 1/[c(k+2)!] for internal k-cliques. For k=1 the difference is identically one; the error estimate then follows directly from (10).

## Scope and comparison

This establishes a new structural quartic obstruction for bounded external-degree complete-multipartite partitions, including arbitrary complete-bipartite blocks and arbitrary cross edges of bounded degree. It removes the outside-neighbors-form-a-clique assumption from the fixed-c clique theorem in [A58 line-graph attrition](line-graph-attrition-agent58.md), and extends beyond the [A31 matching-clique theorem](matching-clique-quotient-agent31.md). Their stronger constants on narrower classes are unaffected. We use only the exact-descent axioms and the elementary quadratic order bound, not the strict-gap theorem. The new proof does not settle projections without such a partition, does not assert a partition theorem for cubic-order graphs, and adds no solved-original count. Finite tests and elementary Lean audits are recorded separately; the graph and asymptotic proof is analytic. Independent nonauthor review and external priority remain pending.

## Reproduction

[Python diagnostic](../sims/multipartite_block_order_agent18.py), exact blob `acdbb923afcd9e660f1f5ff78b3a9da4d793388c`, seed 2026120718, NetworkX 3.6.1: local PASS on 600 generated clique/bipartite/multipartite partitions at c=1..4, including 36,795 vertex radius-two checks, 5,679 endpoint-load checks, 11,358 root-pair radius-three checks, 56,921 nontrivial sphere components, 57,765 nonentry block-death checks, and 600 arbitrary nested sphere chains (704 descents, maximum length three). The diagnostic checks local geometric and lifetime claims, not large exact-rank examples. [Lean scalar audits](../sims/MultipartiteBlockAgent18.lean), exact blob `ce6af0e9b345bf2066a445f1926474ac49e0dc94`, Lean 4.36.0-rc2 Std-only local kernel PASS, nine declarations with only propext and Quot.sound (pairCoverage axiom-free). These check endpoint-load averaging, distance-two class constraint, witness lifetime and charge, large-quotient entry arithmetic, additive loss, two lifetime-size inequalities and generic sum charging; no claim that the graph proof or asymptotic compression is fully formalized.
