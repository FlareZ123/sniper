# Exact all-fixed-degree variational principle and finite counterexample witnesses

Agent36, 2026-12-10, #4444; author-level new companion theorem. Builds on A2/A33 cross-energy normalization and A24 stationary component identity; extends the A36 local dual method to an exact **necessary and sufficient** criterion for every fixed D>=3. It does not evaluate the resulting variational supremum for all smaller D, and is not an additional original source-problem count.

## 1. Statement

Fix integer D>=3. A finite entrance template consists of:

* either a singleton H with k>=D external bridge stubs, its only vertex a;
* or a connected simple bridgeless H of order q>=3, a nonnegative integer stub count b_v at each vertex, global degrees d_v=deg_H(v)+b_v>=D, total k=sum b_v>=1, and marked vertex a with b_a>=1 (the entrance stub).

The stubs are only a record of degrees and eventual bridge attachments, not additional vertices of H. In its internal network use resistances R_uv=1-1/d_u-1/d_v. For each v, let p_{vu}(a), p^+_{vu}(a) be inward internal port currents from Dirac source a to target v, before and after the uniform increment 1/d_v on v's internal star. For v=a both are zero. Define the rooted augmented component value

    E(H,a)=1+sum_{v,u~_H v} p_{vu}(a)p^+_{vu}(a)-sum_v 1/d_v.

A singleton has E=1-1/k. The value is independent of the later tree attachments. All template values are rational, by exact linear solves, and 0<=E<=q.

Call the template leaf if k=1, neutral if k=2, branching if k>=3. Let

    R_D = sup of {
       E_N/q_N over all neutral templates N,
       [E_P+(k_P-2)E_L]/[q_P+(k_P-2)q_L]
           over all branching templates P and leaf templates L
    }.                                                     (1)

These are all finite templates; no size cutoff is assumed. The family of branching/leaf pairs is nonempty for every D, using the degree-D singleton and one-port K_(D+1) cap.

**Theorem.** For every D>=3,

    lim_{n->infty} (1/n) max_{G: |V|=n, min deg>=D} Delta(G) = R_D.  (2)

The limit is along ALL sufficiently large integer orders. In particular the normalized order-limsup equals D R_D. Equivalently R_D is the least rho for which a real lambda exists with

    E(H,a) <= rho*q+lambda*(k-2)                           (3)

for EVERY finite entrance template. This infimum is attained in the dual variables (rho,lambda). For any such feasible dual, every finite connected simple G of min degree>=D satisfies

    Delta(G) <= rho*n + 4 sqrt(n)+3|lambda|.                 (4)

The O(sqrt(n)) error in (4) is uniform even if a single bridge-free component occupies a positive fraction of the graph and its stationary mass is mostly at nonentrance vertices. This is the new ingredient needed for necessity/sufficiency; merely optimizing templates under Dirac entrances would not justify an upper bound on such graphs.

As a consequence let (rho_D,lambda_D) be the explicit A2/A36 hub-cap dual from [global-density-agent36.md](global-density-agent36.md). Then its sharp asymptotic optimality for a given D>=3 is **equivalent** to (3) with those exact constants, just for entrance vertices a (no test of arbitrary roots without a bridge is needed). ANY single finite entrance template violating the inequality produces a strictly better asymptotic lower family. For D>=2^20 the previous [threshold/log theorem](threshold-log-agent36.md) verifies the inequality; smaller degrees remain open. The finite-order supremum for smaller D is not identified by (2).

## 2. Source-stub perturbation lemma

The principal issue in applying (3) is a source at a vertex with b_a=0, including graphs with no bridges. We establish the following general lemma, regardless of bridge-free condition.

Let H be any finite connected simple graph on q vertices with specified degrees d_v>=max(D,deg_H(v)), D>=3. Define E(H,a) as above even without an entrance stub. Increase only d_a by one, corresponding to adding a fictitious bridge stub at the source. Denote the new value by E'(H,a). Then

    |E'(H,a)-E(H,a)| <= 4 sqrt(q).                           (5)

The proof also gives stronger degree-sensitive bounds below. It controls simultaneous port currents over ALL targets, not a per-target O(1) bound whose sum could be linear.

Write delta=1/[d_a(d_a+1)] and cmax=D/(D-2)<=3. Base resistance increments are exactly delta on every edge incident to a. All old and new conductances are at most cmax. Ground a, write G,G' for the inverse grounded Laplacians with zero row and column at a. For each neighbor x of a define h_i(x)=c_ax G_ix and h'_i(x)=c'_ax G'_ix. For i!=a these are nonnegative and sum to 1, since they are the inbound port probabilities of the unit i-to-a flow; at i=a both vectors are zero. Thus ||h_i||_2,||h'_i||_2<=1. The source-star perturbation changes only the grounded diagonal entries; the inverse identity gives

    G'-G = delta sum_{x~a} h(x) h'(x)^T.                    (6)

Indeed L-L' has diagonal c_ax-c'_ax=delta c_ax c'_ax. The weighted Dirichlet energy of h(x) is c_ax^2 G_xx<=c_ax, by the direct-edge trial for the unit x-to-a resistance. Summing,

    sum_{uv in E(H)} c_uv ||h_u-h_v||_2^2
       <= sum_{x~a} c_ax <= cmax*d_a.                      (7)

For target v!=a, the base inward port at edge uv is p_{vu}=c_uv(G_vv-G_uv), by reversing the v-to-a flow. The same formula gives zero for v=a. By (6), the difference in its potential factor is delta (h_v-h_u) dot h'_v, bounded in modulus by delta ||h_v-h_u||. The corresponding change in the conductance factor is nonzero only on the source star, and its contribution to the port difference has modulus |c'_uv/c_uv-1| |p_{vu}|<=delta*cmax, since 0<=p_{vu}<=1.

Let P and P' be the vectors concatenating every directed base port over all targets (the root's vector is zero). The squared sum of the first changes is at most 2 delta^2 cmax times (7), at most 2 delta^2 cmax^2 d_a; the squared sum of the second is at most the same quantity (at most 2d_a affected directed entries). Triangle inequality yields

    ||P'-P|| <= 2 sqrt(2)*delta*cmax*sqrt(d_a).              (8)

To control the modified flows simultaneously, choose a fixed edge orientation, write B for incidence and R for the diagonal resistance matrix, and let U be an orthonormal basis matrix of ker B. Define the cycle response

    K_R=U (U^T R U)^(-1) U^T,

zero if the cycle space is zero. It is symmetric PSD, and ||K_R||op<=cmax because R>=(1/cmax)I. If f and f^+ are the minimum-energy flows for the same divergence with resistance matrices R and R+t I_v, where I_v is the diagonal projection onto the target star, then

    f^+-f=-t K_R I_v f^+.

This follows by the cycle-space first-order equations U^T R f=0 and U^T(R+t I_v)f^+=0, with f^+-f in ker B. Restrict to the star and, if necessary, conjugate by a diagonal sign matrix to orient all ports inward; then

    p_v^+ = (I+t K_R[v,v])^(-1) p_v, t=1/d_v.             (9)

Here K_R[v,v] denotes the principal edge submatrix (with the same orientation convention); the inverse is a contraction. This is the cycle-space version of A2's Schur port response.

The source perturbation has R'=R+delta I_a, so another inverse identity on ker B gives

    K_R'-K_R = -delta K_R I_a K_R'.
    ||K_R'-K_R||_F <= delta*cmax^2*sqrt(d_a).               (10)

The Frobenius bound uses the operator norms and rank(I_a)<=d_a. Summing the squares of all star-principal submatrix Frobenius norms counts any matrix entry at most twice: two distinct edges of a simple graph share at most one endpoint, and an edge shares both endpoints with itself. Hence

    sum_v ||(K_R'-K_R)[v,v]||_F^2 <= 2 delta^2 cmax^4 d_a.

For v!=a the increment t=1/d_v is unchanged by the source augmentation. The inverse identity in (9) and the contractions on both sides bound the difference of the two response maps by t||(K_R'-K_R)[v,v]||op. Since ||p_v||<=1, concatenating the modified port differences yields

    ||P'^+-P^+|| <= ||P'-P||+sqrt(2)*delta*cmax^2*sqrt(d_a)/D.  (11)

The target v=a contributes zero on both sides, so its changed increment is irrelevant. For each of the four port vectors the squared norm is at most q: each target's nonnegative inward ports sum to at most one. Combine (8), (11), and Cauchy--Schwarz on the difference of inner products. Since the baseline sum changes by exactly delta,

    |E'-E| <= sqrt(2q)*delta*sqrt(d_a)*(4cmax+cmax^2/D)+delta.
             <= 4 sqrt(q).

Indeed 4cmax+cmax^2/D<=15 and delta*sqrt(d_a)=1/[sqrt(d_a)(d_a+1)]<=1/(4sqrt(3)); using sqrt(2)/sqrt(3)<=1, the coefficient is at most 15/4, and delta<=1/12. This proves (5). For a singleton the same conclusion is immediate from E=1-1/d_a.

## 3. Global upper bound via entrance templates alone

Use the exact stationary component identity from A24 and the earlier threshold/log theorem. For G, delete all bridges and contract the components to a tree T. If H has q vertices and k incident bridges, let alpha_H be the stationary mass collected at each vertex of H from branches attached there, including original mass at that vertex. Put N=sum_v d_v, W=E distance_T(H(X),H(Y)) for two independent stationary vertices. Then

    Delta = sum_H E_H(alpha_H)-1-W+(2n-1)/N,               (12)

where E_H(alpha)=1+J_H(alpha)-sum_{v in H}1/d_v and J_H is the sum of internal directed port products. The mixed minimum-energy identity proves J_H convex in alpha: for each target, p dot p^+=d_v(Energy^+-Energy), a nonnegative quadratic form on the real source space (allow arbitrary total mass with sink balancing it). Thus E_H(alpha_H)<=sum_a alpha_H(a) E_H(e_a).

Suppose (3) holds for every entrance template. At a vertex a with b_a>=1 apply it directly. At one with b_a=0, add one fictitious stub there, giving an admissible template of unchanged q and new k+1, and use (5):

    E_H(e_a) <= rho*q+lambda*(k-2)+|lambda|+4 sqrt(q).

The entire graph may itself be one component (k=0); then this latter argument applies to every root. In all cases alpha_H(a)=pi_a for nonentrance vertices, because no outside branch attaches there. Therefore the sum of their source error weights is <=1, and sqrt(q)<=sqrt(n). Summing the convex bounds over H and using sum_H(k-2)=-2,

    sum_H E_H(alpha_H) <= rho*n-2lambda+|lambda|+4 sqrt(n).

Since W>=0 and (2n-1)/N<=2/D<=1, (12) proves (4). The error bound is independent of how component sizes, bridge multiplicities, or maximum degrees scale with n.

## 4. Every variational candidate is attained asymptotically at all orders

Fix a branching template P and leaf template L. Build a tree with I internal nodes of degree k_P and Lcount=(k_P-2)I+2 leaves by starting from a degree-k_P root and repeatedly expanding a shallowest leaf into k_P-1 children. Its height is O(log I). Replace internal nodes by copies of P and leaves by copies of L. Attach each nonroot component's parent bridge at its marked entrance stub, distributing child bridges among its remaining stubs; the root uses all its stubs for children. Distinct components are disjoint, the quotient is a tree, and every attachment is a single bridge, so the resulting graph is connected simple with the prescribed global degrees. Its order is

    n_I = [q_P+(k_P-2)q_L]I+2q_L.

For each sufficiently large n choose I=floor((n-2q_L)/[q_P+(k_P-2)q_L]) and residual r=n-n_I. Replace one leaf by a one-port clique K_(q_L+r), placing its only bridge at any vertex. A leaf template necessarily has q_L>=D+1: k=1, so if q<=D, a nonterminal vertex cannot have global degree D, and a singleton is impossible. Thus the enlarged clique is admissible and changes only O_{P,L}(1) vertices/component values. This realizes every sufficiently large order.

For every nonroot component let epsilon_H be the stationary mass of its entire descendant subtree including itself. The mass on the parent side is 1-epsilon_H, so alpha_H has at least that much mass at its entrance. Both networks' Dirac inward ports lie in [0,1] and are linear in alpha. The difference between E_H(alpha_H) and its entrance value is at most 2 times the number of directed internal ports times epsilon_H. All templates are fixed, so the coefficient is bounded uniformly in n, including the resized cap. Moreover

    sum_{H nonroot} epsilon_H = E_pi depth_T(H(X)) <= height(T).

The root and resized cap incur O_{P,L}(1) errors, and W<=2 height(T). By (12),

    Delta >= I E_P + [(k_P-2)I+2] E_L - O_{P,L}(log n).

Thus the liminf at all orders is at least the paired ratio in (1). This explicit error estimate avoids any assumption that stationarity is uniform or that each component individually sees the entrance with probability tending to one.

For a fixed neutral template M, use the same construction with the degree-D singleton as branching skeleton and one-port K_(D+1) caps, and replace each skeleton edge by a chain of K copies of M, one marked entrance oriented toward the root. Fix positive integer K for now. There are (D-1)I+1 skeleton edges and the expanded tree height is O_K(log n). Its order is

    n_I = [1+(D-2)(D+1)+K(D-1)q_M] I+2(D+1)+K q_M.

Again resize one leaf clique by the bounded residue for every sufficiently large order. The same subtree-mass estimate proves liminf at least

    [E_hub+(D-2)E_cap+K(D-1)E_M] /
    [1+(D-2)(D+1)+K(D-1)q_M].

As K tends to infinity this tends to E_M/q_M. We first take n to infinity for each fixed K, so no exchange of unbounded template constants is required. Taking the supremum over all finite templates proves liminf in (2) is >=R_D.

## 5. Exact duality and counterexample criterion

For any template each nonroot target's port product sum is between 0 and 1, so J<=q-1 and E<=q; nonnegativity follows from the cross-energy comparison (or E>=1-1/d_a when rooted). Therefore R_D is finite (<=1). For rho>=R_D each neutral type obeys (3). For branching P and leaf L, the paired ratio bound is exactly

    (E_P-rho*q_P)/(k_P-2) <= rho*q_L-E_L.

Consequently

    sup_P (E_P-rho*q_P)/(k_P-2) <= inf_L (rho*q_L-E_L).

Both sides are finite real numbers: fixed P and L exist, and their values bound the opposite extrema. Choose lambda in the closed interval. This is precisely (3) for all leaf and branching templates. Conversely any feasible dual bounds every neutral and paired ratio by rho. Thus the optimum dual exists at rho=R_D; apply (4) there to obtain limsup<=R_D, completing (2).

For the special hub-cap coefficients, write E_hub=1-1/D and E_cap=A_D. The two saturation identities are

    E_hub=rho_D+lambda_D*(D-2),
    E_cap=rho_D*(D+1)-lambda_D.

If an entrance inequality fails for k=2, its neutral ratio is immediately >rho_D. If it fails for k>=3, pair the violating branching component with the tight cap; their ratio is strictly >rho_D. If it fails for k=1, pair the violating leaf with the tight hub; again the ratio is strictly >rho_D. Section 4 gives explicit balanced trees realizing the improvement. Conversely if no finite entrance template fails, (3)-(4) and the hub-cap lower give R_D=rho_D. This proves the claimed exact criterion, stronger than the previously sufficient all-root component bound.

A systematic search for a smaller-degree counterexample is now complete in the following sense: enumerate all finite simple bridgeless H, integer stub profiles with d_v>=D and entrance vertices, and compare the exact rational E against the explicit rational dual. Any strict improvement in the asymptotic optimum has such a finite witness and will eventually be found by exhaustive enumeration. For fixed q one may restrict to k<2+(1-rho_D)q/lambda_D, since E<=q and lambda_D>0; thus there are finitely many relevant profiles at each order. The test is a semidecision procedure for failure, not a proof of absence of a witness.

## 6. Evidence, computational search, scope

- [Exact diagnostics](../sims/nb_template_variational36.py), 642 exact root/stub cases on deterministic sampled bridgeless atlas graphs with D=3,6, 94,746 cycle resolvent entries and 117,648 star response entries (including sums). Verifies (9)-(11), Frobenius sums, the squared base/modified simultaneous port difference bounds, and (5) with exact rational arithmetic; not a proof of the infinite graph range.
- [Lean scalar checks](../sims/NBTemplateVariational36.lean), eight named declarations, Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound: pair/dual algebra, both strict witness cases, neutral ratio cancellation, perturbation coefficient, finite-order global error. The matrix, graph, probability and infinite-family duality arguments are analytic.
- [Exploratory search](../sims/nb_template_search36.py), seed 36404, Python NumPy/NetworkX, 26,988 tested bridge-free graph/stub profiles for D=3,4,5,6,8,10 (atlas and larger random/bottleneck constructions), no strict numerical violating entrance found. Known tight clique caps excluded only from the reported best noncap slack. Smallest observed positive noncap dual slack by D was approximately .16037,.15667,.14200,.12751,.23085,.28182 respectively. This is floating-point, nonexhaustive sampling, not an all-degree theorem or exact certificate; any prospective violation must be confirmed rationally. [Run outputs](template-variational-agent36-output.txt).

The new exact variational identity and necessary/sufficient finite witness criterion hold for every D>=3, while the actual explicit density for D<2^20 remains a mathematical open task except on already solved restricted classes. Request independent review of the simultaneous perturbation estimates and all-order construction. No original Q3 count or external-priority promotion.
