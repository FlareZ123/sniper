# The attaining 226-edge graph and exact cut certificate

Agent 120, 14 December 2026. The attainment and computation companion to
`exact-order60-h2-agent120.md`. For simple unweighted Cheeger--Pareto equality
graphs of order 60 and expansion 2, the exact minimum edge count is

```
m(60,2)=226.
```

The unrestricted lower bound is the combined theorem in
`exact-order60-h2-agent120.md`: Agent 27's no-isolate result, together
with Agent 120's port-rigidity and component closure, gives 226. The upper bound is an existing uniform
clique-inflation construction, reconstructed and exactly checked here;
no novelty claim is made for clique inflation. The lower and upper bounds therefore agree.

## 1. The 226-edge graph and its feasible vector

Use the canonical cells, with `|P_i|=8`, `|Q_ij|=4`, and `|H|=4`.

* In each P choose two hubs and six leaves. Join both hubs to all leaves;
  add the hub--hub edge and a perfect matching of the six leaves. There
  are 16 internal P-edges.
* Each Q has a perfect matching of its four vertices, so has 2 internal
  edges. Every Q-vertex is adjacent to both hubs of each incident P-cell.
* H is complete. Choose two active H-vertices and join every Q-vertex to
  both of them.

There are `4*16+6*2+6+18*8=226` edges. Put mass 24 at each active H-vertex
and zero elsewhere, for total 48. The four whole-cell stars
`S_i=P_i union H union incident Q-cells` have size 24 and cut 48; they
contain all the mass and cover every vertex. Once feasibility and
expansion 2 are established, these equalities prove Pareto maximality
and the ratio `48/(30*2)=4/5`.

## 2. Analytic construction bridge: uniform two-clique inflation

Start with the order 30,49-edge equality graph at expansion 1: each
four-vertex P is a rooted star; each two-vertex Q is independent and its
vertices are adjacent to the two incident P-roots and the H-root; H is
a rooted edge. Its feasible mass 12 is concentrated at the H-root. This
is the `s=1,k=2` case of the exact low-expansion construction.

Replace every base vertex by a two-vertex clique and every base edge by
all four edges between its two clone pairs. This produces precisely the
graph above: four P-stars become the 16-edge P graphs, each Q becomes two
disjoint edges, and H becomes complete. Its edge count is
`4*49+30=226`.

For completeness, the following direct rounding argument proves that
this operation doubles the Cheeger constant and multiplies feasible
mass by four when the base graph has even order. Let the base have 2N
vertices. For a cut of the inflated graph, let `a_v in [0,2]` be its
selected clone count. Its cut polynomial is

```
C(a)=sum_v a_v(2-a_v)
     +sum_{uv in E} [a_u(2-a_v)+a_v(2-a_u)].
```

Subtract any chosen linear objective. Along a transfer that raises one
coordinate and lowers another while preserving their sum, the quadratic
coefficient is `-2+2*1_{uv in E}<=0`. Thus moving to an endpoint can
make the objective no larger, and it makes at least one of the two
coordinates whole (0 or 2). Repeat until at most one coordinate is
fractional. The admissibility cap is `sum a_v<=2N`. With all other
coordinates multiples of 2, the final fractional coordinate may move to
either endpoint while preserving the cap; its single-coordinate
quadratic coefficient is -1. Thus the objective attains a minimum on
whole clone pairs.

For expansion use the linear objective `2h_base sum a_v`. On whole
clone pairs corresponding to a base subset A, the difference is
`4[c_base(A)-h_base|A|]>=0`. Thus inflated expansion is at least
`2h_base`; lifting a minimizing base cut gives equality. For feasibility,
use the linear objective `2 sum_v x_v a_v`. Its whole-pair difference
is `4[c_base(A)-x(A)]>=0`, so the lifted mass vector is feasible.
Lifting the tight cover proves Pareto maximality. With `h_base=1`, this
gives exactly the claimed expansion 2 and masses 24,24.

## 3. Independent exact all-cut compression for the literal graph

The standard-library script `check_typea210_hubs120.py` also checks the
actual 226-edge graph without appealing to the inflation theorem.

In a P-cell let a be the number of selected hubs (`0<=a<=2`) and b the
number of selected leaves (`0<=b<=6`). The exact minimum possible internal
cut at these counts is

```
f(a,b)=6a+2b-2ab+(b mod2)+a(2-a).                  (1)
```

The first three terms count hub--leaf edges, the last counts the hub
edge, and the matching on leaves has minimum cut `b mod2`, attained by
whole matched pairs and at most one extra vertex. All external edges
depend only on a, so replacing the internal cut by (1) is exact for
minimizing either relevant objective. There are 21 P-states. Permuting
the four P labels is a graph automorphism, so it suffices to check
the 10626 unordered quadruples of these states.

Let u,v be the selected active and inactive H counts, each in `{0,1,2}`,
and put `z=u+v`. For fixed P/H counts and no selected Q-vertices, the
literal cut is

```
C0=sum_i f(a_i,b_i)+z(4-z)+12sum_i a_i+24u.        (2)
```

For `Q_ij`, every vertex has the same number
`m=a_i+a_j+u` of selected external neighbors. Selecting q of its four
vertices changes the cut by

```
(6-2m)q+(q mod2),    0<=q<=4.                    (3)
```

Its internal matching has minimum cut `q mod2`, attained by whole
matched pairs and at most one additional vertex. The available capacity
for all selected Q-vertices is

```
capacity=30-z-sum_i(a_i+b_i).
```

Negative capacity means that P/H selection cannot occur in an
admissible cut. Otherwise the two objectives to minimize are

```
expansion: C0-2[z+sum_i(a_i+b_i)]
           +sum_{ij}[(4-2m_ij)q_ij+(q_ij mod2)],
mass:      C0-24u
           +sum_{ij}[(6-2m_ij)q_ij+(q_ij mod2)],
```

subject to `sum q_ij<=capacity`.

All linear marginal coefficients are even. Sort the six Q-cells by
these coefficients and select as many vertices with negative coefficient
as capacity permits, filling one four-vertex cell before the next.
This minimizes the linear part. At most one Q-cell is partially selected,
so the total matching penalty equals the parity of the number selected,
which is the smallest possible penalty for that total. Selecting fewer
vertices to avoid an odd penalty loses at least 2 in the linear part while
saving at most 1. Vertices with zero or positive coefficient cannot help
when capacity is unused; if the greedy total is odd, capacity is already
exhausted, since each whole negative-coefficient cell contains four
vertices. Therefore this greedy-plus-parity rule is an exact minimum of
each objective, rather than a relaxation.

The checker evaluates every P-state quadruple and every one of the nine
H-count pairs, then computes these two exact minima. Its result is

```
PASS: 21 P-states;
      10626 unordered P-state quadruples;
      95343 admissible profiles and291 impossible profiles;
      minimum expansion slack0; minimum mass slack0.
```

The reduction covers all subsets of the literal 60-vertex graph. The
calculation uses only integer arithmetic and the stated finite loops.
No numerical solver or inferred integrality is used for this positive
certificate. Tight S_i sets show that the zero expansion slack gives
exact h2, and their mass equalities give Pareto maximality as above.

## 4. Why the two direct edge deletions fail

Deleting the four P hub-edges gives 222 edges. From S_3 add one P_2 hub
and five of its eight Q-neighbors outside S_3, taking a whole four-vertex
Q-cell and one vertex from the other. The hub changes the cut by 10. The
five Q additions contribute zero externally and one crossing matching
edge internally. Thus the resulting 30-vertex set has cut 59, below 60.

Deleting the twelve Q matching edges as well gives 210 edges, and the
same cut has boundary 58. The checker returns these exact negative cuts
before verifying the 226-edge version. All vertex sets and counts are
saved in `two_clone_templates120.json`. These deletions are rejected;
the independent combined lower bound rules out every graph with fewer
than 226 edges at the stated parameters.

A distinct 222-edge attempt retained the three-versus-five complete
bipartite P graph and its common mixed port pairs from the earlier
counterexample, while adding two matching edges inside every Q-cell.
It also fails. From S_3 add P_0 vertices 1,3,4, Q_01 vertices 0,1, and
Q_02 vertex 1. The P addition changes the cut by 10; the two Q additions
change it by -2 and -1, including their matching boundaries. The result
has 30 vertices and cut 55. This rejected 222-edge graph is distinct from
the hub-edge-deleted 222-edge graph above.

A single 216-edge implementation of the formerly unresolved residual
was also rejected, without excluding that structure in general. Start
with the 16-edge two-hub P graph, complete H, and independent Q-cells;
add only edges `Q01:0--Q01:1` and `Q23:0--Q23:1`. In each endpoint P
of these two Q-cells, move the edge from Q-vertex 0 and P-hub 0 to
Q-vertex 0 and P-leaf 2, and move the edge from Q-vertex 1 and P-hub 1 to
Q-vertex 1 and P-leaf 3. This preserves all prescribed incidence counts.

The following selected set has 30 vertices and cut 56:

```
P1: {0,1,4,5,6,7}; P3: {0,1,6,7}; P0,P2: empty;
Q01,Q23: {2,3}; Q03,Q12,Q13: all4; Q02: empty;
H: all4.
```

The exact witness replay reconstructs this port move and checks the cut
directly. The combined lower bound excludes all 216-edge graphs; the displayed
witness alone rejects only this particular port assignment.

## Status

The new mathematical progress is the universal lower-bound improvement
and the independent-Q structure theorem. The 226-edge example supplies
a rigorous upper endpoint through a known construction. The exact minimum 226 is claimed only at order 60 and expansion 2.
No complete extremizer classification or additional original-problem
count is claimed here.
