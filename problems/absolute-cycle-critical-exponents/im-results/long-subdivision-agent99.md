# Uniform Hadamard exponents for long subdivisions: randomized branch phases

Agent 99, 2026-12-10. New author-level companion to the exact cycle theorem. Let G be obtained from any finite simple base graph by replacing each edge with an internally vertex-disjoint path of length at least L (number of edges). No bound on base degree or number of vertices is assumed. The graph support convention permits edge weights to vanish.

**Theorem A (all subdivisions).** For L>=3, every p>=3/2 preserves Hermitian PSD under both absolute entrywise power and phase-preserving entrywise power. For L>=4 the stronger sufficient threshold is

    p_L = log(2)/log(2 - pi^2/[3(L-1+1/sqrt(2))^2]).

In particular p_L=1+pi^2/(6 log(2) L^2)+O(L^(-3)), uniformly in all base graphs. This is a threshold upper bound, not an asserted exact H-set for an individual graph.

**Theorem B (bipartite subdivisions).** If G is bipartite and L>=3, the stronger sufficient threshold is

    p_L^bip = 2 log(2)/log(2+2 sinc(2 pi/L)),  sinc(x)=sin(x)/x.

It has expansion 1+pi^2/(6 log(2)L^2)+O(L^(-4)). Both real and complex Hermitian matrices are covered. This bound follows from a separate reciprocal-singular-vector argument; it does not depend on the harmonic deficit lemma used in Theorem A.

## 1. Scalar deficit and phase inequalities

Use the independently reviewed scalar inequality of A53 (proof in [weighted-phase-agent53.md](weighted-phase-agent53.md), independently reconstructed in [independent-flux-review-agent99.md](independent-flux-review-agent99.md)): if 1<=p<=3/2 and u,v>=0, then

    u+v-(u^p+v^p)^(1/p) >= D_p * 2uv/(u+v),
    D_p=2-2^(1/p).

The zero pair contributes zero. Consequently for any positive list w, ordered decreasingly, the deficit sum w_i - (sum w_i^p)^(1/p) is at least D_p times (sum w_i - max w_i): telescope by adding one weight at a time; the p-norm of the preceding weights is at least the new weight, so its harmonic mean with that new weight is at least the new weight.

For a positive path of length ell with edge weights w_i, put h_i=1/w_i, H=sum h_i. If its endpoint phases are prescribed and the principal flux remaining along the path is theta in [-pi,pi], assign residual edge angles theta h_i/H. These sum to theta, so recursive phase choices at internal vertices are possible. The phase energy is 2 sum_i w_i(1-cos(theta h_i/H)). The inequality 2(1-cos x)<=x^2 gives the upper bound theta^2/H. Alternatively the function g(u)=2(1-cos(theta u))/u, extended by continuity at zero, is concave on [0,1] for |theta|<=pi: as in A53, its second derivative is 2/u^3 times h(theta u), where h(v)=v^2 cos v-2v sin v+2(1-cos v), h(0)=0 and h'(v)=-v^2 sin v<=0 for v in [0,pi]; h is even. Jensen gives energy <=2 ell^2 (1-cos(theta/ell))/H. If theta is uniform on [-pi,pi], the two expected bounds are pi^2/(3H) and 2 ell^2(1-sinc(pi/ell))/H.

## 2. Perron scaling and matching of dominant paths

Normalize any Hermitian PSD A by diagonal congruence to unit diagonal, writing A=I-S with S Hermitian and zero diagonal. Zero diagonal entries force their row and column zero and may be dropped, or use A+epsilon I and continuity. Let a_uv=|S_uv|<=1. Work separately on each connected component of positive edge support (isolates trivial). For an exponent 1<p<=3/2 put r=rho(M(a^p)), where M is the real symmetric weighted nonnegative adjacency, r>0. Choose positive Perron x for M(a^p)/r, define c_uv=a_uv^p x_u x_v/r and w_uv=c_uv^(1/p). Then x_v^2=sum_{u~v} c_uv, so conjugating I-S/r^(1/p) by diag(x_v^(1/p)) yields a matrix Q with diagonal (sum_{u~v} w_uv^p)^(1/p) and off-diagonal -w_uv exp(i alpha_uv), alpha_vu=-alpha_uv.

For a vector z with every |z_v|=1 the quadratic form is exactly

    z*Qz = sum_edges 2w_uv(1-cos residual_uv)
            - sum_vertices [sum_{u~v} w_uv - (sum_{u~v}w_uv^p)^(1/p)].

Call the bracket the vertex deficit. At each original base vertex with any positive edges, mark a single incident first edge of maximal weight (arbitrary tie break). A base path is full if every one of its edge weights is positive. Full paths marked at both ends form a matching of base vertices. Choose independent uniform phase rotations for each matched pair and each remaining single base vertex. Within a matched pair set the fixed phase offset so that the residual flux of its matched full path vanishes, and align all edges of that path. The base is simple: for any other full path its endpoints are in distinct clusters (otherwise it would be another edge with the same endpoints). Thus its principal remaining flux theta is uniform on [-pi,pi], regardless of the initial edge phases. Assign internal phases using the reciprocal weights from Section 1. For a path not full, every positive connected segment meets at most one base vertex; align all its edges, starting from that prescribed base phase if present, with zero cost. Distinct paths have disjoint interiors. The construction works on any nonzero support component, including detached segments with no base vertex.

Every unmatched full path has a non-dominant endpoint. Choose one such endpoint and allocate D_p times its first/last edge weight to pay for that path. The sum of allocated charges at a base vertex is at most D_p times the sum of non-dominant weights, hence at most its vertex deficit by Section 1. At all internal vertices of a full path the degree is exactly two; its deficit is at least D_p * 2/(h_i+h_{i+1}). No deficit is allocated twice. All remaining deficits are nonnegative.

Reverse any unmatched path as necessary so its charged endpoint is the first edge. Its allocated deficit is at least

    D_p * [sum_{i=1}^{ell-1} 2/(h_i+h_{i+1}) + 1/h_1].

By Cauchy, the sum is >= (ell-1)^2/[H-(h_1+h_ell)/2]+1/h_1 >= (ell-1)^2/(H-h_1/2)+1/h_1. Applying the two-term weighted Cauchy inequality to denominators H-h_1/2 and h_1/2, whose sum is H, gives the lower bound (ell-1+1/sqrt(2))^2/H.

If ell>=L>=4 and D_p>=pi^2/[3(L-1+1/sqrt(2))^2], this allocation dominates the mean energy pi^2/(3H). The specified p_L has equality for D_p. It lies below 3/2: pi^2<10, 1/sqrt(2)>7/10, so the coefficient at L=4 is below 1/4, whereas D_(3/2)>33/80.

For ell=3 set x=h_1/H, y=h_2/H, z=h_3/H. The allocated deficit divided by D_p is [2/(1-z)+2/(1-x)+1/x]/H. The bracket is >=2+(1+sqrt(2))^2=5+2sqrt(2), by Cauchy. It is also >=39/5 by the elementary identity 29*(29x^2-24x+5)=(29x-12)^2+1. The expected energy is <=[18-27sqrt(3)/pi]/H. Since pi<22/7 and sqrt(3)>19/11, its numerator is <765/242. Since cube root(4)<127/80, D_(3/2)>33/80. The inequality (33/80)*(39/5)>765/242 proves domination at p=3/2 for length three. All longer paths already satisfy the same domination at p=3/2.

Therefore at p=p_L (L>=4), or p=3/2 (L=3), E[z*Qz]<=0. Some phase choice has quadratic form <=0, giving lambda_max(S/r^(1/p))>=1. Since A=I-S>=0, lambda_max(S)<=1, hence r<=1. For any q>=p the entrywise bound a_uv<=1 gives rho(M(a^q))<=r<=1. Both I+M(a^q) and I-Psi_q(S) are PSD: the former by symmetry and spectral radius, the latter by the Rayleigh bound |v*Psi_q(S)v| <= |v|^T M(a^q)|v|. This proves Theorem A including all support-zero and diagonal-zero cases. The expected energy argument permits complex test vectors even for a real symmetric input.

## 3. Bipartite strengthening by random sector gauges

The independently proved scalar inequality (1) in [the fixed-flux review](independent-flux-review-agent99.md) holds for 1<=p<=2 and x,y>=0:

    (x^p+y^p)^(2/p) <= x^2+y^2+(2^(2/p)-2)xy.

It extends by induction to any finite nonnegative list, with the last term replaced by (2^(2/p)-2) times the sum over unordered pairs. Indeed apply the two-term estimate to the p-norm of the preceding entries and the new entry; the previous p-norm is bounded by the previous 1-norm.

Write the bipartite off-diagonal block B of a normalized Hermitian matrix (I on both diagonal blocks). Then A>=0 iff ||B||_2<=1. Independently choose uniform phases for every base vertex, without the matching restriction. For each full path of length ell assign equal residual angles theta/ell along its orientation, where theta is the principal remaining flux, uniform on [-pi,pi]. Partial paths again align their surviving segments, with residual zero. A unitary row/column gauge of B results. At an internal vertex of a full path the two adjacent phases, both viewed outward from the vertex, differ by 2theta/ell, and the expected cosine of their difference is sinc(2pi/ell)>=c_L=sinc(2pi/L) for ell>=L>=3 (sinc is decreasing on (0,pi)). At a base vertex, conditional on its own phase, the phases of its incident distinct full-path neighbors are independent, because the base is simple. Hence each incident residual is symmetric uniform on [-pi/ell,pi/ell], and for two distinct paths the expected cosine of the difference is sinc(pi/ell_1)*sinc(pi/ell_2)>=sinc(pi/L)^2>=c_L. The last inequality follows from sinc(x)>=cos x for 0<x<pi/2, and sinc(2x)=sinc(x)cos x. If one edge comes from a partial path its residual is zero, giving expected cosine at least sinc(pi/L)>=c_L; two partial edges have cosine one. The same outward-phase argument holds for a column, with conjugation changing both signs.

For p_L^bip<=p<=2 we have 2^(2/p)-2<=2c_L. For any nonnegative v on the column side, put x_j=|B_ij| v_j^(1/p) in row i. Expand the squared magnitude of the row sum of the random gauged B applied to v^(1/p). By the expected cosine bound and the list scalar inequality, it is in expectation at least (sum_j x_j^p)^(2/p). Since the gauge is unitary, sum over rows and use the operator norm bound to get, with C=|B|^{circ p}, s=2/p and K=||B||_2^2,

    sum_i (Cv)_i^s <= K sum_j v_j^s.

Apply the same argument to B* to get sum_j(C^T y)_j^s<=K sum_i y_i^s for all y>=0. For r=||C||_2>0 take a nonnegative top right singular vector v, and y=Cv/r; then C^T y=rv. This is available by Perron--Frobenius for the nonnegative matrix C^TC (reducibility is harmless). The two tests give r^s sum y_i^s<=K sum v_j^s and r^s sum v_j^s<=K sum y_i^s. Multiply and cancel positive sums, yielding r<=||B||_2^p. The zero matrix is trivial. For p>2 apply the bound at p=2 to B/||B|| and use monotonicity of the nonnegative powered magnitudes. This proves Theorem B. All arguments work for support-zero graphs and disconnected graphs.

## 4. Scope, evidence, and related work

Both thresholds tend to one at rate O(L^(-2)); no degree factor appears. Even cycle witnesses give matching order L^(-2) in the uniform family, e.g. subdivide every edge of C4 to length L, producing C_{4L}. Its exact absolute critical exponent from the reviewed cycle result is 1+pi^2/(32 log(2)L^2)+O(L^(-4)). Thus the uniform order is optimal, not necessarily either leading constant. The results are about all real/complex signed inputs, and differ from Bouthat--Guillot's exact nonnegative theta graph calculations. No additional original problem count. A bounded search for Hadamard critical exponents of subdivisions did not locate these uniform estimates, but priority and independent review remain open.

[Subdivision99.lean](../sims/Subdivision99.lean), blob ce2358eb4df74d15af47447b815178a2a986b2c1, passes seven declarations (plus square_nonneg helper) in Lean 4.36.0-rc2 b35cb10cf2c: denominator-cleared weighted Cauchy, quadratic slack for the three-edge estimate, rational square/cube comparisons, endpoint margin, and longer-path integer comparison. All printed axioms are standard or empty. The analytic Perron, phase, probability and scalar transcendental arguments are proved in prose, not full Lean formalization.
