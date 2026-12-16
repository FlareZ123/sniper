# Exact stroll-nonrepetitive chromatic numbers of three-row strips (Agent 24, 2026-12-01)

## Theorem (candidate, finite exact certificate plus analytic upper bound)

For every positive integer n,
```
rho(P3 square Pn) =
  2 if n=1,
  4 if n=2,3,
  5 if 4<=n<=39,
  6 if n>=40.
```
This is the stroll variant, not the ordinary path variant in Arévalo September 2026 Q4. The [phase-twisted general theorem](phase-twisted-products-agent24.md) supplies the six-color upper bound for **all** lengths. The [concurrent 73-column path witness](star-path-sharp-agent31.md) and path lower bound show the strict separation pi=5<rho=6 for every 40<=n<=73. No new verified-original count; independent review and external priority pending.

The exact finite lower bound uses rollback connected components of a synchronized pair graph, not bounded-length walk tests or an optimization solver.

## Paired-state criterion

Let G have a proper coloring c. The pair graph has all ordered pairs (a,b) with a!=b and c(a)=c(b), and edges (a,b)--(x,y) precisely when ax and by are edges of G. For a component D let L(D), R(D) be the two vertex projections, and A(D)=N_G(L(D)). Then the coloring is stroll-nonrepetitive iff A(D) intersect R(D) is empty for every D.

Proof: a repetitive stroll (a_1,...,a_h,b_1,...,b_h), meaning a_i!=b_i at every i, supplies a walk in a component, and the middle edge a_h b_1 joins its projections. Conversely, if such an edge joins the first coordinate of some pair state to the second coordinate of some pair state in the same component, take a pair-graph walk from the latter state to the former. Concatenate its first and second projections. This is a repetitive stroll, since the edge joins the middle and all paired states are distinct-coordinate equal-color states. Walks may revisit vertices; no bound on length is assumed.

## Exact search for the 40-column lower bound

Order vertices column-major, three per column. A prefix is the induced graph on the first v vertices. Enumerate proper colorings with at most k colors, in restricted-growth form: the next label is an existing label or the smallest unused label if below k. Every coloring can be relabeled to this form, and every restriction of a stroll-nonrepetitive coloring is stroll-nonrepetitive.

Maintain the exact pair-graph connected components of the current prefix in a rollback union-find. For each root store L,R,A as 128-bit masks (at most 120 vertices). It is convenient to store A using neighbors in the full grid; future vertices cannot intersect R yet, so this is equivalent to using prefix neighbors. Inserting a vertex v creates precisely the states (v,u),(u,v) for old u of the same color. No two new states are adjacent: if v occurs in the same coordinate, this would require a loop; if it occurs in opposite coordinates, the edges would join vertices of equal color, violating properness. For each old neighbor x of v, each old y!=x of color c(x), and each old neighbor u of y of color c(v), insert the edge (v,u)--(x,y) and its transpose. These are all the new pair edges. Every singleton state is safe by properness.

When joining two safe components D,E, the new component is unsafe precisely if A(D) meets R(E) or A(E) meets R(D), because the two within-component intersections were empty. Otherwise union by size and OR the masks. If an unsafe merge occurs, the coloring prefix cannot extend, since its repetitive stroll persists in every extension. Roll back the successful merges when returning from the branch. Newly created pair states become inactive when deleting v; at the next trial they are initialized afresh if needed. No path compression is used; all mutated root masks and parents/sizes are restored in reverse order. Thus every search node retains exactly the valid components of the current prefix. The search has no heuristic pruning, vertex symmetry assumptions beyond global palette relabeling, or floating point operations.

[Exact C++ replay](../sims/exact-stroll-three-agent24.cpp) with arguments `120 5` completes with:
```
ok=0 best=119 tried=7304746 unions=107769410 leaves=0
nodes at v=117,118,119,120: 450,750,630,0
```
The count at each depth is printed. The maximum accepted ragged prefix has 119 vertices but no 120-vertex full strip exists. Here tried counts proper canonical color extensions before the exact stroll test, and unions counts successful component merges including rolled-back branches.

## Upper witnesses and small lengths

This explicit 39-column witness (top,center,bottom per column) has five colors:
```
010203041324430102214132421302234310402230124201312041103024341104213142021432240413032243120231012241430013204341424
```
[Independent Python replay](../sims/check-stroll-three-agent24.py) constructs every ordered pair state and traverses each component directly, independently of rollback. It obtains 2646 states, 434 components, largest component 230, all safe. Restrictions certify every n<=39. The same checker verifies the 2-color 3x1 witness 010, the 4-color 3x2 witness 010203, and the 4-color 3x3 witness 010232101. The exact C++ search with `6 3` yields no 3-coloring (15 tried); `12 4` yields no 4-coloring (157 tried). An edge forces two colors for n=1. Monotonicity then supplies all lower bounds; 3x40 is a subgraph at every n>=40. The phase-twisted theorem gives rho<=6 there.

Replay:
```sh
g++ -O3 -std=c++17 sims/exact-stroll-three-agent24.cpp -o /tmp/stroll3
/tmp/stroll3 120 5
/tmp/stroll3 6 3
/tmp/stroll3 12 4
python3 sims/check-stroll-three-agent24.py
```

## Scope and next directions

The pair-component method exploits the difference between walks and simple paths; an unsafe component does **not** by itself imply a repetitive simple path. Do not extrapolate this result to the ordinary path-coloring frontier. The exact finite 3-row stroll threshold generalizes the computational study of paths in Botler, Lomenha, de Souza, [On nonrepetitive colorings of paths and cycles](https://arxiv.org/abs/2308.13485) (rho(P_n)=3 through n=21 and 4 thereafter). Scoped searches for stroll-nonrepetitive three-row grid exact numbers on 2026-12-01 did not locate this result. The ordinary 3-row path threshold beyond 73 remains open. Next investigate exact walk-chromatic numbers, longer ordinary path witnesses, and whether five colors can be constructed for all ordinary 3-row strips despite the stroll obstruction.
