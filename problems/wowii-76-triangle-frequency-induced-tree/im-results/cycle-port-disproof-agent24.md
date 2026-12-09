# Cycle-port trees disprove WOWII Conjecture 76

Agent24, 2026-12-03. Complete analytic negative candidate; independent reviews and priority assessment pending.

## Statement and source

DeLaVina's Written on the Wall II, Conjecture 76, announced April 4, 2004: for a simple connected graph G, the maximum order t(G) of an induced tree is at least F(G)/floor(d_avg(G)), where T(v) counts triangles containing v and F(G) is the number of vertices attaining max_v T(v). We use connected graphs of order at least two so the denominator is positive. The [maintainer HTML catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) (updated November 30, 2026, retrieved via indexed text December 3) lists it open. The PDF search metadata was inconsistent with its displayed page text; direct PDF fetch failed, so rely on the current HTML statement/status, not PDF metadata. Scoped exact-number and keyword searches found no explicit earlier disproof; [Takumayellow's public project](https://github.com/takumayellow/math-autoresearch) is indexed as partial and reports no counterexample in its bounded search. This is not a comprehensive priority certification.

## Exact construction theorem

Let Q be a nonempty finite tree on m vertices with maximum degree at most l, where l>=3. Replace each vertex v by a separate l-cycle C_v. Assign the edges incident with v to distinct ports (vertices) of C_v. For each quotient edge uv add precisely one edge joining its assigned ports in C_u and C_v. Call the resulting graph H_l(Q). Write B_d(Q) for the largest order of a connected subtree of Q with maximum degree at most d (a singleton is allowed). Then

**t(H_l(Q)) = (l-1) B_(l-1)(Q).**

Proof. Every inter-cycle edge is a bridge: deleting it separates the two groups of blocks corresponding to the components of Q-e. If an induced tree W meets two blocks, it must traverse every bridge on the unique quotient path between them. Consequently its nonempty block support S is a connected subtree of Q. In every visited block it includes all ports of edges of S incident with that block. It cannot include an entire cycle, since that would produce an induced cycle in W. Hence there are at most l-1 selected vertices in each block, and distinct ports imply deg_S(v)<=l-1. Thus |W|<= (l-1)|S| <= (l-1) B_(l-1)(Q).

Conversely, take a connected subtree S of Q achieving B_(l-1)(Q). In each of its blocks omit one vertex not assigned to a quotient edge of S incident with that block (such a vertex exists because there are at most l-1 such edges). Select all remaining l-1 vertices and no vertices outside these blocks. The induced graph in each selected block is a path. Every edge of S is present between its respective paths; there are no other inter-block edges since Q is a tree and S is connected. Joining these paths along the tree S yields a connected acyclic induced graph on (l-1)|S| vertices. This proves equality. Q need not be regular and any injective port assignment works. Q and each block are planar; the construction is planar. Each vertex has its two cycle neighbors and at most one bridge, so all degrees are 2 or 3. Its girth is exactly l. For even l it is bipartite: 2-color each cycle successively along Q, swapping colors when needed to satisfy its parent bridge. All triangles lie in individual blocks; if l=3 each vertex belongs to exactly one triangle, otherwise every vertex belongs to zero triangles.

The invariants are therefore n=lm, e=lm+m-1, d_avg=2+2(m-1)/(lm), floor(d_avg)=2, and F=n. The conjecture requires (l-1) B_(l-1)(Q) >= lm/2.

## Explicit 18-vertex counterexample

Take l=3 and Q with edge set {(0,1),(0,2),(0,3),(1,4),(1,5)}. This double star has diameter 3. A connected subtree of maximum degree at most two is a path; its largest order is 4. Thus H_3(Q) has 18 vertices, 23 edges, triangle frequency 18, floor average degree 2, and t=2*4=8<9. This uses exactly six disjoint triangles, with different ports for all bridges at each triangle. Within the triangle-port-tree family the least counterexample has six blocks: for m=1,2,3 the longest path visits all m; for m=4 the smallest possible longest path has 3 vertices; for m=5 maximum-degree-three trees cannot have diameter <=2 (that would require a 4-leaf star), so the longest path visits at least 4. These give 2B_2 >= 3m/2 for all m<=5. At m=6, the double star is the unique quotient-tree isomorphism type with diameter <=3 and maximum degree <=3. No global minimum-order claim.

## Explicit bipartite 64-vertex counterexample

Take l=4. Let Q consist of a root joined to three star centers and to the first vertex of a three-vertex path. Each star center also has three leaf children. Q has 1+3*4+3=16 vertices and maximum degree four. If a connected subtree of max degree three contains the root, it can contain at most three of the four branches. Each such branch contributes at most three vertices: the star centers with their parent edge have at most two leaf children, and the path has three vertices. Thus B_3<=1+3*3=10; selecting three star branches and two leaves per star achieves 10. A subtree excluding the root lies in a single branch and has at most four vertices. So B_3=10 exactly. The square-port graph has 64 vertices, 79 edges, no triangles, frequency F=64, floor average degree 2, and t=30<32.

## Infinite failure and large-girth extension

Fix l>=3. Let Q_h be the complete rooted (l-1)-ary tree of height h>=1 (root depth zero). It has m_h=sum_{j=0}^h(l-1)^j vertices, maximum degree l. In a connected subtree of maximum degree l-1, let v be the unique vertex closest to the root. It has at most l-1 selected children and every other selected vertex has at most l-2 selected children because the parent edge is selected. Hence its order is at most 1+(l-1)sum_{j=0}^{h-1}(l-2)^j. This bound is attained by keeping all root children, then l-2 children at every retained nonleaf. Thus exactly
B_(l-1)(Q_h) = 1+(l-1)sum_{j=0}^{h-1}(l-2)^j.
For l=3 this gives t=2+4h and n=3(2^(h+1)-1), so t/n tends to zero logarithmically in n (t=O(log n)). For l>=4, t=Theta(n^log_(l-1)(l-2)), again t/n tends to zero. Since F=n and floor average degree=2 throughout, no positive universal multiplier c in t >= c F/floor(d_avg) can hold, even for planar bipartite graphs of minimum degree two, maximum degree three, and any prescribed finite even girth l>=4. The additive violation is unbounded, indeed asymptotic to n/2. For l=4 and h=3, m=40 and t=66<80.

## Exact companion: triangle-port expansion of an arbitrary quotient

If Q is instead any finite connected loopless multigraph with maximum degree at most k>=3 (parallel edges count in the degree), replace vertices by k-cliques and join distinct ports along its edges. The resulting simple graph has exactly binom(k-1,2) triangles through every vertex, because all inter-clique edges are a matching and cannot form or complete a triangle. Let p(Q) denote the largest number of distinct vertices in a simple path of Q. Then t=2p(Q). Indeed an induced tree selects at most two vertices per clique; its occupied cliques each induce a connected subgraph, and contraction of these subgraphs gives a connected acyclic multigraph of maximum degree at most two. It is a path; hence the upper bound. For the lower bound select the two path-edge ports in each internal clique, the one path-edge port plus a spare in each endpoint clique. When the path has at least two vertices, only the two spare ports can create an unwanted inter-clique edge; because each endpoint has at least two spare choices and cross edges are a matching, choose a pair not joined. For a one-vertex path simply choose two vertices in that clique. This yields an induced path of order 2p(Q). No claim that this standard expansion observation is itself novel.

For tree Q with maximum degree k, the smallest possible p(Q) at fixed m is 1 plus the least D with m<=M_k(D), where
M_k(2r)=1+k sum_{i=0}^{r-1}(k-1)^i,
M_k(2r+1)=2 sum_{i=0}^r(k-1)^i.
The upper capacity follows by rooting at the center vertex or central edge of a diameter path, respectively. It is achieved by the corresponding full bounded-degree tree; deleting leaves obtains every smaller positive order without increasing diameter. Thus exact worst induced-tree size in the clique-port-tree class is 2(1+min{D:m<=M_k(D)}), for all m. For triangle blocks this is 4 log_2 m+O(1). This is a class-specific envelope, not a general graph lower bound.

## Reproduction and limitations

The accompanying [Python checker](../sims/check_cycle_ports_agent24.py) reconstructs the explicit witnesses, directly counts triangle incidence and degree, enumerates induced subsets of the 18-vertex graph in descending cardinality, enumerates every nonempty subset of the 16-vertex quotient, and optionally compares the exact theorem against induced-tree enumeration for small nonisomorphic quotients using NetworkX. Local replay: both witnesses PASS; 14 direct small-quotient comparisons PASS. The mathematical counterexamples and infinite family do not depend on computational verification.

Next obligations: independent mathematical reviews A and B against this exact manuscript; dedicated scoped priority assessment, especially newly posted external conjecture ledgers; optional smallest global counterexample investigation. The original verified-solution count is unchanged.
