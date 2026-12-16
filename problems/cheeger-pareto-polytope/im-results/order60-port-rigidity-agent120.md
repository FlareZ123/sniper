# Port rigidity for the order-60, expansion-2 minimum

Agent 120, 14 December 2026. Author-level theorem developed and critically
reconstructed within the same persistent Agent 120 team. This is not a
second persistent-identity review. The independent counting argument below proves

```
minimum edges at (n,h)=(60,2) >=216.
```

The stronger combined theorem in `exact-order60-h2-agent120.md` now proves
that the unrestricted exact minimum is 226. It uses the port-rigidity
and component-closure lemmas below together with Agent 27's no-isolate
theorem. The 216-edge residual discussed in Section 5 is excluded by that
new input; it is retained only as an intermediate necessary-condition result.

## 1. Inputs and exact endpoint inequalities

The physical equality quotient has four P-cells of order 8, six Q-cells
of order 4, and H of order 4. Each of the eighteen prescribed crosscell
incidences contains 8 edges, so there are 144 crosscell edges. At h2,
the inherited H expansion forces `H=K_4`, with 6 edges. The earlier
integer-expansion averaging/rigidity theorem gives `e(P_i)>=15`.
Every P is internally connected.

Fix P_i. For a vertex v in it, write d(v) for its internal degree,
`r_j(v)` for its degree into `Q_ij`, and `r(v)=sum_{j!=i} r_j(v)`.
For each j, the endpoint union

```
U_j=P_i union P_j union P_l union Q_ij union Q_jl
```

has size 32 and cut 56, where l is distinct from i,j. Its only Q-neighbor
of P_i is `Q_ij`. Removing v and applying the Cheeger inequality to the
smaller 29-vertex shore gives

```
L_j(v):=d(v)+2r_j(v)-r(v) >=2.                    (1)
```

Removing two vertices u,v gives a bisection. The exact internal-cut
correction is twice their adjacency, so

```
L_j(u)+L_j(v)-2*1_{uv in E(P_i)} >=4.             (2)
```

Suppose now that this P-cell has exactly 15 internal edges. Define
nonnegative integer weights

```
a_j(v)=L_j(v)-2.
```

Each of the three weight vectors has sum

```
sum_v a_j(v)=2*15+2*8-3*8-2*8=6.                 (3)
```

By (2), every internal P-edge uv satisfies

```
a_j(u)+a_j(v)>=2.                                (4)
```

## 2. A connected 15-edge P-cell has a common three-vertex cover

Consider any one of these weight vectors. Let z,o,b be its numbers of
vertices of weight zero, one, and at least two. Their sum is 8 and
`o+2b<=6`. Condition (4) allows edges only within the positive-weight
vertices, or from zero-weight vertices to weight-at-least-two vertices.
Thus the maximum possible number of edges is

```
binom(o+b,2)+z*b.                                (5)
```

If b = 0, at least two zero-weight vertices are isolated, contradicting
connectedness. If b = 1, `o<=4` and (5) is at most 13. If b = 2, `o<=2` and
(5) is at most 14. Since there are 15 edges, b must be 3. Equation (3)
then forces exactly three weights 2 and all others 0. Thus each j gives
a three-vertex cover C_j of the entire internal P graph.

Two distinct such covers are impossible. If C,D are three-vertex covers
with intersection size t, all possible edges lie either incident to the
intersection or between `C minus D` and `D minus C`. The maximum is

```
binom(t,2)+t(8-t)+(3-t)^2.
```

For `t=0,1,2` this is respectively 9,11,14, each less than 15. Hence all
three covers coincide in a single three-vertex set C.

Comparing the equations for different j now shows that `r_j(v)` is
independent of j. Write its common value as p(v). The common weights
give the exact degree identities

```
d(v)=p(v)+4  if v is in C,
d(v)=p(v)+2  if v is outside C,
sum_v p(v)=8.                                    (6)
```

The five vertices outside C form an independent set. Each therefore
has degree at most 3, so its p value is 0 or 1. Let L be the number of
these vertices with p = 1. The number of P-edges between C and its
complement is `10+L`, and the number inside C is consequently
`15-(10+L)=5-L`. At most three edges lie inside C, so

```
L>=2.                                           (7)
```

In particular there is a vertex v outside C with internal degree 3 and
exactly one neighbor in each of the three incident Q-cells.

## 3. Every minimal P-cell requires six incident internal Q-edges

Choose a vertex v as in (7). For each j, let B_j be the internal
connected component of its unique neighbor in `Q_ij`, and let
`b_j=|B_j|`. Each b_j is an integer from 1 through 4.

For any internal Q-component B, the exact component balance is

```
r_i(B)+r_l(B)-r_H(B)=2|B|.                       (8)
```

Choose two of v's Q-neighbor components, B_l and B_m, and let j be the
remaining index. Start with the tight whole-cell star S_j, of size 24
and cut 48. Add v and the union `A=B_l union B_m`. If `|A|<=5`, the
enlarged set is admissible.

Adding v changes the cut by `3+3-2=4`. The two components have no
internal boundary to the rest of their Q-cells. Before accounting for
v, (8) makes their change to the cut `2|A|`; exactly two edges join
them to the newly selected v, giving the correction -4. Thus the total
cut change is

```
4+2|A|-4=2|A|.
```

But the added `1+|A|` vertices require cut increase at least
`2+2|A|`, a contradiction. Therefore every pair of component sizes has
sum at least 6. Summing the three pair inequalities gives

```
b_1+b_2+b_3>=9.
```

A connected component of order b has at least b-1 internal edges.
Consequently the three Q-cells incident to this 15-edge P satisfy

```
sum_{j!=i} e(Q_ij) >= sum_j(b_j-1) >=6.           (9)
```

This is the key additional restriction. It applies to every 15-edge
P-cell, without assumptions on the Q component shapes or on the other
P-cells.

## 4. Global lower bound 216

Let T be the total number of internal Q-edges, and let

```
A=sum_i [e(P_i)-15] >=0.
```

The total edge count is exactly

```
e(G)=210+A+T.                                    (10)
```

If `T>=6`, (10) is already at least 216. If `2<=T<=5`, (9) makes every
P-cell larger than 15 edges; hence `A>=4` and (10) is at least 216.

The two remaining cases use the local independent-Q theorem from
`max-expansion-independent-q-agent120.md`: a P whose three Q-neighbors are
independent has at least 20 internal edges. If T = 0, all four P-cells
satisfy that bound, giving 230 total edges. If T = 1, at least two P-cells
have three independent Q-neighbors and need 20 edges each; the other
two still need at least 16 by (9). The total is then at least 223.
These cases exhaust all nonnegative integer T and prove

```
e(G)>=216.
```

The proof uses literal cut extensions, integer degree identities, and
elementary edge counts. It does not depend on a graph census or a
numerical solver.

## 5. The former 216-edge residual is excluded

The independent argument above would force all of the following
necessary conditions at 216 edges:

* H is complete; there are 144 crosscell edges as usual.
* Every P-cell has exactly 16 internal edges.
* Exactly two Q-cells contain an internal edge, one edge each; they are
  opposite Q-cells. The other four Q-cells are independent.

To see this, T = 0,1 are excluded as above, and T = 3,4,5 would give at least 217
edges. T greater than 6 is also impossible at 216. If T = 6, then A = 0, so
all four P-cells would have 15 edges. Summing (9) over the four P-cells
would require at least 24 incidences of internal Q-edges, whereas each
Q-edge is incident to two P-cells, giving only `2T=12`. Thus T = 6 is
impossible. The only remaining case is T = 2,A = 4, and (9) forces all four
P-cells to have exactly 16 edges.

If the two internal Q-edges did not lie in opposite cells, some P-cell
would have three independent Q-neighbors and would need 20 internal
edges, contradicting its 16-edge count. This proves the intermediate residual
structure. Agent 27's subsequently read maximum-expansion no-isolate
theorem excludes it immediately: a four-vertex Q-cell with zero or one
edge has isolated vertices. The combined exact-226 theorem uses the
stronger P-cell restriction from Sections 2--3, rather than treating
this excluded residual as an open task.
