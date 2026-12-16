# Sharp extremal discrepancy for all mixed degree-three/four graphs

**Status:** author-level proof (analytic reduction + exact rational finite certificates), independent review requested. Extends the clique-component log theorem in [clique-min-three-log-agent24.md](clique-min-three-log-agent24.md) to *all* connected simple graphs with degrees in {3,4}. No restriction on articulation, bridge components, or non-clique blocks. The completely unrestricted minimum-degree-three extremum is still open. No new original-problem count; original Q3 novelty remains HOLD. A2's cap construction, A36's leading-density clique theorem, A47's logarithmic/stability strategy, and the A33/A10/A8 electrical and forest identities are credited.

## 1. Statement

Let Δ = K_hit - K_tr be the stationary discrepancy of the dossier. Write

    c = 10397/35340,  lambda = 2/3 - c = 13163/35340,
    eta = 1/100000.

For a connected simple graph whose global degrees are 3 or 4, call a bridge-deleted component good if it is a singleton of degree 3, or a K4 with exactly one external bridge. In the latter case the bridge port has degree 4 and its other three vertices have degree 3. Set B = sum(q+k) over all bad bridge components, where q is component order and k its number of external bridges. Let W be the mean distance in the bridge-component tree between independent vertices drawn from the global stationary law pi_v=d_v/N, N=sum d_v.

There is an absolute constant C0 such that

    c n - W - C0(B+1) <= Delta <= c n - W - (eta/5) B + C0.

In particular, for all sufficiently large n,

    max_{connected simple G, d_v in {3,4}} Delta(G)
      = c n - 2 log_2 n + O(1).

Linear extremality is equivalent to B=o(n) and W=o(n). Extremality to within bounded error of the logarithmic formula forces B=O(1).

## 2. Block credit reduction

Use maximal biconnected blocks, with each bridge a K2 block. Their incidence graph with the original vertices is a tree. Root at an original vertex r, so every block H has an entrance a toward r. Every vertex v != r has a unique parent block. Let d_v denote global degree and p_v its degree within that block.

Define g on integers 0,...,4 by

    g(0)=0, g(1)=lambda,
    g(t)=1+lambda-c-1/(t+1) for t>=2.

Then g(2)=2 lambda, g(3)=3/4+lambda-c, and g is subadditive on partitions of a total <=3. Moreover 3 lambda-g(3)>=eta. For a bridge child v we have exactly

    1-1/d_v = c+g(d_v-1)-g(1).

For a nonbridge biconnected block H of order q>=3, root a, let J_H(e_a) be the sum over targets v of the scalar product of base and modified incoming unit-current vectors at v. The root target contributes zero. The base resistance is R_uv=1-1/d_u-1/d_v; for target v all its incident resistances increase by 1/d_v. We prove below that whenever d_a-p_a>=1,

    J_H(e_a) - sum_{v != a} 1/d_v
      <= c(q-1) + sum_{v != a} g(d_v-p_v) - g(p_a)
         - eta q * 1_{H not good}.                         (1)

Here the sole good nonbridge rooted block is K4 with root d_a=4, other degrees d_v=3. Its J is 621/589 (the exact solver below verifies this), so J-1=3c-g(3). All remaining rooted types have the indicated strict margin. For the one possible block with d_a=p_a (when r belongs to only one block), the same inequality with an absolute additive error holds; large q are covered directly in Section 6, and for q<64 use J<=q-1 and bounded root offset.

For a point source e_r the total centered cross-energy is the sum of these block contributions: in a block, source mass enters at its entrance, and target v != r receives all current through its parent block. Indeed conservation in the block incidence tree makes every other branch carry zero net current, hence zero potential gradient on it. Put Gamma(r) for this point-source sum. At each nonroot vertex the child blocks' internal degrees partition d_v-p_v, so their entrance debits consume at least the credit g(d_v-p_v) by subadditivity. The debits at r are nonnegative and may be dropped. Summing (1) and bridge equalities, using sum_H(q_H-1)=n-1, proves

    Gamma(r) <= c(n-1) - eta b + O(1),

where b is the total vertex count of bad bridge components. To see the penalty, every good nonbridge rooted block has one external degree at its entrance, none elsewhere; its external edge must be a bridge, so it is exactly a good K4 bridge component. Every bad nonsingleton bridge component consists of bad nonbridge blocks, with sum of their orders at least its order. A bad singleton has degree 4; if it is not the root, its three child bridges use 3 lambda rather than g(3), leaving >=eta slack. The one exceptional root is absorbed in O(1). Since k<=4q, B<=5b.

## 3. Stationary source and sharp logarithmic term

We use the exact stationary cross-energy identity (A33, [degree-sensitive-review-and-exact-blocks-agent33.md](degree-sensitive-review-and-exact-blocks-agent33.md)). For each block H let alpha_H be the stationary masses of the original branches collapsed onto H's vertices. It is independent of the target inside H, by the incidence tree. Then

    Delta = sum_H J_H(alpha_H) - sum_v 1/d_v + (2n-1)/N.

The mixed electrical energy identity shows J_H(alpha) is a positive semidefinite quadratic form: for target v its value equals d_v times the increase in minimal energy when the star resistance is increased by 1/d_v. Thus convexity bounds J_H(alpha_H) by the expectation of the corresponding point-source value. For bridges the loss is exactly 2x(1-x), where x is the stationary mass on one side. Summed over bridges this is W. On averaging Gamma(r) under pi the reciprocal term omitted at r has expectation n/N. Consequently

    Delta <= E_pi Gamma(r) - W + (n-1)/N
          <= cn - W - (eta/5)B + O(1).

For the lower bound use the bridge-component identity from the clique log theorem, valid for arbitrary bridge components. Every good singleton or good cap has its known saturated local value (good cap point-root cross energy 621/589), with total error O(1) from mixing in the bounded stationary mass internal to the caps. For bad components, nonnegative internal cross energy gives a loss bounded by a constant times q+k relative to the affine dual. This yields Delta>=cn-W-O(B+1).

The weighted pair-counting argument of the preceding clique log theorem uses only the bridge tree's good component types and bounded total bad complexity, not clique structure. With degree <=4 it gives W>=2 log_2 n-O(log(B+2)). Combining with the linear penalty proves the sharp upper and B=O(1) for bounded-error log extremizers.

For every sufficiently large n write n=5I+8+r with 0<=r<5. Take a balanced full degree-three hub tree with I internal hubs and I+2 leaves, and replace every leaf with its one-port K4 cap. For r=1,2,3,4 replace one cap by respectively K5 minus one edge (use endpoint of removed edge as port), K3,3, K3,3 with one edge subdivided (use the subdivision vertex as port), or the cube Q3; these all have global degrees 3 or 4 after attaching the bridge. Here B=O(1) and W<=diameter of the balanced tree<=2 log_2 n+O(1). This supplies the lower bound at every order, not merely a subsequence.

## 4. Local electrical inequalities

For each edge e=uv let w_e be its leverage (probability it belongs to a conductance-weighted random spanning tree), and let P_{vu} be the base incoming current from u at target v with unit source a. All these currents are nonnegative, sum to 1 at each v!=a, zero at a, and P_{vu}+P_{uv}=w_e. Write j_e=P_{vu}^2+P_{uv}^2, so w_e^2/2<=j_e<=w_e^2, and J^0=sum_e j_e.

By Foster's theorem sum w_e=q-1. The weighted two-forest identity (RSW/Kassel-Kenyon-Wu, used in the A10/A8 forest proofs) reads

    3 sum_e R_e j_e = sum_e R_e w_e^2 + 2 F,
    F=Z_2/Z=E_T sum_{f in T} R_f/k_f.

Here k_f is the size of the fundamental cut from deleting tree edge f, and Z_2 and Z count weighted two-forests and trees. The expectation formula follows by extending a forest by each of its k crossing edges; weighting each resulting tree by R_f/k recovers the forest weight. As H is bridgeless, k_f>=2. If Z2_e is the probability that e is a tree edge with k_e=2,

    2F <= (2/3) sum R_e w_e + (1/3) sum R_e Z2_e.       (2)

If all internal degrees are even, every cut is even and the coefficients improve to 1/2,1/2.

**Leverage bounds.** A type i=(d,p) consists of the global degree and the block degree. The five types are (3,2),(3,3),(4,2),(4,3),(4,4). For an edge between types i,j, define X=(p_i-1)/(1-1/d_i-1/3), Y analogously. Shorting all other vertices and bounding alternative conductances gives

    ell_e = 1/(1+R_e XY/(X+Y)) <= w_e.

An alternate simple path of length L<=q-1 has resistance <=L/2, so w_e<=u_e=(L/2)/(L/2+R_e). For fixed internal degree counts, improve L: a shortest alternate path in H-e has no chords, and an off-path vertex can have at most 3 neighbors on the path (else shortcut). Since the original edge joins the endpoints, the path vertices have exactly 2 internal neighbors each among themselves. Hence sum of (p-2) on the path <=3(q-L-1). We may use the largest L satisfying this with the L+1 smallest available p-2. Then

    ell_e w_e <= w_e^2 <= (ell_e+u_e)w_e - ell_e u_e.

**Spectral attenuation.** H-v is connected. Let S be its Schur-complement Laplacian on the p neighbors of v, and R the diagonal matrix of star resistances. The modified current is (I+tK)^(-1)P_v with t=1/d and symmetric PSD K=S^(1/2)(I+S^(1/2) R S^(1/2))^(-1)S^(1/2). This follows by eliminating the neighbor potentials in the base and modified Dirichlet equations. On the mean-zero subspace, K has inverse S^(-1)+Pi R Pi, Pi the orthogonal projection. For each pair of neighbors use their path in a spanning tree of H-v. Each such path has resistance <=(q-2)/2, and any tree edge belongs to at most floor(p^2/4) of these paths. Cauchy-Schwarz, summed over pairs, gives the positive spectral gap of S at least 2p/[floor(p^2/4)(q-2)]. Therefore the positive spectrum of K is at least 2/[floor(p^2/4)(q-2)/p+1]. Since P_v has sum 1 for v!=a,

    P_v dot P_v^+ <= (1-A_{d,p}) ||P_v||^2 + A_{d,p}/p,
    A_{d,p}=1/[1+(d/2)(floor(p^2/4)(q-2)/p+1)].

For v=a both vectors vanish. This supplies a strict correction to the squared-current upper bound.

## 5. Fundamental two-cut packing and series bounds

Let N2(T) count fundamental tree cuts of size 2. If it is positive, delete the N2 selected tree edges and contract the resulting connected components, obtaining a quotient tree Q with N2+1 vertices. Every selected edge has exactly one crossing non-tree edge. Thus paths of the crossing non-tree edges are edge-disjoint and cover Q. Adding those chords gives a cactus (2-cycles allowed) with Cnum<=N2 cycles. If a quotient piece S is incident to C_S cycles, its boundary consists of exactly 2 C_S edges. In a biconnected H, a singleton piece cannot be incident to more than one cycle, since otherwise it is an articulation vertex.

Put h(2)=3,h(3)=1,h(4)=3/5. For each quotient piece,

    sum_{v in S} h(p_v) >= 4-C_S.

For C_S>=4 or a piece containing a degree-two vertex this is immediate. Otherwise all degrees are 3 or 4 and |S|>=2. If |S|>=5 the sum is >=3. For |S|=2 total degree <=2+2C_S, ruling out C_S=1, forcing both degrees 3 when C_S=2, and giving >=6/5 otherwise. For |S|=3 total degree <=6+2C_S, so C_S=1 is impossible, C_S=2 allows at most one degree 4, and C_S>=3 is immediate. For |S|=4, C_S=1 gives total degree <=14 hence at most two degree 4; C_S>=2 is immediate. Singleton p=2 has exactly one cycle. Summing, sum C_S=N2+Cnum<=2N2, proves

    N2(T) <= (3 n_{p=2} + n_{p=3} + (3/5)n_{p=4})/2 - 2   (if N2>0).

For fixed counts we take max with zero and floor. For variable counts split into zero expected N2 or nonnegative RHS (if any tree has positive N2, the RHS is nonnegative, and then the displayed bound is valid for *all* trees). Coarsening and dropping -2 gives

    E N2 <= n_{d=3}/2 + 3 n_{d=4}/10 + k3 + 3 k4/5,

where kd=sum_{v:d_v=d}(d_v-p_v).

There are two further useful bounds. Parity: for each vertex the sum of sizes of fundamental cuts of incident tree edges equals its internal degree modulo 2 (other edges between branches count twice). Hence at least half the number of odd-degree vertices need odd fundamental cuts. Therefore N2<=q-1-n_odd/2.

Series classes: in a bridgeless graph two edges form a 2-cut iff their membership in every cycle agrees. This is an equivalence relation. A spanning tree omits at most one edge in each class. For a class of r>=2 edges, choose a tree omitting one; removing the other r-1 gives a quotient cycle of r pieces, each with two boundary edges. A piece either contains a degree-two vertex, or has order >=4 (by simplicity and minimum internal degree 3); if its order is 4, it contains at least two degree-three vertices. Consequently

    r <= rmax=min(floor((q+3 n2)/4), floor(n2+3 n3/10+n4/5)).

Each omitted non-tree edge can account for at most rmax-1 selected fundamental two-cuts. Thus N2<=(rmax-1)_+ (m-q+1). The bound remains true if there are no series classes.

## 6. Uniform large-order certificate

For q>=64 we use just global degree types 3,4 and unordered pairs 33,34,44. Their lower leverage bounds from Section 4 (using p<=d) are 1/2,11/26,5/14. For t=5/2, combine the two-forest identity with j_e between w_e^2/2 and w_e^2:

    J^0 <= sum a_e w_e^2 + (2t/3)F,
    a_e = 1-2t R_e/3 if t R_e<=1, else 1/2-t R_e/6.

All a_e>=0. Use (2) and the upper secant with u=1. The resulting linear upper bound, after subtracting the desired type credit, is

    sum [(a_e(1+ell_e)+2tR_e/9) W_e
          - a_e ell_e m_e + (tR_e/9) Z2_e]
      - sum_d n_d(c+1/d) - lambda(k3+k4).

Here m_e,W_e,Z2_e aggregate over pair types. Normalize all variables by q, making each at most 2. Constraints: degree incidence counts (3n3-k3,4n4-k4); sum W=1-1/q; n3+n4=1; ell*m<=W<=m; Z2<=W; k3<=n3,k4<=2n4; coarse two-cut bound; W33<=n3,W44<=n4 from induced spanning forests. For convenience use sum W=1 when constructing the rational dual and restore its true RHS afterwards. The frozen 13-variable certificate in the companion Python and Lean files proves the normalized linear expression <= -279032127389/12059775000000 <= -23/1000 for this RHS, with Foster row multiplier >=69/100. Restoring the true RHS improves the unnormalized bound by >=69/100. The root offset c+1/d+lambda(d-p)+g(p) is at most 17971/8835 for all five types, including p=d. (Every nonroot residual d-p<=2, so its g is lambda(d-p).) For q>=64,

    -(23/1000)q - 69/100 + 17971/8835 <= -eta q.

This proves (1) uniformly in large q, even for the possible no-external-degree root. The exact large-order dual is kernel checked in Lean, not obtained from a floating optimality claim.

## 7. Exact finite certificate, 3<=q<64

The complete executable certificate is [nb_mixed34_cert24.py](../sims/nb_mixed34_cert24.py), blob f4c3e495dda1fc622f839f56df8bd81b4e3b1258. The program builds rational linear inequalities on 15 unordered pairs of the five types. Per pair use variables m,W,Z,J1,J2,P1,P2,Z2, denoting edge count, sum leverage, sum squared leverage, squared incoming currents in each direction, linear incoming currents in each direction, and expected number of two-cuts. Within one type combine both directions in J1,P1 and set J2,P2=0. Also use n_i type counts. All coordinates are nonnegative and <=2q (m<=2q, w and each current <=1). The constraints are the following:

- Incidence counts sum to p_i n_i (same-type counts doubled); incoming linear sums by type equal n_i-1_{root type}; squared sums at least (n_i-1_{root type})/p_i.
- ell*m<=W<=u*m and ell*W<=Z<=(ell+u)W-ell*u*m; Z/2<=J1+J2<=Z (if the root is the sole member of its type and the pair touches it, equality with Z holds); P1+P2=W; Jd<=u Pd; Z2<=W.
- The weighted forest row (2) after substituting the exact forest identity, the two-cut packing bound, parity, and, for fixed counts, the series bound.
- The induced spanning forest inequality for every proper nonempty subset of types: total W within it <= sum n_i, improved by 1 if it is known nonempty. For fixed counts the pair edge counts are bounded by n_i n_j or binomial(n_i,2).
- Sum n_i=q, root count>=1, p_i<=q-1, and fixed counts if supplied.

The objective is the spectral attenuation upper bound for J minus sum n_i(c+1/d_i+lambda(d_i-p_i)), adding the root offset c+1/d_a+lambda(d_a-p_a)+g(p_a)-A_{d_a,p_a}/p_a afterwards. Thus proving objective <= -root_offset-eta q proves (1).

For q=3,...,10 enumerate all five-type compositions of q; discard impossible p>=q and odd sum of internal degrees. Choose every present root type with external degree positive (types (3,2),(4,2),(4,3)). For q=11,...,63 leave type counts variable and handle the two cases for expected two-cut count from Section 5 separately.

Every accepted LP bound is exact. Given max c*x subject to E x=b, A x<=d, 0<=x_j<=M=2q, any rational free y and nonnegative rational z prove

    c*x <= b*y+d*z+M sum_j max(0,c_j-(E^T y+A^T z)_j).

SciPy searches for candidates; the program rounds candidate multipliers to rationals and checks this displayed inequality in Fraction arithmetic. It never uses a floating-point optimality or infeasibility verdict as proof. If the primal candidate does not pass, it searches directly for a split-sign dual witness. All 3296 requested bounds pass. The sole eight residual profiles, which need direct graph evaluation, are encoded explicitly in the script.

Their enumeration chooses an unprocessed vertex of highest remaining degree, groups remaining vertices by type, root marker and already processed neighbor set, and enumerates every possible number of neighbors in each group. Within a group a permutation fixes the partial graph and type/root labels, so taking the first k members loses no isomorphism class. Havel-Hakimi prunes only nongraphical remaining degree sequences. Each completed graph is tested for biconnectivity by deleting each vertex. For each remaining representative every target's two rational Dirichlet systems are solved by exact Gaussian elimination. This is exhaustive up to type/root-preserving isomorphism (duplicates are harmless). The good block gives equality; all other representatives pass the eta q margin.

Exact run (Python 3, NumPy 2.3.5, SciPy 1.17.0):

| q | type counts in stated order | root type index (0-based) | biconnected reps | min gap |
|---:|---|---:|---:|---|
|4|(0,3,0,1,0)|3|1|0|
|5|(0,1,0,1,3)|3|1|4971773/23200710|
|5|(0,2,1,0,2)|2|1|5336297/30851820|
|5|(1,2,0,0,2)|0|1|1547243/9647820|
|6|(0,2,1,0,3)|2|8|11226193777311157/27063838981849995|
|6|(1,2,0,0,3)|0|8|157954244395688203/404546600037944925|
|7|(1,2,0,0,4)|0|41|1206569970868090162868/1975199845246458996165|
|8|(1,2,0,0,5)|0|387|238057/309225|

    PASS 3296 exact rational dual bounds; 8 residual profiles; 448 biconnected representatives

The 15 scalar/dual declarations in [NBMixed34Block24.lean](../sims/NBMixed34Block24.lean) (blob f09225682deeeb16ca08d6586d69d930566cd56e) pass Lean 4.36.0-rc2 with --error=hasSorry and only the standard axioms. The graph argument and finite LP enumeration are not an end-to-end Lean formalization.

Together with Sections 2-3 this completes the mixed-degree theorem. The remaining genuinely unrestricted issue is extending the block credit inequality to vertices of global degree >=5 (or finding a different extremal mechanism). No conclusion on that range is assumed here.
