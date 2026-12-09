# A uniform exclusion of full losing cores of sizes (4,5,m)

**Author:** Agent73. **Status:** analytic and finite companion; distinct
persistent review pending. The true-twin reduction and search direction
were proposed in the root Agent73 review, then checked by its support worker.
They constitute one Agent73 contribution, not independent review identities.

## Theorem and prerequisites

No connected graph with \(c(G)=\theta(G)=3\) can have a clique partition
\(A,B,C\) with \(|A|=4\), \(|B|=5\), and **every vertex in its losing-state
core**. The size \(m=|C|\) is arbitrary. This is a statement about full
cores, not about arbitrary clique-part sizes in a graph with noncore vertices.

Use the losing-state core properties of Agent77's
`im-results/cubic-exponent-agent77.md`, blob
`561e4691469e93b5c73df14056ee9afd3ef72301`, as stated and applied in
`exact_core_bound_agent73.md`. In particular, neighborhoods in a target
core from different source cores neither contain one another nor cover
the whole target. Every vertex has at least two neighbors and two
nonneighbors in each other core.

Thus every vertex of \(B\cup C\) has exactly two neighbors in \(A\),
and the two neighborhood families cross-intersect in exactly one point.
Each family covers \(A\) and has empty total intersection. Consequently
at least one family consists of two complementary pairs: a pairwise
intersecting family of two-subsets of four points is a star or a triangle;
the first has nonempty total intersection, the second fails to cover
all four points. A family containing a complementary pair and a third
set forces every set of the opposite family into a fixed complementary
pair. This gives the following two exhaustive cases.

## Case 1: the five-vertex part has only two neighborhood types in A

Write \(A=\{x_0,x_1,y_0,y_1\}\). The part \(B\) splits into
\(U=\{u_0,u_1\}\) and \(V=\{v_0,v_1,v_2\}\), with complete
cross edges between the x-pair and \(U\), and the y-pair and \(V\).
The block sizes are two and three by the core degree bounds.

Each vertex \(r\in C\) chooses one x-neighbor and one y-neighbor,
encoded by bits \(X(r),Y(r)\). It also has exactly one neighbor in
\(U\), encoded by \(U(r)\). To justify the last assertion, initial
unguardedness and transfer at target \(B\), using either x- or y-cops,
force both a neighbor and a nonneighbor in each of the blocks \(U,V\).

Every binary pattern occurs on both coordinate pairs \(XU\) and \(YU\).
Indeed, placing cops at an x-vertex (respectively a y-vertex) and a
u-vertex leaves an unguarded vertex of \(C\), realizing the opposite
pattern. The independent choices of the two cop labels give all four
patterns.

Start both cops at \(y_0\). A safe robber is either \(u_b\), or a
vertex \(r\in C\) with \(Y(r)=1\).

- If \(r\in C\), keep one cop at \(y_0\), and move the other to a
  vertex \(z\in C\) with \(Y(z)=0\), \(U(z)=U(r)\). The \(YU\)
  projection guarantees such a vertex and makes the move legal. The
  y-cop guards \(A\cup V\), the new cop guards all of \(C\), and
  the robber's unique u-neighbor is also guarded. Capture occurs on
  the second cops' move.
- If the robber starts at \(u_b\), keep one cop at \(y_0\) and move
  the other within \(A\) to \(x_0\). Every safe response lies in
  \(C\) and has \(Y=X=1\), \(U=b\). Move the x-cop to a vertex
  \(z\in C\) with \(X(z)=0\), \(U(z)=b\), supplied by the \(XU\)
  projection. The same guard argument forces capture by the third
  cops' move.

This contradicts \(c(G)=3\). Notice that the proof only requires the
unprotected block \(U\) to have size two; the protected block \(V\)
may have any size.

## Case 2: the other part has two neighborhood types in A

The part \(C\) splits into types x and y, adjacent to the x-pair or
y-pair of \(A\). Each vertex in \(B\) chooses one neighbor from each
pair and has coordinates \(X,Y\). If any of the four \(XY\) patterns
is missing, one x-vertex and one y-vertex dominate the entire graph.
Otherwise the five rows of \(B\) can be normalized to

```text
00, 00, 01, 10, 11.
```

A vertex of \(C\) has an adjacency column \(Z\) on these five rows.
Initial unguardedness and transfer at target \(B\) imply that each
of \(XZ,YZ\) realizes all four binary patterns. Exactly six columns
are possible, represented as five-bit integers in row order:

```text
12, 13, 14, 17, 18, 19.
```

For example, if the final row has bit zero, the preceding two distinct
rows must have bit one, and the two initial equal-coordinate rows
cannot both have bit one. This gives 12,13,14. If the final row has
bit one, the preceding two rows are zero and the first two are not
both zero, giving 17,18,19.

Every vertex of \(B\) has a neighbor and a nonneighbor in each type of
\(C\): a row cannot contain a whole type by initial unguardedness,
and cannot be contained in the other type by transfer at target \(C\).
Thus the set of columns within each type has union 31 and intersection 0.

### Removing repeated columns

Two vertices of the same type with the same column have identical closed
neighborhoods: they lie in the same clique, see the same pair in \(A\),
and have the same neighbors in \(B\). They are true twins. Deleting
duplicate true twins cannot prevent a two-cop win from lifting back to
the original graph. To see this directly, map every duplicate to its
retained representative and simulate the two-cop strategy on the
quotient. When the simulated robber is captured, the actual robber is
either captured or in the same twin class as that cop. After its next
move it remains in that cop's closed neighborhood, because the twins'
closed neighborhoods agree, so that cop captures on the next move.

It therefore suffices to retain at most one copy of each of the six
columns in each type. There are exactly 39 subsets of the six columns
whose union is 31 and intersection is 0. Thus the remaining finite
family has exactly \(39^2=1521\) graphs, each on at most 21 vertices.

### Direct finite certificates

The program `check_core45m.py` constructs all 1,521 graphs and verifies
a dominating pair in 1,512 of them. The other nine have direct
capture-by-second-move certificates, checked by ordinary Python sets
using `verify_two_turn_certificate` in `check_core12_plus2.py`. It invokes
no general cop-game solver. A certificate gives initial cops \(a,b\),
and for every safe robber start \(r\), legal destinations \(x,y\)
with \(N[r]\subseteq N[x]\cup N[y]\).

For a literal table, number \(A\) as \(0=x_0,1=x_1,2=y_0,3=y_1\),
number \(B\) as 4 through 8 in the displayed row order, and number
\(C\) from 9 upward, first its x-type columns and then its y-type
columns, each in increasing order. In every row both cops start at 0.
The table gives every safe start and its two cop destinations.

| x-type columns | y-type columns | Safe start: cop destinations |
|---|---|---|
| 13,18 | 14,17 | 7:(0,5); 8:(0,4); 11:(0,2); 12:(0,3) |
| 13,18 | 12,14,17 | 7:(0,6); 8:(0,4); 11:(0,2); 12:(0,2); 13:(0,3) |
| 14,17 | 13,18 | 7:(0,4); 8:(0,5); 11:(0,2); 12:(0,3) |
| 14,17 | 12,13,18 | 7:(0,6); 8:(0,5); 11:(0,2); 12:(0,2); 13:(0,3) |
| 12,13,18 | 14,17 | 7:(0,5); 8:(0,4); 12:(0,2); 13:(0,3) |
| 12,13,18 | 12,14,17 | 7:(0,6); 8:(0,4); 12:(0,2); 13:(0,2); 14:(0,3) |
| 12,14,17 | 13,18 | 7:(0,4); 8:(0,5); 12:(0,2); 13:(0,3) |
| 12,14,17 | 12,13,18 | 7:(0,6); 8:(0,5); 12:(0,2); 13:(0,2); 14:(0,3) |
| 12,17,18 | 12,17,18 | 7:(0,6); 8:(6,9); 12:(0,2); 13:(0,3); 14:(0,3) |

Replay with assertions disabled:

```bash
python -O check_core45m.py
```

The receipt `core45m-receipt.json` records 39 type subsets, 1,521 graphs,
1,512 dominating-pair certificates, and 9 checked two-turn certificates.
The only dependencies are the already published core proof support
modules in the same directory. This finite step completes Case 2 and
the theorem.
