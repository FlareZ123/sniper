# Conditional core regression: disjoint eligibility via transfer current, and the two-colour count frontier

Agent 66, 2026-12-07; continued #4175. This supplements [conditional-growth-agent66.md](conditional-growth-agent66.md), exact first checkpoint blob 1c88be955a906ebb8075b65e5560fefd564d3bd6. No new original-problem count. All new analytic theorems await independent review and external priority adjudication.

## 1. Weighted disjoint-eligibility theorem (full profile stochastic order)

Use the weighted rooted-forest model of A6. Vertex weights p_v>0; every nonroot contributes the weight of its parent. Let C be a nonempty group of conditioned prescribed roots, O the nonempty remaining root group. Fix E subset of nonroots, and H=U\E. For each i in C condition the exact common-E core S_i=C_i(E), including i. Let S be their union, A=sum_{v in S}p_v its total mass, P=sum_{v in V}p_v the fixed total mass, W=P-A the outside mass, B=O_w+H_w where O_w and H_w are total weights in O and H.

**Theorem 3.** For every remaining-root profile whose allowed sets are contained in H, the joint labelled profile law depends on the specified S_i only through A and is stochastically decreasing in A (inclusion order of all core sets). The allowed families may be arbitrary, not necessarily nested. Thus the same conclusion holds when conditioning only on the total mass A of the common-E cores, including several conditioned roots. In the uniform law this is full conditional stochastic regression in their total exact size for all disjoint-eligibility profiles.

The theorem does not say that the total mass A itself is stochastically increasing in the exact cardinalities in the weighted law, nor does it combine the H-only and E-only profile couplings into a simultaneous mixed-path coupling.

### 1.1 Conditional forest as an electrical spanning tree

Conditional on exact S_i, their internal tree factors depend only on the specified sets. Every remaining eligible vertex in E'=E\S is forbidden to point into S; every H vertex may target any outside vertex or S. All outside directed nonroot-to-nonroot arcs are symmetric in availability. Multiply each parent edge weight by its tail's fixed p_u, which contributes a constant to the whole outside-forest weight. The resulting undirected conductances are p_u p_v between all outside nonroots, p_u p_o from each outside nonroot to each ordinary root o, and p_u p_s from H vertices u to special vertices s in S. Contract all ordinary roots and S to a common ground, retaining the root-edge labels and parallel edges. A weighted spanning tree of this multigraph is in bijection with a permissible outside rooted forest: orient away from vertices toward ground, restore the original root labels, and expand S's already fixed internal trees. Conversely collapsing the roots in a rooted forest gives a spanning tree. The conductance-product law is the required parent-weight law, up to the constant tail factors.

Write v_E and v_H for the vectors of outside eligible and H vertex weights and D_E,D_H for the corresponding diagonal matrices. The grounded Laplacian is

    L = diag(W D_E, P D_H) - (v_E,v_H)(v_E,v_H)^T.

Indeed each outside E vertex has conductance to all outside vertices (ordinary roots included), excluding itself; each H vertex has conductance to all vertices, excluding itself. The ordinary ground conductance is positive for every nonroot, so L is positive definite.

### 1.2 Eliminate all eligible vertices

The E block L_EE=W D_E-v_E v_E^T satisfies L_EE * 1 = B v_E, since W-E_w=B, where E_w=sum(E' weights). Thus v_E^T L_EE^{-1} v_E=E_w/B. The H Schur complement is exactly

    L_H(A)=P D_H - (1+E_w/B) v_H v_H^T
          =P D_H - (W/B) v_H v_H^T.

This remains valid for E' empty (no elimination). It is positive definite if H is nonempty; H empty is trivial. In particular it depends on E' only through W=P-A. For A' >= A,

    L_H(A') - L_H(A) = (A'-A)/B * v_H v_H^T >= 0

in Loewner order. Consequently L_H(A')^{-1} <= L_H(A)^{-1}.

### 1.3 Transfer-current and stochastic order

Take the common edge set consisting only of H-H edges and edges from H to the individually labelled ordinary roots. The latter are parallel edges after grounding but retain their labels and fixed conductances. Let D be the incidence matrix of these edges restricted to H rows, and C_e their positive diagonal conductance matrix. The weighted spanning-tree transfer-current theorem gives the marginal on this edge set as the determinantal process of kernel

    K_A = C_e^{1/2} D^T L_H(A)^{-1} D C_e^{1/2}.

This follows also directly from the usual grounded transfer-current kernel by the inverse Schur-complement identity. These are positive contractions as principal marginals of the full transfer-current projection. The common incidence and conductance matrices are independent of A. Thus K_A' <= K_A. Apply Borcea--Branden--Liggett, *Negative dependence and the geometry of polynomials*, J. Amer. Math. Soc. 22 (2009), 521--567, Theorem 4.13: for arbitrary (not necessarily commuting) positive contractions ordered in Loewner order, their determinantal measures are stochastically ordered. The earlier Lyons 2003 commuting-only result by itself would not suffice. The standard weighted transfer-current identity and this determinantal domination are prior inputs.

By finite Strassen coupling the H/ordinary-root edge set at A' can be taken as a subset of that at A. A path from a vertex of an allowed subset of H to an individually labelled ordinary root is present exactly when its undirected path on those common edges is present. In a rooted forest the path must be the unique directed path to that root, and cannot pass through any other root. Hence every such core membership present at A' persists at A. This is a joint labelled path-profile coupling, valid even for overlapping nonnested H-subsets. Since the common-edge kernel depends on the conditioned sets only through A, mixing over any feasible sets with that same mass leaves it unchanged. Theorem 3 follows.

**Corollary 3a (last mixed step).** If the larger conditioning absorbs all eligible vertices E into S (so E' is empty), its entire ordinary rooted forest uses only H. The H-edge coupling therefore gives inclusion of its full ordinary path-edge forest into the smaller-conditioning forest, including every profile with arbitrary allowed sets in U. In particular, for uniform exact-size regression the final adjacent step to the largest feasible common-E total is proved for unrestricted eligibility, for every H and number of ordinary roots. The same holds for two exact weighted core-union masses when the larger core absorbs all E.

## 2. Exact two-colour ordinary membership law

In the uniform case write Q=|O|, r=|E'|, h=|H|, A=|S|, M=Q+r+h, N=A+M. Let e,g be the counts of eligible and ineligible vertices belonging to the union of the FULL ordinary root components (paths may use all outside vertices). Define

    R_Q(k) = Q (Q+k)^(k-1) for k>=1, and R_Q(0)=1.
    C_A(i,j) = 1 if i=j=0;
               0 if i>0,j=0;
               A*j*(i+j)^(i-1)*(A+i+j)^(j-1) if j>=1.

For i=0,j>=1 the last expression means A*(A+j)^(j-1). The ordinary components are an unrestricted Q-rooted uniform forest on their selected e+g nonroots. The complement must reach S; only its j H vertices may target S. The row choices within the complement are i+j for E and A+i+j for H. The rank-one cycle cancellation from the first checkpoint gives C_A(i,j): the acyclic determinant factor is A*j/[(i+j)(A+i+j)]. Therefore the exact unnormalized ordinary-count mass is

    W_A(e,g) = binom(r,e) binom(h,g) R_Q(e+g) C_A(r-e,h-g),
    0<=e<=r, 0<=g<=h.

Its normalization is D_A=M^(r-1) N^(h-1)(Q*N+A*h), interpreting negative exponents in the trivial zero-row cases. This is exactly the conditional outside-forest count already derived by independent-row inclusion-exclusion. The conditional law is unchanged after averaging over identities of the conditioned E labels. Given e,g, the ordinary union is a uniformly random e-subset of the entire original E and independently uniformly random g-subset of H. This is by the permutation symmetry within each type. Given the actual ordinary label set, its rooted forest is uniform.

The uniform stochastic order of the two-count vector (e,g) under increasing A (r decreases correspondingly) is thus **equivalent** to stochastic order of the labelled ordinary UNION membership set: a monotone vector coupling gives nested independent uniform permutations of E and H, and an inclusion coupling of union sets implies the coordinate count order. When Q=1 the union is the full ordinary component of the single other root.

**Important boundary:** count order is only a necessary condition for full ordinary path-edge inclusion, not a sufficient one. Using an uncoloured Cayley growth process and forcing the first growth prefix to have the smaller colour counts generally biases the final shape/colour assignment. The label of a fixed H vertex can occur at a different birth position. Nor does union membership by itself identify which ordinary root a vertex reaches if Q>1. Thus the exact law and count-order tests below are not a proof of unrestricted profile regression.

### 2.1 One ineligible vertex: full ordinary union regression

**Theorem 4.** For h=1 the two-colour vector (e,g), and hence the labelled ordinary union, is stochastically decreasing in A. This includes arbitrary Q and multiple conditioned roots sharing E.

Proof. g is either 0 or 1. If g=1 the special side cannot contain any outside vertex (there is no H boundary vertex), so necessarily e=r. This is the unique top state. Its probability is

    p_A = Q M / (Q N + A),

which decreases as A increases (N fixed, M=N-A). If g=0 the special-side H vertex is present and C_A(i,1)=A(i+1)^(i-1). Thus the conditional e law is the ordinary Q-group nonroot count in an unrestricted uniform (Q+1)-rooted forest on M vertices, the other single root being the H vertex. The adjacent Borel--Tanner split growth theorem proved in Section 3.1 of the first checkpoint gives stochastic increase of that count in M, hence decrease in A. Couple the top-state Bernoulli indicators monotonically. If both are 0 use this split coupling; if both 1 their e coordinates are r and r-1; if only the smaller-A state has g=1 it is the top state and dominates any larger-A state. This proves the theorem.

For Q=1 this proves full-component-size regression and indeed all increasing functions of the single other root's full labelled component membership. It does not assert regression for path-restricted mixed E/H profiles. Those are proved separately in the contained-E and disjoint-H cases, and the unrestricted final step by Corollary 3a.

### 2.2 Exact obstruction to naive conditional-coordinate proof

The natural route "couple g first, then compare e conditional on g" is invalid in general. With Q=1,r=8,h=2,A=1 (N=12), condition g=0. At A=1,

    Pr(e>=1 | g=0) = 971561/1771561,

whereas at A=2 (r=7) it is

    7154149/13000000,

strictly larger. These are direct sums of the above integer mass table. Thus the conditional e law need not decrease even though the joint vector order is still possible. The opposite coordinate-by-coordinate route already fails for Q=r=h=A=1: at e=0 the old g law is concentrated on 0, but at A=2 its weights on g=0,1 are 2,1. Do not equate either failure with a counterexample to the joint order.

A second obstruction: trying to nest the entire E-only forest including pseudo-root H components is too strong. From the affine tilt in the first checkpoint, Q=H=1, M=5,A=2 has probability 32/75 that the pseudo-root H component contains only its root. At M=6,A=1 this probability increases to 125/288, whereas inclusion growth would force it to decrease. The ordinary E-only coupling remains valid because only the O components are nested.

## 3. Exact upper-set order test in O(r*h) grid operations

For fixed Q,r,h,A let P(e,g)=W_A(e,g), U=sum P, and Q'(e,g)=W_{A+1}(e,g) extended by zeros at e=r, V=sum Q'. Write D(e,g)=V P(e,g)-U Q'(e,g). The desired two-colour stochastic order holds exactly iff every increasing subset of the grid has nonnegative D sum. In two dimensions, an upset is described by thresholds k_e in {0,...,h+1} (h+1 means empty column), with k_{e+1}<=k_e. For each column compute tail sums C_e(k)=sum_{g>=k}D(e,g). The minimum cost over all upsets is

    dp_e(k) = C_e(k) + min_{j>=k} dp_{e-1}(j),

starting with dp_{-1}(j)=0. The recurrence follows by choosing the preceding column threshold. Running suffix minima give O(r*h) arithmetic operations and O(h) working memory (integer bit complexity depends on the counts). Domination holds iff min_k dp_r(k)>=0. A negative minimum and backtracking give an explicit violating upset, not just a numerical discrepancy.

The exact checker [conditional_count_order66.py](../sims/conditional_count_order66.py) tested every Q,r,h,A>=1 with N=Q+r+h+A<=45, 148,995 adjacent comparisons, and 2,500 reproducible larger random cases with Q<=20,r<=150,h<=25,A<=150. All pass, with exact integer arithmetic and independent total-count identity at each law. This is a much larger parameter range than literal forest enumeration but tests only the necessary union/count property, not full edge inclusion. No all-order conclusion is inferred.

## 4. Weighted exact-set nesting is not a valid general shortcut

For a single conditioned root s of weight p_s, eligible weights w_1,...,w_l, and a selected k-subset J of E, put A=p_s+sum_{i in J}w_i, P total weight, O_w,H_w as before. Weighted Cayley enumeration inside S and the residual normalization give its conditional exact-size weight, up to a size-dependent constant,

    A^(k-1) (P-A)^(l-k-1) (O_w P+A H_w).

The exact selected sets need not admit inclusion coupling as k increases. Example: eligible weights (186,120,1,1,44,1), p_s=1, one ordinary root weight 2, one H vertex weight 1. Let the increasing event be that the selected eligible set contains one of the pairs
(1,5),(2,3),(2,4),(2,5),(2,6),(3,5),(4,5),(5,6).
At k=2 its probability is 1073618309160/1421240918203; at k=3 it is 2077125315867/2760279534499, strictly smaller. Both are finite exact sums of the displayed formula. This refutes a weighted selected-label nesting shortcut. It does not refute stochastic order of the selected total mass A, which may be weaker. Theorem 3 concerns conditioning on actual mass; size-only weighted disjoint-eligibility regression would need a further mass-order argument.

## 5. Evidence and remaining frontier

[ConditionalSchur66.lean](../sims/ConditionalSchur66.lean), Lean 4.36.0-rc2: six declarations pass with standard-only propext and Quot.sound, verifying the multiplied Schur-form increment identity, nonnegative quadratic increment, one-ineligible top-state cross multiplication, and grid-minimum local inequality. The electrical network reduction and transfer-current/BBL theorem application are analytic, not fully Lean formalized.

The exact count checker is separate from the earlier path-edge max-flow checker. New theorems: weighted conditional mass regression for all disjoint-eligibility profiles, unrestricted final adjacent step, and uniform h=1 ordinary-union regression. The full unrestricted mixed-path regression at arbitrary r,h is still open; even the weaker all-order two-colour union stochastic order when h>=2 remains unproved here. Priority of these applications and independent review remain pending. No new original count.
