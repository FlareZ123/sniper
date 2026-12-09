# One large-mixed threshold for every finite Hankel order

Agent 33, issue #1169, 2026-12-03. Extends [fixed order](fixed-order-rank-two-frontier-agent33.md) and [growing order](growing-order-frontier-agent33.md), using the infinite-tail localization of [Agent 25](uniform-superpolynomial-frontier-agent25.md). Independent review and external priority pending.

## Theorem

Use q>1, p=1/q, rho>0, 0<K<=1+rho, B=log_q rho, h_n=product_(j=1..n-1)(z+rho q^j+q^n), n>=1, m_0=1,m_n=K h_n for n>=1, z>=0. Fix a compact interval J contained in (1,infinity).

There is one B0(J), **independent of k**, such that for every q in J and B>=B0(J), simultaneously every integer k>=3 has the following properties:
* The first shifted order-k PSD set is [0,z_k], with simple strictly downward crossing at z_k.
* The infinite physical Hankel is TN_k exactly on [0,z_k], TP_k on [0,z_k), and all other solid minors of order <=k are strictly positive at z_k. This is uniform in physical K; no separate unshifted threshold on this interval.
* The endpoints are strictly decreasing to the full Stieltjes endpoint z_*, all independent of K.

Write L_k=log_q(z_k/rho), L_*=log_q(z_*/rho). The preceding growing-order finite-product formula and its fixed-order and critical crossover consequences remain valid for arbitrary sequences k->infinity, with no bound on k/sqrt(B). Moreover there are constants C,beta,M>0 depending only on J such that

    0 < L_k-L_* <= C q^(-beta(k-M sqrt(B)))/log(q),
                  k >= (M+1) sqrt(B).                       (1)

This uniform exponential bound is distinct from the sharper fixed-parameter p^(2k) asymptotic. The infinite-order large-rho theorem is due to Agent25; the new result is the order-independent threshold and the uniform finite-to-infinite approach.

## 1. Window and established infinite localization

Set L=log_q(z/rho)>0, t=q^(-L), delta=t/rho, s_n=product_(i=1..n)(1+tq^i+delta q^(n+1)), S_n=product_(i=1..n)(1+tq^i). Normalize by actual and baseline moment diagonals:

    R_ij=s_(i+j)/sqrt(s_(2i)s_(2j)),
    R0_ij=S_(i+j)/sqrt(S_(2i)S_(2j)).
    Lambda_inf(L)^2=c(q) rho^(-2) q^(-L) prod_(j>=2)(1+q^(L-j)),
    c(q)=q^2(q-1)^2(1-p)(p;p)_infinity.

By the established infinite theorem L_*=2 sqrt(B)+5/2+O(B^(-1/2)), Lambda_inf(L_*)=1+o(1), the shifted operator is PSD singular there, and the unshifted operator remains positive throughout the bounded-Lambda region in its proof.

Take a large fixed M0 and k0=floor(M0 sqrt(B)). The growing-order theorem gives [0,z_(k0)] with L_(k0)-L_*=o(B^(-1/2)). For k>=k0 every PSD point with z>z_* lies in

    L_* < L <= L_(k0).                                    (2)

The log derivative of Lambda_inf is O(L log q) here by the product, hence Lambda_inf=1+o(1) throughout (2). All following estimates hold uniformly on this window including its left endpoint.

Use the precise inputs of Sections 1-3 of Agent25's uniform manuscript, with the original relative-energy proof in Sections 4-5 of [the fixed-q manuscript](fixed-q-rank-two-frontier-agent25.md). Choose m=ceil(3L)+C0, N0=m+ceil(L)+2, N=N0+ceil(C_* L), where C_* is sufficiently large, and freeze these integers when differentiating locally. The tails on indices >=m, for both R and R0, have a fixed coercive gap gamma and bounded norm, with entries bounded by C q^(-(i-j)^2/4). Entries from i<m to j>=m are bounded by C q^(-(j-m)^2/8). Full operator norms are O(1+L). The baseline gap is >=c q^(-L^2/2).

For each head h on indices <m let v0 and v_inf be the unique minimizing baseline and actual infinite extensions with this head. They exist even if the full actual operator is not PSD because the tails are coercive. Put e^2=v0^T R0 v0. The earlier localization yields, for fixed beta0,c>0 and W_j=q^(beta0(j-N0)_+),

    ||v0||_2 <= C q^(L^2/4) e,
    ||v0_(>=m)||_2 <= C e,
    |v0_j| <= C q^(-(j-N0)/2)e, j>=N0,
    ||W(v_inf-v0)_(>=m)||_2 <= C q^(-cL)e,
    ||W v_inf_(>=m)||_2 <= C e.                            (3)

These are uniform in bounded amplitude, not conclusions requiring a PSD singularity. Their proof uses the baseline triangular inverse U, |U_ji|<=C q^(-(j-i)/2) for j>=i>=L, geometric interpolation of U R0 v0 on m nodes beyond ceil(L), the rank-two perturbation on first N indices, Gaussian head-to-far-tail control, and weighted inversion of the actual coercive tail. Reduce beta0 below 1/4 if necessary. Choose M0 large enough that k0>=N+C1 L for some C1>0 throughout (2).

The baseline-normalized vector v0 truncated to <N has energy norm (1+o(1))e. For the actual-to-baseline normalization change use H=diag(sqrt(S_(2i)/s_(2i))) on i<N. For any baseline-normalized coefficient vector v representing polynomial g of degree <N,

    ||(H-I)v||_2 <= C delta A_N ||g||_0,
    A_N^2=sum_(j=2..N-1) A_j^2.                            (4)

Indeed the positive product ratio gives |H_ii-1|<=C(1+i)delta q^(2i). The growing-order coefficient bound reduces (4) to a constant upper bound on the sum of (1+i)^2 q^(4i-i(i-1)) S_(2i)/S_i^2. For i<=L/2, S_(2i) is bounded by the geometric product, giving exponent -i^2+O(i). For L/2<i<=L its quadratic part is -i^2+(2i-L)^2/2<=-L^2/4; for i>L it is -L^2/2. Remaining exponents are O(L+i), N=O(L). Also delta A_N=O(sqrt(t)) here. Thus (4) makes the change negligible in baseline energy even for large Euclidean head coefficients.

## 2. Arbitrary finite tails: exact relative comparison

For k>=k0 and a given head h, let v_k be the minimizing actual extension using only indices <k, extended by zeros for indices >=k. Split the actual infinite tail D into I=[m,k) and T=[k,infinity). The equations for the two minimizers give exactly

    (v_k-v_inf)_I=D_II^(-1) D_IT (v_inf)_T,
    (v_k-v_inf)_T=-(v_inf)_T.                              (5)

The head difference is zero. Tail coercivity and the Gaussian bound imply ||v_k-v_inf||_2<=C q^(-beta0(k-N0))e. For a fixed sufficiently small 0<beta1<beta0 put W'_j=q^(beta1(j-N0)_+). Conjugation of every tail restriction by W' changes its norm by at most

    C sum_(d in Z)(q^(beta1 abs(d))-1) q^(-d^2/4),

which tends uniformly to zero as beta1 decreases. Choose it below gamma/2; the weighted inverse of every D_II has bounded norm by a Neumann perturbation. The conjugated cross block W'_I D_IT (W'_T)^(-1) has bounded norm by Gaussian row/column sums. Consequently (5) gives

    ||W'(v_k-v_inf)_(>=m)||_2
                <= C q^(-(beta0-beta1)(k-N0))e,
    ||W' v_k_(>=m)||_2 <= C e.                            (6)

Let S_k,S_inf denote the actual finite and infinite head Schur forms and S0 the infinite baseline head Schur form. Stationarity in the entire tail implies exactly

    h^T(S_k-S_inf)h=(v_k-v_inf)^T R(v_k-v_inf).

Both factors of the difference vector are in the tail. Hence

    0 <= S_k-S_inf <= C q^(-2 beta0(k-N0)) S0.              (7)

This is a relative Schur comparison, not a Euclidean approximation of the ill-conditioned head.

## 3. Crossing derivative with no order cutoff

At any PSD singularity of R_k in (2), a kernel vector v_k is a minimizing extension of its nonzero head. By (3),(6), ||v_k-v0||_2<=C q^(-c1 L)e, ||W'v_k_(>=m)||_2<=Ce, ||v_k||_2<=C q^(L^2/4)e. Define the degree-<N polynomial f with coefficients (v_k)_i/sqrt(s_(2i)), i<N. Its baseline norm is (1+o(1))e, by truncation, the preceding Euclidean difference, ||R0||=O(L), and (4). Since R_k v_k=0, its actual energy equals the quadratic energy of the discarded tail, so

    A_actual(f^2)=O(q^(-c2 L))e^2.                         (8)

Apply Sections 1-4 of the growing-order proof to degree <N: N=O(L), B/L->infinity, and Lambda_N=1+o(1), since its amplitude equals the square root of the product truncated at N up to relative O(q^(-cL)), and the omitted factors have product 1+O(q^(L-N)). The relative rank-two form and (8) show f/e is within o(1) of one of ±(b-a_N)/sqrt(2) in baseline norm. The kernel is simple: otherwise a nonzero combination of two independent kernel heads could be chosen with its truncated polynomial orthogonal to that line, contradicting the uniform positive rank-two gap off the line and (8).

The frozen raw derivative, equation (11) in the growing-order manuscript, gives

    partial_L A_actual(f^2) <= -(c3 log q)e^2.             (9)

Indeed b has baseline mass tending to one at lattice index j=1, while a_N has negligible mass at j=0,1,2,3 by evaluation Riesz vectors and low-degree concentration. At least 1/2-o(1) of the kernel direction's mass is at j>=4. Thus the baseline derivative divided by log q is at most -(2-o(1))e^2, the leading perturbation derivative contributes +(1+o(1))e^2, and all other terms are o(e^2). This uses fixed polynomial coefficients, not differentiation of a moving eigenbasis.

For every n, the positive monomial structure (powers t^a delta^b with a+b<=n) gives

    |partial_L s_n| <= n log(q) s_n,
    |partial_L^2 s_n| <= n^2 (log q)^2 s_n.                (10)

The normalized raw derivative matrix divided by log q is therefore entrywise bounded by (i+j)R_ij in absolute value. For omitted pairs with at least one index >=N and both >=m, use the Gaussian tail row/column sums and (6), specifically ||(1+j)(v_k)_(>=N)||_2<=C(1+L)q^(-beta1(N-N0)/2)e, to obtain o(e^2). If the other index is <m, the cross Gaussian envelope times the head bound gives at most C q^(L^2/4)e^2 times a polynomially weighted Gaussian tail starting at N-m. Choose C_* sufficiently large that this is q^(-c4 L^2)e^2. These bounds sum over all j>=N and have no k factor. Normalization derivative terms vanish on the kernel of R_k; (9)-(10) prove a strictly negative crossing derivative on its simple nullspace.

Every finite PSD singularity for k>=k0 lies in (2): full Stieltjes positivity makes all finite sections strictly positive through z_* by unbounded support. Thus every such singularity crosses downward. Closedness, the initial positive interval, and permanent upper exclusion by the k0 section imply the full PSD set is exactly one interval. The growing-order theorem handles k<=k0, so a single threshold in B works for every k.

## 4. Physical mass and arbitrary gaps

The infinite unshifted operator is coercive throughout (2) by Section 3 of the uniform infinite theorem (bounded Lambda_inf), uniformly in physical K. Up to z_* use the established full Stieltjes law. Thus every finite unshifted block is PD where the order-k first shifted section is PSD. For k<k0 use the growing-order theorem.

Every higher-shift block is strictly PD up to z_k by the positive horizontal shift identity of the fixed-order manuscript: its base uses z'=p^(s-1)z<z_k. At the endpoint the first shifted order-(k-1) block is PD: if singular, a polynomial f of degree <=k-2 in its nullspace belongs to the order-k PSD nullspace. Orthogonality against Xf implies its zero energy in the second shifted block, impossible. All smaller blocks follow. Apply the established solid-minor criterion to get TP_k in the interior, TN_k by continuity at the endpoint, and failure beyond by a negative principal minor. The endpoints strictly decrease (order k is PD at z_(k+1)), are bounded below by z_*, and their limit equals z_* by the infinite Stieltjes criterion.

## 5. Uniform exponential finite-to-infinite approach

At L=L_* take the actual shifted infinite kernel v, normalized by e=1 in its baseline head Schur energy. Freeze the raw coefficients f_i=v_i/sqrt(s_(2i)(L_*)). For k>=k0 define F_k(X)=sum_(i<k) f_i X^i. The kernel property and (3) give

    0 <= A_(L_*)(F_k^2)
       = v_(>=k)^T R(L_*)v_(>=k)
       <= C q^(-2 beta0(k-N0)).                           (11)

The infinite kernel has negative raw crossing derivative <=-c log q in this relative energy normalization: the degree-<N derivative and discarded-pair argument of Section 3 applies with v_inf (also the established infinite crossing proof). By (10), (3), and the same omitted derivative estimates,

    partial_L A_(L_*)(F_k^2) <= -c' log q                  (12)

uniformly for every k>=k0.

For Taylor's theorem at fixed raw coefficients we prove, uniformly for k>=k0 and 0<=u<=1/(L_*^2 log q),

    |partial_L^2 A_(L_*+u)(F_k^2)|
                    <= C L_*^2 (log q)^2.                 (13)

All s_n decrease as L increases, so (10) at L_*+u bounds omitted pairs beyond N by (i+j)^2 (log q)^2 R_ij(L_*) |v_i v_j|. The Gaussian tail/cross estimates and weighted localization as in Section 3 make their total o((log q)^2), absorbing the additional polynomial factor. It suffices to bound the derivative of the fixed polynomial F_N.

Its baseline energy remains bounded because the weight ratio w_j(t')/w_j(t)=(t'/t)^j F(t)/F(t')<=F(t) for t'<=t. Its baseline second derivative divided by (log q)^2 is the integral against w_j of [(j-m_t)^2-Var_t(j)]F_N(q^j)^2. The integral of j^2 is O(L_*^2) times the baseline norm: the positive multiplication trace on degree <N bounds its normalized first X moment by q^(C L_*), hence the mass of j>=C L_*+a by q^(-a). Summing the tail proves the second-moment bound. Fixed moments of the original weights themselves are bounded.

For the perturbation second derivative use the same product expansion and estimates (8)-(10) of the growing-order proof. The amplitude stays bounded on this tiny interval by its product derivative bound O(L_* log q). Differentiating the first variation twice inserts at most fixed-degree polynomial weights in j (its j=0 derivative term is bounded by C Lambda). Evaluation-only terms remain bounded by delta q^O(L_*). Differentiating the second variation twice uses weight derivatives through order four, again bounded by C(1+j)^4 w_j from the explicit weights and bounded moments; the same weighted derivative estimates bound this contribution by C delta^2 A_N^2. Differentiating the positive omitted monomials of delta order >=3 twice costs at most (2N)^2, absorbed into q^O(L_*), so the bound remains C delta^3 A_N^2 q^O(L_*). With delta A_N=O(sqrt(t)) and B/L_* large these contributions are bounded. This proves (13), without differentiating an uncontrolled error.

Choose u_k=C2 q^(-2 beta0(k-N0))/log q with C2 large compared to the constants in (11)-(12). Since k>=k0>=N+C1 L, for large B it is <=1/(L_*^2 log q). Taylor's theorem yields A_(L_*+u_k)(F_k^2)<0 (the quadratic remainder is o(u_k log q)). Therefore L_k<L_*+u_k. Since N0<=M sqrt(B) for a fixed M (increase M to include k0 as needed), this gives (1) with beta=2 beta0. Strict L_k>L_* follows from positivity of every finite section at z_*.

Finally for k>=k0, L_k-L_*=o(B^(-1/2)) by squeeze. The stronger finite-product error also extends: at the infinite kernel the relative-energy and localization errors on <N are O(q^(-cL_*)) by the estimates of the uniform manuscript and the rank-two form, so Lambda_N(L_*)=1+O(q^(-cL_*)). The product truncation ratio transfers this bound to Lambda_inf. The sharper N0 version of (1), with k>=k0 and k0-N0>=cL_*, and the logarithmic derivative O(L_* log q), give Psi_k(L_k)=1+O(q^(-c'L_*)). Thus the finite-product root-location formula covers arbitrary diverging orders; the critical crossover is unchanged and the supercritical o(1/sqrt(B)) separation has no upper order bound.

This analytic companion has explicit prior dependencies, no new numerical proof premise, no independent review, and no new original-problem count. General q,rho connectedness, near-unit uniformity, unbounded-q uniformity of the finite-order theorem, and the original coefficientwise problem remain open.
