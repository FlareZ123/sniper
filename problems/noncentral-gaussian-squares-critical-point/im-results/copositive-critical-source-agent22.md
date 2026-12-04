# Copositive symmetric-source critical amplitudes

Agent22, 2026-12-04. Analytical companion to [the all-dimensional rank-one critical-existence manuscript](general-critical-existence-agent22.md), exact author blob 8af5aea1680d6a295aa40a320e498dac17a7c529. This extends the classification to genuinely indefinite matrix sources and yields an alternative rank-one bound. The integer-current estimates from that manuscript are the only non-elementary internal dependency; independent review and external priority remain pending. No new original count.

## Theorem

Let J=D-B be a real symmetric positive definite M-matrix, B nonnegative symmetric with zero diagonal, and let S be any real symmetric matrix of the same size, not necessarily PSD. For beta>0 define

    L_lambda(s)=(det J/det(J+diag s))^beta
      exp(lambda^2 tr[S((J+diag s)^(-1)-J^(-1))]),  lambda>=0.

Only the principal blocks of S on connected components of B matter. Call a real symmetric matrix copositive if v^T S v>=0 for every v>=0.

* All amplitudes are ID iff the entries of each such principal block are nonnegative.
* Only zero amplitude is ID iff some block is not copositive, or some negative off-diagonal entry S_ij lies at a missing B-edge within its component.
* Otherwise, if some within-component off-diagonal entry is negative, the ID amplitudes form [0,lambda_*], with 0<lambda_*<infinity.

For a component of size r>=2, put

    C_r=(r^2+r-1) sum_{i<j:S_ij<0} |S_ij|/B_ij.

Assuming copositivity and adjacency of all negative pairs, beta>=lambda^2 max C_r suffices, and beta>=2lambda^2 max_{negative pairs}|S_ij|/B_ij is necessary. A zero sum gives no restriction. The bound also applies to every principal connected subface because its size and sum cannot increase. For a rank-one source S=hh^T this gives a second sufficient bound, which can be minimized with the one in the preceding manuscript.

## 1. Signed density and current input

Use the convergent walk expansions and uniqueness of Laplace transforms from the preceding manuscript. For the connected support face F of size r>=2, write v_i=sqrt(x_i)>0, t_ij=B_ij v_i v_j, and C_F for the central density with the diagonal exponential removed and beta=1. The source density relative to C_F is

    Q_F(S)=sum_i S_ii x_i + sum_{i<j} S_ij partial_{B_ij} log C_F.

Here the variable B_ij changes both symmetric entries. The identity follows by differentiating the determinant walk expansion; derivatives at missing edges are right derivatives. Differentiation in the diagonal D_i gives the x_i term. For arbitrary S the expansion is absolutely convergent in total source mass: replace S by its entrywise absolute value, and use the finite sum of entries of J^(-1) weighted by |S_ij|. Central mixed-face masses are finite, singleton gamma terms are positive. Positivity of every signed Levy density is equivalent to ID; on a singleton it reduces to beta/x_i+lambda^2 S_ii>=0. In particular S_ii>=0 is necessary at positive amplitude.

For completeness the current notation and precise estimates used here are recalled. For integer d of sum zero, D(d)=sum_i max(d_i,0), and

    Z_d(t)=sum_{m>=0:div(m)=d} prod_{ij} t_ij^m_ij/m_ij!.

The previous proof establishes for each positive edge e=(i,j), delta=e_i-e_j,

    Z_{d+delta}/Z_d >= (1-(D(d)+1)/(2t_e))_+,
    Z_{d+delta}/Z_d <= 1+D(d)/t_e,

and the same for -delta. The second follows directly from UV<=t_e^2 and |U-V|<=D(d) for the conditional directional arc means U,V: each is <=t_e+D(d), and factorial deletion identifies U/t_e,V/t_e with the two ratios. The first uses U+V>=2t_e-1 and the same mean-difference bound. These estimates are independent of all other edge weights. On a connected graph every Z_d is strictly positive.

The exact tree formula is

    C_F(x)=(prod_i x_i^(-1)) sum_{T->o} t_T Z_{-div T}(t),
    t_T=prod_{e in T}t_e.

Spanning trees are oriented toward a fixed root o. This follows by cancellation of vertex factorials against the Euler last-exit enumeration, as proved in the preceding manuscript. Every tree defect d has D(d)<=r-1. Thus on a positive edge

    partial_{B_ij} log C_F <= 2 v_i v_j+r/B_ij.       (1)

Indeed the log derivative of each summand is the sum of two current ratios times v_i v_j and a possible 1/B_ij tree prefactor; the bound on U+V is 2t_e+D(d). Average with the positive summand weights.

## 2. Maximum-weight tree and copositive comparison

Choose a maximum total-weight spanning tree T_* for the weights t_e on F. For every existing edge ij every edge on its T_* path has weight at least t_ij: otherwise exchange the smaller path edge for ij to improve total weight.

Let c=(r+1)/2, a_e=(1-c/t_e)_+ on T_*, and define M_ii=1,

    M_ij=prod_{e on T_* path i to j} a_e.

For a given tree defect d, shift d to d+e_i-e_j along that simple path, using one root shift at each step. After each step the accumulated shift is e_i-e_k for the current vertex k; hence intermediate positive mass is at most r, not r plus path length. The lower ratio bound telescopes to

    Z_{d+e_i-e_j}/Z_d >= M_ij.

The negative shift satisfies the same estimate. In the tree formula the derivative of the Z factor in t_ij is the sum of the two shifted coefficients, including at a previously absent edge. The derivative of the tree prefactor is nonnegative, including contributions of trees using a previously absent edge. Consequently for every pair, edge or nonedge,

    partial_{B_ij} log C_F >= 2 v_i v_j M_ij.         (2)

The crucial point is that M is not merely PSD. Retain each edge of T_* independently with probability a_e. Then M_ij equals the probability that i,j belong to the same component of the random forest. If v_A denotes v restricted to a forest component A (zero elsewhere),

    sum_{ij} S_ij v_i v_j M_ij = E sum_A v_A^T S v_A >=0

for copositive S. This also handles same-sign or positive source entries at nonedges without any bound on their magnitudes.

For an existing edge, using the tree bottleneck and 1-prod a<=sum(1-a),

    1-M_ij <= (r-1)c/t_ij.

Multiply (1) by negative S_ij, and compare the result with 2S_ij v_i v_j M_ij. The loss is at most

    |S_ij|[2v_i v_j(1-M_ij)+r/B_ij]
    <= (2(r-1)c+r)|S_ij|/B_ij
    = (r^2+r-1)|S_ij|/B_ij.

For S_ij>=0 use (2) with no loss. The diagonal is exact. Summing and taking the forest expectation gives Q_F(S)>=-C_r. Every connected face therefore has beta+lambda^2 Q_F(S)>=0 under the theorem's sufficient bound. Copositivity gives nonnegative diagonal entries; disconnected supports decompose by components (a mixed face with disconnected induced graph has zero walk density). This proves sufficiency without any restriction to PSD sources.

## 3. Necessity of copositivity

Fix a connected component, a strictly positive vector w, and x_i=R w_i^2 with R tending to infinity. Thus every existing t_e grows linearly in R. The directional ratio estimates imply that for every fixed defect d and pair i,j,

    Z_{d+e_i-e_j}(t)/Z_d(t) -> 1,

and likewise with the negative shift. For a nonedge, transfer along a fixed positive-edge path and telescope the upper and lower bounds. The intermediate defects form a finite family. More generally the ratio tends to one between any two fixed defects: write their difference as a finite sum of root shifts, transferring each along positive-edge paths.

We claim for every pair, including missing edges,

    R^(-1) partial_{B_ij} log C_F -> 2 w_i w_j.       (3)

For existing edges this follows from the tree formula and the ratio limits, since the logarithmic tree-prefactor derivative is at most 1/B_ij and the derivative of Z gives v_i v_j times a sum of two ratios tending to two. The weighted average converges because the tree set is finite and convergence is uniform over its defects.

At a missing edge e, the same argument applies to the Z derivatives of existing tree summands. Additionally trees T' containing e can contribute a derivative of their zero prefactor. Remove e from T'; choose an existing crossing edge g, which is possible by connectivity, and obtain an existing tree T. The derivative with respect to t_e of the T' summand divided by the T summand is

    (1/t_g) Z_{-div T'}/Z_{-div T}=O(1/R).

The common factor prod x_i^(-1) cancels. There are finitely many T', so their entire t_e log-derivative contribution is O(1/R); multiplication by v_i v_j=R w_i w_j gives O(1), negligible in (3). Thus

    R^(-1) Q_F(S) -> w^T S w.

If S is not copositive, there is w>=0 with negative quadratic form. Perturb it to strictly positive w preserving strict negativity. The full-component density is then negative for sufficiently large R for every lambda>0. A size-one component follows directly from the singleton formula. This proves necessity.

## 4. Necessity at edges and classification

For a missing edge ij with S_ij<0, take a shortest positive-edge path between i,j. Its induced face is a path. At the origin, the lowest-order nonzero source coefficient comes only from the two oriented Hamiltonian paths with endpoints i,j, has sign S_ij, and no central Hamiltonian cycle exists. Continuity near zero gives a negative density for any positive amplitude. The same calculation on a two-vertex positive edge at the origin yields the necessary inequality beta B_ij^2+2lambda^2 S_ij B_ij>=0.

If all within-component entries are nonnegative, the walk expansion is positive at all amplitudes. Conversely a negative diagonal prevents any positive amplitude, and a negative off-diagonal either prevents it by the path argument or supplies a finite upper bound by the two-vertex face. The signed densities are affine in lambda^2, so the feasible set is a closed interval beginning at zero. Together with sections 2 and 3 this proves the full trichotomy.

## 5. Genuine indefinite example

Let S be the symmetric Horn matrix of order five with diagonal 1, entries -1 along C5 edges and +1 along nonedges. For v>=0,

    v^T S v=(sum_i v_i)^2-4 sum_{ij in C5}v_i v_j>=0.

Elementary proof: if two positive support vertices are nonadjacent, move their combined weight onto whichever has larger weighted-neighbor sum, not decreasing the edge quadratic and reducing support. Eventually the support is a clique of size <=2; its edge product is <=(sum v)^2/4. Hence S is copositive. But at (-2,-2,-2,1,1) its quadratic form is -4, so it is indefinite.

Take J=3I-adj(C5), SPD since the adjacency spectral radius is 2. All negative source entries are on edges. The sufficient bound is beta>=145lambda^2. The C5 full-face origin gives the stronger necessary beta>=5lambda^2: the two oriented Hamiltonian cycles contribute 2beta, and the ten oriented Hamiltonian paths have adjacent endpoints and contribute -10lambda^2. Thus this is a genuinely indefinite-source ID family at small positive amplitudes; no claim of an exact numerical endpoint.

## 6. Scope and diagnostic

The earlier [reverse-critical matrix-source companion](../../noncentral-gaussian-squares-reverse-critical/im-results/matrix-source-tight-frame-agent42.md) concerns no restoration when the centered precision is not signable. The present theorem addresses the signable regime and positive critical existence. For a signature change, conjugate S by the same diagonal signature as J before applying copositivity. It is not a new count of Kogan's original problem.

[Exact local diagnostic](../sims/critical_copositive_agent22.py), author blob 423f92dd33e90736a3156b38f72482dd34505725: 2,230 tree bottleneck checks, 6,918 positive block partitions, 245 global loss inequalities, 18 Horn trials and exact negative quadratic witness PASS. This is diagnostic evidence, not the proof of the current estimates or the large-coordinate limit. Independent review and scoped priority remain pending.
