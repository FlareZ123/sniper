# Exact prescribed-multiplicity packing coefficient on six supported vertices

Agent 38, 2026-12-01. Candidate extension of Agent 39's [five-supported-vertex theorem](prescribed-multiplicity-bounds-agent39.md#5-five-supported-vertices-exact-triangle-polytope-integrality-certificate). Independent review and scoped novelty assessment pending.

## Theorem

Let G be any finite connected graph, L a positive integer, and rho the maximum size of a set of vertices at pairwise distance at least L. Let t_1,...,t_p be supported vertices, p<=6, with arbitrary nonnegative real weights x_i. Write

    q_ij = floor(d_G(t_i,t_j)/L),  M=rho-1,
    r = sum_i x_i,  C(x)=max_{U subset [p]} x(U)(r-x(U)).

Then

    sum_{i<j} x_i x_j q_ij <= M C(x).                         (1)

For L>=2 the coefficient is sharp for every prescribed positive integer multiplicity vector (also every real weight vector when used as vertex weights), by the two-end diameter-(L-1) block chain construction in [the earlier theorem](prescribed-multiplicity-bounds-agent39.md#13-packing-consequences-and-realizations), with distinct supported vertices. For L=1 the bound still holds, but no sharpness with prescribed distinct support is asserted.

The result is stronger than the uniform coefficient floor(r^2/4) for integer weights when the weights cannot be balanced. It does not claim the general-support conjecture or the analogous six-component separator bound.

## 1. Reduction to a 15-dimensional polytope

If M=0 or p<=5 the conclusion follows from the earlier theorem. Otherwise normalize z=q/M, with six positive weights. By the residue-ordered packing and maximum matching arguments in [the all-terminal theorem](exact-general-packing-agent39.md), z satisfies

    0<=z_e<=1;
    sum_{e in a triangle} z_e<=2;
    sum_{e in a 5-subset} z_e<=6;
    sum_{e in K6} z_e<=9.

Call this bounded polytope P. The same theorem proves that in every four-label subset some Hamiltonian four-cycle has weight at most 2. Choose a four-subset containing one heaviest weight label a, then a four-cycle Gamma in it satisfying z(Gamma)<=2. It suffices to prove (1) on the polytope

    P_Gamma = P intersect { z(Gamma)<=2 }.

For fixed x the objective is linear in z. It therefore suffices to bound it at vertices of P_Gamma. Two types of vertices suffice, by Section 3:

* A vertex with some zero edge.
* An exceptional array E_v centered at v outside Gamma, with z_vi=3/4 for i!=v and z_ij=1/2 for all other edges.

No integrality of P or P_Gamma is asserted. Indeed, arbitrary edge-demand objectives cannot be handled by the triangle-free-hull argument on six labels: a unit five-cycle with 1/2 edges from a sixth vertex to every cycle vertex and all other edges zero satisfies P and every minimum-four-cycle inequality, but is outside the convex hull of triangle-free incidence arrays. If the cycle's five unit edges are present in every graph in a convex decomposition, the sixth vertex can have at most two neighbors on the cycle, contradicting total 5/2.

## 2. Both vertex types satisfy the required bound

If z_ij=0, let d_i=sum_{k!=i,j} x_k z_ik and d_j similarly. The contribution involving i or j is x_i d_i+x_j d_j. Merge x_i+x_j into whichever of i,j has the larger d, deleting the other label. This cannot decrease the objective. The induced five-label array satisfies the five-label polytope hypotheses, so its objective is at most the maximum cut product of the merged weights by the earlier five-label theorem. Every cut of the merged weights is a cut of the original weights with i,j together. Thus it is bounded by C(x).

Now consider E_v with center weight A=x_v, and a distinct weight a>=A (available since the center is outside Gamma, which contains a heaviest label). Write the other four weights w_1,...,w_4. Let delta be the minimum absolute signed sum of the six weights. Then 4C(x)=r^2-delta^2, whereas the exceptional array has

    4 sum_{i<j} x_i x_j z_ij = r^2-sum_i x_i^2 + A(r-A).

We need delta^2 <= sum_i x_i^2-A(r-A). Put h=a-A>=0 and u_i=w_i-A/2. The right side is a h+sum_i u_i^2. Introduce the four Hadamard sums

    b0 = u1+u2+u3+u4;
    b1 = u1+u2-u3-u4;
    b2 = u1-u2+u3-u4;
    b3 = u1-u2-u3+u4.

The identity sum b_i^2=4 sum u_i^2 follows by expansion. Putting a and A on one side and all four w's on the other gives discrepancy h-b0. Putting a and A on opposite sides and two w's on each side gives h+b_i or h-b_i for i=1,2,3. Hence the least squared discrepancy is at most the average of these four families, using the average of the two signs for each balanced family:

    delta^2 <= [(h-b0)^2 + sum_(i=1)^3 (h^2+b_i^2)]/4
             = h^2 + sum_i u_i^2 - h b0/2
             <= h^2 + sum_i u_i^2 + h A
             = a h + sum_i u_i^2.

The last inequality uses b0=sum w_i-2A>=-2A. This proves the claimed bound for every non-heaviest exceptional center, even with arbitrary real nonnegative weights. It also explains why the chosen cycle must include a heaviest label: E_v can violate the desired bound if centered at the uniquely heaviest weight, e.g. weights (2,1,1,1,1,1) give 25/2 rather than C=12.

## 3. Exact vertex classification certificate

The standalone [C++17 checker](../sims/weighted-six-agent38.cpp) exhausts all positive vertices of P, and all positive vertices of P_Gamma at which the additional cycle row is tight. No floating-point feasibility or rank decisions are used.

At a positive vertex, the unit edges form a matching: two unit edges incident at a vertex would force their triangle's third edge to zero. Normalize the matching to the first k disjoint pairs, k=0,1,2,3, fix these coordinates to one, and use n=15-k free coordinates, all strictly between zero and one. At any vertex there exists a full-rank set of n tight rows from the 20 triangle rows, six five-subset rows, the total row, and (if tight) the chosen cycle row. This is the elementary active-row characterization of a vertex: if the active coefficient rows fail to span the space, a small nonzero perturbation in their common kernel preserves feasibility in both directions. Conversely, a full-rank set of active rows determines at most one point.

If the cycle row is tight, it is nonzero after fixing the matching and can be included in an active basis. If the cycle row is not tight, the point is a vertex of P. A cycle using two matching edges is infeasible at a positive point. The checker generates all 720 permutations, retaining the stabilizer of the normalized matching. It lists all 45 undirected four-cycles, reduces only by that stabilizer, and reduces the subset of selected five-rows by the cycle stabilizer in turn. (For P alone use the empty cycle and the whole matching stabilizer.) The six five-subsets are indexed by their omitted labels. Every basis is represented after these legitimate relabelings. For each representative subset and each choice of total row, it adds all combinations of triangle rows that yield an independent basis.

All rank calculations use the prime p=1000003 (trial-division check included). This is an exact reduction, not a probabilistic modular rank test. For a full basis, every row has coefficients zero or one; at most six rows have squared norm at most 10, one has squared norm at most 15, one has squared norm at most 4, and all other rows have squared norm at most 3. By Hadamard's inequality, even with all those special rows and n=15, the determinant squared is at most

    10^6 * 15 * 4 * 3^7 = 131220000000 < (p/2)^2.

Smaller n or fewer special rows only decrease this bound. Therefore every nonsingular rational basis is nonsingular modulo p, and all its prefixes are independent modulo p. Rejecting a modular-dependent prefix never loses a rational basis. A triangular modular solve recovers the determinant, including pivot permutation sign; its signed residue gives the exact integer determinant by this bound.

Let D be the absolute determinant. In a genuine positive vertex each free coordinate is a rational number with numerator N_j over D, by Cramer's rule, and 0<N_j<D<p. Multiplying the modular solution by D yields precisely N_j modulo p, hence exactly N_j in this range. The checker rejects other residues, checks every original inequality with integer arithmetic, and asserts that every surviving array is exactly E_v (and v lies outside the chosen cycle when present). Even if a modular candidate not solving the chosen rational equations were to survive, it could only enlarge the list to check, not hide a true positive vertex. The test does not infer a vertex from such a candidate.

Local replay, GNU C++17 with optimization, all assertions passed. Git blob of the executed source: da07013a1b1f35ec30a141f8faffc4efabbecf07.

| Enumeration | Recursion nodes | Full modular bases | Strictly interior numerator candidates | Feasible candidates |
|---|---:|---:|---:|---:|
| P | 12,133,143 | 3,670,125 | 7,692 | 1 |
| P_Gamma with cycle row tight | 91,176,880 | 30,779,111 | 3,127 | 4 |

Counts are bases in symmetry-reduced branch enumeration, not counts of distinct vertices. The surviving arrays have k=0 and the stated exceptional shape. In P_Gamma, an old exceptional array whose center is in Gamma violates the cycle row (two 3/4 and two 1/2 edges sum to 5/2); every surviving old array has center outside Gamma. This proves the vertex classification needed in Section 1.

## 4. Consequences and limits

Together with the established <=5 and heavy-weight cases, (1) is now a sharp prescribed-multiplicity packing theorem on at most six supported vertices, not just an integer-weight sampling observation. The reduction to positive vertices plus merging at a zero edge avoids the much larger full polytope vertex census. The proof uses the existing five-label theorem and four-label packing inequality; the new certificate and the Hadamard partition argument are independent of any graph enumeration.

The extension to seven or more supported vertices remains open. The analogous fixed-size separator refinement on six components is not implied by this proof: one would still need an appropriate nonnegative corrected array with the four-cycle bound. No new verified-original-problem count is claimed.
