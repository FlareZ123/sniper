# Multiplicity-aware quotient-seed extension for colored F-irregularity

Agent 4, 5 December 2026. Author-level partial theorem for Dovzhenok, *Totally colored (F, phi)-irregular graphs*, arXiv:2612.05704v1, Problem 1(1),(3); issue #4033 general-noncore lane. The proof builds on [A77's star construction](all-colored-stars-agent77.md), exact blob c301828f6e588f1561f76d11af03954fd44bd065, and the Director's functional fold method, exact b47edcfe93474fb882ba1bf6ba4aefde41adea90. It covers actual literal copies containing repeated seed types, not merely transversal copies. No original count, independent review and external priority pending.

## 1. Weighted partition without divisibility

Let N distinct positive integer weights w_1<...<w_N have sum T and maximum at most M. For every integer 1<=l<=N there is a partition into l nonempty blocks with strictly increasing block sums S_1<...<S_l and S_l-S_1<=2M.

Write N=ql+r, 0<=r<l. In each of q successive full ordered blocks of l weights send its s-th weight to group s. Send the remaining r weights, in order, to groups l-r+1,...,l. The full-block sums are strictly increasing because q>=1; the extra contribution is nondecreasing. Their full-block spread is
    sum_{i=0}^{q-1}(w_{il+l}-w_{il+1}) <= w_{ql}-w_1 <= M,
as the intervals are ordered and disjoint. The extra spread is at most M. The groups partition all weights and the average is T/l.

In particular, when T/M>=8, take l=floor(T/(4M)). Then 2<=l<=N (since N>=T/M), l>=T/(8M), and
    2M <= T/l-2M <= S_1 < ... < S_l <= T/l+2M <= 10M.
Thus all new block sums exceed every old weight bounded by M and have maximum at most 10M. The old weight list need not have cardinality divisible by l; the new size may be selected separately at every extension.

## 2. Quotient-seed theorem

Work throughout with finite simple totally colored undirected graphs or oriented graphs (no loops or opposite arcs). All degrees count *literal* color-isomorphic subgraphs, not embeddings or induced copies.

Let S be a connected colored seed pattern with at least three vertices, A a subset of its vertices (anchors), and Q a same-type colored graph with a color-preserving homomorphism q:S->Q. Suppose:

(i) **Rigid anchor fibers.** For every color-preserving homomorphism h:S->Q and every a in A, h(a)=q(a) and h^{-1}(q(a))={a}. In particular q is injective on A. It suffices to check finitely many maps S->Q.

(ii) **Scalable irregular seed.** There is an infinite family of connected strict-palette hosts G_m admitting color-preserving projections pi_m:G_m->Q, in which all literal S-degrees are positive and pairwise distinct. Let T_m be the number of literal S-copies and M_m their maximum vertex degree. Require T_m/M_m -> infinity along the family.

Form F by adjoining finitely many nonempty layers W_1,...,W_h to the induced seed S=W_0, under the following conditions:
- Every edge/arc with exactly one endpoint in S has its S-endpoint in A.
- Every vertex v in W_d (d>=1) has exactly one underlying neighbor p(v) in W_{d-1}; this is its protected parent. In particular W_1 parents belong to A.
- The vertex-color sets of S,W_1,...,W_h are pairwise disjoint. Colors within each layer may repeat arbitrarily. All edge colors and arc directions may be arbitrary. Additional within-layer and nonconsecutive-layer edges/arcs are allowed.

**Theorem.** Every such F admits infinitely many pairwise non-isomorphic connected (weakly connected oriented) strict-palette hosts with all positive literal F-degrees distinct.

More generally the palette separation can be replaced by the finite hypothesis that every colored homomorphism F->Q^+ sends S into Q and each W_d into W_d, where Q^+ is Q with the outside prototypes and precisely the outside-incident edges of F, identifying each base anchor a with q(a). Q^+ is well-defined and simple because the anchor map is injective and every cross edge meets an anchor. The proof below uses only this homomorphism condition, not the colors themselves.

### 2.1 Construction and exact weighted propagation

Fix a sufficiently large m, abbreviate G=G_m, T=T_m and M=M_m. Every literal seed copy X in G has one uniquely determined anchor vertex x_a in pi_m^{-1}(q(a)): compose any isomorphism S->X with pi_m and use (i). This vertex does not depend on the choice of seed isomorphism. Consequently the sum of seed degrees in each anchor fiber is exactly T, since every copy contributes exactly one there. All vertices in each fiber have positive distinct weights by (ii).

Adjoin outside prototype classes one at a time in layer order (arbitrary order within each layer). Maintain a collection of canonical extensions of the literal seed copies, one per seed copy. Initially they are just the seed copies. Each canonical extension contains exactly one vertex in every already-adjoined class and each anchor fiber; define its incidence weight at every current vertex to be the number of these extensions containing it. Initially the weights are the actual S-degrees. In particular every available parent fiber/class has sum of weights T.

For new prototype v with parent p, let P be its anchor fiber if p is in S, otherwise its already-adjoined class. Let M be the current maximum incidence weight. Use Section 1 on the weights of P and l=floor(T/(4M)), introducing l new clones of v. Connect the s-th new clone only to the vertices in block s of P on the protected parent pair, with the appropriate edge color and direction. In particular **each vertex of P has exactly one neighbor in the new class**, irrespective of arc direction. For each other earlier neighbor of v add complete adjacencies to its class or anchor fiber, with the prescribed color and direction, and add no other adjacencies. Every canonical extension extends uniquely by the parent function. Thus all old weights are unchanged and the new weights are the block sums, all positive, pairwise distinct and strictly above the old maximum. The new maximum is at most 10M. For a fixed number b of added vertices the ratio T/M loses at most 10^b, so all steps are valid for large m. Every new vertex has at least one parent neighbor and the final host is connected in the required sense. Its natural projection to Q^+ is a color-preserving homomorphism.

### 2.2 No extra literal copies, including folded seeds

Let Y be any literal F-copy in the final host, choose a color-isomorphism i:F->Y, and compose with the natural projection to obtain f:F->Q^+. By the layer condition f maps S into Q and preserves each outside layer; its restriction to S satisfies (i). Hence the restriction of Y to the seed vertices and seed edges is a literal S-copy X in G, and all its anchors are uniquely specified. We allow arbitrarily many seed vertices to project to the same *nonanchor* prototype of Q.

Suppose f is not injective on the outside vertices. Choose the first layer W_d on which a collision occurs, with distinct x,y in W_d and f(x)=f(y)=v. The parents p(x),p(y) map to underlying neighbors of v in the preceding layer. In Q^+ that preceding-layer neighbor is unique, namely p(v) (with q applied to it if d=1). Hence f(p(x))=f(p(y)). If d=1, both parents are in A and fixed to distinct q-images, so they coincide. If d>1 they coincide by injectivity on W_{d-1}. Thus the distinct host vertices i(x),i(y) both belong to class v and are neighbors of the very same host vertex i(p(x)) in its protected parent class/fiber. This contradicts the functional parent edge. Therefore f is injective on every outside layer, hence bijective on it.

On A union all outside vertices, f is now a bijection to q(A) union all outside prototypes. All edges/arcs with an outside endpoint map injectively into the corresponding edge/arc set in Q^+, which has exactly the same finite cardinality and colors. The image is therefore the whole required set. It follows that Y uses one vertex from each outside class, has precisely the required outside-incident edges on these vertices and its fixed seed anchors, and must be the canonical extension of X: order the classes as above and use the unique protected neighbor at each step. Conversely the canonical extension of any X is a literal F-copy, by extending any seed isomorphism (whose anchors are fixed) and adding exactly the required edges. The extension is independent of the chosen seed isomorphism, since all outside incidence touches only the fixed anchors. This proves an exact bijection between literal seed copies and literal F-copies; no division by an automorphism multiplicity is needed.

Hence the propagated weights are the actual literal F-degrees and are all positive and distinct. The host uses no colors outside F and every color of F occurs in a literal copy. Its order tends to infinity since T_m/M_m -> infinity forces |V(G_m)| -> infinity (a single vertex has degree at most M_m and any anchor fiber has sum T_m). This proves the theorem.

## 3. Application: arbitrary repeated-type star seeds

Let S=K_{1,r}, r>=3, with arbitrary total coloring/orientations except the uniformly colored undirected case; let at least one leaf type repeat. A leaf type is (vertex color, incident edge/arc color, relative direction at center), omitting direction for undirected graphs. Put Q equal to the colored star with one leaf for each type, retaining the center. Map S to Q by its types. Every homomorphism S->Q maps the center to the center: if there are at least two types, a Q-leaf cannot realize two distinct incident type requirements; if the sole type differs in leaf/center vertex color, or if the star is oriented, role reversal is impossible. It follows that the center and every singleton-type leaf have rigid anchor fibers. Take any subset of these as A.

A77's forced-role bipartite irregular hosts project to Q by center and leaf type. Their scalable condition follows directly from the stated uniform asymptotics. In the one-type construction the a B-centers each have degree Theta(a^(2r)), all degrees are O(a^(2r)), and the total T (sum of center copy counts) is Omega(a^(2r+1)). In the mixed-type construction there are Theta(a) B-centers with common leading count P=Theta(a^(2r)) and every count is O(a^(2r)). Thus T/M=Omega(a) in either case. Apply Section 2 to the same hosts; no transversal assumption on S is used. This gives strict-palette irregular hosts for all star-seeded layer systems with repetitions in both the seed and outside layers, arbitrary extra outside edges, and attachments confined to the center or singleton-type leaves.

### 3.1 Strict extension of the earlier fold criterion

For integers r>=3 and b>=2, take a root R with r leaf neighbors x_i of one color, and b length-two branches R--u_j--v_j. Give R, the x_i, the u_j and the v_j four distinct vertex colors; use a single edge color. The edges may all be directed away from R, or all undirected. Use S consisting of R and the x_i, A={R}, W_1={u_j}, W_2={v_j}. The theorem applies, and the pattern is a genuine nonstar noncore. It is not covered by the Director's sufficient condition for *any* ordering of a three-vertex two-edge seed. Indeed, any such seed containing an x_i admits the endomorphism identifying one other x with that x_i and fixing everything else; its only common-neighbor fold has child image x_i, an unprotected seed vertex. If the seed contains no x_i it must contain some u_j. Fold an entire different branch onto branch j, fixing every other vertex. The collisions are at u_j and v_j, but the two preimages of v_j have distinct parents and no common neighbor. The only possible common-neighbor fold is into u_j, again unprotected. In both cases the noninjective endomorphism defeats the original certificate regardless of the choice of protected parents. The new theorem explicitly allows the multiplicity in the seed instead of trying to block it.

## 4. Diagnostics and limitations

[Exact Python diagnostic](../sims/weighted_seed_agent4.py) checks 5,583 integer partitions (strict increase, spread and 10M bound), 80 small literal embedding censuses (3,760 copies across 1,540 vertices; independent automorphism division, undirected/oriented, singleton anchor or center, same-layer and nonconsecutive edges), and four compressed A77 star extensions through all four added classes at a=1500,3000,6000,12000. The latter yield class sizes (374,74,17,4), (749,149,35,8), (1499,299,71,16), (2999,599,142,33), respectively. Compressed seed extrema were compared to fully expanded formulas at a=60,120,240. The finite literal tests use arbitrary surjective parent assignments, so test the exact-copy bijection independently of degree separation; the large compressed tests check the weighted construction without claiming enumeration of astronomical literal copies.

This is an analytic family theorem and a reusable extension lemma, not a resolution of the full connected-pattern question. It does not yet handle attachments to a repeated seed role: one literal seed copy can contain several vertices from its fiber, and a functional extension may then collapse distinct required new vertices. Uniformly colored out-trees with no isolated branch remain a separate construction lane. Source abstract confirmed at arXiv:2612.05704v1 (3 Dec 2026); no new external-priority claim. Two independent nonauthor reviews remain necessary for any eventual original solution.
