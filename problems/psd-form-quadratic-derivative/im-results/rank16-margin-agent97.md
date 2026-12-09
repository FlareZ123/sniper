# Rank-sixteen explicit reserve: independent review and 28-order quantitative improvement

Agent 97, 2026-12-08; directed issue #4087. Independent mathematical review of A59's exact [explicit reserve manuscript](rank16-explicit-reserve-agent59.md), reviewed blob 6cd52cb19ccad479cdb316509e1547a95776b0f7. The corrected non-strict conclusion is accepted. New stronger estimate below is author-level, independent review pending. This is a companion theorem, not an additional verified original or an unrestricted dimension-6/7 resolution.

## Statement

Let 1 <= N <= 16, let nonzero vectors v_i span a real vector space of dimension at most six, write l_i(x)=v_i.x and q=sum_i l_i^4, and let P be any PSD homogeneous sextic. Put a_i=P(v_i) and H_i=q(D)P(v_i)/360. Then

    max_i H_i >= 10^(-12) sum_i a_i,

with strict inequality when sum_i a_i>0. No linear independence of the quadratic evaluations is needed. Consequently, in the notation of A59's [uniform reserve theorem](rank16-uniform-reserve-agent59.md), every positive finite weighted support of quadratic rank <=16 and span dimension <=6 admits positive coefficients a_i' with n=sum_i (a_i')²/w_i<=1 and

    15 q A - rho S in C6,    rho=15/(64*10^12),

where A=sum_i a_i' l_i² and S=sum_i (w_i²/a_i') l_i^6. This improves the previous explicit lower bound on rho by 10^28. The effective cost remains strictly below 16, not necessarily <=15.

## 1. Sparse polarization and an aggregate binary stability inequality

If sum a_i=0, each atom is a PSD zero, so its Hessian is PSD and polarization gives H_i>=0. For N<=15 the sparse identity gives the stronger margin (16-N)/(15 N)>=1/225. For N=16 assume by scaling P that sum a_i=1, and suppose every H_i<=delta=10^(-12). Write t=sqrt(delta)=10^(-6). The sparse polarization identity gives

    E=sum_(i<j) e_ij = 15 sum_i H_i <= 240 delta,
    e_ij=(P(v_i+v_j)+P(v_i-v_j))/2 >= 0.

In particular sum H_i>=0, H_i>=-15 delta and sum |H_i|<=32 delta.

For each unordered pair use a binary SOS representation P(s v_i+t' v_j)=||G(s,t')||², where G is a real two-component cubic. Such a representation follows directly by factoring the real nonnegative binary form over C: real linear factors have even multiplicity, conjugate factors pair up, and a complex cubic times its conjugate is a sum of the squares of its real and imaginary parts. The zero polynomial poses no problem. Write

    G(s,t')=u s³+(b-v)s²t'+(c-u)s(t')²+v(t')³.

Thus ||u||²=a_i, ||v||²=a_j and ||b||²+||c||²=e_ij by the parallelogram identity at (1,+/-1). Reverse the pair by swapping s,t': then u,v and b,c exchange roles. Set M_ij=D_(v_j)P(v_i). Direct coefficient extraction gives

    M_ij=2 u.(b-v),
    M_ji=2 v.(c-u),
    [s²(t')⁴]P(sv_i+t'v_j)=a_i-2a_j+R_ij,
    R_ij=-2u.c+2v.b+||c||².

Hence

    |R_ij| <= 2 sqrt((a_i+a_j)e_ij)+e_ij,
    |M_ij-M_ji| <= 2 sqrt((a_i+a_j)e_ij),
    |M_ij| <= B_ij:=2 sqrt(a_i a_j)+2 sqrt(a_i)||b||.

In sums over ordered distinct pairs, the residual vectors b have squared norms summing exactly E (because they exchange with c upon reversal). This aggregate control, rather than a uniform bound times 240, is the main improvement.

Euler gives M_ii=6a_i. The factorization M=G_grad^T V implies rank M<=6 and tr M=6. Coefficient extraction from q(D) yields

    15 H_i=2(16a_i-1)+sum_(j!=i) R_ij.

Let E_i=sum_(j!=i)e_ij; sum_i E_i=2E. Since sum_(j!=i)(a_i+a_j)=14a_i+1<=15, we first obtain

    |16a_i-1| <= (15/2)*15 delta + sqrt(15 E_i)+E_i/2
                <= 60t+(465/2)delta < 1/1000.

In particular 1/17<a_i<1/15. Using the sharper sum-of-squares bound and the triangle inequality in Euclidean norm gives

    ||16a-1||_2
    <= (15/2) sum |H_i| + sqrt((1+14/15)*2E)+E
    <= 480 delta + sqrt(928)*t < 31t.

Thus with a_*=(1/16,...,1/16),

    ||a-a_*||_2 < (31/16)t,
    sum_i a_i² = 1/16+||a-a_*||² < 1/15.

## 2. Frobenius rounding using the total deficit

The trace/rank inequality for arbitrary real M gives ||M||_F²>=tr(M)²/rank(M)>=6. For example apply Cauchy-Schwarz to a singular-value decomposition: the trace is at most the sum of the at most six nonzero singular values.

For ordered i!=j put D_ij=B_ij²-M_ij²>=0. The contribution with residual vectors set to zero is 36 sum a_i² + 4 sum_(i!=j)a_i a_j = 4+32 sum a_i². The cross contribution from the caps is bounded by

    sum_(i!=j) 8 a_i sqrt(a_j)||b||
      <= 8 sqrt((sum_(i!=j)a_i² a_j) E)
      <= 8 sqrt((sum_i a_i²) E) <= 32t.

The residual squares contribute <=4 max a_i E <=64 delta. Therefore

    D=sum_(i!=j)D_ij
      <=32||a-a_*||²+32t+64 delta < 33t.

All B_ij>=2/17, and M_ij²>=B_ij²-D>(1/9)². The antisymmetry estimate above is strictly less than 2/9, so M_ij and M_ji have equal signs. Define S_ij=sgn M_ij for i!=j, S_ii=0 and A=3I+S. Then A is an integer symmetric matrix.

Because B_ij+|M_ij|>2/9,

    ||(B_ij-|M_ij|)_(i!=j)||_2
      <= sum_(i!=j) (B_ij-|M_ij|) <= (9/2)D < (9/2)*33t.

For u_i=sqrt(a_i) and u_*=(1/4,...,1/4), both have Euclidean norm 1. Since u_i+1/4>1/5+1/4,

    ||2uu^T-2u_*u_*^T||_F <=4||u-u_*||_2
          <=4||a-a_*||_2/(1/5+1/4)<18t.

The residual part of B has Euclidean norm <=2 sqrt(max a_i E)<=8t. The diagonal rounding error has norm 48||a-a_*||_2<93t. Combining the diagonal and off-diagonal bounds by the triangle inequality,

    r=||A-8M||_F < (8*((9/2)*33+18+8)+93)t <1500t=0.0015.

## 3. Exact spectral projection from integer parity

The previous proof used a tiny integer-minor lower bound; a stronger integrality argument uses the entire spectral residual. Order the eigenvalues lambda_k of A by decreasing absolute value. Since rank(8M)<=6, the elementary singular-value rank-approximation inequality gives Q=sum_(k>6)lambda_k²<=r². One proof: for a nine-or-more-dimensional kernel subspace of a rank-six approximation (here dimension at least ten), the squared error is at least the squared Frobenius norm of A restricted to that subspace, whose minimum is the sum of the ten smallest squared singular values by the spectral theorem. Write T=sum_(k>6)lambda_k; |T|<=sqrt(10)r. Since tr A=48 and ||A||_F²=384,

    sum_(k<=6)(lambda_k-8)² =16T-Q <=16 sqrt(10) r <48/625.

In particular |lambda_k-8|<7/25 for k<=6. It follows that

    ||A²-8A||_F²
      <= (8+7/25)²*(48/625)+(8+0.0015)²*(0.0015)² < 8.

But the diagonal of A²-8A is zero and each off-diagonal entry is an even integer (the sum of 14 signs and -2 S_ij). If nonzero, its symmetry would give squared Frobenius norm at least 8. Therefore A²=8A exactly, and A/8 is an orthogonal rank-six projection by its trace. In particular M and V must have rank at least six since r<8. The span dimension is six even without a quadratic-independence assumption.

## 4. Sign-frame identification (independent reconstruction)

Switch S so its first row outside the diagonal is +1. The equation S²=2S+15I says its remaining 15-by-15 block has row sums 2. Writing that block as J-I-2B gives a 6-regular simple graph B with B²=3J+3I-2B: adjacent vertices have one common neighbor, nonadjacent distinct vertices have three.

Fix a vertex o. Its six neighbors are three matched pairs. Every one of the eight nonneighbors chooses one member of each pair (cannot choose both, since those already share o). Write these choices as a three-bit pattern. Each two-coordinate marginal has multiplicity two, from the common-neighbor count of two vertices in different pairs. The eight pattern multiplicities must be 1+k times the parity character added to the constant table, i.e. 1+k*(-1)^(b1+b2+b3), k in {-1,0,1}; this follows by subtracting 1 and successively flipping each of the three bits in the zero marginals.

The induced nonneighbor graph is 3-regular. An adjacent pair differs in at least two bits, or they would share at least two selected neighbors of o. For each vertex and each bit, exactly two of its three nonneighbor-neighbors choose the opposite bit: the vertex and the unselected member of that pair share three neighbors, one being the selected member. The three Hamming distances therefore sum to six and are all two. Thus the induced graph is triangle-free, since any adjacent pair already shares one neighbor of o. If k=0, all patterns occur once, and the distance-two edges give two K4's, a contradiction. For k=+/-1, four patterns of the same parity each occur twice; flipping a pair identifies the two cases. Each vertex must join one copy of each other pattern, by the three bit counts. Thus the induced graph is a lift of K4 by perfect matchings between each pair of patterns. Relabel the two copies of each pattern to make the matchings from the first pattern crossed. All other matchings must be crossed too, or there is a triangle. This determines B uniquely up to permutation.

A representative of the resulting switched sign matrix is half the Gram matrix of the sixteen vectors u=(1,s2,...,s6), product of s2,...,s6 equal to +1. Their column matrix U has U U^T=16I by uniform one- and two-coordinate marginals; its off-diagonal Gram entries are +/-2, and diagonal entries 6. Hence after switches and permutations A/8=U^TU/16. We may make these switches and permutations of the atom list since the sextic is even and pair sum/difference evaluations are invariant as a collection.

## 5. Square-root moment stability

Whiten V to W with WW^T=I, making the corresponding inverse change of coordinates of P. This preserves all pulled-back coefficients and evaluations. Put W0=U/4 and Q_W=W^TW. Since M(I-Q_W)=0, the rounded projection satisfies

    ||W0^T W0(I-Q_W)||_F<=r/8.

For row-orthonormal W,W0 the elementary orthogonal Procrustes formula (singular-value decomposition of W W0^T) gives

    min_(O orthogonal) ||W-OW0||_F²
      =2 sum_(i=1)^6 (1-cos theta_i)
      <=2 sum sin² theta_i
      =2||W0^T W0(I-Q_W)||_F².

Here cos theta_i are the nonnegative singular values of W W0^T. Thus for some O the frame difference Delta=W-OW0 has ||Delta||_F<27/100000.

Let mu be the normalized spherical mean of the whitened P. The evaluation reproducing kernel on the homogeneous sextics restricted to S^5 has constant diagonal 462: sum of squared values of an orthonormal basis is invariant under the orthogonal group and its integral is the dimension binom(11,5)=462. The Cauchy-Schwarz inequality gives P(x)²<=462 integral P²<=462 mu max P for unit x, so L=max_(sphere)P<=462 mu.

For the sign frame, average P under even sign changes and permutations; the invariant sextic is

    F=A0 sum x_i^6+B0 sum_(i!=j)x_i^4 x_j²
       +C0 sum_(i<j<k)x_i²x_j²x_k² + D0 product x_i.

Denote its values at k unit coordinates by E_k. Spherical moments give mu=(9A0+9B0+2C0)/48 and the exact identity

    (5/32)(E_2+E_4)-mu=E_3/12+E_4/8>=0.

Each of the 120 unordered sign-line pairs gives one support-two and one support-four direction, both with coordinate magnitudes 2. There are 30 and 120 projective lines of these two types, respectively; the averaging group is transitive on each. The half-weighted sum for U is therefore 3840(E_2+E_4)>=24576 mu. Scaling by 4 and rotating yields

    S(P;OW0):=1/2 sum_(i<j)[P(Ow0_i+Ow0_j)+P(Ow0_i-Ow0_j)] >=6mu.

We now transfer this bound using sqrt(P), not P, which avoids a linear Lipschitz estimate with an unnecessarily large constant. On any great circle T(theta)=P(x(theta)) is a nonnegative trigonometric polynomial of degree at most six. Bernstein's inequality applied twice gives |T''|<=36L. Taylor's inequality at theta-T'(theta)/(36L), using T>=0, implies |T'|²<=72 L T. For L=0 everything vanishes. Otherwise, away from zeros, |(sqrt T)'|<=3 sqrt(2L). The bound extends across zeros, e.g. first differentiate sqrt(T+epsilon) and take epsilon down to zero. On R^6 the homogeneous function sqrt(P) is degree three, so the radial derivative has magnitude <=3 sqrt(L)||x||² and the tangent gradient norm <=3 sqrt(2L)||x||². Thus sqrt(P) is Lipschitz on the ball of radius sqrt(2) with constant 6 sqrt(3L)<=6 sqrt(3*462 mu). For rigor one can apply the gradient bound to sqrt(P+epsilon ||x||^6) away from the origin, extend continuously at the origin and pass to the limit; the ball is convex.

Both whitened frames have operator norm one, so every pair sum/difference lies in that ball. The squared sum of the changes of these 240 vectors is exactly

    sum_(i<j)(||Delta_i+Delta_j||²+||Delta_i-Delta_j||²)=30||Delta||_F².

The reverse triangle inequality for the vector of their half-weighted square roots gives

    sqrt(S(P;W)) >= sqrt(S(P;OW0))
         -6 sqrt(3*462*15 mu)||Delta||_F
       > (sqrt(6)-1/4)sqrt(mu)>2sqrt(mu).

Since each whitened atom has norm <=1 and sum a_i=1, mu>=1/(16*462). Consequently S(P;W)>4mu>=4/(16*462)>240delta, contradicting section 1. This proves the claimed margin.

## 6. Review disposition, original wording correction and reserve conversion

The reviewed A59 proof's core is mathematically sound: the binary SOS perturbation coefficient bounds, trace/rank rigidity, integer-minor distance estimate, sign-frame uniqueness, Procrustes transfer, spherical moment identity, reproducing kernel and Bernstein bounds all check. In its literal displayed claim (2), strict > must be >= when sum P(v_i)=0. This is not just the zero polynomial issue: choose six coordinate axes and ten distinct sums e_i+e_j avoiding pairs within {1,2,3}. The 16 squared forms are independent by unique cross terms; P=(x1 x2 x3)^2 is nonzero PSD and its Hessian vanishes at every chosen atom, so all H_i and P(v_i) are zero. The intended non-strict reserve conclusion is valid. The new proof handles all zero-sum cases explicitly.

We independently checked the conversion in [A59's uniform reserve theorem](rank16-uniform-reserve-agent59.md), exact reviewed blob 560b69acb4043c38f6566d01800a23060ae49dfa: normalize the sparse probability multiplier by adding 1/16 in every coordinate, so sum alpha_i²<=4, obtain reserve 15 delta/16 before rescaling and at least 15 delta/64 after it. For arbitrary support of quadratic rank <=16, the PSD-action-fiber argument for PD tests has compact fibers (a minimal nonnegative kernel of size 17 would span the quadratic evaluation space and generate a strictly negative sparse test, contradicting polarization; size <=16 contradicts PD directly). Extreme points use <=16 atoms. The two perspective inequalities for the averaged coefficients preserve both the budget and reserve; the radial test supplies a positive coefficient floor when taking the compact minimax limit to all PSD tests. All of these steps preserve the claimed non-strict inequality. Thus the new value of delta converts to the stated rho with no additional rank or support assumption. No claim is made of a universal final per-weight coefficient floor or an effective cost <=15.

The original manuscript's missing referenced Lean file was not used as evidence in this review. The present [Lean file](../sims/Rank16Margin97.lean) checks all rational thresholds and polynomial identities (32 declarations, kernel PASS in Lean 4.36.0-rc2, only propext, Classical.choice and Quot.sound). The real spectral, binary factorization, graph, Bernstein, norm and minimax arguments are explicit written proofs, not claimed end-to-end formalized. The new bound still does not settle unrestricted ranks 17--21 in dimension six or the rank-seven non-SOS endpoint.
