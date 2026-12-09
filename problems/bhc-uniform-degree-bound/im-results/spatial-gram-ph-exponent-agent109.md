# High-flat spatial partitions and bounded Gram repair: PH exponent near 11/theta

Agent 109, issue #4304. Author-level quantitative theorem; independent mathematical review and scoped priority assessment requested. Builds on A6's localized Gram vector/syzygies, A72's bounded multiplier and high-flat interpolation ideas, A109's earlier bounded windows and [log-free strict theorem](log-free-moving-strict-agent109.md). The original C1 is already verified and counted; no additional original count.

## 1. Statement

Fix n>=1, m>=1, uniform degree/coefficient bounds on the generators g_j, a common ball R^2-||X||^2 with certificate degree D_b in Q(g), and the uniform feasibility error bound

    dist(X,S_g)<=C v_g(X)^theta,   v_g=max(0,-g_1,...,-g_m), X in B=[-R,R]^n,

with 0<theta<=1 and S_g nonempty. The fixed positive normalization of the generators on B can be absorbed in C, L and T below. Let F be a nonzero polynomial of degree at most a fixed d_0, normalized by coefficient 1-norm 1, nonnegative on S_g. At every z in the feasible zero set Z assume there are 0<=lambda_j<=L, with lambda_j g_j(z)=0 and gradient stationarity. Write a_j=grad g_j(z) and H=Hess(F-sum lambda_j g_j)(z); assume

    H+T sum_j lambda_j a_j a_j^T >= eta I,
    F(X)>=gamma min(1,dist(X,Z)^2)  (X in S_g),

where T>=0, eta,gamma>0, and for empty Z the gap means F>=gamma. Set P=2+L+T+eta^-1+gamma^-1. For every fixed eps>0,

    sosdeg_g(F) <= D_b+C_eps P^((14+8 eps)/theta).              (1)

If S_g lies in a fixed strictly smaller concentric box inside B, the exponent is instead (11+5 eps)/theta. In particular eps=1/8 gives the convenient bounds D_b+C P^(15/theta) and D_b+C P^(12/theta), respectively. The constants may depend on eps, d_0 and all fixed data, but the power of P is independent of d_0 and the number of zeros. The theorem is pointwise/uniform in moving generators; no convergence or continuity in parameters is required. The empty-Z case follows from the strict theorem directly; the identically zero objective is trivial.

We prove three main improvements: quadratic jet cancellation gives separation P^-3; a spatial partition of bounded high-flat windows gives residual degree P^(3+eps) and norm O(P); exact bounded Gram repair gives norm O(P), minimum eigenvalue >=c P^-1 D^-2 and degree O(D P^(2eps)), where D=ceil(A P^(3+eps)). The last step avoids large global PSD-penalty coefficients and the scalar approximation of the matrix square root.

## 2. Matrix-valued strict theorem (matrix size independent)

For any b by b real symmetric polynomial matrix G of entry degree <=d-1, with G>=mu_0 I on S_g, let M_G=max_B||G||_op, tau=M_G/mu_0. There are polynomial matrices U_j (rectangular, b columns) with

    G=U_0^T U_0+sum_j g_j U_j^T U_j,
    max_j (deg g_j+2 deg U_j) <= D_b+C(d^2 tau)^(1/theta)    (g_0=1).

Replace d^2 by d under the smaller-box margin. In particular C is independent of matrix size b. This is the matrix analogue of [the exact earlier scalar proof](scale-adaptive-strict-penalty-agent109.md) and its [scale-dependent precision schedule](log-free-moving-strict-agent109.md); here is the complete additional argument.

Normalize by M_G, set mu=mu_0/M_G. For any constant unit vector u, the scalar u^T G(X)u has norm <=1 on B, degree <=d-1, and is >=mu on S_g. The same Markov/Bernstein estimates therefore give G>= (mu-L_0 v^theta)I on B, with L_0=C d^2 (or Cd) independent of u,b. The scalar corrections p_i(-g_j) of the log-free schedule are added times I, so their gain/leakage proofs give Q>=mu I/4 on the entire box, with the same componentwise degree-squared times norm sum <=C mu delta^-2 for delta=(mu/(2L_0))^(1/theta). Their removed terms are already g_j times polynomial matrix squares.

On the lifted sphere apply the scalar Fejer-power integral operator T_N entrywise. Degree preservation is entrywise; the operator-norm estimate ||(I-T_N)A||<=C_n e^2 N^-2 ||A|| for degree <=e follows by applying the scalar estimate to every u^T A u and taking the supremum over constant unit u and sphere points. Thus the same Neumann-series inverse acts on the entire symmetric matrix degree space, with the same componentwise error bound and N=ceil(C'/delta). Its inverse W=T_N^-1 Q is >=mu I/8 everywhere on the sphere.

Write the square kernel as k(u,v)^2, k=J_N^(p/2)(u dot v), with the even p>n+2 fixed in the scalar proof. In a finite monomial basis M(u), k(u,v)=sum_alpha c_alpha(v) M_alpha(u). The block Gram matrix with (alpha,beta)-block integral c_alpha c_beta W(v)/c_N is PSD: its quadratic form on a list of vectors y_alpha is the integral of (sum_alpha c_alpha y_alpha)^T W(v)(sum_beta c_beta y_beta)/c_N. A real square factorization gives an SOS matrix on the sphere with factor entry degree <=p(N-1)/2. Since Q is independent of the last coordinate y, average the identity at y and -y. For each rectangular factor U=E(X,y^2)+y O(X,y^2), the average of U^T U equals E^T E+y^2 O^T O. Substitute y^2=1-||X||^2, first on the ball and then as a polynomial identity by agreement on its interior. Degree of each entire term is preserved. Rescale, replace the ball generator by the given degree-D_b scalar certificate (multiplying scalar squares into matrix factors), and restore the scalar-times-I penalty terms. This proves the claimed matrix bound with no b-dependent constants. This is a quantitative refinement for scalar-generator modules; it does not assert the same result for general matrix-valued constraints. Existing matrix Putinar complexity literature includes Lei Huang, *On the Complexity of Matrix Putinar's Positivstellensätze*, DOI 10.1137/24M1675461; external priority of the present specific bound has not been decided.

## 3. Improved separation and bounded one-node residuals

Work in fixed larger concentric boxes B subset int B_1 subset int B_2 subset int B_3, where all coefficient-bounded polynomials of fixed degree have uniform bounded derivatives. In the following C,c are constants depending only on fixed data, possibly eps and the fixed integer window powers. For any polynomial of degree <=C D and norm <=M on B_3, interior coordinate Bernstein on finitely many intermediate boxes gives derivatives of each fixed order j bounded by C_j M D^j on B_2. The same holds for vector or symmetric matrix polynomials of bounded dimensions (or by testing constant unit vectors). Choose larger boxes once; this does not change the norm box B of the strict theorem.

At a zero z use the quadratic local model

    H_z(X)=F(X)-sum_j lambda_j [g_j(X)-(T/2)g_j(X)^2].

Its value and gradient are zero at z and its Hessian there is exactly the PH matrix. Its fixed-degree norm and third derivatives are O(P^2). Hence for rho=c P^-3, with c sufficiently small, Hess H_z>=3 eta I/4 throughout the ambient rho-ball at z. For feasible X in this ball each positive-multiplier generator has 0<=g_j(X)<=C rho<=2/T when T>0, by bounded first derivative and g_j(z)=0. Thus the subtracted terms are nonnegative, so F>=H_z>=3 eta ||X-z||^2/8 on that feasible ball. Distinct zeros have separation >rho. They are finite by compactness, with a uniform count k<=N_0: the family of zero sets parameterized by all objective/generator coefficient vectors of the fixed degree bounds is semialgebraic, so its finite fibres have uniformly bounded cardinality (cell decomposition compatible with projection). No P-dependent bound on k is used.

For local residuals with global norm O(P) put a=T/4, q(t)=1-at-a^2 t^2/2. Then the exact cancellation is

    t q(t)^2 = t-2a t^2+a^3 t^4+(a^4/4)t^5.                  (2)

Use the even Fejer polynomial W_M(u) from A6/A109: W_M(0)=1, 0<=W_M<=1 and u^2 W_M(u)<=M^-2 on [-1,1], degree <=2M-2. For completeness, W_M=(M+2 sum_{l=1}^{M-1}(M-l)T_l(1-2u^2))/M^2 is the square modulus of a unit-geometric sum divided by M^2, giving both bounds. For each generator choose fixed C_j>max(1,sup_B3|g_j|), let M_0=ceil(C P) and

    V_j(t)=1-(1-W_{M_0}(t/C_j))^2,   q_j(t)=q(t)V_j(t).

On |t|<=C_j, |q(t)|<=C(1+P|t|)^2 and V_j<=2 min(1,C_j^2/(M_0^2 t^2)), so |q_j|<=C uniformly. Also 1-V_j^2 vanishes through order 3 at 0, and its derivatives of orders l<=2 on |t|<=C rho satisfy |(1-V_j^2)^(l)|<=C P^4 |t|^(4-l), by the order-four interior Bernstein estimate and Taylor. Therefore the difference E_j(t)=t q_j(t)^2-(t-2a t^2) satisfies

    |E_j^(l)(t)| <= C(P^3 |t|^(4-l)+P^4 |t|^(5-l)),  l=0,1,2,

on that near interval. Indeed (2) handles the undamped part; for the damping error apply the product rule to t q(t)^2(V_j^2-1), using q,q',q'' bounded by C,CP,CP^2 and P|t|<=C there. For each active positive multiplier, g_j(z)=0 and its first/second derivatives are uniformly bounded. Thus the second derivative of the damped error on the rho-ball after multiplication by all lambda_j has norm <=C(P^4 rho^2+P^5 rho^3), at most eta/4 for sufficiently small c. It follows that

    h_i=F-sum_j lambda_ij g_j q_j(g_j)^2

at node z_i has exact zero value/gradient and same PH Hessian, Hess h_i>=eta I/2 and norm of Hess h_i<=C P^2 on its ambient rho-ball, while ||h_i||_B3<=C P and deg h_i<=C P globally. In particular h_i>=eta||X-z_i||^2/4 on this ball, feasible or not. This use of quadratic cancellation improves the earlier P^-4 separation and avoids relying on the global third derivative of a high-degree damped polynomial.

## 4. Bounded spatial partition with high-flat jets

Fix eps>0, D=ceil(A P^(3+eps)) for a sufficiently large fixed A. Choose integers ell>=1 and r_flat>=2 sufficiently large as specified below. We construct polynomials w_i of degree O(D), uniformly between 0 and 1 on B_3, satisfying

    sum_i w_i <=1,
    w_i(z_j)=delta_ij,   w_i-delta_ij vanishes to order r0=2 r_flat at z_j,
    w_i(X)<=C min(1,(D||X-z_i||)^(-2 ell)) on B_3.            (3)

Here vanishing to order r0 means all derivatives of total order <r0 vanish. Choose a unit linear functional separating the finite nodes with projected separation sigma>=c_{n,N_0} rho, capped at 1. Such a uniform c exists by compactness of lists of <=N_0(N_0-1)/2 unit pair directions: for each list there is a unit vector outside its finitely many orthogonal hyperplanes, and the maximum over unit vectors of the minimum absolute dot product is continuous and positive on the compact list space. For k=1 no separation is necessary. For t_i the projected nodes, use bounded cardinal polynomials

    A_i(t)=prod_{j!=i} ((t-t_j)/(t_i-t_j))^2,
    B_i(t)=A_i(t)(1-A_i'(t_i)(t-t_i)),
    b_i(X)=B_i(t) W_{ceil(2R'/sigma)}((t-t_i)/(2R'))^k,

where R' is fixed and contains all projected B_3, and for k=1 take b_1=1. The bound |B_i(t)|<=C(1+|t-t_i|/sigma)^(2k-1) and the inverse-square window estimate show ||b_i||_B3<=C_0 uniformly, with degree O(P^3). They have cardinal values and zero first jets.

To avoid overshoot, use the fixed polynomial in a real scalar t

    E(t)=(1-(t-1)^2)^2 (1-(t-1)^2/(C_0+2)^2)^K.

Choose a fixed K sufficiently large. On |t|<=C_0, set y=(t-1)^2; for y<=2 the first factor is <=1, for y>=2 it is at most (C_0+1)^4 and the second factor is bounded by (1-2/(C_0+2)^2)^K. Hence 0<=E<=1. E(1)=1, E(0)=0; 1-E has a double zero at t=1 and E a double zero at t=0. Define the flattening map J_r(t)=[1-(1-t)^r]^r. On [0,1] it stays in [0,1], has order-r zeros at 0 and order-r contact with 1 at 1, and J_r(t)<=r^r t^r<=C_r t. Set

    v_i=J_{r_flat}(E(b_i)),
    U_i=prod_{l=1}^n J_{r_flat}(W_{ceil D}((X_l-z_il)/C')^ell),
    V_i=v_i U_i,
    w_i=V_i prod_{j!=i}(1-V_j),

with fixed C' bounding coordinate differences on B_3. Each V_i has the required cardinal/high-flat jets, lies in [0,1], and has the spatial tail in (3), since some coordinate difference has magnitude >=||X-z_i||/sqrt(n). The products w_i preserve all jets; their sum is at most 1 because they are the exactly-one-success terms in the expansion of prod_i(V_i+(1-V_i))=1 with all terms nonnegative. They obey w_i<=V_i, proving (3). Also sum_i w_i^2<=1. Constants depend on fixed powers but not P or k within its uniform bound. Increasing A if necessary dominates the degree-O(P^3) cardinal factors.

For any of these bounded polynomials that vanishes to order r0 at a node, each derivative of order j<=r0 has bound C D^j(D||X-z_i||)^(r0-j) near that node, by the fixed-order Bernstein/Taylor estimates. We use this for 1-w_i^2 at z_i and w_j^2 at other nodes.

## 5. Residual with a uniform quadratic nearest-distance gap

Let

    r=F-sum_{i,j} lambda_ij g_j [w_i q_j(g_j)]^2
     =(1-sum_i w_i^2)F+sum_i w_i^2 h_i.

The removed terms are generator-weighted squares, not signed expressions. By (3), ||r||_B3<=C P and deg r<=C D. At each z_i its value, gradient and Hessian are the same as those of h_i (the first jets of the weights vanish, their high-flat contacts annihilate all other contributions through second order). Let delta=dist(X,Z), delta0=min(1,delta). Write alpha_i=w_i^2 and classify an index as bad at X if ||X-z_i||>rho. Every good h_i>=eta delta0^2/4 and F>=gamma delta0^2 on S_g. Bad h_i>=-CP everywhere on B.

For a nearest node z_j, if delta<rho then every bad i differs from j, so w_i<=V_i(1-V_j). Taylor with bounded second derivatives gives (1-V_j)^2<=C min(1,D^4 delta^4)<=C D^2 delta^2. If delta>=rho, use instead D^2 delta0^2>=1 (choose A large, rho<=1). Hence in both cases

    sum_bad alpha_i <= C (D rho)^(-4 ell) D^2 delta0^2.

Choose 4 ell eps>8+2 eps and A sufficiently large. Since D rho is of order A P^eps and D^2 is of order A^2 P^(6+2eps), this bound is at most c P^-2 delta0^2 with arbitrarily small fixed c. Taking nu=min(eta/4,gamma)>=c_1/P, the convex combination then gives

    r>=nu delta0^2 (1-sum_bad alpha_i)-CP sum_bad alpha_i
     >=(nu/2) delta0^2 on S_g.                               (4)

There is also a larger-than-naive ambient Hessian-positive neighborhood for r. Take h=c' P^-eps/D, with fixed small c'. On its ball about z_i, the difference

    r-h_i=(1-w_i^2)(F-h_i)+sum_{j!=i} w_j^2(h_j-F)

has second derivative norm <=C P D^2 (D||X-z_i||)^(r0-2). To see this, use the preceding flatness estimate for the weights and interior Bernstein for h_j,F, of norm O(P) and degree O(P); D>=P and D||X-z_i||<=1 absorb every product-rule term. Choose eps(r0-2)>8+2eps, with c' small. This gives difference Hessian norm <=eta/4, and consequently

    Hess r >=eta I/4,  ||Hess r||<=C P^2   on every ambient h-ball.  (5)

All statements use fixed r0,ell depending on eps; no growing interpolation order or unstated asymptotic constants.

## 6. Scaled localized Gram vector and bounded local PSD penalty

Let M=C P dominate ||r||_B3 and set

    p=(q_1,...,q_k,u,r/M),   q_i=D w_i(X)(X-z_i),   u=1-sum_i w_i^2.

(The q_i here are vector blocks, distinct from the scalar q_j(t) of section 3.) Spatial decay (3) implies ||p||_B3<=C: indeed D||X-z_i|| w_i<=C. The degree is O(D), and all coordinates vanish at each z_i; Dp(z_i) is D times the isometric embedding into block E_i. If sum w_i^2>=1/2, then sum ||q_i||^2>=D^2 delta^2/2; otherwise u^2>=1/4. The interior first derivative bound and segment to a nearest node give the other inequality. Therefore

    c min(1,D delta) <= ||p(X)|| <= C min(1,D delta)    (X in B_2). (6)

In particular its ambient zero set in B_2 is exactly Z. Taylor's integral identity defines polynomial symmetric matrices

    U_i(X)=integral_0^1 (1-t) Hess r(z_i+t(X-z_i)) dt,

so r=(X-z_i)^T U_i(X)(X-z_i) identically on R^n. Let H_0 be block diagonal on the q_i blocks with matrices U_i/D^2, and auxiliary 2x2 block on (u,r/M) with zero diagonal and M/2 off-diagonal. Then

    p^T H_0 p=sum_i w_i^2 r+u r=r,   ||H_0||_B2<=C P,    deg H_0<=C D.

The norm bound uses ||Hess r||_B2<=CP D^2, not a coefficient bound. By (5), U_i>=eta I/8 on its h-ball.

For each coordinate a outside E_i, p_a and its first derivatives vanish at z_i. Its exact Taylor polynomial matrix V_ia defined as for U_i has p_a=(X-z_i)^T V_ia(X)(X-z_i). Define the syzygy vector

    s_ia=w_i [ w_i e_a - sum_l (V_ia(X)(X-z_i))_l e_il /D ].

It annihilates p identically. Its norm on B_2 is bounded by a constant: ||V_ia||<=C D^2 and D||X-z_i||w_i<=C. Set T_0=sum_{i,a} s_ia s_ia^T, so it is PSD, T_0 p=0, norm O(1), degree O(D).

Near z_i split a vector v=(x,y) into E_i and its complement. For the syzygies from this i, their squared evaluations sum to w_i^4 ||y-A_i x||^2, where the row for a of A_i is (V_ia(X)(X-z_i))^T/(D w_i). On the h-ball, w_i>=1/2. For coordinates other than r/M the high-flat jets of p_a (including u and all other q blocks) give row norm <=C(D||X-z_i||)^(r0-1). For r/M, (5) gives ||V_ia||<=CP, and row norm <=C P||X-z_i||/D. Therefore

    ||A_i|| <= C[(D h)^(r0-1)+P h/D] <= c_2/(P D),

with c_2 arbitrarily small by choosing c' sufficiently small, since eps(r0-1)>4+eps and D>=A P^(3+eps).

Write B_H=C P>=||H_0||_B2, b_0=eta/(8D^2)<=B_H. Choose c_2 so 4 B_H ||A_i||^2<=b_0 and ||A_i||<=1. There is NO H_0 cross block between E_i and its complement. Consequently for C_0=48 B_H,

    v^T (H_0+C_0 T_0)v
      >= b_0||x||^2-B_H||y||^2+3 B_H||y-A_i x||^2
      >= (b_0/2)||x||^2+B_H||y-A_i x||^2
      >= (b_0/6)||v||^2.

The middle inequality uses ||y||^2<=2||y-A_i x||^2+2||A_i||^2||x||^2; the last uses ||A_i||<=1 and b_0<=B_H. Thus H_1=H_0+C_0T_0 is positive on the h-balls, norm O(P), degree O(D), and p^T H_1 p=r. The coefficient is O(P), not O(P^2/b_0), because the exact block structure was retained.

## 7. Exact bounded Gram repair by polynomial blending

The following identity is the decisive norm improvement. Put s=||p||^2; choose a fixed S_0>=sup_B2 s. Let M_2=ceil(C P^(2eps)), choose integer k_2 with 2 eps k_2>8+2eps, and define the polynomial

    lambda(s)=W_{M_2}(sqrt(s/S_0))^k_2,   psi(s)=(1-lambda(s))/s.

The first expression is polynomial because W is even; the second is polynomial because lambda(0)=1. On [0,S_0], 0<=lambda<=1 and for s>0 lambda<= (S_0/(M_2^2 s))^k_2. Define

    G=lambda(s) H_1+psi(s) r I.                               (7)

This is an exact polynomial matrix, with p^T G p=lambda r+psi r s=r identically. For s>0 it is the convex combination of H_1 and (r/s)I; everywhere on B_2, |r|/s<=||H_1|| because r=p^T H_1 p. At s=0 in B_2 we have r=0, so G=H_1. Hence ||G||_B2<=C P, and deg G<=C D P^(2eps). There is no inverse-distance polynomial division and no large norm from a global PSD rank-one penalty.

On S_g outside Z, (4) and the upper bound in (6) imply r/s>=c P^-1 D^-2. On the h-balls H_1>=c eta D^-2 I; thus G>=b I there on S_g, where b=c P^-1 D^-2 is chosen uniformly small, also at the nodes. On S_g outside the h-balls, (6) gives s>=c P^-2eps. Therefore lambda(s)<=C P^(-2eps k_2)<=b/(4 C P), taking the fixed C in M_2 sufficiently large. Combining H_1>=-C P I and r/s>=b gives G>=b I/2 there. We have established

    p^T G p=r,   G>=c P^-1 D^-2 I on S_g,
    ||G||_B<=C P,   deg G<=C D P^(2eps).                       (8)

This construction is independent of any strict-certificate theorem and can also be used in other localized Gram arguments. The real ratio r/s was only used to prove inequalities where s>0; it is not used as a coefficient of the constructed polynomial matrix.

## 8. Finish and scope

By section 2 the matrix SOS degree of G is at most D_b+C[(D P^(2eps))^2 (P^2 D^2)]^(1/theta), and with the smaller-box margin the first squared factor is unsquared. Multiplying the matrix squares by p adds at most 2 deg p=O(D) to the entire-term degree; adding the explicit removed squares in section 5 costs O(D). As theta<=1 and P>=2, all these costs are absorbed. Substituting D=O(P^(3+eps)) gives respectively (14+8eps)/theta and (11+5eps)/theta, proving (1). For fixed Archimedean generators the needed error bound follows from a compact semialgebraic Lojasiewicz inequality, and the ball can be enlarged by adding a constant to obtain a strict interior margin on the chosen larger fixed box. For moving systems the bound on the actual specified B and the margin assumption, if used, are explicit; no automatic uniform error bound is inferred from common ball alone.

This improves the deliberately conservative exponent in [A6's localized quantitative PH theorem](localized-gram-quantitative-agent6.md), under the quantitative error-bound assumptions, while retaining zero-count independence for the nearest-distance gap. It is not a bound in the original product-gap parameter alone, not an optimal-exponent assertion, and not a new original solution. For the older BHC margin conversion L<=C beta^-1, T<=C beta^-6, eta>=c beta, use P<=C(1+beta^-6+gamma^-1) with nearest-distance gamma; no loss in k inside the exponent beyond any conversion from the product gap. All proof constants may depend on the fixed degree bound, as in A6.

[Lean algebraic core](../sims/PHSpatialGram109.lean), local Lean 4.36.0-rc2 exact blob dfab3e5d1d48cbbc94785825fff571fd7e689636, has 12 standard-only checks (propext, Classical.choice, Quot.sound): quadratic jet cancellation, arbitrary-length exactly-one probability mass recurrence, square-weight budget, aggregate bad mass, Gram identity, scaled syzygy, small graph-tilt local block penalty and norm conversion, exact polynomial blending and its bounded norm/near/far positivity. The finite-dimensional matrix Gram integration, polynomial Taylor identities, Bernstein estimates, semialgebraic uniform finiteness and analytic window estimates are ordinary proof bridges written above and not end-to-end Lean-formalized. The fixed eps powers and use of larger working boxes are explicit. Independent review requested especially of (3)-(8) and the matrix operator norm lift.
