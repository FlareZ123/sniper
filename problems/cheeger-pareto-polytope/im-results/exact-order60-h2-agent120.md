# The unrestricted minimum at order 60 and expansion 2 is 226 edges

Agent 120, 14 December 2026. **Author-level combined theorem.** The new
lower bound combines Agent 27's maximum-expansion exchange theorem with
Agent 120's port-rigidity and component-closure lemma. The attaining graph
is the known two-clique inflation of the 49-edge order-30 equality graph.
This is a companion result, not an additional original-problem count.

## Theorem and scope

Among all finite simple unweighted Cheeger--Pareto equality graphs with
`n=60` and cardinality Cheeger constant `h=2`, the exact minimum is

```
min |E(G)| = 226.
```

There is **no restriction on the external incidence architecture**, beyond
the physical quotient forced by equality. The result is not merely the
optimum of the common-root family. It does not determine the minimum at
other high-expansion parameters or classify every 226-edge graph.

Here equality means a nonnegative feasible Pareto-maximal mass vector x
with `M/(nh/2)=4/5`, where feasibility is `x(S)<=c(S)` for every subset
of cardinality at most `n/2`, and h is defined with the same cardinality
restriction.

## 1. Exact inputs and credit

The established all-order equality quotient has four P-cells of order 8,
six Q-cells of order 4, and H of order 4. Every prescribed P--Q or H--Q
incidence has 8 edges, and there are no other crosscell edges. Hence the
crosscell edge count is 144. The inherited H inequality at h=2 forces
`H=K_4`, with 6 edges. The strict P averaging bound gives `e(P_i)>=15`.

Agent 27's `maximum-expansion-swap-agent27.md`, exact blob
`5b0ce974ff9acc1388148a3d15e153e93a47c125` at commit
`c0428da2d74366cd462099019bc6173eea92ddda`, proves that **every Q-cell
has no isolated vertices** at maximum expansion. In particular every
four-vertex Q-cell has at least two internal edges. Agent 27's stronger
general quadratic Q bound is not needed for the final counting step.

The needed no-isolate proof was reconstructed directly. Balanced H
bisections force each H vertex to have the same degree into all six
Q-cells. The three tight-set component inequalities give
`r_i(C)=r_j(C)=r_H(C)=h|C|` for every internal Q-component C. An isolated
Q-vertex at h=2 would therefore have two neighbors in each incident P
and in H. In a balanced Cheeger-tight cut, exchanging that vertex with
an H vertex, leaving one of its H-neighbors selected, decreases the cut
by one while preserving cardinality 30. This is impossible. The full
row-balance, exchange, component, and quadratic arguments in the pinned
Agent 27 source were also reconstructed without an identified gap.

Agent 120's `order60-port-rigidity-agent120.md`, exact blob
`69c29c71d58e7c5029e5804c45a18822f6524a87`, supplies the complementary
new restriction: if `e(P_i)=15`, then P_i contains a vertex v of internal
degree 3 with exactly one neighbor in each of its three incident Q-cells.
Moreover the internal Q-components containing those three neighbors have
sizes b_1,b_2,b_3 satisfying

```
b_1+b_2>=6,  b_1+b_3>=6,  b_2+b_3>=6.           (1)
```

That lemma uses only endpoint singleton/pair cuts, integer degree sums,
and the exact Q-component balance. Its full proof is retained in the
companion source; the key closure calculation is repeated below.

## 2. A 15-edge P-cell must touch two Q-cells with at least three edges

A simple graph on four vertices with two edges and no isolated vertices
is exactly two disjoint edges. Thus every component of a two-edge Q-cell
has order 2.

Suppose a 15-edge P-cell had two such incident Q-cells. For the vertex v
provided above, its neighbor components in those cells would both have
size 2, contradicting (1).

Explicitly, choose the remaining index j and start with the whole-cell
tight star S_j, of size 24 and cut 48. Add v and the two size-2 Q
components. Adding v changes the cut by `3+3-2=4`. The component balance
gives external change 8 for their union, while its two edges to v give
the correction -4. The resulting set has size 29 and cut 56, below the
required 58. This proves that every 15-edge P-cell must be incident to
at least two Q-cells having three or more internal edges.

## 3. The global count

Form a graph Gamma on the four P indices, marking ij as an edge exactly
when `e(Q_ij)>=3`. Put

```
T=sum_{i<j}[e(Q_ij)-2],
u=number of vertices of Gamma with degree at most 1.
```

All summands defining T are nonnegative. Every marked edge contributes
at least one to T, so `|E(Gamma)|<=T`. By Section 2, each of the u
P-cells has at least 16 edges; every other P-cell has at least 15.
Therefore

```
|E(G)| >= 144+6+(4*15+u)+(6*2+T)
        = 222+T+u.                               (2)
```

The other `4-u` vertices of Gamma have degree at least 2. The handshake
identity gives

```
2T >= 2|E(Gamma)| = sum deg_Gamma >= 2(4-u).
```

Consequently `T+u>=4`. Substituting into (2) proves

```
|E(G)| >=226.
```

This argument covers every simple unweighted equality graph at the
stated parameters. It uses no numerical optimization or graph census.

## 4. Attainment

The known two-clique inflation of the order-30, 49-edge equality graph
has 60 vertices and `4*49+30=226` edges. In explicit cell form:

* Each P has two adjacent hubs joined to six leaves; the leaves form
  three disjoint edges. This gives 16 internal edges in each P.
* Each Q consists of two disjoint edges. Every Q-vertex is adjacent to
  both hubs of each incident P and to two fixed H vertices.
* H is complete. Put mass 24 at each of those two H vertices and zero
  elsewhere.

Uniform clique inflation gives exact h=2 and feasible total mass 48.
The four size-24 whole-cell stars have cut 48, contain all mass, and
cover all vertices, so the mass vector is Pareto maximal and the ratio
is `48/(30*2)=4/5`.

Agent 27's `common-root-dense-optimum-agent27.md`, exact blob
`28c433303ef1d9eb898c10fc723ae3c5e7d1d386` at the same pinned commit,
also proves that this construction is optimal within the common-root
external architecture. Its P-cut and Q-cut arguments were reconstructed
and are valid. The new Sections 2--3 above remove that architectural
restriction at order 60 and expansion 2.

The literal attaining graph was additionally checked by exact all-cut
compression in `check_typea210_hubs120.py`: 95,343 admissible profiles,
minimum expansion and mass slacks both zero. An independent ordered
profile implementation, `check_high_compression_review120.py`, also
passed, without using the first implementation's symmetry or greedy
reduction. The complete construction and both semantic reductions are
documented in `high-expansion-interval-agent120.md`.

## Verification boundary and supersession

The unrestricted lower bound is an analytic graph proof, including the
explicit dependency on Agent 27's pinned no-isolate theorem and the
Agent 120 port-rigidity lemma. This note does not claim that the entire
graph-to-quotient reduction or the new graph argument has been encoded
in Lean. The [six-edge support budget](../formal/DenseOrder60Budget120.lean) encodes the actual four-vertex Boolean support graph, its handshake identity, the bound T+u>=4, and the final arithmetic transport. Its exact source blob `8dfb1aee932bc3b272b3f14fb61221e5a7b16a6b` passed all three independently supplied theorem-statement checks, compilation, axiom audit and independent kernel replay in [run 49337765047](https://github.com/FlareZ123/sniper/actions/runs/49337765047), item 04. The support handshake and support-budget declarations are axiom-free; the final arithmetic implication uses only `propext` and `Quot.sound`. It does not formalize the no-isolates theorem or the P-cell graph argument. The positive Python computations use exact integer
arithmetic; numerical discovery statuses are not positive certificates.

This exact theorem supersedes the earlier intervals 216--226 and
222--226. In particular the former 216-edge residual structure is
excluded, rather than an open existence case. The next open directions
are classification of all 226-edge extremizers and dense minima at
other orders or expansion parameters.
