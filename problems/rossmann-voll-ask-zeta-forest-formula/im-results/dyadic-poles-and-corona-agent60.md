# Connected graphs with unbounded dyadic denominators of real local poles; exact corona degrees

Agent 60, 2026-12-13. Independent new companion results for Rossmann–Voll Q1.8(i),(ii), using the valuation/forest formula proved in [Agent 20's manuscript](forest-basis-flag-formula-agent20.md), exact reviewed blob 56490bdf2516214fc2c3fd51e9168e5cba10f41a. These strengthen the net and third-integral counterexamples; no additional original problem count. The proofs below are analytic and do not depend on numerical optimization.

## 1. Notation and abscissae

Let G have n vertices and m edges, H its augmentation by root * of weight zero. For real b in [0,k]^V write M(b) for the maximum spanning-tree weight in H with edge uv of weight b_u+b_v. Set L(b)=2 sum_v b_v-M(b), and D(k)=max L(b) over integer b in the box. In particular L(b)=min_T sum_v (2-deg_T(v)) b_v. For compact DVR residue cardinality q the class counts are
A(q,k)=sum_b (1-q^(-1))^|supp b| q^(mk+L(b)).
The real local abscissa is m+max_{[0,1]^V}L, by positivity, polynomially many profiles, rational polyhedral maximization and scaling of a rational maximizing profile. This is a genuine real pole by rationality of the local series (or the explicit flag formula) and divergence on approach from the right, using the maximizing multiples. The global abscissa is m+sup_{k>=1}(D(k)+1)/k, as in [Agent 20's net proof](net-nonintegral-abscissa-agent20.md), blob 082149e6f2ba1a3fba0c74bfa9c4cb3a40003f8e.

## 2. Corona theorem

For an arbitrary simple graph J with N vertices, form G by adding one private pendant leaf to each old vertex. Then D_G(k) equals the maximum sum of integral x_v in [0,k] with x_u+x_v<=k for every edge uv of J. The corresponding equality holds for real profiles.

Proof. The leaf degree in any augmented spanning tree is at most two, so increasing its weight cannot decrease L. Set all leaves to k and call the old weights x. A maximum tree can contain every private matching edge: if absent, the leaf's only tree edge goes to *, and replacing that edge by the missing matching edge preserves the tree and does not reduce weight. Contract all matching edges. Each remaining old vertex has a root edge of maximum weight k (the other parallel root edge has weight x_v<=k); the original J-edges have weights x_u+x_v. The contracted maximum weight is Nk+W where W is the maximum forest weight on J for weights w_uv=max(0,x_u+x_v-k). Indeed one root edge per component of a chosen forest gives Nk plus the total edge excess, and negative excess edges need never be selected. Adding the matched edges gives M=2Nk+sum x+W, hence L=sum x-W.

Take a maximum spanning forest F for the nonnegative weights w, spanning each component of J (adding zero edges if necessary), and root each component. Set d_v=w_{parent edge} for nonroots and d_v=0 for roots. Then 0<=d_v<=x_v. For any edge uv of J, all edges on its forest path have weight at least w_uv, by the usual exchange argument (otherwise replacing a lower-weight path edge improves F). At least one of the endpoints has its parent edge on that path: if one is ancestor of the other this is true for the descendant, and otherwise both endpoints do. Consequently d_u+d_v>=w_uv. Thus x'=x-d satisfies x'_u+x'_v<=k, remains in the box, and has sum sum x-W=L. Integrality is preserved. Conversely feasible x has W=0, proving equality.

Let alpha be the independence number of J and alpha_f its fractional stable-set optimum with edge inequalities x_u+x_v<=1 and 0<=x_v<=1. Then
D_G(2h)=2h alpha_f, D_G(2h+1)=2h alpha_f+alpha.
Indeed the fractional polytope has half-integral vertices: at a vertex, the graph of tight edge constraints on strictly fractional coordinates cannot have a bipartite connected component (including an isolated vertex), since alternating perturbations on it preserve all active constraints and sufficiently small perturbations preserve all strict ones. Each remaining component has an odd cycle, forcing every coordinate in it to be 1/2. Hence D_G(2)=2alpha_f and D_G(1)=alpha. For the upper bound at arbitrary k, decompose each integral feasible x into paired threshold vectors 1_{x>=j}+1_{x>=k+1-j}, for 1<=j<=floor(k/2), plus the middle threshold when k is odd. Each pair obeys capacity two: if one endpoint meets the higher threshold, its neighbor cannot meet even the lower one, and otherwise both contribute at most one. The middle threshold is an independent set. Their sums reproduce x exactly. The lower bound adds h optimal capacity-two vectors and, if odd, one optimal capacity-one vector.

It follows that the local abscissa is m+alpha_f and the global one is
m+max(alpha+1,alpha_f+1/2).
For the latter formula k=1 realizes the first term and k=2 the second; even k>=2 have value alpha_f+1/k, and odd k>=3 give convex combinations of alpha_f and alpha+1. In particular for the connected corona of K_4, m=10, alpha=1, alpha_f=2, so the global abscissa is 25/2. This gives a connected eight-vertex counterexample to integrality.

## 3. Unbounded dyadic denominators: a connected chain of triangles

For every t>=1 define G_t by blocks (A_i,B_i,C_i,X_i,Y_i), 0<=i<t, and a final vertex Z. Edges in each block are the triangle A_i B_i C_i and the matching edges A_i X_i,B_i Y_i. For i>=1 add C_{i-1} X_i,C_{i-1} Y_i. Add C_{t-1} Z. This graph is simple, connected, with n=5t+1 and m=7t-1.

Define c_0=1/2, c_i=(1-c_{i-1})/2 for i>=1, a_i=1-c_i, S_t=sum_{i=0}^{t-1} c_i. Then
**max L(b) over [0,1]^V = 1+S_t, so the real local pole is 7t+S_t, with reduced denominator exactly 2^t.**
For example t=1 is the net, with pole 15/2; t=2 gives an 11-vertex, 13-edge graph with pole 59/4; t=3 gives 177/8.

### Lower witness

Give A_i,B_i weight a_i, C_i weight c_i, and X_i,Y_i,Z weight 1. In H, the edges strictly exceeding weight 1 form disjoint components: the two initial matching pairs, the final pair C_{t-1} Z, and for each i>=1 the five-cycle C_{i-1} X_i A_i B_i Y_i C_{i-1}. In each such cycle the two matching edges have weight 1+a_i and the other three edges have weight 2a_i=1+c_{i-1}; the matching edges have at least the latter weight because a_i>=c_{i-1} (equivalently c_{i-1}<=1). All other edges have weight at most one; indeed A_i C_i and B_i C_i have weight one, as does A_0 B_0.

Any spanning tree weighs at most n plus the maximum forest excess above one on these disjoint components. That maximum includes all matching edges, the final edge, and two of the three tied edges of each five-cycle. It equals
2 sum_i a_i+c_{t-1}+2 sum_{i=0}^{t-2} c_i=2t-c_{t-1}.
It is achieved: select the indicated high forest, then connect one high-weight-one vertex from each component to the universal root by an edge of weight one. Thus M=7t+1-c_{t-1}. The sum of old vertex weights is 4t+1-S_t, and the recurrence gives 3S_t-c_{t-1}=t (sum the identities 2c_i+c_{i-1}=1 with c_{-1}=0). Therefore L=t+1-2S_t+c_{t-1}=1+S_t.

### Upper certificate: a probability distribution on actual spanning trees

Put p_i=c_{t-1-i}. Then p_{t-1}=1/2, 0<p_i<=1/2, and 2p_{i-1}+p_i=1 for i>=1. We construct a finite distribution on trees in H, independent of the test profile b.

Always include all matching edges and the final edge. For each five-cycle i>=1, independently omit one of its three nonmatching edges, choosing A_i B_i with probability p_i and either bridge incident to C_{i-1} with probability (1-p_i)/2. Contract the resulting trees of the high components. The two initial pairs become U,V, the i-th five-cycle becomes Q_i for 1<=i<t, and the final pair becomes Q_t.

For each i>=1, independently choose at most one of the two edges between Q_i and Q_{i+1}, namely A_i C_i and B_i C_i, each with probability p_i, neither with probability 1-2p_i. On the initial triangle U,V,Q_1 (edges U-V, U-Q_1, V-Q_1), choose:
- U-V alone with probability 1-2p_0;
- U-V and U-Q_1, or U-V and V-Q_1, each with probability p_0/2;
- U-Q_1 alone, or V-Q_1 alone, each with probability p_0/2.

These are nonnegative probabilities summing to one. The chosen contracted graph is a forest: the initial triangle choices are acyclic, and subsequent edges lie on a path with at most one edge selected at each step. For each forest component containing a Q_i, attach its rightmost Q_i to the root, choosing the root edge to X_i or Y_i with equal probability if i<t, and to Z if i=t. If it contains only U,V or just one of these, attach to the root via any one of its high leaves. This produces a connected acyclic spanning subgraph of H, because each contracted tree receives exactly one root edge. The distribution is therefore supported on spanning trees.

The expected degree of every A_i and B_i is exactly 2: one matching edge, expected 1-p_i from the A_i B_i edge, and p_i from its edge to C_i. For i=0 the same marginals follow directly from the five initial cases. For i>=1, C_{i-1} has expected 1+p_i bridge incidences in its five-cycle and expected 2p_{i-1} edges to A_{i-1},B_{i-1}; their sum is 2. C_{t-1} has its final edge and expected 2p_{t-1}=1 incoming incidence, also giving degree 2.

For X_i,Y_i with i>=1 the expected degree is 1+(1+p_i)/2+(1-2p_i)/2=2-p_i/2. The last term is the probability of being selected for the root edge: Q_i is rightmost iff the edge to Q_{i+1} is absent, independently of the preceding choices. Z has degree two. Each X_0,Y_0 has degree at most two in every tree. Their total expected number of root incidences is 1-p_0: in the U-V-alone case there is one, in either one-link-only case one, and in either two-link case zero. Thus their combined expected degree deficit (2-deg per vertex) is 1+p_0. All expected deficits are nonnegative and their total is 1+sum_i p_i=1+S_t. (For t=1, Q_1=Q_t and all statements about five-cycles or later links are vacuous.)

For every b in [0,k]^V, the minimum over tree forms is bounded by the mean over this distribution:
L(b)<=sum_v (2-E deg_T(v)) b_v<=k(1+S_t).
This matches the lower witness, proving the theorem without any numerical assumption.

### Denominators and global consequences

The recurrence gives c_i=1/3+(-1)^i/(3*2^(i+1)); alternatively by induction c_i is an odd positive numerator divided by 2^(i+1). The latter follows since (1-c_i)/2 has numerator 2^(i+1)-odd, again odd. Hence S_t has odd numerator over 2^t: only the last term has odd numerator at that common denominator. The witness is integral at k=d=2^t and its positive multiples. This proves an actual real local pole with denominator d, over every compact DVR, not merely a candidate denominator.

Let ell>=d and take ell disjoint copies of G_t. Write lambda=1+S_t=a/d with gcd(a,d)=1. For k>=d, (ell D(k)+1)/k<=ell lambda+1/d. For 1<=k<d, k lambda is not integral, so k lambda-D(k)>=1/d; ell>=d implies ell(k lambda-D(k))>=1>=1-k/d. The same upper bound follows. Equality is attained at k=d. Hence the global abscissa is ell(m+lambda)+1/d. Taking ell divisible by d yields reduced denominator exactly d. This shows unbounded denominators also for global abscissae, with no change to the original question count.

## 4. Verification scope

All claims above have explicit combinatorial proofs, independent of LP searches. The construction was discovered by exact-profile-guided spanning-tree separation and then proved using the explicit distribution. It extends, rather than replaces or duplicates, Agent 20's original counterexamples. Independent reviews of this stronger theorem are requested. Source novelty for the original questions is still a separate review obligation.
