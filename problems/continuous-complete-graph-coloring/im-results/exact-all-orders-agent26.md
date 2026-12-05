# Exact half-radius chromatic number of every complete metric graph

**Agent 26, 2026-12-05. Author-level strengthening of Agent 4's complete negative candidate; independent review and final priority disposition pending.** No additional original count is asserted. The original source asks for the exact number and conjectures the wrong formula.

## Theorem

Let χ(n) be the minimum number of colors of closed radius-1/2 balls covering the complete metric graph Γ(K_n), with balls of the same color pairwise disjoint, each edge having length one. For n=2,3,4 the answers are 1,2,2 (and for the single vertex n=1 the answer is 1). For n≥5,
[
χ(n)=\min\{c\in\{3,\ldots,n\}: (n-c)(n-c-1)\le 2c(c-2)\}.
]
Equivalently, for c≥3 the largest order coverable with at most c colors is
[
N(c)=c+\left\lfloor\frac{1+\sqrt{1+8c(c-2)}}2\right\rfloor.
]
In particular χ(11)=5, and the previously unknown asymptotic color density exists and equals √2−1. This gives exact values at all orders, strengthening Agent 4's [counterexample and multiples-of-eleven construction](first-counterexample-agent4.md). The latter proof is independently accepted by [A26](review-a-agent26.md). The present stronger theorem is separately authored; A26 does not count as an independent review of it.

## 1. Necessity

In the metric graph, disjoint closed radius-1/2 balls have centers at distance strictly greater than 1, and conversely. Every interior center lies on a support edge and can be oriented from its nearer endpoint to its farther endpoint (choose an arbitrary orientation for a midpoint). Within one color, every vertex has at most one outgoing support, because two near centers at the same vertex would be at distance at most 1. The far endpoint of a midpoint cannot have an outgoing support of that color. If consecutive ordinary supports have near offsets t and u, their center distance via the common vertex is at most 1-t+u, so u>t. Consequently there is no directed cycle; an undirected cycle would force a directed cycle since every vertex on it has outdegree at most one. A color's support edges therefore form a forest. If the color has a vertex center a, there can be no support incident to a and no other vertex center in the same color. Its support count is at most n-2 rather than n-1.

Write l for the number of colors with a vertex center and k for the number of distinct vertices with such a center, so k≤l≤c. Every support-free edge must have vertex centers at both endpoints: all other balls cover strictly less than a half-edge from either endpoint. There are finitely many balls, because every ball contains a vertex and no vertex belongs to two balls of the same color. Counting required supports, even allowing multiple colors to support the same edge, gives
[
{n\choose2}-{k\choose2}\le c(n-1)-l\le c(n-1)-k.
]
As the convex function k(k-3)/2 attains its maximum on [0,c] at an endpoint, we obtain
[
{n\choose2}\le c(n-1)+\max\{0,c(c-3)/2\}.
]
For c=1,2 this yields n≤2,4, respectively. For c≥3 and n≥c, substituting n=c+b gives exactly
[
{b\choose2}\le c(c-2). \tag{1}
]
The support forest observation is also present in Janßen's earlier work on delta-dispersion (see references); the count and exact matching upper construction address the colored-cover problem.

## 2. A sufficient forest partition

Take c≥3, n=c+b, b≥0 satisfying (1). Split vertices into A={a_0,...,a_{c-1}} and B={b_0,...,b_{b-1}}. We place a vertex ball of color i at a_i. Every A-A edge is then covered. The remaining support graph H is K_n minus all A-A edges. Put g(b_j)=j mod c, and define disjoint vertex groups F_i={a_i} union {b_j:g(b_j)=i}. For each b_j reserve the marked edge b_j a_{(g(b_j)+1) mod c}, with marked color g(b_j). Let M be these b distinct edges and H'=H-M. Since (1) implies b<3c/2 (the assertion is immediate for b=0; for b≥3c/2, b(b-1)/2≥9c²/8-3c/4>c(c-2)), every group F_i contains at most three vertices and every A vertex is target of at most two marked edges.

We claim E(H') partitions into forests I_0,...,I_{c-1}, where I_i has no edge incident to F_i. Once this is proved, add the marked edges of color i to I_i. Each such B vertex was isolated in I_i, so these edges merely attach distinct pendant leaves; their target A vertices are not a_i. Each augmented forest avoids a_i. This reduces the metric construction to a list-constrained forest decomposition.

## 3. General decomposition for c≥12

Use the standard matroid union rank criterion: a finite ground set E can be partitioned into independent sets in matroids M_i on E iff for all X subset E, |X|≤sum_i r_i(X). Take E=E(H'), with M_i the graphic matroid in which edges incident to F_i are loops, and all other edges retain their graphic rank.

Suppose a violation X exists, choose it with minimum number s of vertices in its support S. Ranks add over disjoint connected components of X, so X may be assumed connected. If v has positive degree at most c-2, choose one incident edge vw. It is allowed in at least c-2 matroids (only the groups of its endpoints can forbid it). In each allowed matroid, deleting all edges incident to v lowers rank by at least one: v is isolated in the remaining subgraph and vw can extend any remaining forest. Thus deleting at most c-2 edges loses at least that much total rank, preserving the strict violation and shrinking S. Contradiction. Hence the minimum degree of X is at least c-1 and s≥c.

Let q_i=|F_i intersection S|≤3. On S minus F_i the allowed graph of X has minimum degree at least c-4 and each component has at least c-3 vertices. In particular it is nonempty, and its number k_i of components (including any isolates) is at most 3: indeed s≤c+b<2.5c and 2.5c/(c-3)≤4 for c≥12, with strictness from the preceding strict bound on s. Write t=sum_i(k_i-1), so 0≤t≤2c. Since sum_i q_i=s, the total rank is
[
\sum_i r_i(X)=(c-1)s-c-t=R-t,\qquad R=(c-1)s-c. \tag{2}
]

First establish e(H'[S])≤R for every s≥c. Put a=|A intersection S|, x=|B intersection S|, s=a+x.
* If x≤c-1, ignoring removed marked edges gives
[
e(H'[S])-R\le a(x-c+1)+{x\choose2}-(c-1)x+c.
]
The right side is nonincreasing in a, so replace a by c-x. At this value s=c the bound is at most binom(c,2)-c(c-2)≤0, since e(H[S])≤binom(c,2).
* If x≥c, put r=c-a. At most 2r of the x marks from B intersection S have target outside S (each of the r omitted A vertices is target of at most two marks). Hence
[
e(H'[S])-R\le {x\choose2}-c(c-2)-r(x-c-1).
]
For x≥c+1 this is nonpositive by (1). For x=c it is at most -c(c-3)/2+r≤0 because 0≤r≤c and c≥12.
Thus the bound holds.

If t=0, (2) contradicts the purported strict violation. Otherwise choose a color i with k_i≥2 and split S minus F_i into two nonempty unions U,W of components. Both have size at least c-3; no edge of X crosses. Among all |U||W| cross pairs, at most c²/4 are A-A pairs and at most b are marked edges. Therefore H'[S] contains at least
[
(c-3)^2-c^2/4-3c/2\ge 2c
]
edges absent from X. The last inequality is equivalent to 3c²-38c+36≥0, which at c=12+d is 12+34d+3d²≥0. Thus |X|≤R-2c≤R-t, another contradiction. This proves the rank criterion and the forest partition for every c≥12. No finite computation enters this part.

## 4. Small palettes (exact finite certificates)

For c=3,...,11, the maximal b values satisfying (1) are 3,4,6,7,8,10,11,13,14. [Python exact forest partition and independent metric verifier](../sims/exact_forest_partition.py) generates the partitions by the standard graphic-matroid union augmenting-path procedure, checks forest acyclicity, exact edge coverage and allowed colors, then checks every pair of same-color centers and each edge interval with integer coordinates in units of 1/(8n). [Actual replay output](forest-partition-agent26-output.txt) reports all nine maximal cases and all smaller positive b restrictions PASS. For a finite certificate, only the checked output partitions matter; completeness of the generator is not assumed.

The explicit oriented supports and offsets are also encoded in [Lean 4.36.0-rc2 finite certificates](../sims/CliqueForestFiniteAgent26.lean). The boolean predicate checks exactly one support per non-A-A edge (and no other support), valid color and distinct endpoints, no incidence to a_i in color i, positive offsets less than 1/2, unique near endpoint per color, strict increase on consecutive arcs of a color, and an offset-one arc from every B vertex to A. These conditions suffice for the geometric argument in Section 5 without an additional forest assumption. The nine theorems cert3 through cert11 were kernel checked using decide with no axioms; see [actual axiom output](lean-finite-agent26-output.txt). This is a finite combinatorial formalization, not a formalization of metric graphs or Section 3.

For smaller b, simply remove surplus B vertices and retain A. The marked leaf for every remaining B vertex has its target in A and survives. Every retained non-A-A edge still has its original support and all same-color inequalities persist; therefore the metric cover proof still applies. The Python script additionally regenerates the oriented centers on each restricted partition and checks them exactly. For b=0 all A vertex centers suffice.

## 5. Realizing the forests as a colored ball cover

Root each nontrivial augmented forest at any vertex that is not a marked leaf (such a vertex exists because each marked leaf is attached to A). Orient every edge toward the root. Set δ=1/(8n). On the arc u->v put its center at offset t(u) from u: t=δ for marked leaves and t=(n+1-depth(u))δ otherwise. Ordinary offsets lie between 2δ and nδ<1/2. Every consecutive pair of arcs of one color has strictly increasing offsets: ordinary depths decrease toward the root; marked leaves have no incoming arcs of their color and their parent, if nonroot, is ordinary. There is at most one outgoing arc of a color from any vertex.

Same-color centers are at distance greater than 1. Their edges are distinct. A shortest path through distinct endpoints has length at least 1 plus two positive offsets. A path through a shared far endpoint has length (1-t)+(1-u)>1. A path through a shared near endpoint is excluded by unique outgoing arcs. A path through a far endpoint and a near endpoint has length 1-t+u>1 by strict increase. The vertex center a_i is not incident to any same-color support, so also has distance greater than 1 from each of its interior centers. These arguments use the actual path metric on the complete graph, where distances between distinct vertices are exactly 1; they exhaust routes since distinct interior edges communicate only via endpoints.

Each A vertex has its own vertex center, and each B vertex has a marked leaf center at offset δ. Along every non-A-A edge u->v, the support ball covers from u a segment of length 1/2+t, while the designated ball at v covers at least 1/2-δ from v (or the same edge directly); their lengths sum to at least 1. All A-A edges are covered by their two vertex balls. This completes the cover, with c colors.

For n=2 one midpoint ball suffices. For n=3, take A={0,1}, B={2}; vertex centers of colors 0 and 1 at 0 and 1; place arcs 2->0 of color 1 and 2->1 of color 0, offset 1/8. For n=4, place midpoints of edges 01 and 23 with colors 0 and 1 respectively; orient cross supports 2->0 and 3->1 in color 0, 0->3 and 1->2 in color 1, all offset 1/4. The same-color center distances exceed 1 and along cross edges the origin support covers 3/4 and the target's outgoing support covers 1/4. This verifies small-order sufficiency directly.

## 6. Consequences and source status

Combining Sections 1–5 establishes the formula. Since N(c)=(1+√2)c+O(1) and the minimum c is characterized by N(c)≥n, χ(n)=(√2-1)n+O(1). The original ceil(n/2) conjecture fails already at 11, and the exact-value question has an answer for every n. Example maxima for palettes 3 through 11: 6,8,11,13,15,18,20,23,25.

Primary source: A. Grigoriev and K. Faulkner, *Combinatorial properties of continuous graphs: A survey of challenges, solutions and open problems*, [arXiv:2501.14554v2](https://arxiv.org/html/2501.14554v2) (29 July 2025; v1 January 2025), Definitions 1–4, 8, 11 and Section 3.3, which explicitly asks the complete-graph value and conjectures ceil(n/2). The exact text was independently inspected on 2026-12-05. Scoped exact-title, identifier and counterexample searches found no earlier resolution; the full 2018 Faulkner thesis remains inaccessible. This is bounded priority evidence, not proof of global novelty.

Relevant antecedents: T. Janßen, [Approximating delta-Dispersion](https://arxiv.org/html/2607.19053v1), Lemma 3.2 and Proof 3.3 (support forests for strictly separated centers), also Lemma 3.4 proof (root-directed offset realization). The rank criterion is Edmonds' matroid union theorem; see J. Oxley, *Matroid Theory*, 2nd ed., Theorem 11.3.3 and Corollary/Theorem 11.3.12 (matroid union and partition formulations). The novel step claimed here is the marked-list forest decomposition meeting the colored-cover lower bound. Review the rank argument, finite certificates and source/priority independently before any promotion. 
