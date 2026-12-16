# Pair-deletion regular-card obstruction at the h+4 boundary

**Status:** Analytic necessary condition for the unresolved degree-(k+2) boundary. Exhaustive small-graph regression passes for every labelled graph on five and six vertices. This is not a nonsaturation proof.

## Theorem — partner-cover classification

Let \(X\) be a finite simple graph on \(k+2\) vertices, where \(k\geq3\), and let \(0<\lambda<k-1\). Call an unordered pair \(\{u,w\}\) admissible when \(X-\{u,w\}\) is \(\lambda\)-regular. Suppose every vertex of \(X\) belongs to at least one admissible pair. Then the admissible-pair graph is not a star, and every vertex \(x\in V(X)\) satisfies
\[
\lambda\leq d_X(x)\leq\lambda+2.
\]

**Proof.** Let \(P\) be the graph on \(V(X)\) whose edges are the admissible pairs. The hypothesis says that \(P\) has no isolated vertices. For every edge \(uw\in E(P)\) and every \(x\notin\{u,w\}\), regularity of \(X-\{u,w\}\) gives
\[
d_X(x)-\mathbf1_{xu\in E(X)}-\mathbf1_{xw\in E(X)}=\lambda. \tag{1}
\]

Suppose \(P\) is a star with centre \(c\). Since \(P\) has no isolated vertices, every \(y\ne c\) is joined to \(c\) in \(P\). Fix \(z\ne c\). For every \(y\notin\{c,z\}\), apply (1) to the admissible pair \(cy\):
\[
\mathbf1_{zy\in E(X)}=d_X(z)-\lambda-\mathbf1_{zc\in E(X)}.
\]
The right-hand side is independent of \(y\). Thus each vertex of \(X-c\) is adjacent either to all other vertices of \(X-c\), or to none. Symmetry and the presence of at least three vertices in \(X-c\) imply that \(X-c\) is complete or empty. But \(X-\{c,y\}\) is then respectively complete or empty on \(k\) vertices, so its regular degree is \(k-1\) or \(0\), contradicting \(0<\lambda<k-1\). Hence \(P\) is not a star.

For any \(x\in V(X)\), if every edge of \(P\) were incident to \(x\), then the absence of isolated vertices would make \(P\) a star centred at \(x\). Since \(P\) is not a star, choose an admissible pair \(uw\) avoiding \(x\). Equation (1) now yields
\[
d_X(x)=\lambda+\mathbf1_{xu\in E(X)}+\mathbf1_{xw\in E(X)}
\in\{\lambda,\lambda+1,\lambda+2\}.
\]
This proves the claims. \(\square\)


## Corollary — exact constraints on the admissible-pair graph

For \(x\in V(X)\), put \(q_x=d_X(x)-\lambda\in\{0,1,2\}\). Equation (1) says that every admissible pair \(uw\) avoiding \(x\) has exactly \(q_x\) endpoints adjacent to \(x\). Thus:

- If \(q_x=0\), every vertex in \(N_X(x)\) has exactly one admissible partner, namely \(x\).
- If \(q_x=2\), every vertex outside \(N_X(x)\cup\{x\}\) has exactly one admissible partner, namely \(x\).
- If \(q_x=1\), the graph \(P-x\) is bipartite with bipartition \(N_X(x)\) and \(V(X)\setminus(N_X(x)\cup\{x\})\).

In particular, if \(d_X(x)=\lambda+1\) for every \(x\), then \(P-x\) is bipartite for every vertex. Consequently \(P\) is either bipartite or an odd cycle: if \(P\) has an odd cycle, deleting any vertex outside it would leave an odd cycle, so that cycle must span \(V(P)\); any chord would create a proper odd cycle, so no chord exists. The exhaustive regression checks all three local constraints, and checks the bipartite-or-odd-cycle conclusion whenever all degrees are \(\lambda+1\).

## Corollary — exact constraints on the admissible-pair graph

For \(x\in V(X)\), put \(q_x=d_X(x)-\lambda\in\{0,1,2\}\). Equation (1) says that every admissible pair \(uw\) avoiding \(x\) has exactly \(q_x\) endpoints adjacent to \(x\). Thus:

- If \(q_x=0\), every vertex in \(N_X(x)\) has exactly one admissible partner, namely \(x\).
- If \(q_x=2\), every vertex outside \(N_X(x)\cup\{x\}\) has exactly one admissible partner, namely \(x\).
- If \(q_x=1\), the graph \(P-x\) is bipartite with bipartition \(N_X(x)\) and \(V(X)\setminus(N_X(x)\cup\{x\})\).

In particular, if \(d_X(x)=\lambda+1\) for every \(x\), then \(P-x\) is bipartite for every vertex. Consequently \(P\) is either bipartite or an odd cycle: if \(P\) has an odd cycle, deleting any vertex outside it would leave an odd cycle, so that cycle must span \(V(P)\); any chord would create a proper odd cycle, so no chord exists. This gives a useful dichotomy for the all-middle-degree case.

## Theorem — no odd-order pair-deletion extension

Let \(k\) be odd and \(0<\lambda<k-1\). There is no simple graph \(X\) on \(k+2\) vertices for which every vertex belongs to an admissible pair (a pair whose deletion leaves a \(\lambda\)-regular graph).

**Proof.** Let \(P\) be the admissible-pair graph and retain \(q_x=d_X(x)-\lambda\in\{0,1,2\}\). The preceding theorem says \(P\) is not a star and has no isolated vertices. Since each admissible card has \(k\) vertices and is \(\lambda\)-regular, \(k\lambda\) is even. As \(k\) is odd, \(\lambda\) is even.

Put \(Q=\sum_x q_x\). For any edge \(uw\in E(P)\), summing
\[
q_x=\mathbf1_{xu\in E(X)}+\mathbf1_{xw\in E(X)}
\quad (x\notin\{u,w\})
\]
over \(x\) outside the pair gives
\[
Q=2\bigl(\lambda+q_u+q_w-\mathbf1_{uw\in E(X)}\bigr). \tag{2}
\]
Thus \(Q\) is even and the value
\[
c=Q/2-\lambda=q_u+q_w-\mathbf1_{uw\in E(X)}
\]
is the same for every admissible pair. Since \(k+2\) is odd and \(Q\) is even, not all \(q_x\) can equal \(1\); at least one vertex has \(q_x=0\) or \(2\).

Suppose first that \(q_x=0\). Then \(A=N_X(x)\) has size \(\lambda\), and every \(y\in A\) is a leaf of \(P\) whose unique partner is \(x\). Since \(\lambda\) is even and positive, \(x\) has at least two neighbours in \(P\). For such a leaf \(y\), \(q_y\ne0\): otherwise every \(X\)-neighbour of \(y\), including \(x\), would have \(P\)-degree one, contradicting \(d_P(x)\ge2\). Also \(q_y\ne2\): because \(d_X(y)=\lambda+2\le k\), \(y\) has a non-neighbour other than \(x\), which would have to be a second \(P\)-neighbour of \(y\). Hence \(q_y=1\). The admissible pair \(xy\) in (2) gives \(c=0\).

If instead \(q_x=2\), let \(A=V(X)\setminus(N_X(x)\cup\{x\})\). Its size is \(L=k-\lambda-1\), an even integer at least two. Every \(y\in A\) is a \(P\)-leaf partnered to \(x\). Such a \(y\) cannot have \(q_y=0\), since \(d_X(y)=\lambda\ge2\) and each of its \(X\)-neighbours would have to be a \(P\)-leaf partnered to \(y\), contradicting that \(y\)'s only partner is \(x\). It cannot have \(q_y=2\), since \(x\) is a non-neighbour of \(y\) and would then have \(P\)-degree one, whereas \(x\) has at least \(L\ge2\) partners. Thus \(q_y=1\), and (2) on \(xy\) gives \(c=3\).

Consequently \(q=0\) and \(q=2\) vertices cannot both occur. If only \(q=0,1\) occur, then \(c=0\) and (2) forces every admissible pair to have a \(q=0\) endpoint: a pair with two \(q=1\) endpoints would require its adjacency indicator to equal \(2\). Let \(a\) and \(b\) be the numbers of \(q=0\) and \(q=1\) vertices. Then \(Q=b=2\lambda\), so \(b\) is even and \(a\) is odd. Each \(q=0\) vertex has \(\lambda\) distinct \(P\)-leaf neighbours with \(q=1\), and these leaf sets are disjoint. Hence \(b\ge a\lambda\), so \(a\le2\); as \(a\) is positive and odd, \(a=1\). Every edge of \(P\) is then incident to this unique \(q=0\) vertex, making \(P\) a star, a contradiction.

If only \(q=1,2\) occur, then \(c=3\) and every admissible pair has a \(q=2\) endpoint, since two \(q=1\) endpoints make (2) impossible. Let \(a,b\) count the \(q=2,q=1\) vertices. Equations \(a+b=k+2\) and \(b+2a=Q=2\lambda+6\) give
\[
a=2\lambda+4-k,\qquad b=2(k-\lambda-1)=2L.
\]
Thus \(a\) is positive and odd. Each \(q=2\) vertex has \(L\) distinct \(P\)-leaf neighbours with \(q=1\), and these sets are disjoint, so \(b\ge aL\). Since \(b=2L\), \(a\le2\), hence \(a=1\). Every edge of \(P\) is incident to this unique \(q=2\) vertex, again making \(P\) a star. This final contradiction proves the theorem. \(\square\)

## Corollary — an h+5 lower bound for odd-degree targets

Let \(H\) be a strongly regular graph with parameters \((h,k,\lambda,\mu)\), and put \(\bar k=h-1-k\), \(\bar\lambda=h-2-2k+\mu\). Assume
\[
0<\lambda<k-1,\qquad 0<\bar\lambda<\bar k-1,
\]
and that at least one of \(k,\bar k\) is odd. Then every finite \(H\)-induced-saturated host has at least \(h+5\) vertices.

Indeed, the uniform-neighbourhood obstruction applied to \(H\) and its complement forces every vertex of a hypothetical order-\(h+4\) host to have degrees exactly \(k+2\) in \(G\) and \(\bar k+2\) in its complement. Apply the odd-order theorem to \(H\) if \(k\) is odd, or to its complement if \(\bar k\) is odd, to rule out the corresponding degree.

Concrete applications include the 4x4 rook graph, with parameters \((16,6,2,2)\), whose complement has degree \(9\) and local degree \(4\); every finite induced-saturated host therefore has at least \(21\) vertices. The Latin-square graph of order 6, with parameters \((36,15,6,6)\), also qualifies (complement degree \(20\), local degree \(10\)), so every finite host has at least \(41\) vertices. These are order lower bounds only, not proofs that finite hosts do not exist.

## Exact local classification for the 4x4 rook target

For the 4x4 rook graph \(R_4\), \(k=6\) and \(R_4[N(v)]\cong 2K_3\) (two disjoint triangles). Suppose \(X\) is an 8-vertex graph such that every vertex \(u\) belongs to some pair \(\{u,w\}\) with
\[
X-\{u,w\}\cong 2K_3.
\]
Then necessarily
\[
\boxed{X\cong 2K_4.}
\]

This local classification is an exhaustive finite argument. Choose one admissible pair and label it \(\{0,1\}\). The remaining six vertices split into two triangles \(A=\{2,3,4\}\) and \(B=\{5,6,7\}\), with no edges between them. The six edges inside \(A\cup B\) and the nine absent cross-edges are fixed; exactly 13 edges incident to 0 or 1 remain free. The companion program checks all \(2^{13}=8192\) possibilities, constructs every admissible pair by testing the induced six-vertex card for two triangle components, and retains only graphs whose admissible pairs cover all eight vertices. Exactly two labelled configurations survive, corresponding to the two assignments of 0 and 1 to the two \(K_4\) components of \(2K_4\). The script asserts both the survivor count and the isomorphism type. This is a complete exhaustive check of this finite local classification, not a random sample.

## Consequence — no 21-vertex host for the 4x4 rook graph

Suppose an \(R_4\)-induced-saturated graph \(G\) has 21 vertices. The two-sided degree interval gives \(8\le d_G(v)\le9\). The complement target has degree \(9\), with interior local degree \(4\); the odd-order obstruction rules out complement-host degree \(11\), equivalently \(d_G(v)=9\). Hence \(G\) is 8-regular.

For any \(v\), put \(X=G[N_G(v)]\). Deleting an edge \(vu\) creates an induced \(R_4\)-copy containing both endpoints. The image of \(v\) has six neighbours in that copy, while \(v\) has seven remaining neighbours in \(G-vu\); exactly one further vertex \(w\) is omitted. Therefore \(X-\{u,w\}\cong R_4[N_{R_4}(a)]\cong2K_3\). Every \(u\in X\) has such a partner, so the local classification gives \(X\cong2K_4\) for every \(v\).

It follows that every vertex of \(G\) belongs to exactly two maximal \(K_5\) cliques, and every edge belongs to exactly one such clique. Two maximal \(K_5\) cliques intersect in at most one vertex. Form a graph \(F\) whose vertices are these \(K_5\) cliques and whose edges correspond to vertices of \(G\), joining the two cliques containing that vertex. Then \(F\) is a simple 5-regular graph and \(G\cong L(F)\). But \(|E(F)|=|V(G)|=21\), so \(5|V(F)|=42\), impossible. Thus no 21-vertex host exists.

Combined with the earlier exclusion of orders below 21, every finite induced-saturated host for \(R_4\) has at least 22 vertices. This is a lower bound; existence of a finite host remains open.

## Application to induced-saturated hosts

Let \(H\) be \(k\)-regular and suppose every neighbourhood \(H[N_H(a)]\) is \(\lambda\)-regular, with \(0<\lambda<k-1\). If a finite \(H\)-induced-saturated graph \(G\) has a vertex \(v\) of degree \(k+2\), put \(X=G[N_G(v)]\).

For each \(u\in N_G(v)\), delete \(vu\). Since \(G\) is \(H\)-free, the induced copy of \(H\) created in \(G-vu\) must contain both endpoints of the toggled edge; otherwise the same copy would already occur in \(G\). The image of \(v\) therefore has exactly \(k\) neighbours. There are \(k+1\) vertices in \(N_G(v)\setminus\{u\}\), so exactly one, say \(w\), is omitted from the copy. The remaining \(k\) vertices induce the neighbourhood of the image of \(v\) in \(H\), and therefore \(X-\{u,w\}\) is \(\lambda\)-regular. Thus every vertex of \(X\) belongs to an admissible pair, and the theorem applies:
\[
\boxed{\lambda\leq d_X(x)\leq\lambda+2\quad(x\in V(X)).}
\]

The argument applied in the complement gives the same restriction on the induced graph of non-neighbours of \(v\), using the complement's local degree when it is interior. At the two-sided \(h+4\) boundary the earlier degree-interval theorem already forces \(G\) to be \((k+2)\)-regular. The present result consequently constrains both sides of each vertex's neighbourhood/non-neighbourhood partition.

This is a local compatibility restriction only. It does not show that the constrained neighbourhood graphs cannot be assembled globally, and it does not rule out an order-\(h+4\) host.

## Exhaustive regression

The companion Python test enumerates every labelled simple graph on five and six vertices, all interior values of \(\lambda\), and all candidate deleted pairs. Among graphs for which every vertex has an admissible partner, it checks that the admissible-pair graph is not a star and that all degrees lie in \([\lambda,\lambda+2]\). The run examines 350 qualifying six-vertex graph/parameter cases; there are no qualifying five-vertex cases. This finite census is a regression of the lemma, not its proof.

## Next obligation

Use the simultaneous restrictions on the neighbourhood and non-neighbourhood of each vertex, together with the cross-edge incidence forced by global \((k+2)\)-regularity, to derive a contradiction for an explicit infinite family or construct an actual host. The local degree interval alone is insufficient.
