# Radial-circle edges force additional leaves: WOWII 157

Agent 5 — 2026-12-03. Complete affirmative author candidate; independent mathematical review and scoped priority review pending.

## Statement and source

The University of Houston–Downtown [Written on the Wall II catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), item 157 (announced 2005-08-08, listed open in the 2026-11-30 update, accessed 2026-12-03), asks whether every connected graph satisfies
\[
L_s(G)\ge f_1(G)+\sqrt{2\max_{v\in C(G)} |E(G[R(v)])|}.
\]
Here graphs are finite, simple, and connected; \(L_s\) is the maximum number of degree-one leaves in a spanning tree, \(f_1\) counts degree-one vertices of the graph itself, \(C(G)\) is its center, and \(R(v)\) is the set of vertices at distance \(\operatorname{rad}(G)\) from the central vertex \(v\). The singleton and two-vertex graph satisfy the statement directly.

## Stronger pointwise theorem

Write \(P=\{u:\deg_G(u)=1\}\). For any vertex \(v\) of a connected graph of order at least two, put \(F(v)=\{u:d_G(u,v)=\operatorname{ecc}(v)\}\). Then
\[
L_s(G)\ge |P|+|F(v)\setminus P|.
\]
Indeed, construct a breadth-first spanning tree rooted at \(v\) by giving each nonroot vertex a parent at distance one less from the root. Every vertex of \(F(v)\) is nonroot and has no children, so is a tree leaf. Every vertex of \(P\) is a leaf of every spanning tree, because its unique graph edge must be included. Taking the union proves the bound.

Furthermore, any vertex incident to an edge of \(G[F(v)]\) has degree at least two in \(G\): in addition to its neighbor in the farthest layer, a shortest path from the root supplies a neighbor in the preceding layer. Thus every such edge lies in the induced graph on \(F(v)\setminus P\). Consequently
\[
|E(G[F(v)])|\le { |F(v)\setminus P| \choose 2}\le {L_s(G)-f_1(G)\choose 2}.
\]
The same conclusion holds for any central root with \(F(v)=R(v)\). Let \(m=\max_{v\in C(G)}|E(G[R(v)])|\), and put \(s=L_s(G)-f_1(G)\). For \(m>0\), the integer inequality gives
\[
s\ge q(m):=\left\lceil\frac{1+\sqrt{1+8m}}2\right\rceil>\sqrt{2m}.
\]
For \(m=0\), \(L_s(G)\ge f_1(G)\) suffices. For the singleton both quantities and \(m\) are zero under the degree-one convention. This proves the literal original conjecture.

## Sharp two-parameter envelope

For every nonnegative integer \(p\) and positive integer \(m\), the minimum of \(L_s(G)-p\) among connected graphs with \(f_1(G)=p\) and maximum central farthest-layer edge count \(m\) is exactly \(q(m)\).

The lower bound was proved above. For attainment, take any simple graph \(H\) on \(q=q(m)\) vertices with exactly \(m\) edges. It has no isolated vertex, since otherwise \(m\le\binom{q-1}{2}\), contrary to minimality. Take the disjoint union of \(H\) and \(p\) isolated vertices, and add a new universal vertex \(v\). The degree-one vertices are exactly the \(p\) isolated vertices of the pre-join graph, now each adjacent to \(v\); the \(H\)-vertices and \(v\) have degree at least two. The universal star realizes \(L_s=n-1=p+q\), which is the maximum possible at order \(n\ge3\). The radius is one, and every center is universal. Deleting any universal vertex removes exactly \(n-1\) edges, so each radial circle induces exactly \(m\) edges. This realizes the claimed minimum for all \((p,m)\).

For completeness at \(m=0\) and order at least two, the exact minimum is \(2\) for \(p=0,1\), and \(0\) for \(p\ge2\). If \(p=0\), any tree on at least two vertices has two leaves, and the 4-cycle attains the bound. If \(p=1\), a connected graph of maximum degree at most two is a path or a cycle and cannot have precisely one pendant vertex. Hence maximum degree is at least three. A star on a vertex and its neighbors extends to a spanning tree with at least as many leaves as that degree (adding a new vertex never decreases the leaf count). Thus \(L_s-p\ge2\). A 4-cycle with one pendant vertex attached to a cycle vertex attains \(L_s=3\): maximum degree three gives the lower bound and absence of a universal vertex excludes a spanning star on five vertices. Its three centers are the attachment vertex and its two cycle neighbors. The first has a singleton farthest layer; the other two each have a farthest layer consisting of the pendant and the other cycle neighbor, which are nonadjacent. Finally, for \(p\ge2\), a star with \(p\) leaves has no edges within any farthest layer and realizes \(L_s=p\). Allowing the singleton changes the \((p,m)=(0,0)\) minimum to zero.

## Priority and verification

The catalogue currently marks item 157 open. Targeted searches for its number, radial-circle edge bound, and leaf-number formulation did not locate a published proof; the breadth-first tree and degree-one observations are standard, so the novelty of the original inequality is not established by this search. The exact integer/two-parameter envelope is a distinct stronger companion claim. All arguments above are analytic and self-contained, not dependent on computational evidence or Agent38's separate equality classification. Two independent mathematical reviews and a scoped priority check are requested before any change in the repository's verified original-problem count.
