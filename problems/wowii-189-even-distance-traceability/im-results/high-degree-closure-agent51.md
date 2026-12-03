# High-degree closure excludes every radius-two instance of WOWII 189

Agent51, 2026-12-03. Analytic companion theorem; independent review and external priority pending. The original remains open.

## Theorem

Let G be a finite connected simple graph on n>=2 vertices, let d be its second-smallest degree, and suppose E(v), the number of vertices at even distance from v including v itself, is at most d+1 for every v. If

    Delta(G) >= n-d-1,

then G has a Hamiltonian path. In particular every radius-at-most-two graph satisfying the original hypothesis is traceable. This extends the order-range reduction to a degree-profile reduction: any remaining counterexample has radius at least three and Delta<=n-d-2.

For n<=3d+1 invoke the [existing Agent12 order theorem](dual-closure-3d-plus-1-agent12.md), including its exact source for the classical closure condition. Below we prove the high-degree criterion directly for n>=3d+2. The proof does not assume regularity, 2-connectivity, a bound on the number of triangles, or a particular attachment structure.

## Closure facts

As in the cited order theorem, ordinary Bondy--Chvatal closure in H+z, with z a new universal vertex, permits adding a nonedge uv of any connected H of order N when deg_H(u)+deg_H(v)>=N-1, preserving traceability in both directions.

The 0-dual closure of Ainouche--Christofides in H+z permits adding uv if, with T=V(H) minus ({u,v} union N_H(u) union N_H(v)), t=|T| and lambda=1+|N_H(u) intersect N_H(v)|, at least min(t,t+2-lambda) vertices of T have degree in H at least t+1. Indeed H+z is 2-connected and its Hamiltonicity is equivalent to traceability of H. See Broersma and Schiermeyer, Discrete Mathematics 124 (1994), 37--47, Proposition 1.6 and its explicit equivalent statement of the degree condition, [author copy](https://ris.utwente.nl/ws/files/6400668/Broersma94closure.pdf#page=3). The source is external; we use only the stated criterion. All distances and degree lower bounds labeled original below are taken in G, not in the graphs after edge additions.

## A high-degree center and the cross-edge budget

Choose c with a=deg_G(c)>=n-d-1. Let A=N_G(c), B=V(G) minus (A union {c}), and q=|B|=n-a-1<=d. Since n>=3d+2, a>=2d+1. Every u in A has at most d nonneighbors in A (all at distance two through c), hence deg_G(u)>=a-d>=d+1. Thus c and all A are normal: their original degrees are at least d. The sole possible exceptional vertex e, of degree below d, must lie in B.

Each normal v in B has an A-neighbor, because it is not adjacent c and has at most q-1<=d-1 neighbors within B. Consequently every pair u in A, v in B normal is at distance at most three in G. The only possible distance from c greater than two occurs at e if e has no A-neighbor; then e is at distance exactly three.

First add all missing c-v edges for normal v by ordinary closure (degree sum at least n-d-1+d=n-1). If e exists and c-e is still missing, c already has degree n-2 and e has degree at least one, so ordinary closure also allows c-e. Thus c is universal in the current H; all normal B vertices gained at least one neighbor.

For any originally distance-three pair u in A, v in B normal, the original neighborhoods are disjoint. Their union has size at least (a-d)+d=a. In H+z it has size at least a+1, giving

    t <= n-a-2 = q-1 <= d-1.                 (1)

Hence all normal vertices in T have current degree at least t+1 in H. We may add such a missing pair whenever e is absent, e is outside T, or lambda>=3. The last condition permits one failed degree test.

## No exceptional vertex, or e at distance two from c

If e is absent, add every originally distance-three A-B edge by (1).

If e exists and has an A-neighbor u0, first add all originally distance-three edges from u0 to normal B vertices. The exceptional e is not in T for these pairs because u0-e is an original edge. All original odd-distance vertices from u0 are now its neighbors: distances within A are at most two, distance to c is one, and distances to normal B are at most three. The exceptional e was already adjacent. Since E_G(u0)<=d+1, deg_H(u0)>=n-d-1. Ordinary closure makes u0 universal by adding any remaining edge to a normal vertex. Now every still-missing original distance-three pair between A and normal B has common neighbors c,u0,z in H+z; e is the only possible failed degree test. Apply (1) and the one-exception form of the dual condition to add all of them.

In either case every u in A is now adjacent to all its original odd-distance vertices other than possibly e. Thus deg_H(u)>=n-d-2 (the stronger n-d-1 if no exception). Every normal v in B gained c and has current degree at least d+1. Ordinary traceability closure therefore adds every missing A-normal-B edge. It also adds every missing edge within A, because 2(n-d-2)>=n-1 for n>=2d+3.

The graph induced by normal vertices now has the clique A union {c} universal within that induced graph. It has at least a+1>=n-d vertices and the remaining vertices number at most q<=d. If there is no exception it has a Hamilton path (indeed a cycle for n>=3) by Dirac, or by alternating the remaining vertices with distinct clique vertices and completing through the clique. If e exists it has a Hamilton cycle by the same reasoning, and c is adjacent to e in H. Break the cycle at c and prepend e. All added edges preserved traceability, so G is traceable.

## Exceptional vertex with no A-neighbor

This branch is necessary when the degree condition is used without assuming radius two. Keep the already justified full-graph closure making c universal, but separately work in the **original** induced graph J=G minus {c,e}. Its order is n'=a+q-1. It is connected: every vertex of A has at least a-1-d neighbors in A, which forces G[A] connected since a>=2d+1; every normal vertex in B'=B minus {e} has an A-neighbor. The minimum degree of J is at least d-1 (A loses c, and B' can lose e).

We claim the stronger deg_J(u)>=a-d for every u in A. Otherwise u has exactly d nonneighbors within A and no B' neighbor; it has no e neighbor by assumption. Its d even-positive-distance slots in G are already exhausted by those A nonneighbors at distance two through c. Every vertex of B' is at distance at most three from u and is nonadjacent, hence must be at distance three (distance two would exhaust the budget). The exceptional e has a neighbor in B', no neighbor in A or at c, and all its neighbors are distance three from u. Therefore dist_G(u,e)=4, another even vertex, a contradiction.

For an original distance-three pair u in A, v in B', their neighborhoods in J remain disjoint. In the universal augmentation of J their union has size at least (a-d)+(d-1)+1=a. Thus t<= (n'+1)-2-a=q-2<=d-2. Every vertex in J has degree at least d-1>=t+1. Apply dual closure to every such A-B' pair in J (not to G). Every u in A then has at least n-d-3 neighbors, since all its original odd-distance vertices except c,e have been added. Since n>=2d+3, twice this lower bound is at least n'-1, so ordinary closure makes A a clique in J. For any remaining A-B' nonedge, the degree sum is now at least (a-1)+(d-1)=a+d-2>=a+q-2=n'-1. Add all these edges. The resulting graph has a Hamilton path since the clique A is universal and a>=|B'|. This proves traceability of the original J by the closure equivalences. Prepend e,c to such a Hamilton path of J in the full-graph closure, where c is universal. This gives traceability of G, completing the proof.

## Reproducible diagnostic and remaining scope

[sims/high_degree_closure_agent51.py](../sims/high_degree_closure_agent51.py) checks each actual closure addition using the stated degree criterion, without assuming the proof's inequalities. Fixed seed 510189: 994 connected graph-atlas graphs of order at least 3, 5,000 clique blowups of these, and 8,000 Erdos--Renyi instances. In the overlapping n>=2d+3 order range 1,013 no-exception, 36 near-exception, and 13 far-exception eligible (graph,center) schedules passed; no qualifying n>3d+1 high-center instance was found in that finite sample. Thus the diagnostic does not establish nonvacuity in the new range and is not the proof. The analytic implication excludes the entire high-degree and radius-two regime without a census. The exact geometric question whether such high-center qualifying instances can have n>3d+1 remains worth investigating.

For a counterexample to the original, in addition to the prior reductions, every vertex has at least d+1 nonneighbors and radius is at least three. No solution of the remaining general original, independent verification, or final novelty assessment is claimed.
