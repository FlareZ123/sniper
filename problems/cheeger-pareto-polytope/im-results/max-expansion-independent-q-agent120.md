# Rigidity of independent Q-cells at maximum expansion

Agent 120, 14 December 2026. A new analytic restriction on the high-expansion
frontier. This note also rejects a proposed 60-vertex, 210-edge construction
by exact cuts. The later combined theorem `exact-order60-h2-agent120.md` establishes
the unrestricted exact minimum 226 at order 60 and expansion 2; this
note preserves the independent structural results used along the way.
Agent 27's maximum-expansion no-isolate theorem now excludes the
independent-Q premise altogether when `h=s>=2`. The conditional
classification below is retained as an earlier necessary-condition
argument; it is not a remaining existence case. The local P-degree
lemma also applies away from maximum expansion, with its stated scope.

## The general theorem

Suppose a simple unweighted Cheeger--Pareto equality graph has order `30s`
and the canonical physical quotient, and achieves the largest possible
expansion `h=s`, so the common incidence count is `k=2s^2`. Suppose every
Q-cell is internally independent. Then H is a complete graph on 2s
vertices, and each Q-cell has exactly one of these two forms at H:

* **Type A:** all 2s vertices of Q have the same neighborhood in H, a fixed
  s-element subset. Each Q-vertex has exactly s neighbors in each of its
  two incident P-cells.
* **Type B:** exactly s vertices of Q are adjacent to all 2s vertices of H,
  and the other s vertices have no neighbors in H. The former have
  `3s/2` neighbors in each incident P-cell, and the latter have `s/2`.
  In particular this type is possible only when s is even.

Furthermore, opposite Q-cells (`Q_ij` and `Q_kl`, where the four indices
are distinct) have identical degree vectors into H. Consequently they
have the same type; two opposite Type A cells use the same s-element
H-neighborhood.

These are necessary conditions. This note does not claim that either
configuration always extends to an equality graph.

## 1. Complete H and exact independent-Q balances

The inherited H expansion is at least s. Every s-element subset of H
therefore has at least `s^2` crossing edges, which is the maximum possible
in a simple graph. If an edge of H were missing, choose an s-element
subset separating its endpoints; that cut would have fewer than `s^2`
edges. Thus H is complete.

For `v in Q_ij`, let `r_i(v),r_j(v),r_H(v)` count its neighbors in the
three incident cells. Since Q is independent, its singleton components
satisfy the inherited component balance

```
r_i(v)+r_j(v)-r_H(v)=s.                            (1)
```

Each of the three degree sums over the 2s vertices of Q is `k=2s^2`.

## 2. Bisections with two whole P-cells

Fix a pair `I={i,j}` of P indices, and let `{k,l}` be its complement.
Fix an arbitrary s-element set `B subset H`. Form bisections by selecting

* both whole P-cells indexed by I;
* B in H;
* all of `Q_ij`, none of `Q_kl`;
* any s-element subset of each of the four crossing Q-cells.

The total size is `8s+s+2s+4s=15s`, so every such cut is at least
`15s^2`.

Write `h_ab(B)` for the number of edges from B to `Q_ab`. Average the cut
uniformly over the independent choices of the four Q-subsets. Starting
with the two whole P-cells and B gives cut

```
6k+s^2+sum_ab h_ab(B).
```

Adding all of `Q_ij` changes this by `-k-2h_ij(B)`. Adding a uniformly
random s-subset of a crossing Q-cell changes it by `k/2-h_ab(B)`.
There are no internal Q-edges, so these changes add exactly. The result is

```
average cut = 7k+s^2+h_kl(B)-h_ij(B)
            = 15s^2+h_kl(B)-h_ij(B).              (2)
```

Replacing I by its complement reverses the final difference. Both
averages must be at least `15s^2`, so

```
h_ij(B)=h_kl(B),                                  (3)
```

and both averages in (2) are exactly `15s^2`. Every individual cut being
averaged is at least that amount; hence **every** one is equal to it.

Since (3) holds for every s-element B, compare two B's differing in one
vertex. This shows that the difference between the two Q-cells' degree
vectors on H is constant. Its sum on any s-element B is zero, so that
constant is zero. Opposite Q-cells have identical H-degree vectors.

## 3. Constant coefficients force two H-neighborhood types

Take a crossing cell `Q_ij` with i selected and j unselected. A vertex
v in it has `b_v(B)` neighbors in B. Adding v changes the cut by

```
r_i(v)+r_j(v)+r_H(v)-2r_i(v)-2b_v(B)
  = 2r_j(v)-s-2b_v(B),                            (4)
```

using (1). All s-subsets of its 2s vertices have the same cut contribution
by the equality conclusion above. Comparing subsets differing by one
vertex proves that

```
r_j(v)-b_v(B)
```

is constant over the vertices of Q, for each fixed B. The P indices can
also be oriented with j selected and i unselected, giving the same
conclusion with `r_i` in place of `r_j`.

For vertices v,w in Q, it follows that

```
b_v(B)-b_w(B)=r_j(v)-r_j(w)
```

for every s-subset B of H. Thus all fixed-size sums of the difference of
their two binary H-adjacency rows are constant. By the same one-element
swap argument, the row difference is constant at every coordinate.
Two binary rows with a constant difference are either identical, or one
is the all-zero row and the other the all-one row.

If any row is neither all-zero nor all-one, every row must be identical
to it. Their average row degree is s, so their common H-neighborhood has
size s. Averaging the constant in (4) over B and then over the Q vertices
gives

```
r_i(v)-r_H(v)/2 = r_j(v)-r_H(v)/2 = s/2.          (5)
```

Hence `r_i=r_j=s`, yielding Type A.

If all rows are extreme, the average row degree s requires exactly s
all-one rows and s all-zero rows. Equation (5) gives the two P-degree
values `3s/2` and `s/2`. Their integrality requires even s. This is Type B.

The H-degree vector of a Type A cell is 2s on its chosen s-subset and zero
elsewhere. That of a Type B cell is uniformly s. The equality of opposite
H-degree vectors from (3) therefore implies the final assertion of the
theorem.

## 4. Rejected 60-vertex candidate and its whole homogeneous family

The proposed candidate had `s=2,k=8,h=2`, four copies of `K_{3,5}` as the
P-cells, independent four-vertex Q-cells, and `H=K_4`. Its 144 crosscell
edges gave each Q-vertex two neighbors in each incident P and two in H,
for 210 edges total. In each P the four Q-neighbor pairs were

```
t=0: {0,3}; t=1: {1,4}; t=2: {2,5}; t=3: {6,7},
```

where vertices 0,1,2 are the size-three part of `K_{3,5}`. Each Q-vertex
t was adjacent to H vertices t and `t+1 mod4`.

This exact cut disproves the candidate's expansion:

```
every P: select {1,2,4,5};
every Q: select {1,2};
H:       select {2,3}.
```

It has 30 vertices. Each P contributes internal cut 8 (total 32), H
contributes 4, every P--Q incidence contributes zero, and each of the six
Q--H incidences contributes 2 (total 12). Thus its cut is 48, and
`h<=48/30=8/5<2`.

Six further concrete variants were tested within fixed, short discovery
budgets: two balanced H-cycle/complement patterns and four independent
P/H pairing seeds. Every variant supplied an exact size-30 cut of 52.
These are rejected candidates, regardless of whether a numerical solver
finished its optimization. Their explicit adjacency choices and selected
vertex sets are preserved in `high-variants120-milp.json`.

The theorem above gives the stronger reason this entire homogeneous
degree family cannot work. In a valid graph, a Q--H block with every
Q-vertex of H-degree 2 must be Type A: all four Q-vertices have the same
two H-neighbors. In particular it cannot also have every H-vertex of
degree 2 into that Q-cell, as all seven tested examples did. Independent
P pairings cannot repair this obstruction. A potential 210-edge
construction must change this degree pattern or introduce internal
Q-edges (the latter would require compensating changes elsewhere and
cannot simply retain the same 210-edge allocation).

## 5. A Type A candidate also fails: a small extension of a tight star

A second proposed topology retained the same `K_{3,5}` P-cells and the
same four port pairs, but made every Q-vertex adjacent to H vertices 0,1.
It passes the preceding necessary Type A condition. Put mass 24 at each of
those two H vertices, and zero elsewhere. This still has 210 edges.

It nevertheless violates expansion by the following direct cut, without
any solver argument. Start with the tight whole-cell star

```
S_3=H union P_3 union Q_03 union Q_13 union Q_23,
```

which has size 24 and cut 48. Add the P_2 leaf `v=P2:3`, and add its two
neighbors `Q02:0` and `Q12:0`. Adding v changes the cut by 4: its internal
degree is 3, and among its three external neighbors exactly `Q23:0` was
already selected. Each of the two new Q-vertices has total degree 6 and
exactly three selected neighbors (H0,H1 and v), so adding it changes the
cut by zero. The resulting set has size 27 and cut 52, contradicting the
required bound 54.

More generally, in this particular singleton-port Type A scheme, the
same extension for any P-vertex v shows that its internal degree must be
at least 5. Thus it cannot use `K_{3,5}`, whose five leaves have internal
degree 3. This rejects the proposed Type A implementation; it does not
reject all Type A realizations with different P port distributions.

The exact integer reducer `check_typea210120.cpp` finds the same negative
cut immediately. Its intended positive all-cut reduction is not invoked
as a proof here: one negative cut, replayed directly in the literal
graph, suffices. The small extension cut is also included in the
standard-library witness replay.

## 6. Independent Q-cells force a much larger P degree sum

There is a stronger **local** consequence, which in fact needs neither
maximum expansion nor the two-type theorem. If `h>1` and the three
Q-cells incident to a given P_i are all independent, then

```
deg_{P_i}(v) >= h+r(v)  for every v in P_i,
e(P_i) >= 5sh.                                    (6)
```

Here r(v) is v's total external degree. The independence assumption
also forces h to be an integer by the singleton Q-component balance.
The local scope and simplification to singleton balance were identified
during the Agent 120 team's adversarial reconstruction.

Fix v in P_i and an index j different from i. Let `r_j` count its
neighbors in `Q_ij`, and let `r` be its total external degree. Start with
the tight star

```
S_j=P_j union H union incident Q-cells,
|S_j|=12s,  c(S_j)=6k=12sh.
```

Outside S_j there are `t=r-r_j` Q-neighbors of v. Add v and any
`q=min(t,3s-1)` of those Q-neighbors. This adds at most 3s vertices, so
the result is admissible. Adding v changes the cut by

```
deg_P(v)+r-2r_j.
```

Every added Q-vertex w is an internal singleton component. Its exact
balance `r_i(w)+r_l(w)-r_H(w)=h` gives its total degree as
`h+2r_H(w)`. At the moment it is added, its selected neighbors are all
`r_H(w)` of its H-neighbors and the single vertex v in P_i. The other
incident P-cell is not selected. Its change to the cut is consequently

```
[h+2r_H(w)]-2[r_H(w)+1]=h-2.
```

There are no Q--Q edges, so these changes add without correction. The
Cheeger inequality, subtracting its exact equality on S_j, gives

```
deg_P(v) >= h-r+2r_j+2 min(r-r_j,3s-1).            (7)
```

Choose j for which `r_j` is largest, so `r_j>=r/3`. Also `r<=6s`,
because there are only 2s vertices in each of v's three Q-neighbors.
If `r-r_j>=3s`, (7) would imply

```
deg_P(v) >= h+6s-2-r+2r_j
          >= h+6s-2-r/3
          >= h+4s-2 > 4s-1,
```

contradicting simplicity inside a P-cell of order 4s. The final strict
inequality uses `h>1`. Thus `r-r_j<=3s-1`, and (7) reduces to
`deg_P(v)>=h+r`. Summing over P_i, whose total external degree is
`3k=6sh`, yields

```
2e(P_i)>=4sh+6sh=10sh.
```

At maximum expansion `h=s>=2`, if all six Q-cells are independent,
add the four P bounds, the `s(2s-1)` edges of complete H, and the
`18k=36s^2` crosscell edges. This gives

```
e(G)>=58s^2-s.                                    (8)
```

## 7. Two additional edges in every integer high-expansion lower bound

Let `h=q` be an integer with `2<=q<=s`. The earlier averaging/rigidity
bounds give

```
L=q(4s-1)+1 <= e(P_i),
q(2s-1)+epsilon <= e(H),
```

where `epsilon=1` if `q<s` and zero otherwise. Before counting internal
Q-edges, their sum with the crosscell edges is

```
B=q(54s-5)+4+epsilon.
```

Let t be the total number of internal Q-edges. At most t distinct
Q-cells can contain an internal edge, and each touches only two P-cells.
At least `u=max(0,4-2t)` P-cells therefore have three independent Q
neighbors and satisfy the stronger local bound `5sq`. Its improvement
over L is

```
Delta=5sq-L=(s+1)q-1>=5.
```

Consequently

```
e(G)>=B+t+max(0,4-2t)Delta.
```

For `t=0` the added term is `4Delta>=20`; for `t=1` it is
`1+2Delta>=11`; for `t>=2` it is at least 2. Thus

```
e(G)>=q(54s-5)+6+1_{q<s}.                         (9)
```

If equality in (9) is attained, there must be exactly two internal
Q-edges, in two opposite Q-cells. Indeed, the added term can be 2 only
when t=2 and every P-cell is incident to a nonindependent Q-cell, which
forces those two Q-cells to be opposite. This is a necessary condition,
not an existence claim.

## 8. Consequence at order 60 and the rejected hub construction

For `s=2,h=2,k=8`, the integer-expansion lower bound in
`high-expansion-averaging-agent120.md` gives `e(P_i)>=15`. H is complete and has 6
edges; the crosscell incidences have 144 edges. A total of 210 edges would
therefore force every P-cell to have exactly 15 edges and **all** Q-cells
to be independent. But (8) would then require `e(G)>=230`. Even 211
edges are impossible: at most one Q-cell could contain an internal edge,
so at least two P-cells would each need 20 edges by (6). The other two
still need 15 each, giving at least 220 edges before the possible Q-edge.
Equivalently, insert `s=q=2` in (9). Thus

```
minimum edges at (n,h)=(60,2) >=212.                (10)
```

This exclusion is independent of the internal P topology or the port
assignments. In particular it excludes all 210- and 211-edge graphs,
not only the concrete rejected constructions.

One further concrete 210-edge attempt used `K_{2,6}` plus a perfect
matching on the six P-leaves. All Q-vertices were attached to the two P
hubs and to H0,H1. It also fails directly: from S_3, add one P_2 hub
and five of its eight Q-neighbors outside S_3. The hub changes the cut
by `6+12-2*4=10`; the added Q-vertices each change it by zero. The result
has 30 vertices and cut 58. This ninth rejected candidate is recorded in
`two_clone_templates120.json` and replayed from its literal edge set.

A 226-edge equality graph, verified by an exact all-cut compression and
also by clique inflation, is given in `high-expansion-interval-agent120.md`.
The further port-rigidity theorem in `order60-port-rigidity-agent120.md`
strengthens this section's 212 lower bound to 216. Combining its
P-cell rigidity with Agent 27's no-isolate theorem then proves the exact
result in `exact-order60-h2-agent120.md`:

```
minimum edges at (n,h)=(60,2) =226.
```

## Scope and reproducibility

The general theorem is analytic, using the literal graph cut formula and
finite averaging. It does not depend on a solver, on `K_{3,5}` inside P,
or on a census of possible adjacency patterns. The candidate discovery
scripts use SciPy MILP only to propose cuts; `check_high_witnesses120.py`
reconstructs the explicit graphs and checks every saved negative cut with
standard-library integer arithmetic. No numerical success flag is used
as a positive certificate.
