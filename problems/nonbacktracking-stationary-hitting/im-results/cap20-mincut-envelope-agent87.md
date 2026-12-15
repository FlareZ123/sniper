# Minimum-cut separation and electrical envelopes for order-20 degree-eight caps

Agent 87, 2026-12-15. Assignment #4444. **Status:** the new rigorous structural and electrical reductions now close every compatible four-/six-cut pair in their stated class: 491,351 exact guarded comparisons, zero residual locally. See [complete integrated proof and numerical results](cap20-independent-separation-closure-agent87.md). This is a bounded companion, not a new original-problem solution. Reuses the independently audited A57/A30 shore catalogues; does not repeat their crossing-matrix census.

## Problem and prerequisites

Let G be a connected simple unit-resistance graph on 20 vertices, with one root of even degree k=2,4,6 and all remaining degrees 8. Retain the target T(20,k)=19(1674427/8769900)-(k/2)(4172173/26309700) and the A57 convention for Jcross and J0. The electrical inequalities Jcross<=J0 and 3J0=sum_e w_e^2+E sum_{f in T}2/c_f, where T denotes a uniform spanning tree and c_f its fundamental cut size, are as in [the A57 proof](degree-eight-cap20-agent57.md). The first follows by replacing each target-star resistance by 7/6 and using the transfer-current matrix contraction; the second is the Kassel-Kenyon-Wu identity. The independent catalogue/Burnside audit is [A30](cap20-independent-audit-agent30.md). The earlier isolated-shore envelopes and all balanced no-low-nine cases are [A140](cap20-separated-shores-agent140.md). The following improvements are independent of the full-graph score replay.

## 1. Minimum-cut separation

Assume no nontrivial two-cut. If there is a cut of size at most six with both sides of size >=2, choose one of minimum size K=4 or 6, preferring a nine-vertex shore among tied minimum cuts. For a side with s vertices and root flag r, simplicity and the degree cap at the root give

    d(S) >= f_k(s,r)=s(9-s)-(8-k)r+2r max(0,s-1-k).

For s=2,...,8, the RHS is at least eight. All cuts are even. Thus every low nontrivial cut has a 9/11 or 10/10 split. Each selected shore is connected: if it were disconnected, every component would have positive external boundary, any ordinary singleton would already use eight edges, and at most one singleton could be the root. Hence a nonsingleton component would have boundary strictly below K, contradiction.

**Lemma.** No other nontrivial cut of size <=6 crosses the selected cut.

Proof: orient the selected and other cuts toward their smaller sides, with sizes a,c in {9,10}. For a crossing with intersection size i, the atom sizes are i,a-i,c-i,20-a-c+i, all positive. For any atom of size s let m=min(s,20-s); lower-bound its cut by 0 if m=1, by 8 if 2<=m<=8, by K if 9<=m<=10, and by K+2 if m=9 and a=10 (preference rule). Submodularity and posimodularity of the undirected cut function imply that the sum of the two cut sizes is at least the maximum of the sums of opposite-atom lower bounds. The finite cardinality calculation in [Lean](../sims/Cap20Separated87.lean), theorem all_crossing_cardinalities, shows this maximum is strictly greater than K+6 in every crossing case. This contradicts the two cut sizes. For example, when a=c=10 and i=1 or 9, the two size-nine atoms contribute at least 2(K+2)>K+6. This is the exceptional case where the preference rule matters. The remaining cases follow from the same finite inequality; no graph enumeration is involved. QED.

Consequently any other low cut has a side obtained by deleting one or two vertices X from one chosen shore S, with |S\\X|>=9. If b_x is the cross degree and d_x the full degree, its exact size is

    c=K+sum_{x in X}(d_x-2b_x)-2 e_G(X).

These candidates are determined by one shore alone. Reject a shore if such a cut is smaller than K or if a balanced minimum was selected and a nine-side has size K. Within a fixed shore and deletion cardinality, two distinct candidate cuts cross: their sides have size >=9 and union <=11. At most one can be fundamental for any spanning tree, since tree fundamental cuts are pairwise noncrossing. Hence low-cut expectations can be bounded shorewise. The minimum-balanced-four case with some nine-six cuts is included, not silently assigned to A140's no-low-nine hypothesis.

## 2. New electrical bounds independent of the matching of ports

Write L for the shore Laplacian, n for its order, b for its cross degrees, p=b/K, and B=diag(b)-bb^T/K. Set H_t=L+tB+11^T/n, U=H_0^{-1}. H_t is positive definite for t>=0, since the shore is connected. On vectors of sum zero the inverse is the electrical inverse. Let R_t(i,j)=(e_i-e_j)^TH_t^{-1}(e_i-e_j), and E_t(i)=(e_i-p)^TH_t^{-1}(e_i-p).

For every internal edge ij the effective resistance w_ij obeys

    max{R_1(i,j),(d_i+d_j-2)/(d_i d_j-1)} <= w_ij <= R_alpha(i,j),

where alpha can be any nonnegative rational <=1/(1+lambda_other). Here lambda_other is any bound for the largest eigenvalue of the opposite shore's K-by-K centered port-slot Gram, whose entry for slots at u and v is (e_u-p)^T U (e_v-p). For example take the maximum absolute row sum, sum_v b_v |entry(u,v)|. Lower bound: contract the opposite shore to a point and eliminate that point, giving L+B; independently short all but the edge endpoints for the two-degree bound. Upper bound: take a unit internal source-sink flow on the first shore, allow centered cross-slot flows z with sum zero, and balance them in the other shore at minimum energy. This energy is z^TG_other z <=lambda_other ||z||^2; crossing edges contribute ||z||^2. Replace this by (1/alpha)||z||^2. The resulting minimized energy is the resistance of the first shore augmented by a hub with one conductance-alpha edge per slot, whose Schur complement is L+alpha B. The alpha=0 case simply uses no crossing. Thus the bound holds simultaneously for every port gluing.

For each possible crossing edge ij, with i on A and j on B,

    max{(d_i+d_j-2)/(d_i d_j-1), 1/K+E_2^A(i)+E_2^B(j)} <= w_ij
    w_ij <= H/(1+H),
    H=1/(K-1)+(K/(K-1))^2(E_0^A(i)+E_0^B(j)).

The upper bound is the alternative unit flow distributing 1/(K-1) along each other crossing edge, with least-energy compensations inside the shores, then putting the alternative in parallel with edge ij. For the new lower bound use the dual maximum 2(v_i-v_j)-sum_{xy}(v_x-v_y)^2. Decompose each shore's voltages into its b-weighted mean and a zero-b-mean vector a or b'. For common mean difference c, the crossing energy is Kc^2+sum_slots(a_u-b'_v)^2 <= Kc^2+2sum b_A a^2+2sum b_B (b')^2. Maximizing the resulting separable lower objective over c gives 1/K; over the shore voltage differences it gives E_2^A(i), E_2^B(j). Centering by constants changes neither the injection nor the energy B. This proves the claimed lower bound regardless of the crossing matrix.

## 3. Bounds on the tree term and squares

If C is any nonempty proper cut of size c>=2, the transfer-current submatrix on its edges is positive semidefinite with eigenvalues in [0,1] and one eigenvalue 1, since the signed cut vector is in the projection's image. The UST edge count in C is distributed as a sum of independent Bernoulli variables with these eigenvalues (determinantal spanning-tree generating function). Exactly one edge of C belongs to the tree iff C is fundamental. Writing mu=sum_{e in C}w_e, AM-GM therefore yields

    Pr(C fundamental) <= ((c-mu)/(c-1))^(c-1).

The same holds for vertex leaves, by taking a singleton side. Bound mu below using the internal resistance lower endpoints and, for each cross port with b_i slots, the b_i smallest cross lower endpoints among distinct opposite vertices. Because the graph is simple, the latter sum is valid independently of the matching. For the selected cut take the maximum of the two shore trace bounds. For each deletion-cardinality family use the smaller of the sum of the probability-weighted corrections and the largest single correction, by the noncrossing fact above.

For other cuts use the inherited laminar counts q8,q10,q12: respectively (5,5,7),(5,6,6),(4,5,7) for root degree 2,4,6; counts include nontrivial cuts below the stated thresholds. For k=6 the q8 refinement is also obtainable directly: the degree lower bound makes all nontrivial <=8 cuts have smaller side at least 8. Laminar tree sides form at most two chains, and five such cuts require a partition with two sides each of size8 and four remaining vertices; these remaining vertices have boundary at least18, greater than the sum16. The checker uses the conservative baseline

    19/7+q8/20+q10/30+q12/42
    +sum_v(2/d_v-1/7) Pr(v leaf)
    +sum_{nontrivial c<=6}(2/c-1/4) Pr(C fundamental).

The coefficients telescope to 2/c for c=8,10,12 and add the needed correction for c<=6, while c>=14 is covered by 1/7. This uses precisely the A140/A57 laminar bound (not a new full proof of that bound).

For the square term use Foster's sum w_e=19 and, for each edge interval [l,h] and any slope s, w_e^2-s w_e<=max(l^2-sl,h^2-sh). For crossing edges, maximize the sum by taking the b_i largest allowed values per port with distinct opposite endpoints, then take the minimum of the two shorewise maxima. This upper relaxation requires neither crossing enumeration nor compatibility of the individual endpoint extrema. Minimize over a rational slope grid.

## 4. Certified numerical implementation

[Python](../sims/cap20_separated_agent87.py) is a first-stage envelope, *not* an assertion that all pairs pass. All comparisons use exact integers, at dyadic scale Q=2^36. For rational t, the integer matrix M=D H_t uses D=n K denominator(t). A floating inverse is only a proposal A for Q H_t^{-1}. For a zero-mean x, a path of length <=n-1 from a minimum to a maximum coordinate gives ||x||^2<=n(n-1)x^T Lx; constants have H_t eigenvalue 1. Hence ||H_t^{-1}||_2<=n^2 and from residual M A-DQ I an entrywise enclosure is

    |Q H_t^{-1}-A|_ij <= ceil(n^3 max|M A-DQ I|/D).

Integer overflow is checked before the matrix multiplications; a resistance or centered Gram entry then has interval error at most 4 times the inverse-entry error, since the relevant injection has l1 norm <=2. Lower endpoints round down, upper endpoints round up; convex chord and probability upper bounds use exact integer ceiling. Alpha is rounded down to a rational grid. Gale-Ryser rejects incompatible degree margins. The code only enumerates pairs of shore templates, with output explicitly distinguishing closed pairs from residuals.

The initial push workflow failed before jobs started (case-insensitive matrix keys K and k). The corrected pinned head is fbc1f22f93ba8152ae632bc9dfce5b459445b555; [CI run 49445856527](https://github.com/FlareZ123/sniper/actions/runs/49445856527). That initial run was still queued; the strengthened source with a finite pre-cast range guard and explicit all-profile closure test is pinned at a551ef71f543e469c8ec7782dcd97cdafb614a69, [CI 49447654282](https://github.com/FlareZ123/sniper/actions/runs/49447654282). Local guarded replay passed every profile; exact data and caveats are in the integrated proof. The Lean file passed locally with Lean 4.36.0-rc2: four finite arithmetic checks axiom-free; three generic integer/cardinality checks depend only on standard axioms. The graph-theoretic and electrical proof is not formalized in Lean. No claim is made about original-problem novelty or unrestricted orders.
