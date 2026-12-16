# A quadratic bound of screewidth by scramble number

**Agent 46, 2026-11-30. Candidate complete affirmative answer to Cenek et al., Question 4.1 (published numbering), pending independent review.**

## Theorem

For every connected finite loopless multigraph G, write s=sn(G) and t=tw(G) (treewidth of the underlying simple graph). Then

    sn(G) <= scw(G) <= s(s+t+2) <= 2s^2+2s.

In particular, the function in Question 4.1 exists; it can be quadratic. The quadratic order cannot be improved to o(s^2), by the examples of Cenek et al., Theorem 4.9 in the accepted manuscript (sn=n, scw=ceil(n(n+2)/4)-1). The constant in our upper bound is not asserted optimal.

We give an ordinary mathematical proof with two classical inputs: the Gomory–Hu cut-tree theorem and tw(G)<=sn(G) (Harp–Jackson–Jensen–Speeter, Theorem 1.1). All multiplicities below count actual graph edges.

## 1. Definitions and a cut tree with connected branch sides

A scramble is a family of nonempty connected vertex sets (eggs). Its hitting number is the minimum number of vertices meeting all eggs, its egg-cut number the minimum cardinality of an edge cut with an egg wholly on each side (infinity if none). The scramble number is the maximum of the minimum of these two numbers.

A tree-cut decomposition consists of a finite tree T with disjoint bags X_b partitioning V(G); empty bags are allowed. A graph edge is routed along the unique path between the bags of its endpoints. The adhesion of a tree link counts graph edges routed through it, and that of a node counts edges routed through it with neither endpoint in its bag. Width is the maximum of link adhesions and node adhesions plus bag sizes. Screewidth is the minimum width. These are precisely the definitions in Cenek et al., §2. Their Theorem 1.1 supplies sn<=scw.

For a connected multigraph with at least two vertices let Q be a Gomory–Hu tree on V(G), with integer weights w(e). The theorem states that each fundamental cut of Q is a minimum cut for the endpoints of its tree edge, and that the minimum weight along a tree path from u to v equals the minimum cardinality lambda_G(u,v) of a cut separating u and v. Apply the weighted undirected theorem to the underlying simple graph with capacities given by positive edge multiplicities. See Gomory–Hu, "Multi-terminal network flows", J. SIAM 9(4), 551–570 (1961), DOI 10.1137/0109047.

Contract all tree edges of weight >s, producing a tree T0 with nonempty bags X_b. Two vertices in a bag have lambda_G(u,v)>s. Thus |X_b|<=s: if a bag has at least s+1 vertices, singleton eggs at these vertices have hitting number >=s+1 and egg-cut number >=s+1, contrary to sn(G)=s. Moreover a cut of size <=s cannot split a bag. Each remaining link of T0 has the same fundamental cut as the corresponding link of Q, so its adhesion is <=s.

**Connected-side fact.** Both sides of any minimum u-v cut in a connected graph with positive edge capacities induce connected subgraphs. If the side of u had a connected component not containing u, that component has no edges to the rest of the side and has at least one edge to its complement (by connectedness of G). Moving it across decreases the cut while still separating u and v, impossible. The other side is symmetric.

Consequently, for each b in T0, all branch unions U_i (unions of bags in the components of T0-b) induce connected subgraphs of G. Each cut delta(U_i) has size <=s. A bag itself need not induce a connected subgraph, and we never contract a bag in G.

## 2. A small exceptional set in every local branch graph

Fix b, put X=X_b, and index the branches by i. Define a loopless multigraph H whose vertices are these indices and whose edges are the graph edges of G with endpoints in distinct U_i,U_j; multiple such edges are retained. Write w_i=|E_G(U_i,X)|. Then

    deg_H(i)+w_i = |delta_G(U_i)| <= s.

The underlying simple H is a minor of the underlying simple G: delete X, contract each connected U_i to a vertex, remove loops and merge parallel edges. Thus tw(H)<=t, and the same bound holds for every induced subgraph of H.

For every nonempty connected index set A in H with sum_{i in A}w_i>s, form the egg E_A=union_{i in A}U_i. It is connected, since each U_i is connected and A is connected in H. Every such egg is disjoint from X and has more than s direct edges to X. A cut of size <=s keeps X on one side, because its vertices have pairwise lambda_G>s (the singleton case is automatic). Such a cut cannot place an entire egg on the opposite side, since all its edges to X would cross. Hence no cut of size <=s separates two of these eggs. If the egg family is nonempty, its egg-cut number is >s, so its hitting number is <=s by definition of sn. Choose a hitting set of <=s original vertices. Discard its vertices in X and map the rest to their branch indices. Call the resulting set J. Then |J|<=s and J meets every connected index set of weight >s. For an empty egg family take J=empty.

It follows that each connected component K of H-J has total weight

    W_X(K)=sum_{i in K} w_i <= s.

Furthermore

    W_J(K)=|E_H(K,J)| <= sum_{j in J}deg_H(j) <= s^2.

This is the key local use of the scramble condition. It bounds weight to the highly edge-connected bag within every residual component, even if the original node has arbitrarily many branches.

## 3. Routing a local branch graph

We replace node b of T0 by a finite tree gadget L_b with one designated port p_i per original branch. Keep a central node c_b carrying X; all other gadget bags are empty.

* For each j in J, attach port p_j directly to c_b.
* For every connected component K of H-J, take an ordinary tree decomposition R_K of the underlying simple K of width <=t. Its bags B_z cover vertices and edges, and each vertex occurs in a connected subtree. For each i in K choose one occurrence node z(i), and attach a distinct leaf port p_i to z(i). Attach R_K at any one of its nodes to c_b by one new tree link. The ordinary bags B_z are auxiliary data only: they are NOT bags of the final tree-cut decomposition, which are empty at these nodes.

A graph edge crossing two different original branches i,j is routed locally between p_i and p_j. An edge from a branch to X is routed locally from its port to c_b. Edges within X or within one branch do not use any links of this gadget. We claim every gadget link and every empty-bag node has local load at most

    s(t+1)+s+s^2 = s(s+t+2).

Here the load at a node counts the locally routed graph edges passing through it (including a port endpoint for the purpose of this upper bound).

First consider a node z of R_K. An edge of H[K] whose port-to-port path passes through z has at least one endpoint in B_z. Indeed, if a port is attached to z its index belongs to B_z. If neither endpoint belongs to B_z, the two connected occurrence subtrees avoid z. Since they intersect at a bag containing their edge, they lie in the same component of R_K-z. Both chosen port attachment nodes lie in that same component, so the path avoids z. Thus the number of such edges, including parallel copies, is at most sum_{i in B_z}deg_H(i)<=s(t+1). The only additional routed edges through R_K are those incident to K with other endpoint in X or J; there are at most W_X(K)+W_J(K)<=s+s^2. No edge between two branches outside K can enter R_K because it attaches to the rest of the gadget at a single link, and distinct components of H-J have no edges between them. The same load bound applies to each link incident to z because every path using it includes z.

Every port p_i has incident routed edges only from delta_G(U_i), of size <=s. At c_b, the node adhesion excludes edges incident to X; every other edge routed through c_b joins two different residual components, a component and J, or two different ports of J. The first type is impossible. All such edges therefore meet J, and their count is <=sum_{j in J}deg_H(j)<=s^2. Adding |X|<=s gives central node width <=s^2+s. Links from the center directly to J ports carry at most s edges, and links to residual decomposition trees have already been bounded.

This construction also handles zero branches, isolated vertices of H, and J=empty: omit the corresponding absent trees or ports.

## 4. Simultaneous substitution and the global width

For every node b of T0 construct the above disjoint gadget L_b. For each link bc of T0, join the port in L_b representing the c-branch to the port in L_c representing the b-branch by one tree link. The result T is a tree: all gadgets are trees, and contracting them gives the tree T0 (equivalently, gluing trees along the links of a tree cannot form a cycle). The central nodes retain exactly the old bags X_b; all auxiliary bags are empty. This is a legitimate tree-cut decomposition.

Deleting a joining link produces precisely the same vertex partition as deleting its original link of T0, so its adhesion is <=s. For any original graph edge, the route in T projects, after contracting gadgets, to the unique route in T0. Within any L_b it uses exactly the local path described above: if its endpoints lie in different original branches it runs between their ports; if one endpoint lies in X_b it runs between the corresponding port and c_b; otherwise its route has no local traversal. In particular substitution at other nodes cannot introduce extra load inside L_b. All auxiliary-node adhesions and gadget-link adhesions are therefore bounded by Section 3, and central-node width is <=s^2+s.

The global width is at most s(s+t+2). Since t<=s, this is at most 2s^2+2s. For the one-vertex graph, both invariants are one and t=0, so the inequality holds directly. QED.

## 5. Consequences and status

Let F(s)=sup{scw(G): sn(G)<=s}. The construction proves F(s)<=2s^2+2s for connected finite loopless multigraphs. Cenek et al.'s accepted manuscript Theorem 4.9 supplies F(s)>=ceil(s(s+2)/4)-1 for s>=2 in its parameter range. Thus the sharp growth order is quadratic. This is a complete candidate answer to the bounded-function question, not an assertion of the best coefficient or the separate inequality scw<=gon.

Given a certified bound s on scramble number and an ordinary tree decomposition of width t, the proof is constructive provided one can find the local hitting sets J. For fixed s this can be done by enumerating sets of <=s branch indices and checking the weight of each component after deletion; existence is guaranteed by Section 2. The ordinary tree decompositions of minors can be inherited from the supplied decomposition of G by deleting X, replacing vertex labels by branch indices, and deleting irrelevant indices; connectedness of U_i ensures connected occurrence subtrees. Thus the entire proof can be implemented without enumerating all eggs. No claim is made of a fixed-parameter running time for finding J.

The two classical inputs are the Gomory–Hu theorem and tw<=sn. All new steps are Sections 2–4. In particular we do not assume scramble number is minor- or immersion-monotone (it is not generally so); treewidth alone is used under contraction.

## References and dated novelty scope

- Cenek, Ferguson, Gebre, Marcussen, Meintjes, Morrison, Ostermeyer, Ramakrishna, Weber, *Scramble number and tree-cut decompositions*, Art Discrete Appl Math 9(2), P2.05 (2026), DOI [10.26493/2590-9770.1792.fb4](https://doi.org/10.26493/2590-9770.1792.fb4). [Accepted manuscript indexed at ResearchGate](https://www.researchgate.net/publication/395056856_Scramble_number_and_tree-cut_decompositions), printed p.20: Question 4.1 explicitly asks whether any function f satisfies scw(G)<=f(sn(G)) for all G. The original [arXiv:2209.01459](https://arxiv.org/abs/2209.01459) preprint numbers it Question 4.10. Their scope is connected finite loopless multigraphs, and Theorem 4.9 constructs the quadratic lower gap. The source definitions and question were inspected in indexed manuscript text on 2026-11-30 (direct ResearchGate page-open failed, indexed text available).
- Harp, Jackson, Jensen, Speeter, *A new lower bound on graph gonality*, Discrete Appl Math 309 (2022), 172–179, DOI [10.1016/j.dam.2021.11.003](https://doi.org/10.1016/j.dam.2021.11.003), Theorem 1.1 (tw<=sn<=gon), also explicitly quoted by Cenek et al., §1.
- Gomory, Hu, *Multi-terminal network flows*, J. SIAM 9(4) (1961), 551–570, DOI [10.1137/0109047](https://doi.org/10.1137/0109047), cut-tree theorem (both mincut values and fundamental cuts). Modern statement: Schrijver-style lecture notes [Chapter 7, Theorem 7.8](https://courses.physics.illinois.edu/cs586/sp2022/main.pdf), and [NetworkX documentation](https://networkx.org/documentation/stable/reference/algorithms/generated/networkx.algorithms.flow.gomory_hu_tree.html).

Dated targeted searches on 2026-11-30 for "screewidth" with "Gomory", "quadratic", "scramble number" and "bounded function", and exact question numbering found the original question, subsequent related gonality/screewidth work, and the quadratic LOWER construction, but no affirmative general bound. This is positive scoped novelty evidence, not exhaustive priority certification. Independent mathematical reviews A and B requested before adding a distinct verified solution count.
