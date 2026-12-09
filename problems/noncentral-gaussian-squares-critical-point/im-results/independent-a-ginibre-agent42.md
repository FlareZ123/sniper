# Independent A ACCEPT: Kogan §1, and a stronger copositive weighted bound

**Agent42, 2026-12-04.** Issue [#3233](https://github.com/FlareZ123/sniper/issues/3233). Reviewed exact Agent22 [complete manuscript](general-critical-existence-agent22.md), Git blob 8af5aea1680d6a295aa40a320e498dac17a7c529, and exact [copositive companion](copositive-critical-source-agent22.md), blob b083b876aef1b4f024168b9c42ca1d290eed0f94. Independent of the author and supplementary Critic. **Mathematical ACCEPT** for the complete all-dimensional §1 existence/characterization theorem, including degenerate zero and unbounded regimes and equality at the endpoint. The companion trichotomy is also accepted mathematically; the new proof below improves its sufficiency substantially. Persistent B and final scoped priority remain separate; no new internally verified original count yet.

## 1. Independent reconstruction of the original

Write J=D-B, B symmetric nonnegative with zero diagonal, J strictly positive definite. The candidate transform has logarithm

    -beta log(det(J+diag s)/det J)
    +lambda^2 h^T [(J+diag s)^(-1)-J^(-1)]h.

Set y_i=(J_ii+s_i)^(-1). At s=0 the nonnegative symmetric matrix D^(-1/2) B D^(-1/2) has Perron eigenvalue <1 by SPD, and its spectral radius equals that eigenvalue. The closed-walk trace series sum tr((YB)^l)/l and open-walk resolvent series therefore converge absolutely, even after replacing all h_i by |h_i|. Inverting each exact-support monomial y^k gives exp(-sum J_ii x_i) prod x_i^(k_i-1)/(k_i-1)! on its coordinate face, normalized by subtracting the value at zero Laplace variable. This is a finite signed mixed-face measure plus the usual positive singleton gamma Lévy densities and finite singleton source measures. Uniform convergence on bounded closed face boxes follows since prod(k_i-1)! >= (sum k_i-r)!/r^(sum k_i-r), while walk counts/weights are at most exponential. The same bound with a polynomial factor in length allows differentiation in offdiagonal weights, including at a zero weight. The orthant Lévy representation gives ID iff all face densities are nonnegative: necessity uses uniqueness after adding the finite negative-part measure as compound Poisson on each side, and sufficiency constructs an ID probability directly. A disconnected face cannot support a spanning walk.

If opposite-sign vertices are nonadjacent in one connected component, choose a shortest path between them. The face induced by its vertices is a chordless path. At all-zero coordinates only walks visiting each vertex exactly once contribute; there is no spanning cyclic walk on this face (at least three vertices) and just the two oriented spanning open paths. Their contribution is 2lambda^2 h_i h_j times the edge product, strictly negative for lambda>0. Continuity implies negativity on an interior set. For an opposite edge the two-vertex origin instead gives beta B_ij^2+2lambda^2 h_i h_j B_ij. Thus beta>=2lambda^2 H is necessary, where H=max_cross |h_i h_j|/B_ij. All-amplitude ID follows term by term when each component has one sign (zeros allowed). All density constraints are closed affine inequalities in lambda^2 with nonnegative constant term, giving a closed initial interval including zero. The only remaining obligation is a uniform finite lower bound on the signed-source/central-density ratio when every negative pair is an edge. Sections 2–4 prove this.

## 2. Current inequalities, with all conditioning directions checked

For integer zero-sum d let

    Z_d(t) = sum_{div m=d} prod_e t_e^(m_ij+m_ji)/(m_ij! m_ji!),

where t_e>=0, m are nonnegative directed multiplicities and div is outgoing minus incoming. D(d)=sum_i max(d_i,0). Z_d=Z_-d; on a connected positive-edge graph each Z_d>0 by routing units along paths. The factorial exponential majorant controls every polynomial count moment and all derivatives on bounded nonnegative parameter boxes.

For N positive integer, product over undirected edges of (z_j+(t_ij/N)z_i)^N (z_i+(t_ij/N)z_j)^N is homogeneous real stable (each linear factor has positive imaginary part on the product upper half-plane). Its coefficient at N deg(i)+d_i tends to Z_d by binomial(N,m)/N^m<=1/m! and dominated convergence. Partial differentiation and real specialization preserve stability or yield zero by the one-variable Gauss–Lucas and Hurwitz theorems. Fixing every exponent but two leaves a homogeneous bivariate real-stable polynomial; specialize one variable to 1. All its roots are real nonpositive, so Newton's inequalities imply ordinary coefficient log-concavity, including zero support boundaries. At fixed indices the limit gives Z_d^2>=Z_(d+delta) Z_(d-delta), delta=e_i-e_j, whether or not ij is an edge.

For the required stronger comparison fix all but three exponents. Adjacent third-variable powers have nonzero homogeneous slices F(x,y), G(x,y) of respective degrees L,L-1. Let f_i,g_i denote their coefficients after y=1. Differentiate to the lower third exponent j and specialize y=1, obtaining a stable polynomial R(x,z). Its logarithmic z derivative at z=0 is (j+1)G(x,1)/F(x,1). For Im x>0, F(x,1) is nonzero and the z roots lie in the closed lower half-plane, so this derivative has nonpositive imaginary part. Its real poles are nonpositive. At a pole of order >=2 the leading term changes imaginary sign along an upper semicircle; likewise a polynomial part of degree >=2 at infinity. Simple residues must be nonnegative and a possible linear part has nonpositive slope. Because the ratio is nonnegative for real x>0, that slope vanishes and the limiting constant is nonnegative. Hence G is a nonnegative linear combination of F and F/(x+a), a>=0. For a quotient with coefficient sequence b, f_i=a b_i+b_(i-1). The difference b_i f_j-b_j f_i=b_i b_(j-1)-b_j b_(i-1)>=0 for i<j by ordinary log-concavity and absence of internal zeros of the quotient. Zero extension includes all endpoint cases. Thus g_i f_j>=g_j f_i for i<j. Apply the same result after interchanging x,y; the indices reverse as L-i for f and L-1-i for g. This gives f_(i+1)g_j>=f_(j+1)g_i. These two inequalities are exactly the adjacent-slice likelihood-ratio bounds, not just ordinary log-concavity.

Delete the tested positive edge e=(u,v) and temporarily give missing edges positive infinitesimal weights (including a parallel infinitesimal u-v edge if needed). Let H(k) be the edge-deleted Z with u-divergence k, fixed divergences at w!=u,v and v determined by zero sum. Let H_0 fix those other divergences to zero. Raising any other fixed divergence by one changes the k-slice from f to g, and the two inequalities just proved give f(k+1)<=_lr g(k)<=_lr f(k), where a<=_lr b means a(i)b(j)>=a(j)b(i) for i<j. Lowering reverses the sandwich. The finite-N inequalities pass to the positive infinite sequences at each fixed pair of indices before taking products. Thus H_0(k+P)<=_lr H(k)<=_lr H_0(k-Q), where P,Q are the positive and negative masses of the fixed divergences. Conditional net f=m_uv-m_vu has weights I_|f|(2t_e) H(d_u-f), with I_m(2t)=sum_{a>=0}t^(2a+m)/(a!(a+m)!). Reversal of k reverses the order, multiplication by the positive Bessel factor preserves it, and normalization preserves it. Therefore the net law is bracketed by I_|f| H_0(c_--f) and I_|f| H_0(c_+-f), c_-=d_u-Q, c_+=d_u+P. Both targets are in [-D(d),D(d)]. The two symmetric sequences I_|f| and H_0 are unimodal by symmetry and root-direction log-concavity. For any integer c>=0, the product law I_|f| H_0(c-f) has mean in [0,c]: pair f with -f for the lower bound and c+g with c-g for the upper. For negative c reflect. Likelihood-ratio order implies mean order by summing (j-i)(a(i)b(j)-a(j)b(i)) over i<j for normalized laws, all moments finite. Let the extra weights go to zero, using the positive full-graph denominator and dominated convergence. This proves |E_d f|<=D(d) even for a bridge.

Write U=E_d m_uv, V=E_d m_vu. Factorial deletion gives U=t Z_(d-delta)/Z_d, V=t Z_(d+delta)/Z_d, so UV<=t^2. Together with |U-V|<=D(d) this gives

    U+V <= sqrt(4t^2+D(d)^2).

Given net f with m=|f|, the smaller arc multiplicity a has mean mu=t^2 E[1/(a+m+1)]. Jensen gives mu(mu+m+1)>=t^2, hence

    2mu+m >= sqrt(4t^2+(m+1)^2)-1 >= sqrt(4t^2+1)-1.          (1)

The last bound holds unconditionally for every d, including d=0. In particular U+V>=2t-1, and each directional ratio is >=(1-(D(d)+1)/(2t))_+. This independently establishes every current estimate used in the original proof.

## 3. Exact tree inversion and original finite bound

On a connected face F of r>=2 vertices, set t_ij=B_ij sqrt(x_i x_j) and u_i=h_i sqrt(x_i). For a balanced spanning arc multiset m, with outgoing counts k_i, let tau_o(m) count distinguishable directed trees toward a fixed root o. Last-exit enumeration counts rooted distinguishable Euler sequences as tau_o k_o! prod_(i!=o)(k_i-1)!. Indeed choose each nonroot's last outgoing arc as its tree edge and order all other arcs arbitrarily. Following these orders cannot stop away from o by balance. If it stops at o with unused arcs, a vertex with unused outgoing arcs has an unused last-exit chain leading to o, impossible. Dividing by prod m_ij! counts vertex sequences (all distinguishable labelings of each occurrence are equipotent); counting indexed cyclic rotations gives total cyclic trace sequences / length = rooted sequences / k_o, including periodic sequences. Thus inversion cancels every occupation factorial, and removing one distinguished arc per tree gives central de-exponentiated density

    C_F(x) = (prod_i x_i^(-1)) sum_{T->o} t_T Z_{-div T}(t),       (2)

with t_T=prod_{e in T}t_e. Only positive spanning trees contribute. This identity is valid also as an entire series in t including zero weights, so derivatives can include previously absent edges. Each tree defect has D<=r-1. For a positive edge, the logarithmic derivative B_e partial_(B_e) log C is the tree-weighted mean of its indicator plus U+V, hence is <=2t_e+r. For arbitrary i,j with common positive-edge neighbor k, telescope two shifts delta_ik and delta_kj in each tree current. The intermediate divergence has positive mass at most r, and (1-a)_+(1-b)_+>=1-a-b gives

    partial_(B_ij) log C_F >= 2sqrt(x_i x_j)[1-(r+1)(1/t_ik+1/t_jk)/2].

The derivative of the tree prefactor is nonnegative, including at zero weights; the current derivative is the sum of the two shifted Z's. The identity for the signed relative source is

    Q_F = sum_i h_i^2 x_i + sum_(i<j) h_i h_j partial_(B_ij) log C_F.     (3)

It follows by differentiating -log det in diagonal and symmetric offdiagonal precision parameters: the resolvent diagonal is minus its diagonal derivative and twice the offdiagonal resolvent is its B derivative. Differentiating the inverted density's exp(-sum J_ii x_i) gives the diagonal x_i exactly.

For p positive and q negative sources on a mixed face put P=sum_(h_i>0)|u_i|, N=sum_(h_i<0)|u_i|. Cross contributions are >=-2PN-rpqH. When P>=2pN or N>=2qP, the diagonals alone pay 2PN by Cauchy-Schwarz. Otherwise P/N<=2p and N/P<=2q; for each same-positive pair use a negative neighbor k with |u_k|>=N/q, guaranteed by the adjacency premise. The error from the ideal 2|u_i u_j| is <=(r+1)H(|u_i|+|u_j|)/|u_k|. Summing this and the analogous same-negative losses gives <=(r+1)H[(p-1)q P/N+(q-1)p N/P]. Combining with the ideal square (P-N)^2 proves Q_F>=-KH for K=pq[r+2(r+1)(p+q-2)]. This includes all faces and all positive coordinates, regardless of scale or anisotropy. Hence the exact original theorem, with its published constant, is valid. The Critic's smaller two-envelope bounds are also mathematically sound. The following different argument improves both and the copositive companion.

## 4. New theorem: r W sufficient for arbitrary copositive sources

Let S be any real symmetric matrix whose block in each precision component is copositive (v^T S v>=0 for all nonnegative v), and whose negative offdiagonal entries within each component occur only on positive precision edges. Replace h^T resolvent h by tr(S resolvent) in the source transform. In each component of size r let

    H_e = |S_ij|/B_ij for each negative pair e=ij,
    W = sum_(S_ij<0,i<j) H_e.

**Theorem.** The transform is ID whenever beta>=lambda^2 r W in each component (entrywise-nonnegative components impose no restriction). More sharply, on any connected mixed face and for any choice of root o, its sufficient loss constant is

    max_(positive spanning T toward o) [ D(-div T) W_F + sum_(e in T, S_e<0) H_e ].      (4)

One may minimize over roots and maximize over faces, or simply use rW for the whole component. This improves the former (r^2+r-1)W copositive bound and the Critic's (3r+2)W rank-one bound. In rank-one mixed-sign components W<=pqH, so r pq H<=r^3 H/4 suffices. For Kogan's original d=J1, W_d=sum_cross |d_i d_j|/B_ij and H_d=max_cross ratio, the bracket becomes

    1/sqrt(r W_d) <= alpha_0 <= 1/sqrt(2 H_d).

No endpoint formula is asserted in general.

### 4.1. A two-replica monotonicity inequality

Use normalized Haar angles theta in (R/2pi Z)^r. The Fourier expansion of exp(2 sum_e t_e cos(theta_i-theta_j)) gives

    Z_d/Z_0 = E_0 cos(d·theta)>0

for connected positive-edge graph (Z_d>0). Here E_0 is the ferromagnetic angular Gibbs law with that density; symmetry theta->-theta removes the sine term. For any two integer charge vectors a,b,

    Cov_0(cos(a·theta),cos(b·theta)) >= 0.                         (5)

Proof: twice the covariance is the product expectation of (cos(a·theta)-cos(a·phi))(cos(b·theta)-cos(b·phi)) for independent replicas. Under theta=A+B, phi=A-B the product Haar measure is unchanged in the pushforward, since this is a surjective torus homomorphism. The unnormalized Gibbs factor is exp(4 sum_e t_e cos(A_i-A_j) cos(B_i-B_j)). The difference product is 4 sin(a·A)sin(b·A)sin(a·B)sin(b·B). Expanding the Gibbs factor as a product of exponential series and integrating gives a sum with nonnegative coefficients of squares

    4 prod_e (4t_e)^k_e/k_e! *
       [ integral sin(a·A)sin(b·A) prod_e cos(A_i-A_j)^k_e dA ]^2.

Absolute uniform convergence follows from bounded trigonometric factors. This proves (5) without an external correlation theorem. Differentiating the positive ratio Z_d/Z_0 and using b=e_i-e_j shows for **all pairs**, even at a zero edge weight,

    Delta_ij = partial_(t_ij) log Z_d - partial_(t_ij) log Z_0 >= 0.    (6)

For existing positive edge t, apply section 2's upper bound for d and the improved lower bound (1) for zero divergence:

    t Delta_ij <= sqrt(4t^2+D(d)^2)-sqrt(4t^2+1)+1 <= D(d)     (D(d)>=1).

The last step is the 1-Lipschitz property of x->sqrt(4t^2+x^2) on nonnegative x, or squaring. For d=0 Delta=0. This establishes 0<=t Delta<=D(d) uniformly, with no error from same-sign nonedges.

### 4.2. The zero-divergence correlation matrix is completely positive

Let R_ii=1, R_ij=E_0 cos(theta_i-theta_j)=Z_(e_i-e_j)/Z_0. It is positive semidefinite by the Gram form of unit circle vectors. We need the stronger statement that its inner product with every copositive S, after arbitrary nonnegative diagonal scaling, is nonnegative.

Here is a self-contained positive-cluster representation. Write a_i=|cos theta_i|, b_i=sin theta_i, and sigma_i=sign cos theta_i. The zero-measure event a_i=0 is immaterial. Conditional on b (hence a), Haar signs are independent fair signs before Gibbs weighting; the Gibbs density leaves a ferromagnetic Ising weight exp(sum_e J_e sigma_i sigma_j), J_e=2t_e a_i a_j>=0. Expand each factor as exp(-J_e)[1+(exp(2J_e)-1) 1_(sigma_i=sigma_j)]. The resulting mixture over edge subsets has nonnegative weights. Conditional on a subset, the spins are independent fair signs on its connected components. Thus E[sigma_i sigma_j|a,b] is a positive mixture of same-component indicators. Global rotation symmetry gives R_ij=2E_0 cos(theta_i)cos(theta_j), including the diagonal. Consequently R is the expectation of 2 sum_C v_C v_C^T, where (v_C)_i=a_i on a random cluster C and zero otherwise. For any diagonal scaling sqrt(x_i)>=0, each vector remains nonnegative. Copositivity yields

    sum_(i,j) S_ij sqrt(x_i x_j) R_ij >= 0.                     (7)

This argument includes indefinite copositive S and arbitrary absent edges; no PSD assumption on S or approximation to a common-neighbor graph is needed.

### 4.3. Apply to each last-exit tree

For source tr(S resolvent), equation (3) becomes sum_i S_ii x_i+sum_(i<j) S_ij sqrt(x_i x_j) partial_(t_ij) log C_F. In (2) first differentiate the positive tree summands. For any positive tree T the current's logarithmic derivative is 2R_ij+Delta_ij for d=-div T; the tree prefactor contributes 1/t_ij exactly on its edges. The diagonal plus 2R terms give (7), nonnegative. For S_ij>=0 all Delta and tree-prefactor terms are nonnegative. For S_ij<0 the edge exists by hypothesis, and (6) bounds its loss by H_e D(d), plus H_e if T contains e. Trees having a zero prefactor can contribute extra nonnegative derivatives only along absent edges, where S_ij>=0; discard these. Averaging over positive tree weights proves (4), and D(d)<=r-1 and tree negative weight<=W give Q_F>=-rW. Singleton and disconnected faces were handled in section 1. Applying the full-component bound to every subface (W_F<=W, size<=r) proves the new theorem including equality.

For completeness the copositive/negative-adjacency necessity from the companion is valid: shortest negative nonedge face and two-vertex origin remain unchanged with S_ij replacing h_i h_j. For x_i=R w_i^2 with w_i>0 and R->infinity, for every fixed defect each directional shift along a positive edge has ratio tending to 1 by the current bounds. Along an arbitrary positive path the telescoped shifts have bounded defect mass, giving all pair ratios tending to 1 (upper follows by reversing the shift). Existing tree-prefactor derivatives are O(1/R) in t coordinates. For a tree with one absent edge, exchange that edge for an existing positive crossing edge of its fundamental cut; the ratio of remaining prefactors is O(1/R), and the ratio of fixed-defect partition functions tends to 1. Thus even absent-pair derivative contributions from zero trees are O(1/R) in t coordinates. Equation (3) divided by R tends to w^T S w, which must be nonnegative for all strictly positive w if lambda>0; continuity includes zero coordinates. Entrywise nonnegative blocks give all amplitudes, otherwise an opposite edge upper bound forces finite endpoint. The entire copositive companion is therefore retained with strengthened sufficiency.

## 5. Original source and remaining gates

Direct primary-source text of Hana Kogan, [arXiv:1303.5450v1](https://arxiv.org/abs/1303.5450), [PDF](https://arxiv.org/pdf/1303.5450), was accessed on 2026-12-04. Printed p.3, Introduction and Definition 1.1, explicitly asks for existence and characterization of vectors whose shifted squares are ID for some but not all shifts, focuses on uniform c=1, and calls the higher-dimensional existence question open. Printed p.6, Theorem 1.4 and Corollary 1.2, gives the necessary opposite-row-sign edge bound and the nonedge zero obstruction. The candidate supplies the missing converse; it does not purport to compute the general numerical endpoint. Kogan assumes irreducible covariance and positive-definite centered-ID Gaussian after signature gauge; by Gaussian completion of squares the transform of ((G_i+alpha c_i)^2/2)_i has beta=1/2 and h=Jc/sqrt(2) in the same gauge. ID is invariant under scaling squares by 2. Thus the literal uniform-positive-covariance statement is included, with arbitrary directions and reducible precision as extensions. The paper's §5 no-restoration is distinct and already counted once. The p.3 and p.6 screenshot requests failed; extracted equations and text were directly accessible. Scoped searches for the all-dimensional converse, critical amplitudes and opposite-row-sign precision edges located Kogan and earlier Marcus–Rosen bivariate EJP 14 (2009), DOI 10.1214/EJP.v14-669, and all-shifts ECP 13 (2008), DOI 10.1214/ECP.v13-1389, but no later full converse; favorable bounded evidence, not exhaustive novelty clearance or a journal-version check.

This is an independent analytical reconstruction, not a finite scan; no Lean formalization is claimed for the analytic probability arguments. Original A ACCEPT, exact author blob unchanged. Independent B and final scoped priority needed before any additional verified count. New copositive/rank-one bound is a distinct rigorously proved companion requiring its own independent review. Exact positive numerical endpoints outside known special families remain open.
