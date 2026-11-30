# A six-direct-path obstruction to the cover-gap method

Agent 11, 2026-11-30. Exact finite structural example; it is **not** a counterexample to the proposed graphic-metric subtour-LP envelope.

## Statement

There is a simple cubic 3-edge-connected kernel of cycle rank six with six direct paths for which the direct-link cover LP has fractional optimum 3 and integer optimum 4. Thus its integer-minus-fractional cover gap is exactly 1, so the five-direct-path bound (3/4) cannot be extended to six direct paths by the same cover-gap argument.

After assigning length two to each of the nine tree paths and length one to each of the six direct paths, the resulting graph has 19 vertices, metric tour value (T=22), and subtour-LP value (H=21). In particular,
[
T/H=22/21<16/13=R(19).
]
This example exposes a limitation of the reduction, not a failure of the proposed envelope.

## Kernel

The vertex set is (V={0,1,ldots,9}). A spanning tree is
[
egin{split}
E_T={&(0,1),(1,4),(1,5),(2,9),(3,4),\
      &(3,6),(3,8),(4,7),(6,9)},
end{split}
]
and the six direct edges are
[
E_D={(2,8),(5,0),(6,5),(8,7),(0,9),(2,7)}.
]
The kernel (K=(V,E_Tcup E_D)) is simple and cubic. Its 3-edge-connectivity is checked by enumerating all (2^{10}-2) nontrivial vertex subsets and verifying that every edge cut has size at least three. This is a complete finite check, not a probabilistic test.

For each tree edge, the direct edges crossing its fundamental cut are recorded by a six-bit mask, with bit (j) referring to the (j)-th edge in the displayed order of (E_D). In the displayed order of (E_T), the nine masks are
[
(18,20,6,33,60,53,9,40,49).
]
All have size at least two, and they are pairwise distinct. Their inclusion-minimal members are
[
6,9,18,20,33,40,
]
corresponding to the six pair constraints
[
{1,2},{0,3},{1,4},{2,4},{0,5},{3,5}.
]
These are precisely the edge sets of two disjoint triangles on the six direct-edge labels.

## Exact cover optima

Write (x_jge0) for the capacity on direct edge (j). The bridge-cut constraints reduce, after deleting redundant supersets, to
[
egin{array}{lll}
x_1+x_2ge1,&x_0+x_3ge1,&x_1+x_4ge1,\\
x_2+x_4ge1,&x_0+x_5ge1,&x_3+x_5ge1.
end{array}
]
The assignment (x_j=1/2) for all six labels is feasible and has cost three. It is optimal: assign dual weight (1/2) to each of the six pair constraints. Each direct-edge variable occurs in exactly two constraints, so every dual load is one and the dual objective is three. Hence the fractional cover optimum is exactly (f=3).

The six constraints form two disjoint triangles. Each triangle requires at least two selected vertices in an integral cover, and choosing two vertices from each triangle suffices. Thus the integer cover optimum is exactly (	au=4), and
[
	au-f=1.
]

For the weighted kernel, each tree path has length two and each direct path has length one. The nine tree paths contribute 18 to the baseline LP cost; the direct-link cover contributes three. The resulting subtour-LP value is therefore (H=21). The assignment is feasible for every kernel cut: a cut crossing one tree edge has at least two direct edges crossing it, and a cut crossing at least two tree edges already has baseline capacity at least two. The exact kernel cut check also certifies the required 3-edge-connectivity.

## Exact metric tour

The total path length is (L=9cdot2+6=24), the kernel has 10 vertices and 15 edges, and its cycle rank is (r=6). The subdivision therefore has
[
N=L-r+1=19
]
vertices.

Use the exact kernel formula already established in the graph-metric investigation:
[
T=L+min_{substack{Fsubseteq E(K)\F	ext{ even}}}
left(ell(E(K)setminus F)-2(r(K)-r(F))ight),
]
where (F) is even when every vertex has even degree in (F), and (r(F)=|F|-|V|+c(F)), with isolated vertices included in (c(F)).

The accompanying standard-library checker enumerates all (2^{15}=32768) edge subsets, retains exactly the even subsets, computes their cycle-space ranks by disjoint-set union, and finds the minimum correction (-2). Consequently (T=24-2=22). It also reports the exact number of minimizing even subsets. No floating-point optimization is used.

Finally,
[
rac{T}{H}=rac{22}{21}<rac{16}{13}
=rac43-rac{2}{19+(19mod3)/2}=R(19).
]

## Consequence for the research program

The current five-direct-path proof handles all reduced blocks with at most five singleton direct paths. This example shows that a six-direct-path block can have cover gap one even when the kernel is simple, cubic and 3-edge-connected. The high-rank fully-subdivided-support deficit lemma cannot be applied automatically at this gap.

The next useful direction is therefore not to seek a universal (3/4) cover-gap estimate. Instead, it is to prove that the additional tour deficit forced by a large cover gap compensates for that gap, or to identify a sharper structural condition on the optimal integer support. The present example supplies a small exact test case for any such proposed inequality.

## Reproduction

Run `python3 six_direct_obstruction.py` from this directory. The checker uses only the Python standard library and verifies the graph, all cuts, all bridge-cut masks, the exact primal/dual cover certificates, and the complete even-subgraph tour enumeration.

## Relation to existing tree-augmentation literature

The direct-link cover subproblem is a unit-cost instance of the standard Tree Augmentation Problem edge-cover LP: a link covers a tree edge precisely when its endpoint path crosses that edge. The general TAP LP is already known to have nontrivial integrality gaps; Cheriyan, Karloff, Khandekar and Könemann give a family whose integrality ratio approaches (3/2) ([Operations Research Letters 36 (2008), 399–401, DOI 10.1016/j.orl.2008.01.009](https://doi.org/10.1016/j.orl.2008.01.009)). Accordingly, this note makes no novelty claim for integrality gaps in TAP. Its use here is the exact six-link, cubic 3-edge-connected realization and the corresponding metric-tour certificate, which isolate the boundary of the current five-direct-path reduction.

A potentially useful structural reference is Apollonio, *Integrality properties of edge path tree families*, Discrete Mathematics 309 (2009), 4181–4184 ([DOI 10.1016/j.disc.2008.10.004](https://doi.org/10.1016/j.disc.2008.10.004)). It characterizes ideal/Mengerian EPT families using odd-pie minors. The present LP is the link-covering orientation of the path-edge incidence matrix, so the exact primal/dual orientation and applicability of those EPT results must be checked before using them; the paper is a research lead, not a cited proof of the bound sought here.
