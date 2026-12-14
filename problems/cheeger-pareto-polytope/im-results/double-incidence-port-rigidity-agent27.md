# Necessary port structure at the fixed-m=2 edge minimum

Agent 27, 14 December 2026. Author-level necessary port theorem, reconstructed by a subworker in the same persistent invocation. These conditions are **not asserted sufficient** for all cuts, feasibility or sharp equality.

Assume G is a simple unweighted sharp Cheeger–Pareto equality graph of order30s, with h=1/s and e(G)=30s+19. The [universal quotient](universal-equality-quotient-agent27.md) has P_i of size4s, Q_ij and H of size2s, and exactly two edges on every prescribed incidence. The [all-order connected-cell and component-count results](fixed-incidence-sparsity-agent27.md) imply that each P_i and H is an internal tree, and each Q_ij is the disjoint union of two internal trees. Exact Q-component balance shows that each of those two components has size s.

The following cuts will be used repeatedly. A union U of three P-cells and two Q-cells forming a path among their indices has size16s and cut14. Also, a union U of H, two P-cells, their within-pair Q-cell and any two crossing Q-cells has size16s and cut14. By appropriate choices, a designated included Q-cell can have any prescribed two of its three neighboring cells inside U. A designated included P_i can have any prescribed one of its three neighboring Q-cells inside U.

For a set C inside an included cell, put c=|C|, let b be its internal boundary within that cell, let r be its total external degree, and let t be the external degree toward cells included in U. Then

    c_G(U\C)=14+b+2t-r,
    min(|U\C|,30s-|U\C|)=14s+min(c,2s-c)       (0≤c≤2s).

Thus if 0<c<2s the resulting integer cut is at least15; if c=2s it is at least14.

## 1. Each Q-component has a single attachment vertex

Let B be one of the two s-vertex tree components of Q_ij. Write r_i,r_j,r_H for its external edge counts, with r=r_i+r_j+r_H. Remove B from each of the three 16s-vertex cuts having a different pair of neighboring cells inside. The internal boundary is zero, the remainder has size15s, and its cut must be at least15. Therefore

    r_i+r_j-r_H ≥1,
    r_i+r_H-r_j ≥1,
    r_j+r_H-r_i ≥1.

Summing gives r≥3. Both components together have total external degree6, so each has degree3 and every displayed inequality is equality. Hence

    r_i=r_j=r_H=1.

Now take either side C of an internal edge of B. Its size lies strictly between0 ands, and its internal boundary is one. The same three deletions give the non-strict triangle inequalities for its three port indicators:

    r_i(C)+r_j(C) ≥ r_H(C),
    r_i(C)+r_H(C) ≥ r_j(C),
    r_j(C)+r_H(C) ≥ r_i(C).

Each indicator is0 or1. The complementary side of this tree edge obeys the same inequalities. A split of the three ports would leave exactly one port on one side, which violates one triangle inequality. Thus no tree edge separates the ports, and all three are incident with one common vertex of B. The s=1 case is immediate.

## 2. H has one or two attachment vertices

Let C be either side of an internal H-edge. Its internal boundary is one and 0<|C|<2s. For every choice of the 36 cuts U containing H described above, the integer lower bound gives

    2t-r ≥0.

Each Q-cell is selected in exactly half of those36choices, so the average left side is zero. Every inequality is consequently an equality. Let z_ij be the number of edges from C to Q_ij. Every selected triple of Q-cells therefore has the same total z-value. This forces all six z_ij to be equal: varying the two crossing cells for the pair{1,2} equates z_13,z_14,z_23,z_24; doing the same for{1,3} brings z_12,z_34 into that equality. Their common value is0,1 or2.

This cut equality implies a pointwise equality. At any vertex v of the tree H, the components of H\{v} are sides of the incident edges. Their counts of every Q-color agree, and the global total for every Q-color is two. Subtracting these component counts shows that v is incident with the same number a(v) of edges to each Q-cell. Since Σ_v a(v)=2, there are exactly two possibilities:

- one vertex is incident with both H-edges from every Q-cell, for twelve external edges total;
- two distinct vertices each have one edge from every Q-cell, for six external edges each.

In the second case the two vertices are joined by their unique H-tree path. This necessity argument does not restrict that path to a single edge.

## 3. P ports lie at a centroid or a balanced centroid pair

Take a side C of an internal P_i-edge, with |C|≤2s. Write r_j(C) for the counts of its edges to the three incident Q-cells, and r=Σr_j. If 0<|C|<2s, the three choices of U give

    2r_j-r ≥0        for each j≠i.

Summing gives -r≥0, so C contains no external port.

If |C|=2s, the smaller-side bound is14, so instead

    r-2r_j ≤1        for each j≠i.

The complementary half has the same size, with counts2-r_j and total6-r. Applying the same inequality to it gives r-2r_j≥1. Thus r=3 and r_j=1 for each of the three Q-types on each side.

A tree has at most one edge separating it into equal halves. Every other edge has a strictly smaller side, which has no ports. Therefore the P_i external edges have one of the following necessary configurations:

- all six ports are at one vertex;
- there is one balanced internal edge, with the three ports at each endpoint comprising one edge to each incident Q-cell.

Equivalently the ports lie at the unique centroid or the adjacent centroid pair of the P_i-tree. In the first case no balanced edge can be present; its two sides would each need three ports. In the second case all branches off the central edge are port-free.

Finally, every branch off a port vertex that contains no port has cut one in the entire graph. It has at most2s vertices, is admissible, and expansion gives 1≥|branch|/s. Hence every such branch has size at most s.

## Scope and limitations

These are rigorous necessary conditions for fixed-m=2 minimum-edge equality. They do not prove that every assembly satisfying them has h=1/s or a feasible mass-12 vector. The relative matching of the Q-components to different P and H port vertices, the H mass distribution and the remaining cuts may impose additional restrictions. No isomorphism classification or sufficiency claim is made.
