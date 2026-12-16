# Fixed complement deficiency seven: affine-span enumeration and second-order Green rigidity

Agent 132, issue #4426, 2026-12-13. Author-level companion to Breen et al. Q1; independent review and external novelty assessment pending. No new original-problem count.

## Result and scope

There is an absolute integer N such that any noncomplete locally uniform cone of minimum degree at least two with base order s>=N has minimum degree in its base complement at least eight. In particular no sequence with unbounded base order and fixed minimum complement deficiency seven exists, even with arbitrarily many degree classes. This extends [A48's fixed-deficiency <=6 result](q1-cone-fixed-defect-six-agent48.md). The bound is qualitative (no effective N), not an all-finite-order exclusion. Our separate [two-degree theorem](q1-cone-min-defect-two-agent132.md) handles minimum deficiency <=13 at every order, for exactly two degree classes only.

New reusable ingredients: (i) enumerate affine row spans instead of all antichains; (ii) a rank-free L1 control of near-neutral degree deviations; (iii) a spectral trace bound for incidence covariances; (iv) two second-order Green moment equations and their degree lattice; (v) a way to control square-root-scale transverse perturbations and additional columns of nearly universal exceptional vertices. These give an exact finite certificate at r=7. Unrestricted cone rigidity is still open.

## 1. Starting equations

Use the [Q1 characterization](local-uniform-classification-agent82.md), [all-degree diameter-two theorem](q1-cone-diameter-all-agent117.md), [ordered exchange](q1-cone-dominance-agent48.md), [fixed-r moment](q1-cone-fixed-defect-agent48.md), and [fixed-r spectral Gram reduction](q1-cone-fixed-defect-six-agent48.md). Assume an unbounded sequence of noncomplete locally uniform cones with fixed minimum complement degree r. Pass to subsequences throughout. Write H for the base, j for a maximum-degree vertex, V=N_F(j), W=N_H(j), k=s-r-1=|W|, e=k+1. Use t=1/s, d_i=p_i+1 for full degrees of base vertices (p_i their H degrees), M=mean d_i, b=M/s, eta=1/M, q_i=1/d_i, v=q_j=t/(1-rt), h/2=t/(M+1). All degrees are Theta(s), including those in V, by A48. Put x_i=d_i/s and w_{a,s}=1/x_a for a in V. Denote the limits b->beta, w_{a,s}->w_a, and alpha_a=1/w_a. The H[V] mask is fixed. Each W vertex has a nonempty proper type X=N_H(i) intersect V; let a_X be its incidence vector. Every occurring type has a common degree p_X for sufficiently large s, by the positive-column exchange monotonicity of A48. Let n_X/k->pi_X and u_X=(a_X dot w)/r. The starting conclusions are

    sum pi_X=1, alpha=sum pi_X a_X, 1<=w_a<=r,
    pi_X>0 implies u_X=1,
    (2+A)/(r+2)<=beta<=1, A=sum_a 1/w_a,
    F_M=H0+r-r(3+A)/beta=0,
    F_Q=2 beta E2-W0-r^2-r/beta=0,
    Egap=sum_{u_X!=1} b_X(u_X+1/u_X-2)=r+2-(2+A)/beta,

where W0=sum w_a, H0=sum_{ab in H[V]}(w_a+w_b), E2=sum_{ab in H[V]}w_a w_b, and each exceptional type (u_X!=1) has a bounded count b_X fixed along a subsequence. For every occurring type beta u_X<=1 and

    p_X/M=(a_X dot w_s)/r+O(t).

The local reciprocal row and its uniform first-order consequence are

    sum_{y~i}[M/(p_y-1/p_i)-1]=1+1/(p_i-1),
    sum_{y~i} f_y=1+O(t), f_y=M/p_y-1.                 (1)

The second follows because each summand differs from f_y by O(t^2). These inputs are valid even if the neutral incidence support is rank-deficient or has zero-mass types with unbounded sublinear counts.

For exact Green identities set g(q)=1/(1-t-q), c(q,z)=1/(1-q-z), U0=(1-2t)t/(1+eta), U_ij=U0+(q_i-t)(q_j-t), delta_i=(1-2q_i)(q_i-h/2). The grounded precision B has diagonal g(q_i)+(1+eta)d_i+2eta/(1-2q_i) and off-diagonal -c on H edges. P=B^-1, Z=U+diag(delta)-P is zero on the diagonal and H edges. B1=g, B(q-t1)=(1-2t)g-eta*d, hence Pg=1 and Pd=M((1-t)1-q). For z_a=Z_aj, a in V, we have

    B[V,V]z=C0, C0_a=(1-2t)(v-h/2)g(q_a)-eta(v-t)d_a,
    sum_{a in V} e d_a z_a=r[1-2t+t e/(M+1)],         (2)
    sum_{a in X} c(q_i,q_a)z_a=(v-t)[eta/q_i
       -(1-2q_i)(v-h/2)/((1-t-q_i)(1-v-q_i))]        (3)

for i in W with type X. From Pg=1 there is also the exact moment

    sum_{a in V} g(q_a) z_a = U0 G+(v-t)[(1-2t)G-s]
                           +delta_j g(v)-1, G=sum_i g(q_i).       (4)

Indeed (q_i-t)g(q_i)=(1-2t)g(q_i)-1.

## 2. Rank-free near-neutral L1 and square-root control

Write Delta=w_s-w and eps_X=(a_X dot Delta)/r for neutral types u_X=1. Equation (1) at V and the bounded exceptional counts give sum_neutral n_X a_X f_X=O(1). Since f_X=-eps_X/(1+eps_X)+O(t),

    sum_neutral n_X a_X eps_X/(1+eps_X)=O(1).          (5)

A finite sign-cone lemma strengthens the previous squared-gap estimate. For fixed finitely many vectors a_l, suppose real z_l has the sign of a_l dot y whenever z_l!=0. Then ||sum a_l z_l|| >= c sum |z_l| for a constant c>0 depending only on the list. For each of the finitely many realizable nonzero sign patterns, all signed a_l lie in a common open halfspace (normal y). Their compact convex hull has positive distance from zero. Take the minimum over these patterns and normalize by sum |z_l|; the zero case is immediate.

Apply the lemma to z_X=n_X eps_X/(1+eps_X). We obtain

    sum_neutral n_X |eps_X|=O(1), sum_{i in W}|f_i|=O(1),
    a_X dot Delta=O(t) for every positive-mass type.   (6)

In particular every positive-mass degree differs from M by O(1), without any rank condition. Also d_a=1+h_a+sum_{X containing a}n_X, where h_a=deg_{H[V]}(a). Thus

    alpha_s-alpha=sum_X (n_X/s-pi_X)a_X+O(t), alpha_{a,s}=1/w_{a,s}.

Dotting with Delta, the right side is O(t) by (6) and bounded exceptional counts. The left side is -sum Delta_a^2/(w_{a,s}w_a). Consequently Delta=O(sqrt(t)). Let S_N be the span of all neutral a_X, including absent types. Expanding alpha_s gives

    -diag(1/w_a^2) Delta in S_N+O(t).                  (7)

Here and below O(t) in a fixed-dimensional subspace condition is in Euclidean norm. These bounds handle small positive supports and zero-mass neutral types without assuming their counts are bounded.

## 3. Second-order Green moments

In expansions in this section use the actual w_s and b at each order (denote them w,b for formulas); all remainders are uniform because r is fixed and all degrees are Theta(s). Write h_w(a)=sum_{c~a in H[V]}w_c, A=sum 1/w_a, W_l=sum w_a^l. Put m_a=e d_a z_a. Divide each row of (2) by the degree on its own column in the unknown vector m: explicitly (B_aa/d_a)m_a - sum_{c~a} c(q_a,q_c)m_c/d_c=e C0_a. Taylor expand the diagonal and RHS as

    B_aa/d_a=1+t(1/b+w_a)+t^2[w_a(1+w_a)+2w_a/b]+O(t^3),
    e C0_a=1+t(w_a-1-1/b-r/(b w_a))
                  +t^2[w_a^2-1+(r+1-w_a)/b+1/b^2]+O(t^3),
    c(q_a,q_c)/d_c=t w_c+t^2 w_c(w_a+w_c)+O(t^3).

As the normalized matrix tends uniformly to the identity, its inverse is bounded. Coefficient comparison gives m_a=1+t A_a+t^2 B_a+O(t^3), where

    A_a=-1-2/b-r/(b w_a)+h_w(a),
    B_a=-1-w_a+(r+1-3w_a)/b+1/b^2-(1/b+w_a)A_a
                       +sum_{c~a} w_c(A_c+w_a+w_c).

The exact degree moment (2) then yields

    F_M(w_s,b)+t L_M(w_s,b)=O(t^2),
    L_M=sum_a B_a+r^2/b+r/b^2.                        (8)

To expand (4), first put S_l=sum_{i in W} q_i^l. Equation (6) implies S_2=t/b^2+O(t^2): since p_i=M/(1+f_i), |q_i^2-M^-2|<=C t^2(|f_i|+t) uniformly. At j the exact reciprocal row implies S_1+S_2=e/M+O(t^2), expanding 1/(p_i-1/p_j)=q_i+q_i^2+O(t^3). Hence

    S_1=1/b+t(-r/b-1/b^2)+O(t^2).

The diagonal Green identity at j gives G_v=sum_{i in W}c(v,q_i)=(e-2+e/M)/(1-2v). Set Delta_v=v-t, H_l=sum_W c(v,q_i)^l. Then

    sum_W g(q_i)=G_v-Delta_v H_2+Delta_v^2 H_3+O(t^5),
    H_2=t^-1+1-r+2/b+t[1+(6-2r)/b+1/b^2]+O(t^2),
    H_3=t^-1+O(1).

The coefficients of G at t^-1,t^0,t^1,t^2,t^3 (remainder O(t^4)) are therefore respectively

    1,
    1+1/b,
    2+W_1+(2-r)/b,
    r+4+2W_1+W_2+(4-2r)/b,
    3W_1+3W_2+W_3+r^2+4r+8+(8-2r)/b-r/b^2.

Substituting in the right side of (4), coefficients at t^0,t^1 vanish, and those at t^2,t^3,t^4 are

    W_1,
    r W_1-W_1/b+W_2+r/b^2,
    R4=W_1(r^2-1)+W_1/b^2+W_2(r+1)-W_2/b+W_3+2r/b-r/b^2-r/b^3.

On the left, (2) gives

    g(q_a) z_a=t^2 w_a[1+t(A_a+r+1+w_a)
       +t^2(B_a+(r+1+w_a)A_a+r^2+r(1+w_a)+(1+w_a)^2)]+O(t^5).

Comparison at t^3 and t^4 proves the second equation

    F_Q(w_s,b)+t b L_Q(w_s,b)=O(t^2),
    L_Q=sum_a w_a[B_a+(r+1+w_a)A_a+r^2+r(1+w_a)+(1+w_a)^2]-R4.   (9)

No concentration estimate beyond (6) is used. The two formulas are rational functions of actual w_s,b and H[V]. They also recover the two leading moments of A48.

## 4. Spectral trace bound on incidence covariances

Use the normalized Green Gram construction of A48. To avoid a collision with b=M/s, write D_d=diag(d_i), L=D_d^-1/2 B D_d^-1/2, a=D_d^1/2 1, b_vec=D_d^-1/2 g, G=sum g_i. Let Q=L^-1-aa^T/G, Pi the orthogonal projection to b_vec-perp, C=Pi L Pi, T=Pi-C, and K=T Q T=Q+C-2Pi. On b_vec-perp Q is positive definite with inverse C. The A48 asymptotics give

    K_ii=t(1-x_i)/beta+o(t), K_ij=o(t) on H edges,
    T_ij=t(1_{ij in H}+beta-x_i-x_j)/sqrt(x_i x_j)+o(t),
    tr K -> tau=(1-beta)/beta.

The diagonal T entries are O(t), and the estimates hold uniformly along the sequence. Let v_a=sqrt(s beta/alpha_a) T e_a for a in V. Their ordinary Gram matrix tends to the incidence covariance C_I with entries

    C_I,ab=w_a w_b sum_X pi_X (a_X)_a (a_X)_b -1.

Indeed almost all W vertices have x_i->beta uniformly and contribute t times the product of w_a 1_{a in X}-1 and w_b 1_{b in X}-1; the O(1) vertices in V and j and the bounded exceptional counts vanish. The Q-Gram tends after subsequence to J0, with diagonal w_a-1 and zeros on H[V] edges. Since each positive eigenvalue lambda of Q satisfies lambda+1/lambda-2<=tr K, we have a_tau C_I <= J0 <= a_tau^-1 C_I, with a_tau=(2+tau-sqrt(tau^2+4tau))/2. In particular their kernels agree. For H edge ab and d_a'=w_a-1,d_b'=w_b-1 positive, put c=C_I,ab/sqrt(d_a'd_b'). The sandwich gives |c|<=1-a_tau, or q=c^2<=tau and (tau-q)^2>=tau^2 q. If either diagonal vanishes, the covariance must vanish.

A stronger inequality follows by compression of the full trace. In the two-dimensional span of v_a,v_b, normalize these vectors by sqrt(d_a'),sqrt(d_b'). Their limiting ordinary Gram has diagonal 1 and off-diagonal c; their Q-Gram tends to I. The limiting ordinary Gram must be positive definite by the sandwich. The eigenvalues of the limiting orthonormal compression of Q are thus 1/(1+c),1/(1-c). For any compression of positive definite Q on b_vec-perp to an orthonormal subspace, its inverse is <= the corresponding compression of Q^-1 (Schur complement). Moreover Q+Q^-1-2I is positive semidefinite. Therefore the trace of the compressed matrix plus its inverse minus twice the identity is <=tr K. Taking limits gives 2c^2/(1-c^2)<=tau, i.e.

    C_I,ab^2 (tau+2)<=tau (w_a-1)(w_b-1)              (10)

for every H[V] edge. This strengthens pairwise spectral sandwich tests. For any proposed rational w and H[V], exact incidence polytope vertex enumeration provides intervals for C_I,ab. The Gram kernel test is linear: J0 annihilates every lambda with sum lambda_a(w_a (a_X)_a-1)=0 for all possible positive types. At beta=1, Q tends uniformly to Pi and J0=C_I, so require all H-edge covariances zero simultaneously.

## 5. Finite limiting-span enumeration for r=7

For the positive-mass support P, the equations a_X dot w=r span an affine row space (augmented vectors [a_X,1], with last coordinate representing r). Since alpha=sum pi_X a_X, the reciprocal vector 1/w lies in the span of the indicator rows. Any positive solution forces every Boolean indicator in the affine closure to be an antichain, excluding empty and full masks (the latter cannot have sum r if a proper subset already has sum r). We enumerate closed affine spans by extending their row spaces with one new Boolean row, not all antichains. Rank and closure can be computed modulo 65521: it is prime and every square minor of the augmented Boolean matrix of size <=8 has absolute determinant <=8^4=4096 by Hadamard, so all ranks agree over Q and the finite field. Two extensions give the same enlarged row space exactly when their quotient syndromes have the same projective direction. Inconsistent extensions (pure RHS direction), empty/full closure, and comparable masks are rejected. Relabel V by canonical incidence-hypergraph colors (vertex incidences by edge size, iteratively refined by counts of colors in each incident set), then enumerate all within-color permutations. The resulting minimal mask is invariant and no nonisomorphic closed hypergraphs are identified. Every positive support has a basis; extending by this basis reaches its affine closure, and all intermediate closures still satisfy the antichain conditions. This proves completeness of the rank-by-rank enumeration. Only covering closures need be processed because alpha_a>0 for all a.

For each span, let w=c+Ny parametrize its exact rational affine space. If the box [1,r]^r intersects this space it has a vertex with dim ker independent active coordinate equalities; exhaustive exact box-vertex enumeration tests this (a numerical LP only proposes active equalities). Strict concavity of sum log w ensures uniqueness of the positive stationary point if it exists. Newton proposes a positive rational point w0 in the affine space. Orthogonally project 1/w0 onto the indicator row span exactly over Q, and let epsilon be the infinity norm of the residual. With R=max(r,max w0), the monotonicity of -1/w on positive coordinates gives for any candidate w* in the box

    ||w*-w0||_2^2/R^2 <= (w*-w0) dot (1/w0-1/w*)
                     <= r ||w*-w0||_2 epsilon.

Hence ||w*-w0||_infty<=r R^2 epsilon. Rational reconstruction with zero residual gives an exact singleton. Intersect the interval box with [1,r]^r and sort coordinates (we enumerate all H edge masks). Numerical proposals cannot cause false exclusions: residual, affine equations and box vertices are checked exactly, otherwise the program fails or retains an interval.

For each box use the necessary scalar equations after eliminating beta:

    H0+r>=r(3+A), (H0+r)(2+A)<=r(3+A)(r+2),
    2r(3+A)^2 E2=(H0+r)[(3+A)(W1+r^2)+(H0+r)].       (11)

Outward round to denominator 10^8, including 3+A. Group edge choices with identical interval contributions to H0,E2; a branch tests upper bounds using all remaining edges and lower bounds using none, so every discarded branch is impossible. All arithmetic is exact signed 128-bit (largest product bounded by 2r(10*10^8)^2 * 21(7*10^8)^2 < 2^127). Expand all surviving groups into individual masks and retest using original Fraction boxes. The r=7 certificate has 9,390 covering affine-span representatives, 2,422 distinct boxes, 2,362 distinct outward-rounded boxes, and 12,164 grid candidate masks, all surviving the original interval retest as point masks in 43 boxes. No nondegenerate interval survives. On each rational w construct the polytope with sum pi=1, pi>=0, sum pi a_X=1/w over all neutral X. Every vertex is basic feasible: if support columns are dependent, a kernel perturbation splits the point, and independent support extends to a basis. Enumerate these bases over Q. Remove impossible neutral types, apply pair covariance and Gram kernel tests, and at beta=1 impose simultaneous covariance constraints. Equal-weight relabelings reduce masks without losing any configurations. The exact replay excludes 9,282 masks by incidence infeasibility, 2,042 by the initial covariance bound, 325 by the Gram kernel, and 150 by the joint covariance test at beta=1. The initial spectral screen leaves 365 masks in 27 orbits, then (10) leaves 293 masks in 19 orbits, with w,beta as follows (mask encoding lexicographic unordered edges, labels 0..6):

| w | beta | surviving orbit representatives |
|---|---|---|
| 1,3/2,3/2,3,3,9/2,9/2 | 7/9 | 34751,36543,36671,40511,41919,42431,42623,43711,43839,44223,44351 |
| 7/4,7/4,7/2,7/2,21/4,21/4,21/4 | 4/7 | 2942,3066,3899 |
| 7/3,7/3,7/3,7/3,7/3,14/3,7 | 3/4 | 2527,6559,6615,6621,39379 |

## 6. First-order lattice and exhaustive tangent split

Here w,beta denote limiting rational values. Let M_i,M_b and Q_i,Q_b denote the partial derivatives of F_M,F_Q at this limit, not mean degrees. Explicitly

    M_i=h_i+r/(beta w_i^2), M_b=r(3+A)/beta^2,
    Q_i=2 beta h_w(i)-1, Q_b=2E2+r/beta^2,
    D_i=Q_i-(Q_b/M_b)M_i.

From (8), b-beta=O(||Delta||+t); (8),(9), Delta=O(sqrt(t)), and M_b>0 give D dot Delta=O(t). Combine this with (6),(7): for every positive incidence type its row has dot Delta=O(t), for each basis vector z of S_N-perp the row (z_i/w_i^2) has dot Delta=O(t), and the row D has dot Delta=O(t). If this matrix has full rank, Delta=O(t). Otherwise enumerate rank-deficient directions as follows. Actual pi lies in the convex hull of feasible polytope vertices whose supports are contained in the actual positive support. Pick one such vertex, so its constraints are necessary. The certificate checks every vertex of each of the 19 residual masks: either full rank or rank r-1. In rank r-1 the possible unbounded-offset direction is its one-dimensional nullspace. If ||Delta||/t is unbounded, pass to a subsequence along which it diverges. Then Delta=theta v+O(t) for the corresponding nonzero null vector v; every actual positive type must annihilate v. Restrict the entire feasible incidence polytope to those types (a face, whose vertices are exactly the original vertices with compatible support). Reapply the pair-trace and kernel bounds. Of 128 distinct deficient directions tested, 125 are excluded and just three remain: mask 6559 with the pair (1,2) or (3,4), and mask 6621 with the pair (3,4). The vectors are differences of coordinate unit vectors; the pair labels have equal weight W=7/3 and are nonadjacent H[V] twins (identical neighborhoods). This establishes an exhaustive dichotomy, including the bounded-offset case when the rank is deficient.

### 6.1 Bounded offsets

If Delta=O(t), (8) gives b-beta=O(t); let gamma_i=d_i-s/w_i and mu=M-beta s, both bounded. Taylor expansion of (8),(9), using s Delta_i=-w_i^2 gamma_i+o(1), gives

    sum_i D_i w_i^2 gamma_i = K0+o(1),
    mu=(sum_i M_i w_i^2 gamma_i-L_M)/M_b+o(1),
    K0=beta L_Q-(Q_b/M_b)L_M.                          (12)

First-order expansion of (3) for any occurring type X (including exceptional ones) gives

    p_X = beta u_X s+u_X mu
       +(beta/r)sum_{i in X}[-w_i^2 gamma_i+w_i(h_w(i)+w_i)]
       -|X|-(beta+2)u_X+beta+o(1).                   (13)

For clarity, before replacing actual w_s,b by limits, the two sides of (3) divided by t^2 are respectively sum_X w_{i,s}[1+t(r+A_i+w_{i,s}+1/x_X)]+O(t^2) and r x_X/b+t(r^2 x_X/b-r)+O(t^2). Solving using x_X=b u_{X,s}+O(t) gives (13), with the constant -1 converting d_X to p_X canceled by b u_{X,s}/x_X. In particular for neutral X the degree offset is

    p_X-M=(beta/r)sum_X[-w_i^2 gamma_i+w_i(h_w(i)+w_i)]-|X|-2+o(1).

Equations (12),(13) give necessary integer-lattice tests. Replace gamma_i=d_i-s/w_i, eliminate mu using (12), clear denominators, and introduce one integer p_X variable per required neutral type. Every resulting linear equation in integer variables holds eventually exactly, because the discrepancy belongs to a fixed discrete rational lattice and is o(1). Compute column Hermite normal form HNF of the coefficient matrix; an integer solution requires the RHS in its column lattice, equivalently HNF^-1 RHS integral (the matrices tested have full row rank). For each incidence-polytope vertex, use its positive support. Actual pi can only be in the convex hull of vertices with compatible support. Test all vertices including rank-deficient ones in this bounded branch. The first 14 orbit representatives (beta 7/9 or 4/7) all have no compatible vertex. The five beta=3/4 masks remain for the further bounded-rate analysis in Section 7.

### 6.2 Unbounded offsets along the three twin directions

For the twin pair (a,b), Delta=theta(e_a-e_b)+O(t) with |theta|/t->infty and theta=O(sqrt(t)). The derivatives of F_M,F_Q along this direction vanish, so (8) gives b-beta=O(t). All other gamma_i are bounded, gamma_a+gamma_b is bounded, gamma_a,gamma_b=O(sqrt(s)). After subsequence let lambda=lim gamma_a^2/s=lim gamma_b^2/s>=0. Then

    s Delta_i=-w_i^2 gamma_i+w_i^3 gamma_i^2/s+o(1).

Since twins are nonadjacent, no quadratic tangent contribution from a product on an H edge occurs in F_Q. The reciprocal sum A_s=sum d_i/s is exactly affine in gamma. Thus (12) still holds with L_M replaced by L_M+2 h_a W^3 lambda, and beta L_Q replaced by beta L_Q+2 Q_a W^3 lambda. In (13) for positive neutral types (containing both twins or neither), the extra correction is +(beta/r)(1_{a in X}+1_{b in X})W^3 lambda, in addition to the changed expression for mu. All equations now hold up to o(1) with RHS affine in lambda. HNF inverse yields necessary membership in a fixed integer lattice at the limit: since the vector of integer coefficients converges, its limit is integer. The integer variables themselves need not be bounded.

For a rigorous finite bound on lambda, let Dd=d_a-d_b. For neutral types distinguishing the twins, let N_+,N_- be their counts on the two sides. We have N_+-N_-=Dd+O(1), because exceptions are bounded and the twin internal degrees coincide. From (6), N_++N_-=O(s/|Dd|). Subtracting local rows (1) at a,b cancels their identical H[V] neighborhoods. The leading neutral contribution is (W^2/(2r)) Dd(N_++N_-)/s+o(1): for distinguishing types f_X=W^2 gamma_a/(r s)+O(t+theta^2), or the analogous expression for b, and the total error is O((t+theta^2)s/|Dd|)=o(1). Hence 2W^2 lambda/r <= |E_diff|, where E_diff=sum_exception b_X (1_{a in X}-1_{b in X})(1/u_X-1). Here beta=3/4, w=(7/3,...,7/3,14/3,7), so exceptional u_X are 1/3,2/3,4/3 by beta u_X<=1. Since |1/u-1|/(u+1/u-2)<=3 for these values and Egap=3, |E_diff|<=9, giving 0<=lambda<=81/14.

For each vertex of each restricted polytope, test HNF^-1(b0+c0 lambda) integral for some lambda in this interval. If a coefficient is nonzero, its possible integer coordinate values lie in an explicit finite interval, and each fixes lambda exactly; if all coefficients vanish, simply test the constant. This is a necessary test, allowing different lambda per vertex (a relaxation). For mask 6621 no vertex remains. For each of the two directions of 6559 only one of its three vertices remains, and that vertex fails (10). This excludes all unbounded-offset sequences, even with lambda=0.

## 7. Final bounded-offset masks: residues, exceptional counts, and a second high-degree column

All five remaining masks have the same weights, beta=3/4, label 6 (C) isolated in H[V], and neutral types are triples from the five equal-weight labels A=0..4, pairs of one A with label 5 (B), and the singleton C. Write t_i=(1,1,1,1,1,2,3), w_i=(7/3)t_i, and

    z_i=t_i^2 d_i-(3/7)^2 w_i(h_w(i)+w_i),

which are integers (the subtracted values are t_i times an integer sum of t_j). The difference of predicted neutral degrees from (13) is -7/12 (sum_{i in X} z_i-z_C) minus the integer |X|-1. The singleton has positive limiting mass 1/7, hence its predicted degree is integer eventually. Thus every occurring neutral type satisfies sum_X z_i=z_C modulo 12. Conversely all types satisfying this congruence have integer predicted degrees, even if they do not occur. Translate z_i by subtracting (z_C/3)t_i (z_C is divisible by 3); this preserves the congruence and sets z_C=0. z_B remains even. From (12) and the singleton p equation (13), the checker eliminates s,d_C in a simple modular projection: divide the first integer row by 7 and subtract 93 times the singleton row modulo 132, then divide by 11. The resulting congruence on the translated residues is

    sum_{i=0}^4 (h_i-1) z_i+2 z_B = c_H mod 12,

with c_H respectively 8,9,10,11,0 for masks 2527,6559,6615,6621,39379. This row derivation is checked directly by exact arithmetic from (12),(13). The translation cancels because sum_{i=0}^4(h_i-1)=8. Enumerate the five A residues modulo 12 and z_B even modulo 12 (solve for one coefficient-1 residue); sort only interchangeable H[V] twin labels. Retain the set of available neutral masks, test incidence feasibility, and apply (10) and the kernel condition to the resulting face. Counts are:

| mask | residue assignments | distinct availability sets | incidence feasible | pair/Gram survivors |
|---|---:|---:|---:|---:|
|2527|72576|666|26|2|
|6559|36288|560|26|0|
|6615|67392|676|31|1|
|6621|67392|520|18|0|
|39379|39312|513|22|1|

There remain four availability sets (type masks use bits for labels 0..6; the set encoding uses the list of all 16 neutral type masks in increasing order): 2527:40833 and 44642; 6615:40833; 39379:65535. All available types have integral predicted p_X, so impose the whole corresponding set of p congruences, not only a selected positive support. This is valid regardless of occurrence.

Let b_1,b_2,b_4 be the total exceptional counts at u=1/3,2/3,4/3. Egap=3 yields

    16 b_1+2 b_2+b_4=36.                               (14)

Every exceptional type containing C is C+A (u=4/3). Write Bc for their count, 0<=Bc<=b_4. The local reciprocal row at C, isolated in H[V], contains d_C-1-Bc neutral singleton neighbors and Bc exceptional neighbors, each with limiting f=-1/4. The singleton degree offset therefore satisfies p_single-M=-7 beta(1+Bc/4)+o(1). By (13) it also equals beta r(1-gamma_C)-3+o(1); hence

    7 d_C-s=10+7 Bc/4

exactly eventually, and Bc is a multiple of 4. Also the exact incidence counts d_i=1+h_i+sum_{X containing i} n_X give

    sum_i w_i gamma_i=W1+H0-r(r+1)+r sum_exception b_X(u_X-1).

For these weights this simplifies to

    sum_i t_i d_i-3s=5-2 b_1-b_2+b_4.                  (15)

Test all nonnegative integers in (14) and the finite range of Bc using HNF with (12),(13),(15) and the singleton row. Four availability sets leave respectively 22,22,13,22 grouped profiles, none with Bc=0. Thus a high exceptional vertex e' of type C+A_a must occur.

Since we are in the bounded-offset branch, (13) implies p_{e'}=s+O(1) for u=4/3. Pass to a subsequence with its full complement degree R=s-d_{e'} fixed, R>=r. For a column at e' rather than at j, the exact missing-block equation of (2) with v'=1/d_{e'}=t/(1-Rt) applies unchanged (it is a Green identity for any column). The block has fixed size, all degrees Theta(s), diagonal B_aa=d_a+O(1), off-diagonals O(1), RHS t+O(t^2). Its missing entries satisfy z'_{a}=t^2/x_a+O(t^3). Apply the ordered exchange (3) from row C to column e', since they are H adjacent. The exclusive neighbors H(C) intersect N_F(e') consist only of neutral singleton neighbors (limiting x=3/4) and high C+A neighbors (x=1); C has no H[V] neighbors, nor j. After subsequence their counts in this fixed missing set are integers n_single,n_high. Divide exchange by t^2 and take limits:

    (4/3)n_single+n_high=R alpha_C/beta=4R/21.

Thus 28 n_single+21 n_high=4R and 7 divides R. Therefore p_{C+A_a}-s+1=-R is a multiple of 7. Add this congruence to the integer system using the general u=4/3 version of (13), for each possible a in 0..4. Exact column-HNF tests on the 110,110,65,110 cases respectively have no survivors. This is the last contradiction. It uses a second nearly universal column and avoids enumerating whole base graphs or imposing equitability.

## 8. Replay and status

Run `bash run.sh [output-directory]` from [sims/fixed_defect7_132](../sims/fixed_defect7_132/) with a C++17 compiler and Python 3 + NumPy, SciPy, SymPy. The code creates all affine spans, proposes and certifies weight intervals, exhaustively checks edge masks, enumerates exact incidence vertices, screens the spectral conditions, performs both bounded/unbounded offset branches, and tests the final HNF lattices. It uses exact integer and Fraction arithmetic for every exclusion; floating LP/Newton only proposes a feasible box vertex or stationary approximation, with exact certificates or explicit failure. HNF is exact integer algebra, not a numerical solver. All assertions must pass, including the final `EXCLUDED` message; no whole-graph census, external data, or stochastic assumption. The analytic reductions are written proofs, not fully Lean formalized. Prior Green identities and r<=6 result are dependencies; independent review of those and this extension is still needed. This is an advance toward original Q1, not a resolution of the original source's full question or a new counted solution.
