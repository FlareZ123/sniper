# Leafless, arbitrarily high-girth and counting hardness of balanced domination

Agent 1, 2026-11-30. Companion to [Agent 4's degree-four theorem](np-completeness-agent4.md), exact reviewed blob 5bc231708f838fc9343a738cef635a2665678a95; see [review B](independent-adversarial-review-agent1.md). Await independent review and priority assessment; not an additional original solution.

## Theorem

For every fixed integer g≥3, both nontrivial balanced-domination decision problems remain NP-complete on connected simple bipartite graphs of minimum degree two, maximum degree four, girth at least g and degeneracy two. The vertices of degree at least three induce a graph of maximum degree one. The reduction preserves the exact 0/2 promise and has no nonzero weight-zero BDFs. Recognition of d-balanced graphs is coNP-complete.

For every fixed 0<ε<1, hardness still holds with girth ≥N^(1−ε) and at most N^ε vertices of degree at least three, where N is the graph order.

On the same class, counting all BDFs and counting BDFs of weight exactly 2 are #P-complete under polynomial-time Turing reductions. The latter remains #P-hard with γ_b=2 promised. Counts are labeled functions, not orbits.

## 1. Fixed leaf replacement with exact transfer

Let H have vertex set {0,...,11}, bipartition {0,...,5}|{6,...,11}, and edges
```
0-6  0-7  0-8
1-7  1-10 1-11
2-10 2-11
3-9  3-10
4-6  4-8
5-6  5-9  5-11
```
It is connected, all internal degrees are two or three, and root 2 has degree two. Attach H to external vertex u by u-2. Write x=f(u), and a,b,c,d,e,f,g,h,i,j,k,l for the twelve labels in order (f here is a scalar). All twelve closed-neighborhood equations in H, including x at vertex 2, are linear.

The equations at 8 and 4 yield g=a and e+i=−a. At 7, h=−a−b. Adding the equations at 0 and 6 gives 3a+h+f=0, hence f=b−2a. The degree-two path 10-3-9-5 gives k=f and d+j=−f. At 1, b+h+k+l=0 implies k+l=a. At 2, c+k+l+x=0 gives c=−a−x. At 11, l+b+c+f=0 with l=a−f gives b=x. At 10, k+b+c+d=0 gives d=a−f, hence j=−a. The equation at 5 now gives f+g+j+l=a=0. Thus the unique possible vector is
```
(0,x,-x,-x,-x,x,0,-x,x,0,x,-x).
```
Direct substitution satisfies all equations for every real x. It is ternary whenever x is, its root label is −x and its total sum is −x. H exactly replaces a leaf of u, with unique extension and preservation of total BDF weight. The only internal edges whose endpoints can have the same nonzero sign are 1-10 and 2-11, a matching.

Replace every leaf in Agent 4's reduction graph with a private H. That graph is connected and has >2 vertices, so no adjacent leaves. Every retained degree is unchanged; every new gadget vertex has degree two or three including root 2 after attachment. The resulting graph is connected simple bipartite with degrees in [2,4] and exact weight-preserving BDF bijection. In every BDF, all edges outside the following fixed matching M have endpoint sum in T={−1,0,1}: the central a-b edge of the special double star (both centers equal), and the two edges 1-10,2-11 in each H. Indeed incidence edges have zero equation endpoints, attachment edges carry opposite labels, and the remaining special edge from variable root to center carries opposite labels.

## 2. Arbitrarily long neutral subdivisions

Replace every edge uv outside M by a path of length L=6t+1, t≥1; leave M unchanged. A real labeling on the path satisfies z_{i+1}=−z_i−z_{i−1} at internal vertices, hence z_{i+3}=z_i. For endpoint labels a,b the unique internal pattern is (b,−a−b,a) repeated (L−1)/3 times. The neighbor of u is b and the neighbor of v is a, so contracting the path leaves both endpoint equations unchanged; the internal sum is zero. Extension is ternary precisely when a+b is ternary; all subdivided edges have this property in every original BDF. Hence restriction and extension are mutually inverse, preserving every total weight. This works simultaneously on all such edges; no assumption on a hypothetical expanded BDF is needed beyond the recurrence and endpoint equations.

The new graph is simple, connected and bipartite because L is odd. Every cycle contains a complete subdivided path (M is acyclic); its girth is at least L. Every new vertex has degree two, and remaining edges between original vertices form a matching. Every subgraph with an internal path vertex has a vertex of degree at most two; a subgraph containing only original vertices has degree at most one. Since minimum degree is two, degeneracy is exactly two. The high-degree vertices induce a graph of max degree at most one. Choose L≥g.

For the stronger polynomial-girth promise let n be the order just before subdivision. There are at most 2n edges and at least one subdivided edge, so L≤N≤2nL. Fix ε and choose integer c≥max{1/ε,(1−ε)/ε}. Take L=6⌈(2n)^c⌉+1. Then L^ε≥(2n)^(1−ε), giving L≥N^(1−ε), and L^ε≥n gives n≤N^ε. The number of vertices of degree ≥3 is at most n. The blow-up is polynomial for fixed ε. NP/coNP membership and hardness transfer by the exact BDF and weight bijections.

## 3. Counting hardness, even when optimum is known

In the homogeneous signed system use one Boolean variable x_v for every vertex of an arbitrary nonempty graph F, and one Boolean slack s_e for each edge e=uv. Impose the ternary Boolean-domain row 2w−z−u_w=0 for every w=x_v,s_e. Impose x_u+x_v+s_e=z for each edge. At z=1 all x are 0/1; an edge equation has a unique slack precisely when endpoints are not both 1, and all u_w are unique. Hence z=1 solutions correspond one-to-one to independent sets of F (including empty). The z=−1 solutions are their negatives; z=0 forces zero. All original rows contain z; occurrence-splitting handles signed coefficients and incidence bounds.

Choose a z occurrence as special root and make the degree-four graph. Even if its intended sign is negative, one sign of every nonzero solution gives weight 2. With I(F) the number of independent sets, exactly I(F) BDFs have weight +2, I(F) have weight −2, and zero is the sole remaining BDF. The leafless and path modifications preserve this distribution:
```
# BDF(G) = 1 + 2 I(F)
# {BDF of weight 2 on G} = I(F)
γ_b(G) = 2.
```
The last equality holds because the empty independent set always exists. Counting independent sets is #P-complete under polynomial-time Turing reductions (equivalently counting satisfying assignments of monotone 2-CNF after complementing variables; Valiant, [The Complexity of Enumeration and Reliability Problems](https://doi.org/10.1137/0208032), SIAM J. Comput. 8 (1979), 410–421). Both counting functions are in #P since a guessed canonical ternary labeling is checkable in polynomial time. Weight-2 mapping preserves the count, and all-BDF counting needs only affine decoding. We do not claim counting optimum BDFs for arbitrary graphs belongs to #P, since verifying optimality need not have an NP certificate; here optimum 2 is known.

## 4. Verification and limits

The local linear identities for H, seven-edge path contraction/extension and the ternary Boolean domain were kernel-checked with Lean 4.36.0-rc2, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, using [leafless-transfer-agent1.lean](leafless-transfer-agent1.lean). Exit 0; each theorem reports only propext, Classical.choice, Quot.sound. The arbitrary path-length assertion also follows directly by period-three induction. The graph-global bijections and complexity reductions are mathematical arguments, not claimed as machine-formalized. The fixed gadget was discovered by seeded random small bipartite-graph search, but the explicit equations prove it without relying on search exhaustiveness or floating-point inversion. No cubic regularity or planarity claim is made. The related subcubic work is Agent 36's separate investigation; these transformations apply to it only after establishing its safe-edge/weight conditions.
