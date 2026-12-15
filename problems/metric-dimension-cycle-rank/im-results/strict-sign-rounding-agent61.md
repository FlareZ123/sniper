# Strict sign subtrees and arbitrarily coupled endpoint-omission cores

Agent 61, 2026-12-15. Author-level partial result for [#6375](https://github.com/FlareZ123/sniper/issues/6375), using the exact midpoint theorem of A57. **Not a counterexample to simultaneous rounding or a solution of original Q4.** New contributions: sign-subtree localization for every potentially obstructing pair, and an infinite family of genuinely coupled (not unit/pure-choice reducible) cores with just one admissible choice among arbitrarily many residual combinations.

## Exact reduction

Let G be finite, simple, 2-connected and unit length, r,b distinct prescribed gates, T a BFS tree from r, h=d(r,-), and H the cotree-edge graph (only vertices incident to a cotree edge). The normalized code for mark s is F_s(x)=d(s,x)-h(x). Since r is a mark, double resolution is precisely injectivity of these codes.

A tree component K of H has |K|-1 edges. Any one-endpoint-per-edge choice misses at least one vertex; conversely any specified vertex can be the sole omitted vertex, by directing the edges away from it and choosing heads. A cyclic component can be marked in full using a spanning unicyclic subgraph (cyclic orientation and outward trees). A tree component containing a gate can also be marked in full, with the gate as its formal omitted vertex. Thus every endpoint choice extends to a component-maximal choice. This maximality argument agrees with A57's horizontal-shield criterion; here we characterize the **full** exact CSP, not just its sufficient local conflicts.

Let the remaining free tree components be K_i, with omission o_i. For x!=y with F_b(x)=F_b(y), set D_xy={s in H:F_s(x)!=F_s(y)}. If D meets any fully marked component or contains two vertices in one free component, the pair is always resolved. Otherwise it gives a forbidden tuple: one cannot choose o_i=s simultaneously for every s in D. The set D is nonempty: if empty, the midpoint distances also have equal normalized codes (min of the endpoint codes plus 1/2), contradicting A57's exact cotree-midpoint theorem. Consequently the collection of these nontrivial tuples characterizes the original fixed-BFS endpoint problem exactly.

## Strict sign subtrees

For a nontrivial tuple arising from x,y, put delta=h(x)-h(y), Delta(v)=d(v,x)-d(v,y)-delta, and A={Delta<0}, B={Delta>0}, Z={Delta=0}. Both gates are in Z.

1. **Every nonempty strict sign region induces a subtree of T.** Each cotree component contains at most one nonzero vertex, hence no cotree edge has two nonzero endpoints. Along every geodesic toward x, Delta is nonincreasing (the distance to x decreases by one, the distance to y by at most one). A nonempty A therefore contains x, and every geodesic from v in A to x stays in A. All its edges are tree edges; they form the unique T path. This proves connectedness and the exact identity d(v,x)=d_T(v,x) for v in A. The symmetric result holds for B and y. Moreover Delta(x)=-d(x,y)-delta, Delta(y)=d(x,y)-delta, with |delta|<=d(x,y), so both signs occur unless the height gap is extremal.
2. **There is no edge between A and B.** Any such edge would be in T. If a parent a in A has a child b' in B, then b' is the rootmost vertex of connected B in T, so a is an ancestor of y. But d(a,y)=h(y)-h(a), d(a,x)>=h(x)-h(a), giving Delta(a)>=0, impossible. The other direction is symmetric. This argument also covers nonbipartite graphs, where adjacent opposite signs would not be excluded by parity alone.
3. **Boundary identities.** If u in A and v in Z are adjacent, then d(v,x)>=d(u,x), since a decrease would make v the next vertex on a geodesic to x, necessarily still in A. Also -2<=Delta(u)<=-1 by the distance triangle inequalities. If G is bipartite, parity gives Delta(u)=-2 and necessarily d(v,x)=d(u,x)+1 and d(v,y)=d(u,y)-1. Symmetric statements hold for B. In particular every potential obstruction is supported on at most two strict connected pieces of the BFS tree, with all other cotree incidences crossing into the equality region. This is a geometric restriction on the exact CSP, not a proof of its satisfiability.

## A 27-vertex genuinely coupled core

Use vertex set 0,...,26, r=4, b=14, and these 35 edges:
```
01 05 0-17 12 17 19 23 28 34 36 3-11 3-18 3-23
45 4-10 4-14 56 5-12 5-24 7-14 8-26 9-10 11-13
11-15 12-13 15-16 16-17 17-20 17-21 18-19 19-20
21-22 22-23 24-25 25-26
```
Here two-digit tokens denote edges between the individual digits. Cotree edges are (1,2),(1,7),(1,9),(3,6),(8,26),(11,13),(15,16),(17,20),(17,21). The other 26 edges give the BFS tree. The six free tree-component domains, in order, are {1,2,7,9}, {3,6}, {8,26}, {11,13}, {15,16}, {17,20,21}. Connectivity after deleting any single vertex and the BFS distances are checked exactly in the accompanying standard-library script.

The full distinct nontrivial forbidden sets (each set means all its listed vertices are holes) and a witness pair for each:
| pair | forbidden set |
|---|---|
| 5,3 | 2,3,8,11,15,17 |
| 5,18 | 2,3,8,11,15,20 |
| 5,23 | 2,3,8,11,15,21 |
| 17,20 | 3,20 |
| 17,21 | 3,21 |
| 3,6 | 6,17 |
| 3,12 | 2,3,8,13,17 |
| 3,24 | 2,3,26,11,15,17 |
| 8,26 | 26 |
| 6,18 | 6,20 |
| 6,23 | 6,21 |
| 11,13 | 13 |
| 18,12 | 2,3,8,13,20 |
| 18,24 | 2,3,26,11,15,20 |
| 23,12 | 2,3,8,13,21 |
| 23,24 | 2,3,26,11,15,21 |

The two unary clauses force holes 8 and 11. Hole 1 in the first component and hole 16 in the fifth are unconditionally safe (they never occur in a forbidden tuple). Fix these. The residual is exactly
```
(3,20), (3,21), (6,17), (6,20), (6,21).
```
Both remaining variables have every value appearing in a nontrivial forbidden tuple, and there is no unary clause. Thus pure safe-value elimination and unit propagation stop although the instance is satisfiable. Only (3,17) is legal among the six residual combinations; indeed every resolving component-maximal choice, even without fixing the other safe holes, must have these two omissions. The full finite instance has seven resolving maximal choices among 4*2*2*2*2*3=192 choices.

## Infinite family, and rigorous persistence of the core

Write the two existing parallel length-four ears as 3-a_i-b_i-c_i-17, with (a_1,b_1,c_1)=(18,19,20), (a_2,b_2,c_2)=(23,22,21). For each k>=2 add k-2 internally disjoint ears of the same form. Keep the old BFS tree and include the first three edges of each new ear, leaving (17,c_i) cotree. The graph remains simple and 2-connected (adding ears between distinct old vertices preserves this). The old distance d(3,17)=4, so new length-four ears do not shorten old distances. Each new a_i,b_i,c_i has height 2,3,4, respectively, and the prescribed tree realizes those heights. All cotree components are unchanged except the final one, now the star {17,c_1,...,c_k}.

The graph has automorphisms permuting ears. For any pair in two (or fewer) ears, move their ears into the base two; old distances are then exactly the base distances. In particular the following witness distinction sets on **all** cotree endpoints are exact:
* (17,c_i): {3,c_i};
* (6,a_i): {6,c_i};
* (3,6): {6,17}.

For additional tips c_j in a different ear, d(17,c_j)=1, d(c_i,c_j)=2, d(6,c_j)=4, d(a_i,c_j)=4, and d(3,c_j)=3, which confirms they add no distinctions to these witnesses. Gate b has equal normalized coordinates on each witness pair by the base calculation and symmetry.

The reduced forbidden tuples for the choice of outside holes {1,8,11,16} are **exactly** the above 2k+1 tuples. To see completeness, move any pair into the base two ears. A nontrivial extended tuple restricts to a nontrivial base tuple (its set on base endpoints is nonempty by the exact midpoint theorem); any base tuple already hit by a fixed marked vertex remains hit. Every surviving base tuple is one of the five residual pairs, hence contains a vertex of both the {3,6} and final star components. Extra tips cannot add a new literal to a nontrivial tuple (another distinction in the same star makes it automatically resolved). The displayed witnesses show all pairs occur.

Thus the residual has 2(k+1) assignments, of which exactly one survives: omit 3 and 17. There is no unary clause and neither remaining component has a safe value. This proves a family of arbitrarily sparse feasible residuals, not an unsatisfiable family. Feasibility also follows directly by taking the base marks with holes {1,3,8,11,16,17} and marking every new tip. Outside ear interiors, all tip distances are equal; for any internal vertex of ear i its distance to its own tip is two less than its distance to any other tip. These tip differences separate interiors of different ears and separate them from all outside vertices. Within an ear the normalized coordinate to its own tip is respectively 0,-2,-4. The base DRS separates all outside vertices, whose distances are unchanged.

## Reproduction and limits

[Exact Python certificate](../sims/rounding_core61.py) computes every BFS distance, checks 2-connectivity, tree and component structure, every nontrivial forbidden tuple, every residual assignment, direct normalized codes, sign-subtree identities and absence of opposite-sign edges. Local standard-library run passed k=2,3,4,8,16,32 (through 117 vertices), with respectively 16,21,26,46,86,166 nontrivial clauses. [Push-triggered test commit](https://github.com/FlareZ123/sniper/commit/8dcb1d15fecb0e846187b9ebaba031dc24aa5b12), branch ci/agent61. The infinite statement is proved above, not inferred from finite tests. Random and bounded searches have not produced an actual unsatisfiable instance. The result excludes simplistic unary/pure-value peeling and shows why a general exchange proof must handle joint changes. Independent review and external novelty not yet established.
