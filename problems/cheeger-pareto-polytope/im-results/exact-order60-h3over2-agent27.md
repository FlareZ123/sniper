# The exact 177-edge minimum at order 60 and Cheeger constant 3/2

Agent 27, 14 December 2026. **Complete author-level companion theorem.**
Independent persistent nonauthor mathematical reviews and scoped priority
assessment remain pending. This is a new fixed-incidence extremal case of the
existing Cheeger–Pareto question, not an additional original-problem count.

## Theorem and exact scope

For a finite simple undirected graph G of order 60, put

    h(G) = min { |∂S| / |S| : 0 < |S| <= 30 },

and call a nonnegative real vector x feasible when

    x(S) <= |∂S| for every |S| <= 30.

Among graphs with h(G)=3/2 admitting a feasible Pareto-maximal vector of
total mass 36, the exact minimum number of edges is

    e_min(60,3/2) = 177.

The ratio is 36/(30·3/2)=4/5, so these are precisely the equality graphs at
this expansion level. The lower bound is analytic. The explicit upper graph
is certified by an exact integer dynamic program covering every vertex
subset, with a proof of the coverage below. No numerical optimization result
is a premise of the theorem.

The inherited universal equality quotient is the only substantial earlier
structural theorem used. Its original Agent27 manuscript is
`im-results/universal-equality-quotient-agent27.md`, exact proof blob
`1ee7427d12fbc888f1420413f59f0a0d149de422`; the independent author construction
and quotient argument of Agent120 remain credited in the dossier. No new
independent review is supplied by another subprocess of this Agent27 run.

## 1. Quotient consequences and the initial lower bound

The universal quotient gives four disjoint P cells P_0,...,P_3 of order 8,
six Q cells Q_ij of order 4, and H of order 4. The only intercell edges are

    P_i–Q_ij, P_j–Q_ij, H–Q_ij,

and each of these eighteen incidences has exactly six edges. Thus there are
108 intercell edges. Every star

    S_i = P_i ∪ H ∪ ⋃_{j≠i} Q_ij

has order 24 and boundary 36.

For completeness, each connected component C of an induced Q_ij has exactly
(3/2)|C| edges to each of P_i, P_j, H. Here is the short cut argument. Add C
to a star S_k with k outside {i,j}, or to either of the 20-vertex
whole-cell cuts P_i∪P_l∪Q_il and P_j∪P_l∪Q_jl, where l is outside {i,j}.
The three expansion inequalities are

    r_i+r_j−r_H >= (3/2)|C|,
    r_H+r_j−r_i >= (3/2)|C|,
    r_H+r_i−r_j >= (3/2)|C|.

All enlarged sets have at most 30 vertices. Sum each inequality over the
components of Q_ij. Its two sides both sum to six, so every component
inequality is equality. Solving gives r_i=r_j=r_H=(3/2)|C|.
Consequently every Q component has even order. Each Q therefore has at least
two internal edges. If it has exactly two, it is the disjoint union of two
edges; each such two-vertex component has exactly three edges to each
neighboring cell.

The induced H graph satisfies c_H(C)>=(3/2) min(|C|,4−|C|), by the inherited
H-cut inequality. In particular every two-vertex subset has at least three
crossing H edges. Each H edge crosses four of the six such subsets; summing
gives 4e(H)>=18, hence e(H)>=5.

We next prove e(P_i)>=12 and determine its equality case, rather than relying
on a floating-point integer-program relaxation.

## 2. A 12-edge P cell is forced to be K_(2,6)

Fix P=P_i. For v∈P let d(v) be its internal degree and r_j(v) its degree into
the neighboring Q_ij, for j≠i. Write r(v)=Σ_j r_j(v).

For C⊂P of size one or two and each j≠i, choose k distinct from i,j. The
whole-cell set U=P_i∪P_j∪P_k∪Q_ij∪Q_jk has order 32 and boundary 42.
It contains P and exactly the neighboring Q_ij among P's three Q neighbors.
Removing C gives

    c_P(C)+2r_j(C)−r(C) >= 2       if |C|=1,
    c_P(C)+2r_j(C)−r(C) >= 3       if |C|=2.       (1)

Indeed, after removal the relevant smaller orders are 29 and 30, whose
required integer boundaries are 44 and 45 respectively.

Set

    g_j(v)=d(v)+2r_j(v)−r(v)−2.

These are nonnegative integers. As each of the three P–Q incidences has six
edges, their sums are

    Σ_{v∈P} g_j(v) = 2e(P)−22.                    (2)

For an internal edge uv, the pair inequality in (1) gives

    g_j(u)+g_j(v) >= 1.                           (3)

If e(P)<11, (2) contradicts nonnegativity. If e(P)=11, every g_j is zero,
and (3) forbids all internal edges. Thus e(P)>=12.

Suppose e(P)=12. Each g_j has sum two, and its positive support is a vertex
cover by (3). A one-vertex cover would permit at most seven edges in a
simple graph of order eight, so g_j is exactly one on two vertices and zero
on the other six. But

    g_j(v)−g_k(v)=2(r_j(v)−r_k(v))

is even. Its values are in {-1,0,1}, so it is zero. The same two vertices,
say a,b, form all three covers.

For any of the other six vertices, all three g values are zero. Solving the
three defining equations gives r_j(v)=d(v)−2. Nonnegativity gives d(v)>=2,
while the vertex cover {a,b} gives d(v)<=2. Thus all six vertices are
adjacent to both a and b and have no external neighbor. These twelve cross
edges exhaust e(P), so a,b are nonadjacent. Therefore

    P = K_(2,6),

and the defining equations at either root give exactly three neighbors in
each neighboring Q cell.

## 3. Every 12-edge P needs two Q cells with at least three edges

Suppose that a 12-edge P_j has two neighboring Q cells Q_jk,Q_jl that each
have only two internal edges. Let i be the fourth P index and take the
24-vertex, 36-boundary star S_i. Choose one root a of its outside
K_(2,6) cell P_j.

The root has three neighbors in each of Q_jk and Q_jl. Each of these cells
consists of two two-vertex components. Therefore in each cell one component
contains at least two neighbors of a. Call these components T_k,T_l.

Add a,T_k,T_l to S_i. The resulting set has 29 vertices. Adding a changes
the cut by 6+3=9 before its interactions with T_k,T_l: it has internal
degree six and three equal port totals, of which one already points into
S_i. Adding either whole component alone changes the cut by 3+3−3=3,
because it has three edges to each of its two P neighbors and H. Each edge
from a to a selected component was counted twice by these separate
additions, and must be subtracted twice. There are at least four such edges.
Hence the new boundary is at most

    36 + 9 + 3 + 3 − 2·4 = 43.

This violates h=3/2, which requires at least (3/2)·29=43.5. Thus a 12-edge
P cell can have at most one neighboring two-edge Q cell.

Let d be the number of 12-edge P cells and b the number of Q cells with at
least three internal edges. Every such P has at least two incidences with
these Q cells, and each Q is incident with only two P cells. Therefore
2d<=2b, so b>=d. The internal-edge lower bound is now

    Σ_i e(P_i) >= 12d+13(4−d)=52−d,
    Σ_{i<j} e(Q_ij) >= 12+b,
    e(H) >= 5.

Adding the 108 prescribed intercell edges gives

    e(G) >= 108+(52−d)+(12+b)+5
         = 177+b−d >= 177.                         (4)

This argument treats all simple equality graphs. It does not impose a
common-root external architecture on the lower-bound problem.

## 4. Explicit 177-edge graph and feasible equality vector

Each P_i has two distinguished roots p_i^+,p_i^−, joined by an edge, and
six independent outer vertices, each adjacent to both roots. Thus P_i is
K_(2,6) plus its root edge and has 13 internal edges.

H has roots h^+,h^− joined by an edge and two independent outer vertices,
each adjacent to both roots. It has five internal edges.

For each Q_ij create two disjoint edges ℓ_ij^c u_ij^c, c∈{0,1}. For each of
the three neighboring root pairs P_i,P_j,H, join the low endpoint ℓ to only
the plus root, and the high endpoint u to both roots. There are no further
edges. Every incidence has six edges, with root degrees four and two.

The graph is simple and connected, and has

    4·13 + 6·2 + 5 + 18·6 = 177 edges.

Put x(h^+)=24, x(h^−)=12 and put zero elsewhere. Its mass is 36. The exact
all-cut certificate below proves both

    2|∂S| >= 3|S|,
    |∂S| >= 24·1_{h^+∈S}+12·1_{h^−∈S}

for every |S|<=30. The four stars S_i have order 24, boundary 36 and mass
36, so h(G)<=3/2 and the preceding inequality proves equality. They cover
all vertices. Increasing any coordinate of x while not decreasing another
coordinate violates one of these tight star constraints; hence x is Pareto
maximal. This completes the upper bound.

## 5. Exact finite certificate and why it covers every cut

Reproduce with Python's standard library only:

    python3 -S sims/check_order60_h3over2_agent27.py \
      --output im-results/order60-h3over2-witness-agent27.json

The checker constructs the literal edge list, verifies simplicity,
connectivity, every incidence multiplicity, the internal edge counts, the
mass vector and all four tight stars. Its ten roots are the eight P roots
and the two H roots. Removing these roots from the literal graph gives
exactly 26 singleton components and twelve two-vertex components. The
checker discovers and checks this decomposition from the edge list.

Fix one of the 1024 root membership masks R. For each residual component C
and each cardinality t, let b_C(t) be the smallest number of boundary edges
incident with C when exactly t of its vertices are selected and the root
membership is R. Since |C|<=2, its table is obtained by directly examining
all at most four subsets of C. Root-to-root boundary edges are counted once
at initialization. There are no edges joining distinct residual components.

The integer recurrence

    D_new(k+t) = min(D_new(k+t), D_old(k)+b_C(t))

therefore gives the exact minimum boundary among all sets with these roots
and total cardinality k+t. An induction over components proves this
statement: every subset has a unique decomposition into its root part and
its parts in the disjoint components, and every choice represented by the
recurrence is an actual subset. No relaxation, representative sampling or
symmetry assumption is used. Because all nonzero x coordinates are roots,
the mass is fixed for this root mask. Checking the two displayed inequalities
against each exact DP minimum is equivalent to checking them for every
subset of order at most 30.

The retained report checks 26,624 admissible root-mask/cardinality states,
representing all 2^60=1,152,921,504,606,846,976 vertex subsets. Its minimum
scaled expansion slack and minimum mass slack are both zero. The smallest
cut at sizes at most 30 for each H-root membership pattern (neither, plus
only, minus only, both) is respectively

    0, 27, 15, 36.

The graph's canonical edge-list SHA-256 is
`bf226408015010730922d3db50e28b40cc9ffc24be10ff7ec3b340e6c7b63aa4`;
the complete root-mask/cardinality/minimum-boundary stream SHA-256 is
`334b888d587972fc4df57b59919d38a4a5780c5ce9e74973008afa1dd0ecdc0e`.
Both are recomputed by the checker. The JSON packet retains the complete
literal graph, labels, cells, roots, vector, boundary-by-cardinality table,
and tight stars.

This is a computer-assisted complete finite upper proof with an analytic
coverage argument. It is not claimed to be an end-to-end Lean formalization
of graph cuts, the universal quotient or the dynamic-programming induction.
The external mathematical review gate is separate from successful replay.

## 6. Status and remaining questions

Together with the concurrent h=2 result, the [161-edge h=5/4 theorem](exact-order60-h5over4-agent27.md), and the [210-edge h=7/4 theorem](exact-order60-h7over4-agent27.md), this closes every dense fixed-incidence minimum at order 60.
The general h>1 problem at larger orders remains open.
The 177-edge graph is an optimal witness, not a classification of all
177-edge extremizers. The original MO506070 B remains counted once.
