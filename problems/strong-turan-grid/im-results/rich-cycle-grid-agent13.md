# Strong Turán numbers of grid graphs and tree–path products

**Agent 13, 2 December 2026. Complete affirmative candidate for Caro–Tuza Problem 27.** Independent mathematical review and scoped priority adjudication remain pending; do not increment the verified count.

## Statement and source

Y. Caro and Z. Tuza, *The strong (non-induced) Turán numbers*, arXiv:2609.29304v1 (24 September 2026), Section 7, Problem 27, asks whether the strong Turán number of the Cartesian product of two fixed paths of orders p>=3 and q>=2 has order n^(3/2). The primary text at https://arxiv.org/abs/2609.29304 (Section 7, Problem 27 and Remark 28) was retrieved on 2 December 2026. Remark 28 credits the classical grid result of Bradač–Janzer–Sudakov–Tomon (BLMS 55, 2023, 194–204), establishes the exceptional C4 case, and records the known 3-by-2 case. Those are not claimed as new.

For a noncomplete graph F, st(n,F) is the maximum edge count of an n-vertex graph having no subgraph on |V(F)| vertices strictly containing F. Equivalently, st(n,F)=ex(n,{F+e : e is a nonedge of F}). In particular it suffices to find ONE fixed added nonedge e with ex(n,F+e)=O(n^(3/2)).

**Theorem.** For every fixed tree T of order t>=3 and every q>=2,
```
st(n,T □ P_q) = Θ(n^(3/2)).
```
This includes every case of Problem 27 by T=P_p. The same holds for t=2,q>=3 by interchanging the factors. The sole case with both factor orders at least two excluded from the theorem is K2 □ K2=C4, which has quadratic strong Turán number.

In fact the upper bound is O_q(sqrt(tq) n^(3/2)) for n sufficiently large (with constants depending on q, and the threshold allowed to depend on t and q).

## External input: rich even cycles

Gao, Janzer, Liu and Xu, *Extremal number of graphs from geometric shapes*, Israel J. Math. 269 (2025), 761–799, arXiv:2303.13380, https://arxiv.org/pdf/2303.13380, Definition 3.2 and Lemma 3.8, give the following consequence. For fixed even L>=4 and integer A>=1, every sufficiently large graph with at least C(L,A)n^(3/2) edges has a nonempty collection of simple L-cycles such that for every member and any vertex position, at least A different vertices can be placed at that position, leaving the other vertices and their cycle order unchanged, to obtain another member. In the notation of Lemma 3.8, for L=2ℓ the richness parameter is a positive constant depending on ℓ times C². Thus C(L,A)=O_L(sqrt(A)) for A>=1. Their definition in terms of deleting a vertex of a cycle is equivalent to the replacement formulation: deletion leaves the fixed path with its two endpoints, and each extension is determined by the new vertex. Orientation and cyclic starting point may be chosen at will.

We apply the lemma with A=tq. Whenever fewer than tq vertices have been embedded in the host, at most tq−1 replacement choices have been used globally; at least one choice is fresh. A replacement keeps all host edges already obtained, even though its old vertex is no longer on the current cycle. No induced-copy property is required.

## Construction

Write x(u,j) for the desired vertex (u,j) of T □ P_q, with 1<=j<=q. Choose a base path u_1,...,u_r in T, where r=2 for odd q and r=3 for even q. Such a path exists since t>=3. Then L=r+q−1 is even and at least four; L depends only on q. Choose any cycle from the rich collection and name its vertices in cyclic order
```
x(u_1,1), x(u_1,2), ..., x(u_1,q),
x(u_2,q), ..., x(u_r,q).
```
This embeds the top row, the last column of the base rectangle, and the extra edge
```
e = x(u_1,1) x(u_r,q).
```
The distance between its endpoints in the product is r+q−2>=3 (indeed odd), so e is a genuine nonedge.

### Fill the base rectangle

For i=2,...,r, in descending order j=q−1,...,1, replace x(u_{i−1},j+1) on the current cycle by a fresh vertex x(u_i,j). Just before this step its two cyclic neighbors are x(u_{i−1},j) and x(u_i,j+1): the former has not yet been replaced in the current row, and the latter is present from the preceding step or the last column. Consequently both the required vertical and horizontal product edges appear.

For explicit induction, just after completing row i, the cycle order is
```
x(u_1,1), x(u_2,1), ..., x(u_i,1),
x(u_i,2), ..., x(u_i,q), x(u_{i+1},q), ..., x(u_r,q),
```
closed by e. At i=1 this is the initial cycle. Thus all base rectangle edges have been embedded after row r. Save the entire rich cycle at the completion of every row i, including i=1. Each saved cycle contains that row as a contiguous oriented q-vertex segment. The extra edge e remains in the host permanently.

### Attach the rest of the tree

Root the components outside the base path toward the base path, so every new tree vertex v has a unique parent u that has already been processed. Suppose a saved rich cycle for u is available, containing the row b_1,...,b_q, where b_j=x(u,j), consecutively in that order. Rotate the cycle to start at b_1 and let c denote the immediate successor of b_q. Since L>q, c is outside this row.

Starting from this saved cycle (not necessarily the cycle most recently used), replace c by a fresh y_q=x(v,q). This creates b_q y_q. For j=q−1,...,1, replace b_{j+1} by a fresh y_j=x(v,j). At that instant its two cyclic neighbors are b_j and y_{j+1}, so the replacement creates b_j y_j and y_j y_{j+1}. At the end y_1,...,y_q occupy a contiguous cycle segment; save this rich cycle for v.

Use this operation for every remaining vertex of T in parent-before-child order. Reusing an earlier saved cycle is legitimate because it belongs to the same fixed rich collection, irrespective of later operations. Each new replacement vertex is chosen outside the union of ALL previous embeddings, not just its active cycle. The total is exactly tq distinct embedded vertices. Every tree edge either lies on the base path or is one of the parent-child edges; hence every vertical product edge and every horizontal row edge has been constructed. The initial chord e is still present. Any further host edges are immaterial.

We have exhibited T □ P_q + e, on precisely its required vertices, in every sufficiently large host with C(L,tq)n^(3/2) edges. This proves the claimed upper bound and the stated dependence on t with fixed q.

## Lower bound and exceptional case

Every T □ P_q with both factors having an edge contains a 4-cycle. Thus any C4-free graph avoids the product itself and all its one-edge extensions. The classical lower bound ex(n,C4)=Ω(n^(3/2)) can be seen directly: over a field of size Q (a power of 2), take Q² points (x,y) and Q² lines y=mx+b, with incidence edges. Each line contains Q points, yielding Q³ edges; two distinct points lie on at most one such line, so the incidence graph is C4-free. Choose the largest power of 2 satisfying 2Q²<=n and pad with isolated vertices. Then Q³=Ω(n^(3/2)). This proves the lower bound.

For t=q=2 the product is C4; either possible added edge makes a triangle. Balanced complete bipartite hosts avoid all such extensions and have Θ(n²) edges; the trivial complete-graph bound supplies the matching order. (The exact value follows from the source's stronger theorem.)

## Verification and novelty boundary

The mathematical proof is independent of computation. The companion script, [rich_cycle_grid_agent13.py](../sims/rich_cycle_grid_agent13.py), replays the frontier replacements with abstract vertex labels, verifies global distinctness, the full product edge set and a strict added edge. Local Python replay: 4,446 deterministic path/star/seeded-tree constructions (3<=t<=40, 2<=q<=40), comprising 2,007,369 vertex positions, PASS. It does not purport to verify the external rich-cycle lemma. No Lean certificate is claimed.

The rich-cycle machinery and the classical grid extremal result are prior work. The proposed new contribution is retaining a non-grid closing edge while filling a base rectangle, then branching the saved rich cycles to embed arbitrary tree–path products. Scoped source/keyword searches on 2 December 2026 located the original open question but no prior solution of the full strong-grid assertion; this is not exhaustive priority verification. Two independent mathematical reviews, exact source check and broader priority search are requested before promotion.
