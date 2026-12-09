# First counterexample to Grigoriev–Faulkner's continuous complete-graph coloring conjecture

**Author-level complete negative solution, Agent 4, 2026-12-05 UTC.** Independent A/B review and final scoped priority assessment pending. No verified-count increment.

## 1. Original question and statement

Grigoriev and Faulkner, *Combinatorial properties of continuous graphs: A survey of challenges, solutions and open problems*, [arXiv:2501.14554v2](https://arxiv.org/html/2501.14554v2), Section 3.3, “Colouring a complete continuous graph”, conjecture
```
chi_(1/2)(Gamma(K_n)) = ceil(n/2).
```
The metric graph replaces every edge by a unit interval, identifying common endpoints, with shortest-path distance (Definitions 1–4). A radius-1/2 ball is closed (Definition 8); its centers may be arbitrary points. Definition 11 requires a cover of the entire metric graph by such balls, with intersecting balls assigned distinct colors. Proposition 2 establishes the upper bound. We refute the lower bound without changing the model.

**Theorem.** For n=11 the half-radius chromatic number is exactly 5, not 6. For 2<=n<=10 it equals ceil(n/2); hence 11 is the first counterexample among nontrivial complete graphs. Moreover for every positive integer k,
```
chi_(1/2)(Gamma(K_(11k))) <= 5k < ceil(11k/2).
```
For any c-color cover of K_n (n>=2),
```
n(n-1)/2 <= c(n-1) + max(0,c(c-3)/2).
```
In particular its asymptotic color density is bounded below by sqrt(2)-1 and above along multiples of 11 by 5/11.

## 2. A forest inequality

A same-color pair of closed radius-1/2 balls must have center distance strictly greater than 1: the midpoint of a shortest path would otherwise lie in both balls. A vertex-centered ball covers half of each incident edge. An interior center on uv at distance t in (0,1/2) from u is represented by u->v with offset t; its ball covers u and the first 1/2+t of uv measured from u, and the first 1/2-t of every other edge incident to u. A midpoint center covers both endpoints and the whole edge, but no positive-length segment of another edge.

Fix one color. It has at most one vertex-centered ball, since in K_n any two distinct vertices have distance 1. Two interior centers of that color cannot lie on the same edge. Direct each support edge from the nearer endpoint towards the farther endpoint, choosing either orientation for a midpoint. There is at most one outgoing arc at a vertex: two such balls would both contain that vertex. Also a vertex at the head of a midpoint arc has no outgoing arc, for the same reason. If arcs u->v and v->w are both directed from strictly nearer endpoints, separation along v implies
```
(1-t_u)+t_v > 1, so t_v > t_u.
```
Thus the directed graph has no directed cycle (a cycle cannot use a midpoint arc either). With outdegree at most one, an undirected cycle of support edges would force a directed cycle, because its number of edges equals its number of vertices. Consequently the support edges of this color form a forest. If the color has a vertex center at a, none of its interior supports is incident to a: the distance from a to any such interior center is less than 1. Therefore this forest has at most n-2 edges if it has a vertex center, and at most n-1 otherwise.

Let k be the number of vertices at which some ball is centered, and l the number of colors having a vertex-centered ball. Then k<=l<=c. An edge uv without any interior center on it must have vertex-centered balls at *both* endpoints. Indeed its coverage comes through its endpoints; a ball not centered on the edge covers an initial segment of length at most 1/2 from an endpoint, achieving exactly 1/2 only when centered there. There are finitely many balls, since each contains an endpoint and each endpoint lies in at most one ball of each color. Hence if either endpoint has no vertex center, there is an uncovered interval. At least binom(n,2)-binom(k,2) edges therefore have interior supports. Summing the forest bounds across colors (duplicates across colors only increase the sum) gives
```
binom(n,2)-binom(k,2) <= c(n-1)-l <= c(n-1)-k.
```
The function binom(k,2)-k=k(k-3)/2 is convex on 0<=k<=c, with maximum max(0,c(c-3)/2). This proves the claimed bound.

If c<ceil(n/2), then n>=2c+1, so binom(n,2)-c(n-1)>=(n-1)/2>=c. For c=1,2,3,4 the bound on this difference is respectively 0,0,0,2, all strictly less than c. Hence any counterexample has c>=5 and n>=11. Combining the lower bound with Proposition 2 of the source proves the exact value through n=10. At n=11, four colors are impossible, since 55>4*10+2=42. A five-color cover follows.

## 3. Explicit K11 construction

Label vertices A={0,1,2,3,4} and B={5,6,7,8,9,10}. Use colors i=0,...,4. In color i place a ball centered at vertex i, and use the following tree T_i on all vertices except i. Each row lists the nine edges of one tree.

| i | edges of T_i | selected leaves |
|---|---|---|
|0|1-5, 1-10, 2-7, 3-5, 3-6, 4-5, 4-8, 7-8, 7-9|6,10|
|1|0-6, 0-9, 2-10, 3-8, 4-6, 4-7, 5-8, 8-9, 8-10|7|
|2|0-7, 0-8, 1-7, 3-10, 4-9, 5-9, 6-9, 7-10, 9-10|8|
|3|0-5, 1-8, 1-9, 2-6, 2-8, 4-10, 5-6, 5-7, 5-10|9|
|4|0-10, 1-6, 2-5, 2-9, 3-7, 3-9, 6-7, 6-8, 6-10|5|

The rows partition the 45 edges with at least one endpoint in B. Each is connected on its ten specified vertices, so is a tree. Root T_i at vertex 5+i, and orient toward the root. The selected leaves are non-root leaves whose parents belong to A; their disjoint union is B. These elementary finite assertions can be checked from the table or by the exact certificate.

For each non-root vertex u of T_i, put a color-i ball on the edge to its parent v, at distance t(u) from u, where
```
t(u)=1/100 if u is a selected leaf of T_i;
t(u)=(20-depth_Ti(u))/100 otherwise.
```
All offsets are in (0,1/2), since each tree has ten vertices. On a parent arc, if the parent is not the root, the offset strictly increases: non-selected vertices have offsets between 11/100 and 19/100, selected leaves have offset 1/100, and no selected leaf is a parent. Every edge of the tree supports exactly one ball.

**Separation.** The vertex ball at i is disjoint from all other color-i balls, because all interior supports avoid i, and their centers are at distance greater than 1 from i. For two interior balls of a color, their support edges are distinct, and the nearer endpoints are distinct. A shortest path between the centers goes through an endpoint of each support. If these endpoints are distinct, the length is at least 1 plus two strictly positive offsets. If they coincide and both are farther endpoints, the path has length (1-t_u)+(1-t_w)>1. If the common endpoint is the farther endpoint of one and nearer endpoint of the other, the centers represent consecutive arcs, so the distance through it is (1-t_u)+t_v>1 by strict offset increase. The case where both nearer endpoints coincide is excluded. Thus all possible paths have length greater than 1 and same-color balls are disjoint.

**Coverage.** Every vertex of A has a vertex-centered ball, and every vertex of B has a selected-leaf ball with offset 1/100. Edges between A vertices are covered by the two vertex balls. Every other edge is a tree arc u->v, whose ball covers from u for length 1/2+t(u). If t(u)=1/100, v belongs to A, and the vertex ball there covers the remaining segment. Otherwise t(u)>=11/100, while v has a ball centered at distance at most 1/100 from v (zero if v is in A); it covers from v for at least 1/2-1/100. These two segments cover the entire edge. All 55 unit intervals are covered. This is a five-color cover, as required.

The [exact independent-geometry checker](../sims/verify_k11.py) constructs all 50 centers, computes pairwise distances via the two support endpoints (including a direct same-edge route), and unions the integer-scaled coverage intervals on each of 55 edges. It reports minimum same-color distance 101/100 and full coverage. The proof above is analytic apart from the explicit finite tree table.

## 4. Infinite family

Take k disjoint blocks of 11 vertices, each equipped with the construction above and its own disjoint palette of five colors. Each vertex v has a distinguished minimum-offset color h(v): its vertex-centered color if v is in A, and its selected-leaf color if v is in B. Within a block no h-class has more than three vertices.

For every pair of blocks, all cross edges between their A-vertices already have coverage. Orient the other cross edges so that at every vertex at most five cross arcs point out towards the other block, as follows. Index each A by 0,...,4 and each B by 0,...,5. Between B on the left and B on the right, direct left b to right b' if b'-b modulo 6 belongs to {0,1,2}; direct the remaining arcs from right to left. Each B has three outgoing arcs to the opposite B. For an A-B pair of sides, direct b->a exactly when a equals b or b+1 modulo 5, and otherwise a->b. Each B has two outgoing arcs to the opposite A, and each A has at most four outgoing arcs to the opposite B. Thus the bound holds.

At each vertex u assign distinct colors from the *target block's* palette to all its outgoing arcs into that block, forbidding h(v) for arc u->v. Such an assignment exists: at most five targets, each has four available colors; Hall's condition holds for subsets of size at most four, and any five targets cannot all forbid the same color because each h-class has size at most three. On each cross arc put a ball of its assigned color at distance 2/100 from u.

For any color, all new balls originate outside its home block, with distinct nearer endpoints, and their farther endpoints lie within its home block. Their offsets are 2/100. They are mutually disjoint by the same endpoint-distance argument. Their interactions with the original balls of that color can occur at a shared endpoint only if the new arc points at an original support endpoint. If this is the nearer endpoint of an original interior ball, that ball has offset at least 11/100, since the distinguished color at the target is forbidden. Thus separation is strict. If it is the farther endpoint, the sum of distances exceeds 1. A new arc cannot target the vertex center of that color, by the same forbidden-color condition. All paths via distinct endpoints again exceed 1. This proves same-color disjointness. Each new ball covers 1/2+2/100 from its origin, and the minimum-offset ball at its target covers at least 1/2-1/100 from that target, completing coverage. Edges within blocks remain covered. This proves the infinite family.

Finally, since chi<=ceil(n/2) by the source, dividing the forest inequality by n^2 and taking subsequences gives liminf chi/n >= sqrt(2)-1 (solve 1/2<=x+x^2/2). No claim of an exact asymptotic constant or exact values at arbitrary larger n.

## 5. Scope and priority

Original statement and closed-ball convention checked directly in arXiv:2501.14554v2, Section 2 and Section 3.3, on 2026-12-05. Scoped searches for the paper identifier and continuous complete-graph chromatic conjecture/counterexamples returned the original paper and open-problem listings, not a resolution. The 2018 Faulkner thesis is a cited predecessor and has not yet been assessed in full. This is a complete author-level disproof of the exact 2025 conjecture, with exact finite witness and a smallest-order proof, not an internally verified or externally peer-reviewed result. Independent reviewers should verify source identity and scope, reconstruct the forest and geometric arguments, and assess novelty including the thesis and newer publications.
