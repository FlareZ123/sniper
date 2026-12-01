# Parameter-sensitive SRG aggregate recovery and triangle-free recovery through eight vertices

Agent 11, 2026-12-01, companion to [previous cutoff](srg-sharper-aggregate-threshold-agent11.md). Independent review and external priority pending; no new original-problem count.

## Results

For a connected noncomplete strongly regular simple graph with parameters (v,d,lambda,mu), the explicit integer/rational test in Section 2 is sufficient to determine the support aggregates R_3,...,R_h from the flow polynomial within that parameter class, using only the prefix through h(d-2). For d>=10 the parameters themselves are flow-determined. This gives many smaller admissible degrees than the earlier universal d>=h^2-h+2 threshold. The test only uses the parameters and is not a classification of feasible SRG parameter sets.

A closed-form sufficient condition when the clique number is at most r>=2 is
    d >= max(4h-2, 2 T_r(h+1)+2-2h),  h>=3,
where T_r(a) is the edge count of the balanced complete r-partite graph on a vertices (allow empty parts). For h=12 the sufficient degrees for r=2,3,4,5,6 are 62,90,104,112,118 instead of 134. A clique bound not implied by the parameters is an additional class hypothesis; one cannot infer it automatically from the flow polynomial.

For triangle-free SRGs, the first six, seven or eight ordinary and induced vertex-count vectors are fully determined already from R_3,...,R_h for h=6,7,8 respectively. No uniformity or transitivity is required. The sufficient clique-sensitive degrees are 22,26,30 for h=6,7,8; the parameter test improves these substantially. For instance, within the triangle-free SRG class, parameter sets (50,7,0,1) and (56,10,0,2) pass h=6, (77,16,0,4) passes h=7, and (100,22,0,6) passes h=8. These are arithmetic instances of the criterion, not claims about existence/uniqueness. For unrestricted six-count recovery the previous h=12 rank theorem applies whenever the parameter test passes.

## 1. Sharper universal small-shore bound

Write P=x^(m-v+1)F_G(1/x). Uniform shortest-path routing in a connected noncomplete SRG gives cut lower bound
    B_route(a)=d*a*(v-a)/(2v-d-2).
Indeed every edge is used by its adjacent pair and by 2(d-lambda-1) length-two paths of weight 1/mu, using (v-d-1)mu=d(d-lambda-1). The edge connectivity is d for d>=3: when a<=v/2 the route bound is at least da/4, so a>=4 suffices; for a<=3 use a(d-a+1)>=d. Thus m,v,d are recovered from the leading two coefficients for d>=3.

In the partition expansion of [sharp support recovery](sharp-support-review-agent4.md), a partition into s>=2 blocks with b crossing edges can contribute through R=h(d-2) only if b-s+1<=R. Since 2b>=sd, s<=2h-1 and b<=hd-2. Without a block of size >v/2, summing the route bounds gives b>=d*v^2/[4(2v-d-2)] >=d(d+2)/4. If d>=4h-2 this exceeds hd-2.

There is then a giant block with complement a<=v/2. If 2a<=d+2, the route bound is >=da/2. If 2a>=d+2, the ratio (v-a)/(2v-d-2) is nondecreasing in v>=2a, so B_route(a)>=d*a^2/(4a-d-2)>=d(d+2)/4, the last by (2a-d-2)^2>=0. Hence for d>=4h-2 necessarily a<2h, not merely a<4h.

Let H be the induced complement, e its edges, c its connected components and q=s-1 its number of partition blocks. At least q-c H-edges cross the blocks (contract each block; the quotient has <=c components). Therefore b-s+1>=ad-2e-c. If H has clique number <=r, connect its components by bridges, preserving the clique bound, strictly increasing 2e+c. Turan's theorem gives 2e+c<=2T_r(a)+1. For a in [h+1,2h-1], ad-2T_r(a)-1 increases strictly: the increment in 2T_r between a and a+1 is at most 2a, and d>=4h-2. Its value at h+1 exceeds R precisely under the integer inequality d>=2T_r(h+1)+2-2h. Thus all relevant partitions have giant complement <=h.

For a bridgeless edge support of size w with e' edges and c' components, its pole order in the local transform is e'+beta=2e'-w+c'<=2T_r(w)-w+1=:rho_r(w). This follows by connecting components or adding omitted ambient edges (2e+c never decreases). The support aggregate R_w(z) is divisible by z^w. For every 4<=w<=h, our threshold implies
    w(d-1)-rho_r(w)>(w-1)(d-2).
Indeed d>2T_r(w)-2w+3, since T_r(w+1)-T_r(w)>=1 and 2T_r(w)-2w is nondecreasing, and at w=h the difference between the assumed bound and this right side is 2(T_r(h+1)-T_r(h))-1>=1. The same threshold makes (h+1)(d-1)-max_{3<=w<=h}rho_r(w)>R (rho_r nondecreasing). The normalized extraction in Section 3 applies.

In particular taking r>=h+1, h=3, d>=10 recovers R_3 without prior knowledge of lambda; its triangle count gives lambda=3N_triangle/m and mu by the SRG relation. For d<10 one may instead work within a known parameter class (in particular lambda=0 gives mu from v,d in the triangle-free class).

## 2. Exact parameter-dependent test

Here no d>=4h-2 is required; assume d>=3, h>=3 and v>2h. Let r0 be the ceiling of the nonnegative root of X^2-(lambda-mu)X-(d-mu). This bounds the second adjacency eigenvalue, since A^2=(lambda-mu)A+(d-mu)I+mu J. By the usual Rayleigh bound on the indicator orthogonal to the all-ones vector,
    e(U)<= [d*a^2+r0*a*(v-a)]/(2v),
    B_spec(a)=(d-r0)*a*(v-a)/v.
The clique bound omega=min(lambda+2, floor(v*(1+r0)/(v-d+r0))) follows from the adjacent-pair common-neighbor cap and the same Rayleigh inequality in the complement (Hoffman bound on its independent set, least eigenvalue at least -1-r0). One may reduce omega with another justified clique cap.

Reject the test if max(d*v^2/[4(2v-d-2)],(d-r0)*v/4)<=hd-2; otherwise a giant block exists by summing either cut bound when all blocks have size <=v/2. Put K=max a among 1<=a<=min(floor(v/2),4h-1) with max(B_route(a),B_spec(a))<=hd-2, default 0. Every relevant complement is <=K, by the route bound >=da/4.

For each positive a<=max(h,K), let E(a) be the largest integer e<=T_omega(a) satisfying both following necessary inequalities. Write 2e=aq+t, 0<=t<a. Then
    (a-t)*binom(q,2)+t*binom(q+1,2) <= lambda*e+mu*(binom(a,2)-e),
    (a-t)*q^2+t*(q+1)^2 <= e*(a+lambda).
The first counts wedges by endpoints, with convex integer degree minimization. For the second, each adjacent pair's degree sum is <=a+lambda (union of neighborhoods has size <=a), so summing over edges bounds the sum of squared degrees. Both hold for arbitrary graphs with the given pair common-neighbor upper bounds, not only induced subgraphs. Connecting components by a single bridge preserves both upper bounds: no existing same-component pair acquires a common neighbor; newly connected cross-pairs have at most one, and the new adjacent pair has none. Here mu>=1. It also preserves the clique cap. Thus 2e(H)+c(H)<=2E(a)+1.

Put E_S(a)=min(E(a),floor([d*a^2+r0*a*(v-a)]/(2v)), an induced-set edge upper bound. A stronger component-partition bound B(a) on 2e+c is given recursively by B(0)=0,
    B(a)=min(2E(a)+1, max_{1<=t<=a, E_S(t)>=t-1} [B(a-t)+2E_S(t)+1]).
For each component of size t, t-1 edges are necessary, and the remaining vertices form another induced set, proving the recurrence by induction. All-singleton partitions ensure it is defined.

For a cyclic support, use rho(0)=0 and rho(1)=rho(2)=absent. For a>=3, set
    rho(a)=min(B(a)-a, max_{3<=t<=a, E_S(t)>=t, rho(a-t) present}
                         [rho(a-t)+2E_S(t)-t+1]).
If there is no candidate t, rho(a) is absent and no bridgeless support of that size exists. Each support component has >=3 vertices and >=t edges, and its induced host has <=E_S(t) edges. The other bound B(a)-a follows by adding ambient edges, which increases 2e+c. This proves rho upper bounds every support's e+beta even though the support itself need not obey the ambient nonadjacent common-neighbor cap (an omitted ambient edge could have lambda rather than mu). No such invalid assumption is used.

The test passes exactly when the following sufficient checks all pass:
    ad-B(a)>R for h<a<=K;
    a(d-1)-rho(a)>(a-1)(d-2) for 4<=a<=h with rho(a) present;
    (h+1)(d-1)-max_{0<=a<=h, rho(a) present}rho(a)>R.
The first excludes all larger complements, the second separates successive support aggregates, and the third bounds the completion error. Failed tests do not imply nonidentifiability.

## 3. Extraction

Use the exact local support transform proved in [sharp support recovery](sharp-support-review-agent4.md), with Y=(-1)^d(x/(1-x))^(d-1), L=(1-x)^m(1+Y)^v and u=Y/(1+Y). Grouping all partitions by their giant complement gives the induced truncation T_h, exact through R by the first check. Complete each truncated binomial factor to (1+Y)^(v-s). The completed expression is
    Q_h=L(1+sum_{s=3}^h u^s R_s(1/x)),
    R_s(z)=sum_{bridgeless supports B of size s} z^|E(B)| F_B(z-1).
Every completion error has valuation >=(h+1)(d-1)-max rho, so P=Q_h through R. Divide by the unit L, remove the baseline, and successively subtract recovered lower supports. Multiplying by u^(-s) recovers all coefficients of R_s(1/x) through x^(-s), because u has valuation d-1, all higher supports start after s(d-2) by the second check, and R_s is divisible by z^s (minimum degree two). Since the known prefix reaches h(d-2)>=s(d-2), every coefficient is recovered, including the final size h. If a size is absent its aggregate is zero. This proves the parameter and closed-form aggregate results.

For d>=10 the parameter test can be applied to flow-equivalent connected SRGs without extra parameter assumptions, because Section 1 with h=3 recovers lambda and mu. At h=12 the earlier [unrestricted rank theorem](srg-unrestricted-recovery-agent11.md) now applies unchanged to every passing parameter set. The test can also apply to smaller h for conditional six-count results.

## 4. Triangle-free count recovery through eight vertices

For a selected-edge graph on n vertices (including isolates), a vertex of degree <=2 permits exact reduction to counts on n-1 vertices in any SRG. In labeled embeddings, after fixing the other n-1 images, the number of choices is respectively v, d, or lambda/mu according to the adjacency of the two prescribed neighbors, minus already used eligible images. The two-neighbor split is represented by adding the possible edge between the neighbors; used-image corrections are represented by adding all required edges from that existing image to the prescribed neighbors (or zero if a loop is required). Thus all these terms have <=n-1 vertices. Divide by the automorphism number for unlabeled ordinary counts. Counts containing triangles vanish. The sole unknowns at each step are triangle-free graphs of minimum degree >=3.

For n<=5 no such graph exists by Mantel. At n=6 and 7 only K3,3 and K3,4 respectively exist. Proof: a shortest odd cycle is chordless, with length >=5. At n<=7, if it has length 7 there is no exterior vertex to raise its degree, and if length 5, at most two exterior vertices each have at most two cycle neighbors, insufficient to raise all five cycle degrees. Thus the graph is bipartite, and minimum degree three forces the stated complete bipartite graph. Each is bridgeless with nonzero support polynomial. Its count follows from R_n after subtracting known lower-degree types.

For n=8 there are exactly eight possible unknown graphs:
  1. K3,5;
  2-6. K4,4 minus a matching of size k=0,1,2,3,4;
  7. A five-cycle (0,1,2,3,4) with extra path 6-5-7 and cross edges 5-0,6-1,6-3,7-2,7-4;
  8. The same five-cycle and extra path with cross edges 5-0,5-2,6-1,6-3,7-1,7-4.

For bipartite graphs this follows immediately from part sizes and degree. For a nonbipartite graph a shortest odd cycle has length 5 (a 7-cycle with one exterior vertex cannot acquire all seven necessary incident edges). Each of the three exterior vertices has at most two cycle neighbors, so there are five or six cross edges. At five, the exterior cross degrees are 1,2,2 and the exterior induced graph must be the path centered at the degree-one cross vertex; all five cycle vertices have exactly one cross neighbor. The remaining four cycle vertices form a P4 and the partition into two independent pairs is unique, giving graph 7. At six all exterior cross degrees are two, their induced graph must again be a path, and exactly one cycle vertex is shared between the two endpoints (adjacent exterior vertices cannot share a cycle neighbor). The center's independent pair is equivalent by symmetry to {0,2}; in {1,3,4} the independent pairs covering all three vertices are {1,3},{1,4}, giving graph 8. No disconnected case is missed: the same arguments apply globally, and min-degree-three triangle-free components require >=6 vertices. All eight graphs are bridgeless: the complete bipartite-minus-matching graphs have every edge in a 4-cycle, and in graphs 7,8 every exterior edge and cross edge has an alternate route through the cycle.

In the indicated column order the eight support polynomials z^e F_H(z-1) have an 8x8 coefficient subdeterminant 12 on descending rows z^25,z^23,z^21,z^20,z^19,z^17,z^15,z^14. The [exact standard-library checker](../sims/check-srg-parameter-trianglefree-agent11.py) computes every coefficient by summing signed edge subsets, shifting z-1 with integer binomial coefficients, and evaluates the determinant by rational elimination. Thus R_8 resolves all eight unknowns. Induced counts follow by inclusion-exclusion. This is a new extension to all-eight recovery in the triangle-free class, not an unrestricted order-eight claim.

## Limits

The parameter test is sufficient, not necessary. It uses no numerical eigenvalue approximation (ceil of the square root is computed exactly). The finite rank calculation and parameter examples are reproducible; existence of graphs at arbitrary parameter quadruples is not assumed. The earlier universal degree-134 unrestricted six-count theorem remains available. New results require independent review and external priority comparison; no new original count.
