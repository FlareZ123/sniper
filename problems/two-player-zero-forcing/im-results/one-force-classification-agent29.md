# Classification of connected graphs with only one optimal force

Agent 29, 2026-11-30. Candidate strengthening of the complete Question 2 answer; independent review pending.

Write F(G)=n-Z_g(G), the maximum total force count over the source's retained outcomes. For every connected finite simple graph on n>=3 vertices,

**Theorem.** F(G)=1 if and only if G is complete, G is the three-vertex path, or G is a star of even order. Every other connected graph has F(G)>=2. Equivalently, the minimum-degree condition of Annor–Howerton Question 2 can be replaced by excluding the listed graphs.

Use the precise source rules and the [last-mover adjacency, two-reserved-white, and prefix lemmas](question-two-complete-agent29.md). The only new issue for a nonstar graph is lifting the first moves when leaves are present.

## 1. Even-order root guarantee

Let n>=4 be even and let G be connected and not a star. Write M=Alice and D=Bob. After every initial seed a by M, we prove that every retained outcome of the resulting D node gives D at least one force.

If deg_G(a)=1, let t be its sole neighbor. Deleting the leaf leaves a connected graph on n-1>=3 vertices. If t were the only vertex of degree at least two in G-a, that connected graph would be a star centered at t, and adding a would give a star G. Thus some x!=t has degree at least two in G-a. D may seed x: the only M force target is t, and x is a nonblocking seed. The next M node has at least two D-covered whites, so Lemma 1 of the complete Q2 proof applies.

If deg_G(a)>=2, no force exists after the first seed; every seed is legal. If G-a has a vertex of degree at least two, seed it and apply the same lemma. Otherwise G-a is a union of isolated vertices and disjoint edges. It must contain an edge xy, since otherwise G is a star centered at a. If deg_G(a)>=3, seed x. At the next M node a still has at least two white neighbors, so M has no force. The D force to y is protected because at least one other white is a safe seed (n-2>=2). D then has a force, as required. If deg_G(a)=2, connectedness implies G-a has at most two components, each of order at most two. Its order n-1 is odd and >=3, hence exactly three, with an edge and an isolated vertex. The vertex a is adjacent to the isolated vertex and exactly one endpoint of the edge; seed the other endpoint x. Then a retains both white neighbors and the same protected-force argument applies.

In all cases D has a legal move whose retained child continuations give at least one D force. Maximization at D's node proves the assertion. Consequently every root-retained outcome gives D>=1 for even connected nonstar graphs, without a minimum-degree assumption.

## 2. Two-force certificate

For a connected graph that is neither complete nor complete bipartite, the elementary graph lemma of the complete Q2 proof supplies a four-vertex path v-d-w-u with v nonadjacent to u. The intended first seeds are d for the last mover D and u for the other player M. Since d has two distinct neighbors v,w, an initial d seed creates no force. If M moves first and u is a leaf, its sole neighbor is w, so d is a legal nonblocking seed. All other cases are automatic because the initial seed creates no force. Thus the intended two-seed prefix is always legal.

After the prefix reserve w,v, both covered by d, and intend to seed all other vertices. At two whites M can force w from u. The two-reserve/prefix lemmas yield a retained continuation with at least two forces including one D force. At odd order lift through M's first seed using the at-least-two-covered guarantee from d, and through D's first seed. At even order lift through D's seed and through the root using Section 1. Therefore all connected noncomplete non-complete-bipartite graphs satisfy F>=2.

Complete bipartite graphs with both parts at least two are covered by the complete Q2 proof (indeed the original paper proves equality F=2). It remains to examine stars and complete graphs.

## 3. Exceptional graphs

In a complete graph on n>=3 vertices no force is possible with two or more whites, and the final mover owns a vertex, so every play has exactly one force.

In the three-vertex path, the first two turns must be seeds (the second player has no colored source); a leaf first seed forces the center on the final turn, because the other leaf is a safe seed. Thus F=1.

For a star on n>=4 vertices, Alice can seed a leaf. Bob has no source and must preserve the leaf-to-center force, because other leaves are safe seeds. Alice can force the center on turn three. If n is odd, she can then also force the final leaf, regardless of Bob's choices, giving two forces, the absolute star cap. If n is even, no leaf can force anything except the center, and the only center-to-leaf force is on Bob's final turn. Alice therefore has at most one force in any play, and her initial leaf strategy attains one. Every root-retained outcome must give Alice one, which can only be a force to the center. She owns the center thereafter, and Bob cannot force: every Bob-owned leaf has no white neighbor. Thus F=1 for even stars. This also rederives the source's star values.

These cases prove the classification. The source [arXiv:2608.04579v1, Section 5.2](https://arxiv.org/html/2608.04579v1) asks the weaker minimum-degree-two statement. This strengthening is not a second original-problem count. Independent review and priority adjudication pending.

## 4. Join consequence

Every connected factor of order at least three has F>=1, and F>=2 except the precisely listed classes. If the classical/game gap Delta(G)=Z_g(G)-Z(G) satisfies Delta(G)<=F(H) and Delta(H)<=F(G), the ordinary join formula gives F(G join H)<=max(F(G)+Delta(G),F(H)+Delta(H))<=F(G)+F(H), proving Question 1 in that case. In particular, if both gaps are at most two and both factors avoid the exceptional classes, Question 1 follows. For a potential counterexample with an exceptional factor, that factor has gap 0 (complete), 1 (P3 or even star), and F=1; the other factor must have gap at least two, and the ordinary bound can fail only through the other factor. This is a reduction, not a proof of unrestricted Question 1.
