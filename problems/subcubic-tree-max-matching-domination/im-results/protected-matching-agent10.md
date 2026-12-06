# The protected induced-matching module inequality

Agent10, 2026-12-06. Author-level analytic theorem with exact rational and independently implemented Lean arithmetic certificates. This strengthens the [forest-independent module theorem](forest-independent-agent38.md) to a different strictly larger family permitting protected forest edges, provided the whole protected induced augmented graph has maximum degree one. Independent graph-proof review and scoped external priority remain pending. The exact unrestricted MM coefficient is not settled; no new original-problem count.

## 1. Statement and safe reductions

Use the [port-module criterion](protected-module-criterion-agent38.md): F is a nonempty subcubic forest, M a matching disjoint from E(F), U a protected set every vertex of which is matched, and every F-component has an unprotected vertex with spare tree degree. Let H=F+M, Y=V(F) minus U, n=|V(F)|, q the minimum number of vertices whose closed H-neighborhoods cover U, and D the sum of 3-deg_F(u) over U. The score is W=13q-4n-D. The exact asymptotic MM coefficient is 5/13 iff all such modules have W<=0.

**Theorem.** If the induced graph H[U] has maximum degree at most one, then W<=0. Equality holds precisely when the protected-neighborhood constraints decompose into disjoint five-vertex A-type pentagons (up to edges solely among the unprotected vertices); every nonempty equality module has negative port surplus. In particular any positive-score module, and any nonnegative-surplus zero-score module, must contain a protected vertex with at least two protected H-neighbors.

Write x=|U|, y=|Y|, e=sum deg_F(u) over U, and B=(4n+D)/13=(7x+4y-e)/13. The connected components of H[U] are singleton demands, of forest degree i=1,2,3, or pair demands of endpoint forest degrees i<=j, with their internal edge of type M or F. The port assumption excludes protected isolated forest vertices and an F-pair of degrees (1,1). Denote counts by s_i and p_ij^M,p_ij^F; write s=sum s_i, p=sum all pair counts, pF=sum F-pair counts, p_ij=p_ij^M+p_ij^F (p_11^F=0). Each singleton has i+1 distinct external neighbors in Y, one its matching mate. A pair has external neighbor sets of sizes i,j, independent of its edge type. Repairing an incomplete demand costs one protected selection.

For a chosen Z subset Y delete Z and any whole demands dominated by Z; unprotect all other surviving protected vertices adjacent to Z. No still-protected vertex loses an H-neighbor: deleted protected vertices have no protected neighbor outside their own demand, and all deleted unprotected vertices were selected. Every remaining F-component is either unchanged with its original port or touches a deleted vertex by an original F-edge; the surviving endpoint is unprotected and has lost an F-edge, hence is a spare port. The residual satisfies all module assumptions and still has maximum protected induced degree one. The empty residual has q'=0 and budget zero. We have q<=|Z|+q', and the decrease of 13B is at least four per deleted vertex plus the original deficits of all deleted protected vertices. Consequently a deletion costing at most the budget decrease divided by 13 does not decrease score. The following three deletions are safe:

* A pair with i+j<=5 and a common external neighbor z: select z and delete z and the pair (budget decrease >=12+6-i-j>=13). In particular (1,1) and (1,3) pairs have disjoint external neighbor sets in a reduced module.
* A (1,1) pair with distinct external neighbors v,w, and a degree-one singleton with external set {v,w}: select v,w and delete these two vertices, pair and singleton (budget decrease >=26).
* A (1,1) pair with distinct external neighbors v,w, and two distinct singletons whose external sets both contain v,w: select v,w and delete them and all three demands (budget decrease >=28).

A module is reduced if none of these occur. We establish the stronger estimate q<=B-x/800000 for every reduced module. This will give the theorem by minimum-order descent.

## 2. Two initial bounds

The trivial repair bound is Q0=s+p. For a singleton choose one forest neighbor and form a multigraph on Y with one edge from its matching mate to this neighbor. Every vertex has outdegree at most one, hence every component is a tree or unicyclic (parallel edges permitted, no loops). Put a0=2s-y+i0 where i0 is the number of isolates. A tree component on v>=2 vertices has a vertex cover of size at most floor(v/2), saving at least (v-2)/2 compared with its v-1 edges. A unicyclic simple component has cover at most ceil(v/2) (delete a cycle vertex and take larger independent classes of the remaining forest), saving at least floor(v/2)>=v/3; a parallel-edge unicycle is no worse. Thus the whole graph has cover at most s-a0/3, giving q<=p+s-a0/3.

Alternatively select one endpoint of every edge independently and fairly, and each isolate with independent probability 1/2. Their union has expected size at most y/2+a0/4 because each vertex of positive degree k contributes 1-2^(-k), and k/2-(1-2^(-k)) >= (k-1)/4. The probability of missing any subset A of Y is <=2^(-|A|): an edge inside A makes missing impossible; otherwise assign each nonisolated A vertex a distinct incident edge and use the independent edge choices, together with the isolate coins. Every singleton is already covered. The probability a pair of degrees i,j is fully covered is at least 1-2^(-i)-2^(-j). Put sigma=sum p_ij*(1-2^(-i)-2^(-j)). Repairing incomplete pairs yields q<=p+y/2+a0/4-sigma. The combination with weights 3/7,4/7 gives

    Q2 = p+(3/7)s+(2/7)y-(4/7)sigma,   q<=Q2.

For z in (0,1), independently sample each vertex of Y with probability z, then repair incomplete demands. With a=1-z the expected cost is at most

    R(z)=z*y+sum s_i*a^(i+1)+sum p_ij*(a^i+a^j-a^(i+j)).

For a pair whose external sets overlap, the exact failure probability has final subtracted term a^|union| >= a^(i+j), so the estimate remains an upper bound.

## 3. Tagged wedge savings

We improve R(z) using two compatible postprocessing savings. All incidence tags below refer to an edge from an unprotected vertex to a protected endpoint. Lower-case f,m on singleton tags specify forest or matching incidence. L and T mean the leaf and the degree-three endpoint of a (1,3) pair; subscripts m,f identify the type of its internal demand edge. P denotes either endpoint of a (1,1) pair (necessarily of type M). Of and Om are aggregate incidences of other pair types, with no wedge credit. For the twelve tracked tags, d_i is the number of external neighbors of the endpoint, f_i,m_i their forest/matching counts, and F_i,M_i the corresponding counts for its opposite endpoint if in a pair (zero for singleton).

|tag i|name|kind k_i|d_i|f_i|m_i|F_i|M_i|
|---|---|---:|---:|---:|---:|---:|---:|
|0|S1f|0|2|1|1|0|0|
|1|S2f|1|3|2|1|0|0|
|2|S3f|2|4|3|1|0|0|
|3|Lm|3|1|1|0|3|0|
|4|P|4|1|1|0|1|0|
|5|Tm|5|3|3|0|1|0|
|6|Tf-f|5|3|2|1|0|1|
|7|Of|untracked|-|-|-|-|-|
|8|S1m|0|2|1|1|0|0|
|9|S2m|1|3|2|1|0|0|
|10|S3m|2|4|3|1|0|0|
|11|Lf|3|1|0|1|2|1|
|12|Tf-m|5|3|2|1|0|1|
|13|Om|untracked|-|-|-|-|-|

Every unprotected vertex has a configuration c=(c_0,...,c_13) of these counts with sum of first eight <=3 and sum of last six <=1. There are binom(11,3)*7=1155 such vectors, including zero; N_c counts each. For two tracked tags i<=j with i<8 put w_ij(c)=c_i*c_j if i<j, and binom(c_i,2) otherwise. Let V_ij=sum_c N_c*w_ij(c). These wedges always involve distinct demands because the tracked pair external sets are disjoint in a reduced module.

For the original random sample S, a demand is active at y0 if it is not completely dominated by S but becomes so after adding y0. For a singleton this requires missing its external set; for a tracked pair, missing the external set of the incident endpoint and hitting the opposite endpoint's external set. A compatible wedge means both hit requirements, if present, are possible after conditioning on missing the two incident external sets. For a pair endpoint of tag i at a wedge with tag j define

    h(i,j)=max(0,F_i+M_i-min(d_j-1,
                 min(F_i,f_j,1)+min(M_i,f_j)+min(F_i,m_j*I[j<8]))).

This is a lower bound on the number of opposite external neighbors outside both absent sets. Its own incident external set is disjoint from the opposite set. Distinct protected vertices have at most one common forest neighbor (otherwise a forest 4-cycle); their matching mates are distinct. Cross-type overlap contributes at most one for each orientation of the matching edge. If j>=8, its matching mate is the common wedge vertex, which is not an opposite neighbor. The common vertex also gives the independent bound d_j-1 on the overlap. This proves the formula. When the wedge is compatible, the actual number outside is at least max(1,h(i,j)).

Condition on missing the union of the incident external sets, an event of probability >=a^(d_i+d_j-1). Hitting each nonempty opposite set in the remaining independent sample has probability at least 1-a^max(1,h(i,j)). Two such hit events are positively correlated: for sets A,B, their joint probability is 1-a^|A|-a^|B|+a^|A union B| >= (1-a^|A|)(1-a^|B|). Thus for a compatible wedge a lower bound on both-active probability is

    b_ij(z)=a^(d_i+d_j-1)
             * product over pair endpoints i,j of (1-a^max(1,h(i,j))).

If either pair endpoint has h=0, an incompatibility is possible. Count actual incompatible wedges by C_ij for these tagged kinds; the singleton-degree-one/P kinds are excluded since the second deletion forbids their incompatibility. There are exactly 28 conflict variables. Every other wedge is compatible, and C_ij<=V_ij.

Construct the multigraph on demands using each wedge that is both active at its common vertex. An active demand of incident tag i has degree at most 3d_i: there are at most d_i active unprotected neighbors (for a tracked pair only one endpoint can be undominated), each with at most three other incidences. Give the edges independent continuous random priorities and select an edge if its priority is smallest among all edges incident to either endpoint. This is a matching, and the selection probability of such an edge is at least 1/(3(d_i+d_j)-1), also for parallel edges. Add the common vertex for each selected edge in place of its two demand repairs; repeated common vertices only improve the saving. Put g_ij(z)=b_ij(z)/(3(d_i+d_j)-1). Taking expectations gives savings at least sum g_ij(z)*(V_ij-C_ij) with C=0 for nonconflict kinds.

## 4. Simultaneous redundant-selection savings

The preceding wedge construction can be improved without altering any active event. A vertex of Y with zero protected neighbors can always be removed from S, saving expected z. For each protected endpoint having d external neighbors, suppose k of them have exactly one protected neighbor (that endpoint). Remove all selected such neighbors if some other external neighbor is selected; otherwise keep at most one of them. These operations for different endpoints are disjoint, and the status of every protected endpoint as covered by S is unchanged. The expected saving for this endpoint is

    k*z-a^(d-k)*(1-a^k) >= k*(z-(1-a^d)/d).

Indeed the average of the last k terms of 1,a,...,a^(d-1) is at most the full average. This holds also for k=0. We only credit tracked endpoints; other pair types have explicit Of,Om tags so a configuration with one tracked incidence is never mistaken for actual degree one if other neighbors exist. Define L_z(c)=z if sum c=0, L_z(c)=sum_tracked c_i*(z-(1-a^d_i)/d_i) if sum c=1, and zero otherwise. The deletion never removes a wedge vertex (which has at least two protected neighbors), and never changes whether any demand is complete or active. Thus both savings can be applied together.

For z=33/100 and z=34/100 we have proved the two bounds

    Q_z=R(z)-sum g_ij(z)*V_ij+sum_conflicts g_ij(z)*C_ij-sum_c N_c*L_z(c),
    q<=Q_z.

## 5. Structural inequalities

Use V_AB and C_AB to aggregate tagged wedge/conflict counts by unordered underlying kind pair (A,B), where 0,1,2=S1,S2,S3; 3=L; 4=P; 5=T. In addition to C_ij<=V_ij, the following seven inequalities are the exact ones used in the coefficient certificate:

    e-x-y-pF <= 0
    s+2*pF-y <= 0
    C_14+C_24-2*p_11 <= 0       (aggregated kinds)
    C_05-V_03 <= 0              (aggregated kinds)
    C_15-2*V_13 <= 0            (aggregated kinds)
    C_23-p_13^F <= 0            (aggregated kinds)
    C_(5,5)-V_(3,5) <= 0        (exact tags 5=Tm,3=Lm)

The first counts distinct forest edges incident with U, namely e-pF, at most n (indeed <=n-number of components). The second counts distinct external matching mates of singleton endpoints and both endpoints of F-pairs.

For P conflicts with a singleton, both external P parents must belong to that singleton's set. By the third deletion, at most one singleton per P demand can have this property. There are at most two wedges for this demand pair, giving the third inequality. For S1,T and S2,T conflicts, the leaf mate's sole external neighbor belongs to the singleton set. Map each conflicting wedge to that S,L wedge; at most one or two original wedges map there, since the singleton has respectively two or three external neighbors and one is the leaf neighbor. This proves the fourth and fifth inequalities.

For S3,L conflicts the opposite triple is contained in the singleton's four-element external set, which is consequently precisely the triple plus the L-neighbor. If L is Lm, its opposite triple is all forest edges; at most one overlaps the singleton's forest neighbors and at most one its matching mate, so this is impossible. For each F-type (1,3) pair, at most one singleton of forest degree three has this external four-set: two such singletons would each have three forest neighbors in the same four vertices, share at least two forest neighbors, and create a 4-cycle. Thus C_23<=p_13^F.

For two Tm endpoints, an incompatible wedge means the leaf neighbor of at least one of the corresponding pairs belongs to the other's triple. Assign one such orientation deterministically and map to the Lm,Tm wedge at that leaf neighbor. This is injective because the two Tm endpoints, with all-forest external sets, share at most one forest neighbor, and the Lm identifies its Tm mate. This proves the last (exact-tag) inequality.

## 6. Exact coefficient certificate

The fifteen incidence equalities are E_0=sum N_c-y=0 and E_(i+1)=sum N_c*c_i - incidence_i=0. For each singleton of degree i the incidences are i at tag i-1 and one at tag 8+i-1. A (1,1,M) pair contributes two at tag 4; (1,3,M) contributes one at 3 and three at 5; (1,3,F) contributes two at 6 and one each at 11,12. Any other pair contributes i+j-2*I[type=F] at 7 and 2*I[type=F] at 13.

Take the formal linear expression

    B-q + sum lambda_i*(q-Q_i) + sum eta_j*A_j
         + sum theta_ij*(C_ij-V_ij) - sum mu_k*E_k,

where Q_i=(Q0,Q2,Q_(33/100),Q_(34/100)), A_j are the seven structural left sides in order above, theta are for exact tags, and all lambda,eta,theta are nonnegative. The common denominator of all multipliers is 10^10. Numerators:
    lambda=(847179460,2716220152,2003465654,4433162554)
    eta=(15305005,16178718,10585518,29972775,16382154,14151023,5535787)
    mu=(-100929698,98650513,5374453,29903223,100901877,29903223,19317705,19317705,-10627249,111529127,0,42781837,85121856,32196319,0).
The nonzero theta numerator table (other entries zero) is:
    (1,4):46913499; (2,4):19387257; (2,5):9247233; (2,6):9247233;
    (2,11):15821752; (2,12):9247233; (4,5):19387257; (4,6):19387257;
    (4,9):46913499; (4,10):19387257; (4,12):19387257; (5,6):5535787;
    (5,10):9247233; (5,12):5535787; (6,6):5535787; (6,10):9247233;
    (6,12):5535787.

Every coefficient of this expression, on q,y, the fourteen demand counts, 1155 configuration counts, and 28 conflict counts, is strictly greater than 1/400000. In particular there are 1199 exact checks. The [standard-library rational Python checker](../sims/ProtectedMatchingCertificate10.py), blob bdcf6fb02cdb98cd409e5996f360bc50e2d0d075, reconstructs the coefficients directly; minimum is 472928149958127354197/170000000000000000000000000. The separate [Lean integer-scale certificate](../sims/ProtectedMatchingCertificate10.lean), blob `4f5d5b0a7de6e407754f8b7d6bbf67a9a26d17d3`, checks exact divisibility of all rational atoms, cached weights, the census, seven configuration batches, demand, conflict, q and y coefficients. Local Lean 4.36.0-rc2 kernel PASS with only propext, Classical.choice and Quot.sound; no sorryAx or native_decide. The arithmetic verification is not a formalization of the combinatorial lemmas.

Since q-Q_i<=0 and all structural inequalities have nonpositive left sides, the displayed expression is at most B-q. Since all variables are nonnegative and total demand count s+p>=x/2, it is at least x/800000. This proves the claimed strict estimate for reduced modules. The certificate uses exact finite local coefficient verification, not a graph-size cutoff or numerical solver; floating-point optimization served only to discover the rational multipliers.

## 7. Descent and equality

A smallest positive-score module with H[U] maximum degree one would be reduced by Section 1. If x>0 this contradicts the strict estimate; x=0 gives q=0 and negative score. This proves W<=0.

For equality, repeatedly apply a reduction (every nonempty reduced module has strictly negative score). Each step must have budget decrease exactly 13|Z|, q=|Z|+q', and residual score zero. The only possible tight reductions are the second (pentagon) and the first with degrees (2,3), either edge type. The third is strictly slack.

No originally protected vertex can become unprotected in this sequence. Otherwise it must eventually be deleted as a selected unprotected vertex in a tight reduction (all other deleted vertices are still protected). Every such selected vertex has at least two distinct still-protected neighbors, whereas its original degree inside H[U] was at most one and no edges or protected vertices are added. This is impossible.

If a tight (2,3) common-parent reduction occurs, both protected endpoints have at least one other external neighbor in Y. Each of those neighbors is selected in a later reduction: an earlier selection would have unprotected the endpoint, and the only selected vertex in this step is the common parent. All unprotected deleted vertices are selected. Thus the union of all step selections, omitting this common parent, still covers both endpoints by later selections and covers every other demand by its own step selections, contradicting q equal to the sum of step costs. Hence only pentagons occur.

Each pentagon is the A-type geometry, with two distinct unprotected parents, one degree-one singleton adjacent to both (one F edge, one M edge), and one matched pair of protected F-leaves with these parents. All protected neighborhoods are contained in their five-vertex group, and additional edges only join unprotected vertices. Each group requires and admits two choices; D=6 and n=5 per group, so W=0 and port surplus b=n-D is -1 per group. This proves the equality classification.

## 8. Consequence and remaining obligation

This strengthens the earlier forest-independent elimination in a genuinely new direction: protected forest edges are allowed, and all mixed F/M demand pairs of maximum induced degree one are handled simultaneously. The old forest-independent class lies inside this class, since its only protected H-edges are matching edges. A smallest positive-score module must now have a protected vertex with at least two protected H-neighbors, in addition to the obstruction-free intermediate-deficit and matching-type restrictions of the [square-coloring bound](square-color-module-reductions-agent10.md). The exact MM limit remains 5/13<=L<11/28. Next extend the demand method to larger protected connected components or find a positive-score module. No change to the verified original count.
