# General fixed-BFS obstruction owners and linear-in-order exact CSP

Agent 61, 2026-12-15. Author-level theorem for [#6375](https://github.com/FlareZ123/sniper/issues/6375), complementing [strict sign subtrees and coupled cores](strict-sign-rounding-agent61.md), [A57's horizontal-shield criterion](horizontal-shield-agent57.md), and [A5's pure-terminal theorem](complete-arbitrary-terminal-agent5.md). Exact reduction for arbitrary 2-connected unit graphs, including horizontal edges and nonterminal merges; not a universal feasibility proof.

## 1. Statement

Use a fixed BFS tree T, h(v)=d(r,v), second gate b, cotree-edge graph H and component-maximal marking. A nontrivial pair x,y means equal normalized code at b, nonempty distinguishing set D on H endpoints, D avoids fully marked components and has at most one vertex per remaining free tree component. Such a pair gives exactly the forbidden tuple D of omissions. Set delta=h(x)-h(y), Delta(v)=d(v,x)-d(v,y)-delta. By the strict-sign theorem the strict regions are disjoint connected subtrees of T with no edge between them. No cotree edge has two nonzero endpoints. All gates and fixed marks have Delta zero.

Write R(x)={v:d(x,v)=h(v)-h(x)} for the rising cone, P(x) for the T descendant subtree (including x), Q(z) for lower cotree neighbors of z, and p(z) for the T parent. A pure sink has only lower neighbors. A shielded vertex has a horizontal neighbor; every horizontal edge is cotree.

**Theorem.** Every nontrivial pair has |delta|<=1. It belongs to at least one of the following three owner families, whose designated owner belongs to D and is unshielded.

* Unequal: with h(x)=h(y)+1, R(x)=P(x), with no horizontal contact and every cotree incidence from that cone going to a lower equality vertex. Every T leaf z in P(x) is a pure sink, and Q(z) is nonempty and contained in R(y). In fact this containment holds at every cotree endpoint z in P(x). Any such leaf z can own the pair: x is its T ancestor, y one level lower tightly reaches every cotree parent. The pair is distinguished at z.
* Ordinary (equal heights with common rising descendant): let j be the minimum height of R(x) intersect R(y). Every such first common vertex w has its tree parent p(w) on one exclusive side and a cotree lower parent u on the other. The portions of both rising paths below j are T paths. Thus the two roots are distinct same-height T ancestors of u and p(w), respectively, with no other lower cotree parent of w in either cone. The owner u is unshielded and distinguishes. The vertex w is allowed to be a nonsink.
* Critical equal (disjoint rising cones): both cones are full T subtrees, with no horizontal contact and only incoming cotree incidences. Among their cotree endpoints choose a vertex z of minimum height H0, in one cone, say R(x). Then p(y) tightly reaches every q in Q(z), while y does not tightly reach z. The owner z is unshielded, with x its T ancestor and y a same-height comparator. The vertex z is allowed to be a nonsink.

These families give exact candidate ownership: retain only nontrivial pairs and assign each one any owner guaranteed by the theorem. A component state omitting v is certified when every pair assigned to v is separated by some selected mark. A full assignment is a DRS iff all its omitted owners' lists are certified, since a selected owner separates its own pair. This generalizes the terminal candidate organization but does not assert that every owner list has a feasible local state.

## 2. Proof

### Unequal heights

Take delta>0. For every v in R(x), the height bound d(v,y)>=h(v)-h(y) gives Delta(v)<=-2delta<0. Hence every vertex in R(x) is strict. A vertical cotree edge rising out of it would have its upper endpoint also in R(x), forbidden. Thus every rising path from x is a T path and R(x)=P(x). A horizontal edge from v in this cone to w has Delta(w)<=1-2delta<0 by the route via v and the height bound from y, again a forbidden cotree edge with two strict endpoints. Thus the cone has no horizontal contact.

A leaf z of P(x) is a T leaf of G. Minimum degree two forces a cotree edge there, and every such edge is incoming vertical. In particular z is a pure sink. More generally, for any cotree endpoint z in the cone and q in Q(z), q is an equality vertex. Set i=h(x), H0=h(z). The route via z gives d(x,q)<=H0-i+1=h(q)-i+2. Then equality at q gives

    h(q)-h(y) <= d(y,q)=d(x,q)-delta <= h(q)-h(y)+2-2delta.

Consequently delta=1 and both inequalities are equalities. This holds for every incoming contact, proving Q(z) subset R(y). Since both roots reach a leaf z tightly (y via any q), its normalized codes are h(z)-2h(x) and h(z)-2h(y), which differ by two.

### Equal heights: first common rising vertex

Let i=h(x)=h(y). A vertex in one rising cone but not the other is strict, by tightness on exactly one side. If the cones have a first common vertex w at height j, all their vertices below j are strict. No rising cotree edge can occur on those portions of the paths. Each root reaches w by a predecessor at height j-1, and those predecessors are distinct because no lower vertex is shared. At least one edge to w is cotree; both cannot be cotree because the two strict lower endpoints would be in the same H component. Hence one is the tree parent and the other a cotree lower parent u. Every other cotree lower parent of w is equality (same H component as u), hence cannot belong to either cone below j. The two roots are T ancestors as claimed, and u distinguishes by exclusive tightness.

We also need the horizontal exclusion. Suppose a horizontal edge from either cone exists below j. Choose one v-w' at minimum height l<j, with v in R(x) without loss. The strict v forces w' to be equality; w' cannot be in either cone, because it would be in both at height l<j. Therefore d(x,w')=l-i+1 (the route via v and failure of tightness) and the equal distance holds from y. A shortest y-to-w' walk uses exactly one horizontal step and no descending step: if A,B,C count rises, descents and horizontals, A-B=l-i and A+B+C=l-i+1, so 2B+C=1. Before the horizontal step its departure is in R(y). By minimality of l that step has height >=l, and no descents implies height exactly l. It is the last edge. Its departure v' differs from v since no common vertex exists below j. Both are strict cotree endpoints incident to w', impossible in one H component. This proves the exclusion and in particular that u is unshielded.

### Equal heights: disjoint cones and minimal incoming contact

The same horizontal argument applies with j=infinity. Both cones consist entirely of strict vertices; they are full T descendant subtrees because a rising cotree edge would join two strict vertices. Every cotree incidence from them is incoming vertical. There is at least one such contact because every T leaf has degree at least two.

Choose z in R(x) of minimum height H0 among cotree endpoints in both cones, and any q in Q(z). The vertex q is equality. We have d(x,q)=H0-i+1: the path via z gives this upper bound. If H0=i the bound is 1 and exact. Otherwise tightness would put q in the cone; a slack-one path would use exactly one horizontal step, whose departure is in the cone, impossible. These exclude both smaller integral possibilities. By equality d(y,q)=H0-i+1. A shortest path from y to q therefore has exactly one down-step: the alternative of two horizontal steps would have its first horizontal departure in the cone. This holds also when H0=i (one edge downward).

If the down-step is not initial, its departure w lies in R(y) and the rising prefix follows T. A downward T edge would immediately backtrack, impossible on a shortest path. A downward cotree edge gives an incoming contact at height h(w)<=H0, by the remaining rising suffix and final target height H0-1. Minimality forces h(w)=H0, so that edge ends at q itself. But then z,w are distinct strict endpoints in the same H component through q, impossible. If the down-step is initial and cotree, the same argument applies with w=y and i=H0. Thus the initial edge is exactly y-p(y), and the rest rises to q. This holds for every q in Q(z). Neither root can be r because its rising cone is all G. Finally x reaches z tightly and y does not; the owner z distinguishes. This proof includes nonterminal contacts, no bipartiteness assumption and no condition on the number of unmarked lower parents.

## 3. Further strict-region consequences

For every nontrivial pair, even in a nonbipartite graph, d(x,y) and delta have the same parity. Indeed along a shortest x-to-y path Delta starts at -d(x,y)-delta and increases by exactly two per step to d(x,y)-delta. If the endpoint parity were odd, the path would have an edge joining opposite strict signs, impossible by the strict-sign theorem. Thus every shortest path between the targets crosses a unique Delta-zero vertex when both signs occur.

In the bipartite case there is a stronger exact boundary formula. Let A={Delta<0} be nonempty and let partial A={u in A: some neighbor lies outside A}. Its outside neighbors are equality vertices, and every boundary u has Delta(u)=-2 (parity and triangle inequalities). In A, d(x,v)=d_T(x,v). Every shortest path from y to v enters A for the last time at some boundary u and then follows the unique tree path to v, so

    d(y,v) = min_{u in partial A} [d(y,u)+d_T(u,v)].

Since d(y,u)=d_T(x,u)-delta+2, substitution and the tree tripod identity give

    -Delta(v) = 2+min_u [d_T(x,u)+d_T(u,v)-d_T(x,v)]
              = 2+2 min_u d_T(u, path_T(x,v)).

The positive region has the symmetric formula. In particular every distinguishing cotree endpoint has magnitude exactly two, and d_T(x,partial A)=(d(x,y)+delta)/2-1. The formula determines all strict-region values from their boundary in the BFS tree.

## 4. Cycle-rank-sensitive exact construction

Let c=|E|-|V|+1. Every T leaf is incident to a cotree edge since G has minimum degree two, so T has at most 2c leaves. Each BFS layer is an antichain of T vertices and has at most 2c vertices (disjoint descendant subtrees each contain a leaf). The height-gap theorem reduces exact forbidden-tuple enumeration to same-layer and adjacent-layer pairs, at most O(nc). Compute distances only from r,b and the <=2c cotree endpoints using BFS. Each candidate pair needs O(c) comparisons to produce D and check component membership. Thus the **full exact CSP** can be constructed in O(n c^2) time and O(nc) working memory (plus output), rather than comparing all n^2 pairs. This complexity is for CSP construction, not the SAT step or computing every owner list. Enumerating all choices remains exponential in c, since there are c cotree edges. Long subdivisions at fixed cycle rank now incur only a linear order factor. This is a new algorithmic consequence of the height-gap theorem.

## 5. Exact obstruction to marking every nonterminal cotree lower endpoint

The seemingly attractive reduction of arbitrary merges to terminal merges by requiring every lower endpoint of a vertical cotree edge to a nonsink to be marked is **false**.

Take 11 vertices 0,...,10, with r=2,b=5, and edges
    (0,1),(0,4),(0,9),(1,2),(1,5),(2,3),(3,6),(3,8),
    (4,10),(5,7),(6,7),(8,9),(9,10).
This is a simple 2-connected bipartite graph (cycle with ears). The cotree edges are (0,9),(4,10),(5,7); the other edges form a BFS tree. Heights in vertex order are (2,1,0,1,3,2,2,3,2,3,4). The component {5,7} is fully marked by including gate 5 and choosing endpoint 7. The two free domains are {0,9},{4,10}. The complete relevant pair table is
| pair | forbidden omission set |
|---|---|
| 0,9 | 9,10 |
| 4,9 | 9,4 |
| 4,10 | 9,10 |

The two distinct clauses prohibit hole 9 regardless of the other component state. Thus **every** resolving endpoint assignment must omit 0 (and mark 9), even allowing nonmaximal choices, because any resolving choice extends to a maximal one. Yet (0,9) is a vertical cotree edge from height 2 to 3, with upper endpoint 9 a nonsink (neighbor 10 at height 4). So no assignment satisfying the proposed restriction exists. Both choices of the other domain work when hole 0 is used. This is an exact counterexample to a proof strategy, not to simultaneous rounding.

For comparison, the 27-vertex coupled core in the earlier A61 manuscript is itself pure-terminal and is covered by A5's special theorem; it refutes only generic unit/pure-choice peeling, not A5's stronger component initialization.

## 6. Evidence and next bottleneck

[Exact standard-library certificate](../sims/rounding_owners61.py) independently evaluates all pairs, their sign regions, parity, boundary formula, owner types and same/adjacent-layer enumeration. Local seed 6106375, 5,000 2-connected ear graphs: 2,764 relevant pairs, 2,334 unequal, 404 ordinary (321 with nonterminal first merge), 26 critical equal (2 nonterminal minimum contacts); 2,042 bipartite strict-region vertex formula checks. All passed, including the 11-vertex example. Push CI commit [4d7aa8c63ba2f4cf3df057bb75636e5e5eb3673b](https://github.com/FlareZ123/sniper/commit/4d7aa8c63ba2f4cf3df057bb75636e5e5eb3673b). These tests supplement the proof, do not establish satisfiability. Independent review and external novelty pending.

Remaining task: simultaneous state selection on arbitrary vertical cotree tree components with all three owner types. Horizontal holes have no owned lists, so their components may be fixed first; nonterminal lower holes genuinely must remain available, as the example proves. No original-count change.
