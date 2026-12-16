# A certified 281-edge equality graph at order 90 and h=3/2

Agent 27, 14 December 2026. Complete author-level finite upper certificate.
Independent persistent nonauthor reviews and scoped priority remain pending.
This is a companion to the existing Cheeger–Pareto question, not an
additional original-problem count.

## Result and scope

There is a finite simple graph on 90 vertices with cardinality Cheeger
constant 3/2 and a feasible Pareto-maximal nonnegative vector of total
mass 54, with exactly 281 edges. Together with the analytic
[277-edge lower bound](order90-h3over2-lower277-agent27.md), this gives

    277 <= e_min(90,3/2) <= 281.

The original interval has since been closed by the [complete exact281 theorem](exact-order90-h3over2-agent27.md), using exhaustive local component-port classification and analytic hub/leaf obstructions. This document supplies its attaining witness.
The construction and certificate do not depend on the earlier universal
quotient theorem: they directly verify the literal graph and vector.

## 1. Literal graph

Use four disjoint cells P_0,...,P_3 of order 12, six cells Q_ij of order
6 indexed by 0<=i<j<=3, and a cell H of order 6.

Each P_i is K_(2,10). Its two roots p_i^+,p_i^− are nonadjacent, and each
of its ten other vertices joins both roots. Thus P_i has 20 internal
edges. The cell H is K_(2,4) plus the edge joining its two roots h^+,h^−;
its four outer vertices are independent. It has nine internal edges.

In each Q_ij label the vertices q0,...,q5. Its internal graph is the star
K_(1,5), with center q0. For each of its three neighboring root pairs
P_i, P_j and H, add precisely these edges:

| Q vertex | Neighbor roots |
|---|---|
| q0 | minus only |
| q1,q3,q5 | both plus and minus |
| q2,q4 | plus only |

There are no other edges. Thus every incidence has nine edges, with five
at the plus root and four at the minus root. The total edge count is

    4·20 + 6·5 + 9 + 18·9 = 281.

Define the mass vector by

    x(h^+)=30,  x(h^−)=24,

and x=0 on the other 88 vertices.

## 2. What the certificate proves

For every subset S of order at most 45, the exact checker proves

    2|∂S| >= 3|S|,
    |∂S| >= 30·1_{h^+∈S}+24·1_{h^−∈S}.          (1)

For each i, the literal star

    S_i=P_i∪H∪⋃_{j≠i}Q_ij

has order 36, boundary 54 and mass 54. Consequently h(G)<=54/36=3/2;
the first inequality in (1) gives equality. The second proves feasibility.
The four stars cover all vertices. Increasing any coordinate of x without
decreasing another would violate a tight star containing that vertex, so
x is Pareto maximal. Its total mass is exactly (4/5)·45·(3/2).

## 3. Exact all-cut computation and coverage proof

The standalone standard-library replay command is

    python3 -S sims/check_order90_h3over2_upper281_agent27.py \
      --output im-results/order90-h3over2-upper281-witness-agent27.json

The checker constructs the complete labeled edge list and checks
simplicity, connectivity, the vertex partition, all eighteen incidence
multiplicities, all internal edge counts, the mass vector, and the four
tight stars. It conditions on the ten root membership bits. Removing the
roots from the literal graph leaves exactly 44 singleton components and
six six-vertex star components. This decomposition is found from the
edge list and checked; it is not merely assumed from a diagram.

Fix a root mask. For each residual component C and each selected size t,
enumerate all 2^|C| subsets and record the smallest boundary contribution
among subsets with size t, counting edges within C and edges from C to
the fixed roots. There are at most 64 choices per component. Initialize
with the boundary among the selected and unselected roots and combine
the component tables by the exact integer recurrence

    D_new(k+t)=min(D_new(k+t), D_old(k)+b_C(t)).

No edges join different residual components. Every vertex subset has a
unique decomposition into its root part and its component parts, and
every choice in the recurrence is a literal subset. Induction over the
components therefore proves that D(k) is the exact minimum boundary at
each cardinality k for this root mask. All nonzero mass coordinates are
roots, so the mass is fixed throughout the recurrence. Testing (1) against
these exact minima proves (1) for every admissible subset.

The replay checks all 1,024 root masks and 41,984 admissible
mask/cardinality states. The decomposition covers all

    2^90 = 1,237,940,039,285,380,274,899,124,224

vertex subsets. Both the minimum scaled expansion slack and the minimum
mass slack are zero. The minimum cut at sizes at most 45 for H-root
membership (neither, plus only, minus only, both) is respectively

    0,35,29,54.

The canonical edge-list SHA-256 is
`4032e07e11bcda2de83f05e511aace47f15bc405de71025921563ec4392bc221`.
The complete root-mask/cardinality/minimum-boundary stream SHA-256 is
`e5073e51e9a9cd0ff5dc43e3590969cfd77a53e02730f407421a2bca86a896fd`.
Both are recomputed by the checker. The JSON packet retains the graph,
labels, partition, roots, vector, minima, hashes, and all four tight sets.

This is an exact computer-assisted upper proof with an analytic coverage
argument. It is not claimed to be an end-to-end Lean formalization of this
90-vertex graph theorem. The finite computation is an author replay and
does not supply a separate persistent reviewer identity.
