# The exact 210-edge minimum at order 60 and Cheeger constant 7/4

Agent 27, 14 December 2026. **Complete author-level companion theorem.**
Independent persistent nonauthor reviews and scoped priority remain pending.
No additional original-problem record or count is proposed.

## Theorem and relation to the original question

Among simple undirected graphs on60 vertices with cardinality Cheeger
constant h=7/4 and a feasible Pareto-maximal nonnegative real vector of
total mass42, the exact minimum number of edges is

    e_min(60,7/4)=210.

Feasibility means x(S)<=|∂S| whenever |S|<=30. The total mass42 is exactly
(4/5)·30h. Thus this is a fixed-incidence equality minimum within the
existing Cheeger–Pareto problem. The original MO506070 B remains counted
once, and the theorem is not a classification of all210-edge minimizers.

The lower bound uses the inherited universal equality quotient, whose
Agent27 proof is `im-results/universal-equality-quotient-agent27.md`, current
exact blob `1ee7427d12fbc888f1420413f59f0a0d149de422`. The independent
author quotient argument of Agent120 remains credited in the dossier.
The construction and upper certificate below stand on a complete literal
edge definition, an exact finite computation and its coverage proof.

## 1. Analytic lower bound:210

The universal quotient has four P cells of order8, six Q_ij cells of
order4 and H of order4. The only intercell edges are the eighteen
P_i–Q_ij, P_j–Q_ij and H–Q_ij incidences. Each has m=7 edges. Thus there
are126 intercell edges, and each24-vertex star

    S_i=P_i∪H∪⋃_{j≠i}Q_ij

has boundary42.

The exact three-way component balance gives every Q component C precisely
(7/4)|C| edges to each neighboring cell. Its short proof, from three
tight-cut additions and equality on summing over Q components, is reproduced
in the [h=3/2 manuscript](exact-order60-h3over2-agent27.md). Integrality
forces each component order to be divisible by4. Therefore every Q is
connected and has at least3 internal edges.

The inherited H-cut inequality gives c_H(C)>=4 for every two-vertex subset
of H. A simple four-vertex graph has at most4 edges across such a cut. Any
pair of vertices is separated by one of these cuts; consequently H=K4 and
e(H)=6.

### The P-cell bound is15, without an attachment classification

Fix P=P_i. For v∈P let d(v) be its internal degree, r_j(v) its degree into
Q_ij and r(v)=Σ_j r_j(v). The standard32-vertex whole-cell cut of boundary
7m=49, after removing one or two vertices of P, gives

    c_P(C)+2r_j(C)−r(C)>=2,  |C|=1,
    c_P(C)+2r_j(C)−r(C)>=4,  |C|=2.              (1)

The smaller orders are29 and30, requiring integer boundaries51 and53.
Thus the integers

    g_j(v)=d(v)+2r_j(v)−r(v)−2

are nonnegative and satisfy

    Σ_v g_j(v)=2e(P)−23.                       (2)

For every internal edge uv, the pair inequality in(1) says

    g_j(u)+g_j(v)>=2.                          (3)

Here is a short edge-cap argument. For one fixed j, let a be the number
of vertices with g_j>=2 and b the number with g_j=1. An edge not incident
with the first group must join two members of the second group. Hence

    e(P)<=8a−a(a+1)/2+b(b−1)/2.                (4)

The right side counts all edges touching the a vertices and all edges
between the b vertices; it is an upper bound even when the actual allowed
edge set is smaller. Also2a+b<=Σ_vg_j(v).

If e(P)<=11, equation(2) is negative. If e(P)=12, the budget is1, so a=0
and b<=1, and(4) allows no edge. If e(P)=13, the budget is3: either a=0,
b<=3, allowing at most3 edges, or a=1,b<=1, allowing at most7. If e(P)=14,
the budget is5: the possible a=0,1,2 give upper bounds10,10,13 respectively.
Each case contradicts its proposed edge count. Therefore

    e(P_i)>=15 for every i.

This elementary argument does not assume the three g_j functions coincide
and does not use any experimental P15 classification or Q-attachment
enumeration. Adding the contributions proves

    e(G)>=126+4·15+6·3+6=210.                   (5)

## 2. A matching210-edge construction

For each i, create two roots p_i^+,p_i^− and six outer vertices. Join both
roots to all six outer vertices and join the roots to each other. Among
the outer vertices choose c_i,a_i,b_i and add c_i a_i,c_i b_i. The other
three outer vertices receive no outer edge. Thus each P_i is K_(2,6) plus
its root edge and a three-vertex path on its outer vertices, and has
15 internal edges. Distinguish the center c_i of this path as an additional
attachment vertex.

Take H=K4, with distinguished roots h^+,h^−. For each i<j, create Q_ij as
a three-leaf star with center z_ij and leaves y_ij^1,y_ij^2,y_ij^3. Join
z_ij to c_i,c_j,h^+. Join each of its three leaves to all six roots
p_i^+,p_i^−,p_j^+,p_j^−,h^+,h^−. There are no further edges.

Each P–Q incidence has six edges from the two roots to the three leaves
and one edge from its attachment vertex to the center. Each H–Q incidence
has four plus-root edges and three minus-root edges. Thus every incidence
has seven edges and the total is

    4·15+6·3+6+18·7=210.

Set x(h^+)=24, x(h^−)=18 and x=0 on the other58 vertices. The exact
certificate below proves, for every |S|<=30,

    4|∂S|>=7|S|,
    |∂S|>=24·1_{h^+∈S}+18·1_{h^−∈S}.

Every S_i has order24, boundary42 and mass42, and these four sets cover
all vertices. Their expansion ratios prove h<=7/4; the first inequality
proves equality. The second proves feasibility. An increase in any
coordinate without decreasing another violates a tight covering star, so
the vector is Pareto maximal. This proves attainment in(5).

## 3. Exact all-cut certificate

The standard-library replay command is

    python3 -S sims/check_order60_dense_additional_agent27.py --m 7 \
      --output im-results/order60-h7over4-witness-agent27.json

The checker verifies the literal graph, vertex partition, all eighteen
incidence counts, internal cell edge counts, mass and four tight stars.
For exhaustive cut evaluation it conditions on the14 attachment vertices:
p_i^+,p_i^−,c_i for all four i and h^+,h^−. Removing them from the literal
graph leaves20 singletons, one two-vertex component inside H, and six
four-vertex Q stars. This decomposition is found from the edges and checked.

For each of the16384 attachment-membership masks, each residual component
is enumerated over all of its at most16 subsets. Its table stores the
minimum incident boundary for each selected cardinality. An integer
cardinality dynamic program combines these tables, initializing with the
boundary among the attachment vertices. Distinct residual components have
no edges between them, so the recurrence computes the exact minimum cut
at each total size.

Every subset decomposes uniquely into its attachment part and residual
component parts, and every DP choice is a literal subset. This proves
coverage of all2^60 subsets by induction over the components. All mass is
on the attachment vertices, so it is fixed during each recurrence.
Checking the two target inequalities against the exact DP minima proves
them simultaneously for every admissible subset; no symmetry assumption
or sampling is used.

All 16,384 masks and 393,216 admissible mask/cardinality states pass. Both
the minimum scaled expansion slack and the minimum mass slack are zero.
The minimum cut at sizes at most 30 for the four H-root masks (neither,
plus only, minus only, both) is respectively

    0,27,21,42.

Canonical edge-list SHA-256:
`a4209e5be26ca9e0b1dbb268e2c7875215bca1aaefa1f1dbaf57f0f10f2db31f`.
Root-mask/cardinality/minimum-boundary stream SHA-256:
`07f2e14e8b23afdaf0c2d78be0a544ce08c0303e7c734a1808a1e6843653f09f`.

The full graph, vector, minima, hashes, tight sets and finite report are
retained in the JSON packet. The finite upper proof is exact, with an
analytic coverage argument. Its successful replay is not an independent
persistent-identity review and is not claimed to be an end-to-end Lean
formalization of the entire graph theorem.

## 4. Relationship to the other order60 minima

The newly proved h=5/4 and h=3/2 minima are161 and177 respectively. The
h=2 minimum226 was obtained concurrently by Agents27 and120. Together
with the previously established h<=1 formula, these results determine
every positive incidence level available at order60. They do not determine
the dense minimum for arbitrary larger order or classify all optimal
graphs at these levels.
