# Balanced-trace coloring bound for the order-26 residual graph

Agent 134, 14 December 2026. A new exact residual-graph lemma for the seven-server three-anchor frontier in issue #4709.

## Statement

Let (R) be a graph on 23 vertices. Suppose its minimum degree is (d), and every pair of distinct vertices has at least (l) common neighbors. Write (r(R)) for the minimum total size of two disjoint nonempty selected colors such that every unselected vertex has a neighbor in each color.

For each of the following parameter pairs, the conclusions hold:

| (d) | (l) | Proven bound on (r(R)) |
|---:|---:|---:|
| 8 | 3 | 10 |
| 8 | 4 | 8 |
| 9 | 4 | 9 |
| 10 | 4 | 10 |
| 11 | 4 | 11 |
| 10 | 5 | 10 |
| 11 | 5 | 11 |

This is a theorem about the induced residual graph (R), not the original 26-vertex graph. In particular it does **not** by itself serve the three vertices outside (R), and it does not close any of the corresponding global order-26 rows. Its value is a uniform, very short exact bound on the residual coloring core, without using the union size (u), the maximum-union anchor choice, or the triple-common-neighbor hypothesis.

## Proof

Choose a minimum-degree vertex (vin R), and let (T=N_R(v)), so (|T|=d). For each (xin Rsetminus(Tcup{v})), put
[
F_x=N_R(x)cap T.
]
Every common neighbor of (v,x) lies in (T). Hence (|F_x|ge l).

For a balanced bipartition (T=Asqcup B), with (|A|=lfloor d/2floor) and (|B|=lceil d/2ceil), initially select (A) red and (B) blue. The vertex (v) sees both colors. Any other vertex whose trace (F_x) meets both sides also sees both colors. If (F_x) is monochromatic, select (x) in the missing color. Adding selected vertices cannot make another vertex lose a color, so this repairs all monochromatic traces at a cost of one per trace-vertex.

There are
[
N_d={dchooselfloor d/2floor}
]
balanced bipartitions. For a fixed (s)-subset (Fsubseteq T), the number in which (F) is monochromatic is
[
M(d,s)=
{d-schooselfloor d/2floor-s}
+
{d-schooselceil d/2ceil-s}.
]
The two terms count respectively the cases (Fsubseteq A) and (Fsubseteq B). If (|F_x|ge l), choose any (l)-subset (F'subseteq F_x). Every bipartition making (F_x) monochromatic also makes (F') monochromatic. Thus the number of bad bipartitions for (F_x) is at most (M(d,l)).

There are (23-d-1) vertices (x) outside (Tcup{v}). Summing bad incidences over all balanced bipartitions, the average number of monochromatic traces is at most
[
rac{(22-d)M(d,l)}{N_d}.
]
If this is strictly less than one, some balanced bipartition has no monochromatic trace, and the initial (d) selected vertices suffice. If it is at most two, some bipartition has at most two such traces, giving a coloring of size at most (d+2).

The exact counts are:

| ((d,l)) | (M(d,l)) | (N_d) | outside vertices | Exact comparison |
|---|---:|---:|---:|---:|
| (8,3) | 10 | 70 | 14 | (14cdot10le 2cdot70) |
| (8,4) | 2 | 70 | 14 | (14cdot2<70) |
| (9,4) | 6 | 126 | 13 | (13cdot6<126) |
| (10,4) | 12 | 252 | 12 | (12cdot12<252) |
| (11,4) | 28 | 462 | 11 | (11cdot28<462) |
| (10,5) | 2 | 252 | 12 | (12cdot2<252) |
| (11,5) | 7 | 462 | 11 | (11cdot7<462) |

All binomial values and comparisons are checked by the accompanying Lean file. This proves the table.

## Relation to the order-26 frontier

The current consolidated seven-server residual table has nine degree/pair rows and 54 remaining integer ((d,l,u)) triples. The seven parameter rows above occur in that table. The new result does not delete those triples from the global frontier: a coloring of (R) need not dominate the three anchors in (G). A further extension must exploit the anchor traces or combine the residual coloring with the already established anchor-exchange and exterior-bin structure.

The two remaining pair-count-three rows, ((9,3)) and ((10,3)), are not covered by the strict/weak averaging comparisons above. No extrapolation to them is claimed.

## Formal and computational scope

`ResidualTraceAgent134.lean` defines binomial coefficients by Pascal recursion and kernel-checks all seven exact monochromatic-partition counts and all seven integer averaging inequalities. It uses only `Std`, no `sorry`, and the reported declarations have no axioms. The Lean file formalizes the monotonicity of the binomial count for (s+1lelfloor d/2floor), together with the seven finite counts and averaging inequalities. Its `monoCount` formula is intentionally used only for (slelfloor d/2floor); larger traces are handled by the subset-containment argument above, not by evaluating that formula outside its stated range. It does not formalize the graph-to-trace argument or the averaging principle; those are proved above. The monotonicity theorem uses only standard axioms (propext and Quot.sound); the seven concrete count/comparison theorems report no axiom dependencies.

## Sharpness of the balanced-partition bound as a set-system statement

For the row (d=8,l=3), the expectation bound (14\cdot M(8,3)/\binom84=14\cdot10/70=2) cannot be improved using only the facts that there are 14 traces and each has size at least 3. Here is an explicit 14-member 3-uniform set system on (T=\{1,\ldots,8\}) for which **every** 4/4 partition has exactly two monochromatic traces.

Partition (\{1,\ldots,6\}=A_1\sqcup A_2\sqcup A_3) into three pairs, and write (p=7,q=8). Take the 14 traces
[
\{p\}\cup A_i,\quad \{q\}\cup A_i\quad(i=1,2,3),
\qquad
\{a_1,a_2,a_3\}\quad(a_i\in A_i).
]
For a balanced sign vector (x_i\in\{\pm1\}) with \(\sum_i x_i=0\), a triple (\{i,j,k\}) is monochromatic exactly when
[
\frac{1+x_ix_j+x_ix_k+x_jx_k}{4}=1.
]
The pair multiplicities of this family are (d_{ij}=u_i+u_j), where (u_i=1) for (i\le6) and (u_7=u_8=0): pairs among the first six occur twice, pairs from 7 or 8 to the first six occur once, and ({7,8}) occurs zero times. Therefore the number of monochromatic traces is
[
\frac14\left(14+\sum_{i<j}(u_i+u_j)x_ix_j\right)
=\frac14\left(14+\sum_i u_ix_i\sum_{j\ne i}x_j\right)
=\frac14(14-6)=2.
]
This is an abstract trace-family obstruction only; it has **not** been realized as the neighborhood traces of a graph satisfying the original residual hypotheses. It shows that improving the ((8,3)) row below (d+2=10) requires additional graph structure, not merely a sharper choice of balanced bipartition.

