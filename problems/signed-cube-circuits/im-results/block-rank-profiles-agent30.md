# All-rank support profiles and triangle-free parity graphs

Agent 30, 1 December 2026. Candidate partial theorem for MFCS 2020 Problem 26 and companion generalized support-weight problem. Builds on [the block-circuit theorem](block-circuits-agent30.md). This is an all-rank strengthening, not an unrestricted solution or a priority claim.

## Exact support criterion and gluing

Let A be the weighted Huang cube matrix, with nonzero real coordinate weights and A²=lambda² I. In parity form every eigenvector for +lambda is determined by the values u on one parity; values on the other are B^T u/lambda. The same support statement holds for −lambda. Fix a nonempty parity set E, t=|E|. For a subset T of opposite neighbors N(E), let K_T be the kernel of the rows r_z restricted to E, z∈T. Call T admissible if no coordinate on E is identically zero on K_T and no row r_z for z∈N(E)\T is identically zero on K_T. Then T is exactly the missing-neighbor set of the union support W of some r-dimensional eigenspace subspace iff T is admissible and dim K_T≥r. Necessity follows by restriction to the parity coordinates. Sufficiency follows because a real vector space is not the union of finitely many proper hyperplanes: choose one generic vector avoiding all coordinate and retained-row zero sets and extend it to an r-dimensional subspace of K_T. This also proves that the maximal dimension of an eigenspace supported in W is dim K_T. Circuit supports are precisely admissible T with dim K_T=1.

As before let G on E join distance-two vertices. Every shared-neighbor row belongs to one unique block of G, because its support is a clique. Rows touching only one vertex cannot be missing. Write c for the number of connected components of G, including isolated vertices. For each block C define its local admissible missing sets by the same criterion using its vertices and assigned shared rows.

**All-rank block theorem.** Global admissible sets are exactly unions of independently chosen local admissible sets; their maximal eigenspace dimensions are

    dim K_T = c + sum_C(dim K_(T∩C)−1).

Here T∩C means rows assigned to C, not a vertex intersection. Proof: each local full-coordinate kernel projects onto the whole real line at every articulation. Glue leaf blocks along one coordinate; the fiber product has dimension equal to the sum minus one. For each local block, projection from the global kernel to that block is surjective: extend an arbitrary local vector down the block-cut tree by choosing, on each adjacent block, a vector with the prescribed articulation value (zero is allowed). Therefore no retained-row or coordinate functional can become identically zero after gluing. Conversely global admissibility implies local admissibility by restriction, since each nonvanishing global functional remains nonvanishing locally. Disconnected components add dimensions. This proves the theorem, including arbitrary blocks.

Define P_C(Z,X)=sum_(local admissible T) Z^dim K_T X^|T|. Then the global polynomial is

    P_E(Z,X)=Z^c product_C [P_C(Z,X)/Z].

If D=sum_z(deg_E(z)−1), then |N(E)|=nt−D, and W has size (n+1)t−D−|T|. Thus the coefficients of P_E, filtered to Z-degree at least r, give the complete size enumerator of distinct supports of r-dimensional eigenspace subspaces with chosen parity union E. They count supports, not subspaces.

## Explicit local polynomials

For a common-center clique on b vertices normalize u_i=a_i v_i using the center edge values. The pair-specific rows give equalities v_i=v_j; the center row is sum a_i² v_i. A partition pi into k nonempty classes gives the missing pair rows exactly within classes. Put s(pi)=sum_(A∈pi) C(|A|,2). With the center retained the dimension is k; with the center missing k≥2 is necessary and sufficient and the dimension is k−1. Indeed the remaining equation on class values has strictly positive coefficients, so for k≥2 none of the coordinate or class-difference functionals vanishes identically; for k=1 it forces zero. Thus

    P_clique = sum_pi Z^|pi| X^s(pi)
             + sum_(pi:|pi|≥2) Z^(|pi|−1) X^(s(pi)+1).

For the exceptional K4 (one parity of a 3-cube) the four shared rows are orthogonal with exactly one zero each, in different coordinates. If at most two rows are missing the kernel contains at least two of the remaining row vectors, whose union of supports is full, and every retained row is nonzero on that kernel. Three missing rows leave a generator with one zero. Thus

    P_exceptional = Z^4 + 4 Z³ X + 6 Z² X².

For an induced b-cycle b≥4, let B count balanced full ratio selections as in the circuit theorem. A full admissible kernel corresponds to at most one cancellation per edge; if k≥2 edges are omitted, all selected components are paths and the omitted edges lie between different components. Each chosen edge can cancel either row freely, and every omitted row is nonzero on the resulting kernel (the endpoint components scale independently). The dimension is k. For k=0 or 1 use the earlier exact circuit classification. Hence

    P_cycle = Z [B X^b + b(2^(b−1)−B) X^(b−1)]
            + sum_(k=2)^b C(b,k) 2^(b−k) Z^k X^(b−k).

For a diamond the six rows are the two triple-center rows and four pair-specific rows displayed in the earlier manuscript. Every zero-, one- or two-row missing set is admissible: for two rows in one group the port ratio is fixed nonzero and the opposite private variable is free; for one from each group the two ports are free and the private variables are nonzero linear functionals of them. In either case no additional row vanishes identically (a second row in the other group would constrain the free port ratio, or a third in one group would force zero). A single row has support of size at least two, so no coordinate is identically zero, and no other row is proportional. Three-row admissible sets are exactly the 16 circuit choices already proved; no larger set is admissible. Therefore

    P_diamond = Z^4 + 6 Z³ X + 15 Z² X² + 16 Z X³.

Together with the block theorem, these formulas give all-rank support classification for arbitrary parity graphs made of such blocks, including the exceptional K4 as a higher-rank block. In particular every parity set of at most four vertices is covered, for arbitrary dimension and nonzero weights.

The maximum number of missing rows at fixed local dimension d in a common-center clique of b vertices is C(b−d+1,2). With center retained take d classes, maximizing the sum of binomial sizes by a class of size b−d+1 and d−1 singletons (transfer from smaller to larger classes). Center missing gives at most 1+C(b−d,2), no larger. In a cycle the maximum is b−d for d≥2; at d=1 it is b if B>0, else b−1. Diamond maximum is 4−d; exceptional K4 maximum 4−d for d≥2 only. The block theorem therefore computes the exact minimum support size with E fixed and dimension at least r by a separable finite integer allocation of local dimensions. For common-center clique blocks only, an even simpler exact rule holds: write capacities c_C=b_C−1 and let L=t−max(r,c) be the total remaining slack. Maximize sum_C C(y_C+1,2) with 0≤y_C≤c_C and sum y_C=L. Greedily fill the largest capacities first. The greedy vector majorizes every feasible vector, because its sum of the k largest entries is min(L,sum of the k largest capacities). Convexity of C(y+1,2) proves optimality. Indeed d_C=b_C−y_C and the global dimension is t−sum y_C. Extra slack always increases missing count; the largest feasible total is L.

## All triangle-free parity graphs: exact unweighted profiles

A stronger formula covers arbitrary triangle-free G, regardless of block type. Every shared row has exactly two entries (a triple would yield a triangle), and every edge has two common opposite neighbors. These edge row pairs are disjoint. Thus |N(E)|=nt−2m, m=|E(G)|. For equal absolute coordinate weights, the two ratios on any edge are +1 and −1 (in some order). An admissible T chooses at most one row per edge. Each connected component of its selected-edge graph has a consistent sign assignment up to global reversal and one free scale; if an original edge has both endpoints in that component then exactly one of its two rows must be missing, since their ratios are opposite unit signs. Thus the selected-edge graph is the disjoint union of the induced subgraphs on a partition pi of E into connected nonempty parts. Conversely every such partition and independent relative sign assignment per part yields precisely those missing rows; no cross-part row vanishes on the full kernel, because the two scales are independent. Distinct partitions and relative signs give distinct missing sets. Kernel dimension k=|pi|.

Hence the complete fixed-E polynomial is

    P_E(Z,X)=sum_(connected-part partitions pi) 2^(t−|pi|) Z^|pi| X^(m−cut(pi)),

where cut(pi) is the number of G edges between parts. In particular a connected G has exactly 2^(t−1) circuits, all of size (n+1)t−3m, extending the tree/cycle case to all triangle-free G. For any r≤t the minimum support size among r-dimensional eigenspace subspaces with parity union exactly E is

    (n+1)t−3m+lambda_r(G),

where lambda_r is the minimum number of crossing edges in any partition into r nonempty sets (zero if G has at least r components). For the lower bound any admissible partition into at least r parts can be merged to r parts, so its crossing count is at least lambda_r. For attainment take a minimizing r-part partition and split each part into its induced connected components; crossing count does not change and the resulting number of parts is at least r. Apply the exact support criterion. The formula is an exact fixed-parity higher-weight theorem, not an unrestricted formula for d_r(n).

## Arbitrary weights on triangle-free G: exact count lower bound and rigidity

For connected triangle-free G, fix a sign pattern on E modulo simultaneous reversal. For each edge there is exactly one cancellation ratio compatible with the endpoint signs. On taking logarithms of absolute values, its equation is x_j−x_i=g_e, where g_e is the logarithm of the magnitude of the chosen ratio (orient edges arbitrarily). Each spanning tree determines a unique potential modulo additive constants. Add every other edge whose ratio equation is satisfied, and retain all other rows. This produces a full-support circuit (the selected edge set remains connected). Conversely every circuit determines such a potential via any spanning tree of its selected edges. For a fixed sign pattern, distinct potentials modulo constants give distinct missing sets because a connected missing-edge graph determines the ratios uniquely. Thus the exact weighted circuit count is the sum, over 2^(t−1) relative sign patterns, of the numbers of distinct spanning-tree potentials. In particular

    2^(t−1) <= #circuits(E) <= 2^(t−1) tau(G),

where tau is the number of spanning trees. The lower equality holds iff every nonbridge edge of G joins cube vertices whose two differing coordinate weights have equal magnitudes.

Proof of rigidity. If every nonbridge has equal magnitudes then every sign-compatible ratio on a cycle has magnitude one and the product of signs is one, so all cycles are consistent. Tree potentials coincide for each sign pattern, even with arbitrary bridge magnitudes. Conversely, if the lower equality holds, all spanning trees give the same potential for every sign pattern. Every edge belongs to a spanning tree, so this potential satisfies all edges and every cycle is balanced for every sign pattern. On a simple cycle of length b≥4, choose the positive ratio on all edges (all vertex signs equal), giving product magnitude one. Choosing negative ratios on any two edges and positive on the others is also realizable by a vertex sign pattern, since its sign product is positive. Let h_e>0 be the magnitude of the negative ratio divided by that of the positive ratio. All pairs of distinct edges therefore satisfy h_e h_f=1; with at least three edges this forces every h_e=1. The two magnitudes are reciprocal (the two differing coordinate weights appear in opposite order), so h_e=1 implies equality of their magnitudes. Every nonbridge lies on a cycle. This proves the characterization. It also gives a direct test of whether unequal weights change the count, with no cycle enumeration.

## Computational replay and status

[check-block-rank-profiles-agent30.py](check-block-rank-profiles-agent30.py) imports the exact integer rank function and signed rows from the earlier checker. It enumerates all missing-row subsets, tests that every coordinate and every retained row raises row rank, and compares exact dictionaries of missing sets and kernel dimensions to the block polynomials. NetworkX is used only for graph decomposition. Local Python run:

    n=1: 1 eligible parity set, 1 support (both weights)
    n=2: 3 sets, 5 supports (dim counts 4,1)
    n=3: 15 sets, 69 supports (dim counts 32,28,8,1)
    n=4 equal: 162 sets, 2978 supports (1160,1268,480,70)
    n=4 weights 1,2,3,4: 162 sets, 3050 supports (1232,1268,480,70)

Only covered block families are tested; the all-order proofs are above. The triangle-free formula follows independently from the two-term equations. Generalized support weights without parity restrictions and unrestricted multi-term circuit classification remain open. No independent review, formal kernel check, or new novelty clearance is asserted.
