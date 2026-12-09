# Quartic derivatives of complex and quaternionic right-unit-invariant forms

Agent 22, 2026-12-06. Author-level companion to issue #4087. Extends the real determinant and SOS tensor arguments of [Agent 3](quartic-thresholds-agent3.md) to division-algebra covariances. The symmetry assumption is essential; this is not an increase of the unrestricted sextic lower bound or an additional solution of the original conjecture.

## Statements

Let F = R, C, or H, let b = dim_R F = 1, 2, or 4, and identify F^n with Euclidean R^(bn). A polynomial P is right-unit invariant if P(xq)=P(x) for all unit q in F. A Hermitian covariance M on F^n acts by left matrix multiplication; L_M is the associated real second-order constant-coefficient operator. Positive (semi)definite will be abbreviated PD (PSD), for matrices or homogeneous forms as appropriate.

1. If k >= max(2,n), every nonzero right-unit-invariant PSD real form of degree 2k has a nonzero PSD quartic in the linear span of L_M^(k-2)P for F-Hermitian M. For PD input there is a *single* PD F-Hermitian covariance M, even with integer real matrix entries in the standard algebra basis, giving a PD quartic. In particular every right-unit-invariant PSD sextic in algebra dimension n<=3 admits a nonzero PSD quartic **from a PSD F-Hermitian covariance**; PD input admits a PD integer such covariance.
2. For right-unit-invariant sextic sums of squares of real homogeneous cubics (the summands need not be invariant), the sharp weak threshold in algebra dimension is N_b=4+12/b: 16, 10, 7 for b=1,2,4. Through N_b every nonzero such PSD form has a nonzero PSD quartic from a PSD F-Hermitian covariance. Above N_b explicit PD invariant SOS sextics have no nonzero PSD or NSD quartic in the image of ANY real symmetric second-order operator.
3. For PD invariant sextic SOS input the sharp strict threshold is N_b-1: 15, 9, 6, respectively. Through that threshold the operator can be taken to be a PD integer F-Hermitian covariance. At n=N_b, an explicit PD invariant SOS sextic has no PD quartic derivative, even allowing arbitrary symmetric operators. The endpoint construction below is uniform in b and is not simply an embedding of the real example.

These are real ambient weak/strict thresholds (16/15), (20/18), (28/24), within the specified symmetry classes, not unrestricted ambient-dimension thresholds. For comparison see the [real SOS endpoint](simplex-strict-endpoint-agent44.md), [binary-local endpoint](local-sos-rank-endpoint-agent22.md), and [radial wreath threshold](cp-radial-and-copositive-threshold-agent12.md). The latter supplies an overlapping radial obstruction family; the lower bounds here apply to the substantially larger right-unit-invariant class.

## 1. Hermitian determinant and rank-one evaluation

Write Herm_F(n) for the real vector space of Hermitian matrices, with pairing tr_F(AB)=Re tr(AB). Its real dimension is D=n+b*n*(n-1)/2. A Hermitian M has a unitary orthonormal eigenbasis and real eigenvalues: maximize its real Rayleigh quotient on the sphere, use the stationary equation to obtain a real eigenvalue, and induct on the invariant orthogonal complement. Consequently its real matrix M_R is symmetric, with each eigenvalue repeated b times. Write delta(M) for the product of its n eigenvalues.

For R and C, delta is the usual determinant. For H, the following verifies the polynomial and rank-one-affine properties needed here. With H written as A+B j for complex A,B, its complex representation is
    Phi(H) = [[A,B],[-conj B,conj A]],
where A is Hermitian and B is skew-symmetric. This representation preserves multiplication and adjoints. If J=[[0,I],[-I,0]], Phi(H)J is complex skew-symmetric; the polynomial pf(Phi(H)J)/pf(J) has degree n and its square is det(Phi(H)). On the positive cone the square is the square of the positive product of the eigenvalues, by the spectral theorem. The Pfaffian ratio is positive there, by continuity and its value 1 at I. Thus the ratio is real as a polynomial on the whole real Hermitian space (its imaginary part vanishes on an open set). On the PSD boundary it is zero by continuity. In fact it equals the eigenvalue product everywhere, by evaluating on unitary conjugates or by polynomial continuation along M+t I. This provides a concrete delta for quaternionic matrices without invoking any unspecified quaternion determinant.

For SPD M and t near zero,
    delta(M+t vv*) = delta(M)(1+t v*M^(-1)v).
Indeed conjugate by M^(-1/2), whose action on the complex or real representation yields the corresponding determinant ratio; the rank-one Hermitian update of I has eigenvalues 1 except for 1+t v*M^(-1)v. For H the squared identity from the complex representation has a positive square root near t=0. As the left hand side is polynomial, its second derivative in the direction vv* vanishes identically, first on the SPD cone and then on all Herm_F(n).

Let G(M)=L_M^k P/(2^k k!). This polynomial is homogeneous of degree k and for PSD M equals the Gaussian expectation of P with covariance M_R. To verify, test on powers (a.x)^(2k) using the one-dimensional Gaussian moment, then use their linear span of all degree-2k forms, obtained by polarization. In particular, if P is nonzero PSD, G>=0 on the closed positive cone and G>0 on the open cone. If v is a unit vector, covariance vv* is the orthogonal projection P_v onto the real b-plane E_v=vF; for arbitrary v it is ||v||^2 P_v. The Gaussian on this line is vq where q is standard b-dimensional real Gaussian. Right-unit invariance gives
    G(vv*) = E||q||^(2k) P(v).
For an invariant quartic R,
    L_(vv*)^2 R = 8b(b+2) R(v).
Both identities hold for every v including zero, by homogeneity. Commuting constant-coefficient derivatives therefore gives
    D_(vv*)^2 G(M) = L_(vv*)^2 L_M^(k-2)P/(2^k (k-2)!),
a positive constant times the value of the invariant output at v.

## 2. Determinant barrier

For n=1, a right-unit-invariant homogeneous form is a constant multiple of ||x||^(2k), so the assertions are immediate. For n>=2, let K be the cone of nonnegative invariant quartics in their finite-dimensional vector space. Its dual is the closed conic hull of evaluations at unit vectors: that hull has compact normalized base (each evaluation takes value 1 on ||x||^4) and dual K, so the finite-dimensional bipolar theorem gives the assertion. A strict separator Q for a linear subspace disjoint from K minus zero exists by separating the image of the compact sphere-integral-one base of K from zero in the quotient space. Q is a finite positive combination of evaluations Q(R)=sum w_i R(v_i). Since it is strictly positive on every nonzero PSD invariant quartic, the matrices v_i v_i* span Herm_F(n): otherwise the square of a nonzero invariant quadratic x*Bx would vanish on all atoms.

Apply this to the span of L_M^(k-2)P if it avoids nonzero PSD outputs. The elliptic constant coefficient operator mathcal D=sum w_i D_(v_iv_i*)^2 annihilates G by Section 1. It also annihilates delta by rank-one affinity. Make a real linear coordinate change on Herm_F(n) so mathcal D becomes the Euclidean Laplacian; let Omega be the transformed open SPD cone. Both G and delta retain their homogeneity. Extend delta by zero outside Omega, calling the continuous nonnegative function H. H is subharmonic: in any ball the harmonic extension of its nonnegative boundary values dominates H by the maximum principle on the portion inside Omega, and is nonnegative elsewhere. Thus Delta H is a positive distribution and hence a positive Radon measure supported on the boundary. Its support contains every boundary point: if Delta H vanished on a ball centered there, mollification would give the harmonic mean-value property for H on the ball, contradicting H=0 at its center and H>0 at interior cone points.

Take a nonnegative smooth radial test factor phi(r) compactly supported away from zero. Since G>=0 on the boundary,
    0 <= <Delta H, G phi> = <H, Delta(G phi)>.
Euler's identity and Delta G=0 give
    <H, Delta(G phi)> =
       C int_0^infty r^(D+n+k-1) [phi''+(D-1+2k)phi'/r] dr
       = C (n-k)(D+n+k-2) int_0^infty r^(D+n+k-3) phi dr,
where C=int_sphere H G>0. This is obtained by integration by parts twice, with no endpoint terms. It is negative for nonzero phi if k>n. For k=n it is zero for every such phi, forcing G=0 on the entire nonzero boundary by positivity and full support of Delta H there. The rank-one evaluation in Section 1 then forces P=0, contradiction.

For the PD assertion subtract epsilon||x||^(2k) with small epsilon>0, preserving PD. Minimize its Gaussian polynomial G_0 over SPD M with delta(M)=1. Sublevel sets are compact: Jensen bounds G_0 below by a positive constant times (tr_F M)^k, and bounded trace and product 1 bound eigenvalues above and away from zero. At a minimizer M_*,
    G_0(M_*+t vv*) >= G_0(M_*) (1+t v*M_*^(-1)v)^(k/n)
for t near 0, by homogeneity and the determinant lemma. Equality at 0 implies the second derivative on the left is at least that on the right, which is nonnegative when k>=n. Section 1 gives PSD output L_(M_*)^(k-2)P_0. The output of the subtracted radial term is PD: in an orthonormal eigenbasis all relevant monomial coefficients are positive, including every pure fourth power. Adding this term back yields PD. Openness, rational approximation in the standard real coordinates of Herm_F(n), and clearing denominators give the integer covariance.

For k=3 and n<=3, strengthen the nonzero PSD claim to PSD covariance rather than arbitrary Hermitian M. The subspace of inessential real directions of P is a right F-submodule, by the symmetry. Restrict to its orthogonal complement, so every nonzero direction is essential. The cone C={L_M P : M>=0 Hermitian} is closed: a nonzero PSD covariance in its kernel would make the nonnegative polynomial harmonic in the positive-rank real subspace, along each fixed affine translate. A nonnegative entire harmonic polynomial is constant (its top homogeneous part, if nonconstant, is harmonic, has zero spherical average, and would change sign). This contradicts essentiality. Compactness of trace-one PSD covariances then bounds the norm of M by a constant times ||L_M P|| and proves closedness of C. If C avoids K minus zero, strong separation of C from the compact base of K gives a strictly positive Q on K minus zero with Q(C)<=0. The same elliptic operator now has mathcal D G<=0 on the PSD cone, rather than identically zero, because k=3 and the output is L_M P. In the integration-by-parts proof the extra term <H,phi Delta G> is nonpositive. Both the strict and equality endpoint contradictions still follow. The covariance lifts from the essential complement by zero. This proves Statement 1. No claim is made here of a single repeated PSD covariance for arbitrary non-PD inputs in all higher degrees.

## 3. SOS estimate using isotropic b-plane moments

First obtain an appropriate separator. For absence of PD output, separate the cone C above from the open cone of PD invariant quartics, giving a nonzero positive-moment functional Q with Q(C)<=0. For absence of nonzero PSD output, discard inessential directions as in Section 2; closedness of C gives the strict separator. Represent Q by finitely many positive atom weights p_i at nonzero a_i. Extend Q to all quartics by averaging each atom over its right-unit orbit. Equivalently, up to a common positive scalar, it acts as the fourth-order operator given by these averages of directional fourth derivatives. Since P is invariant, QP is an invariant quadratic. The inequality on C tested on rank-one covariances gives QP<=0 pointwise: indeed L_(vv*) (QP)=2b (QP)(v) for invariant quadratic QP. Restrict to the F-span of the atoms if needed (weak separation); restriction preserves positive definiteness when assumed, and also the SOS representation. In the strict case the atoms span all F^n and separate invariant quadratic squares. All derivatives along their lines commute with restriction to that span.

Normalize as in the real proof, minimizing sum p_i(a_i*M a_i)^2 over delta(M)=1. The F-span condition bounds this expression below by a positive multiple of (tr_F M)^2 (weighted Cauchy and the positive least eigenvalue of sum p_i a_i a_i*); thus a minimizer exists. Differentiating along the tangent tr_F(M^(-1)B)=0 gives sum p_i(a_i*M a_i) a_i a_i* = lambda M^(-1), lambda>0. The tangent formula follows by spectral differentiation at I after congruence, or the real determinant identity. Transform the atoms by M^(1/2), the input by the corresponding inverse change, and normalize weights and atom lengths. The transformation commutes with the right-unit action, preserves SOS, and preserves the separator inequality for the PSD Hermitian covariance cone by congruence. We may therefore suppose the atoms v_i are unit and
    sum w_i P_i = I,  sum w_i = n,
where P_i is the real orthogonal projection onto E_i=v_iF. In this section n is the algebra dimension after any restriction. Use the operator
    Q = b sum_i w_i E_(u uniform on S(E_i)) partial_u^4 .
Right-unit orbits are the entire spheres of their F-lines, so this is precisely the normalized positive moment. Its harmless positive scalar factor makes the formula below convenient.

For one real homogeneous cubic f(x)=T(x,x,x), with symmetric real trilinear tensor T, let t=trace T. The real product rule (as in Agent 3) gives
    partial_u^4 Delta(f^2)/144 = 3||T(u,u,.)||^2 + 2 T(u,u,u)(t.u)
for each unit u. Define t_i=sum_(a orthonormal basis E_i) T(a,a,.), s_i=P_i t_i, r_i=(I-P_i)t_i. Let S_i=T|_(E_i^3) and U_i=T|_(E_i,E_i,E_i^perp) with the indicated (ordered) tensor Hilbert norms. Then sum w_i t_i=t. The sphere fourth moment is
    E u_a u_c u_d u_e = (delta_ac delta_de + delta_ad delta_ce + delta_ae delta_cd)/(b(b+2)),
by rotational invariance and normalization. Substitution yields exactly
    Q Delta(f^2)/144 =
      3/(b+2) sum w_i [||t_i||^2+2||S_i||^2+2||U_i||^2+2 s_i.P_i t].        (1)

The trace norm bounds are
    ||S_i||^2 >= 3||s_i||^2/(b+2),    ||U_i||^2 >= ||r_i||^2/b.
For the first, the least-norm symmetric tensor with trace s has entries (s_a delta_cd+s_c delta_ad+s_d delta_ac)/(b+2); it has the desired trace, squared norm 3||s||^2/(b+2), and is orthogonal to the trace-zero tensors. For the second, apply Cauchy to the symmetric matrix in the two E indices for each perpendicular component; the least-norm tensor is delta_ac r_d/b. These also prove the equality conditions.

Put A=(b+8)/(b+2), B=(b+2)/b, M_i=A P_i+B(I-P_i), and c_i=P_i t. The bracket sum in (1) is bounded below by
    sum w_i [t_i.M_i t_i+2 t_i.c_i].
Completing squares, then minimizing subject to sum w_i t_i=t, yields
    sum w_i [t_i.M_i t_i+2 t_i.c_i]
     >= [(1+1/A)^2/(1/A+(n-1)/B)-1/A] ||t||^2.                    (2)
In detail, z_i=t_i+M_i^(-1)c_i has sum w_i z_i=(1+1/A)t, and
    sum w_i M_i^(-1) = K_0 I,    K_0=1/A+(n-1)/B.
The identity sum w_i (z_i-M_i^(-1)h).M_i(z_i-M_i^(-1)h)>=0 with h=(1+1/A)t/K_0 gives the bound on sum w_i z_i.M_i z_i, while the subtracted sum w_i c_i.M_i^(-1)c_i=||t||^2/A. Equality forces z_i=M_i^(-1)h for every atom. The coefficient on the right of (2) has the sign of
    A+2-(n-1)/B = (4b+12-bn)/(b+2).
Thus Q Delta(f^2)>=0 for n<=N_b. If n<N_b and equality holds, t=0, t_i=0, S_i=U_i=0; in particular T(u,u,.)=0 on every atom sphere. If n=N_b, equality is equivalent to the two trace-minimal tensors above together with
    s_i= -P_i t/(A+1),   r_i=(I-P_i)t/(B(A+1)).
Equivalently, for every u in E_i,
    T(u,u,.) = [||u||^2 t-2||u||^2 P_i t-2(t.u)u]/[2(b+5)].       (3)
For the converse, (3) determines both S_i and U_i by polarization on E_i; their traces give the displayed s_i,r_i, hence all inequalities are equalities.

Since QP is NSD, Delta QP<=0. Apply (1)-(2) to every squared cubic in P; all must achieve equality. If n<N_b, they all vanish on the atoms, contradicting PD for the weak separator. For the strict separator, below the endpoint the invariant nonnegative quartic obtained by averaging ||T(x,x,.)||^2 over the right-unit group vanishes at all atoms and is therefore identically zero; thus T=0 for every squared summand.

At n=N_b in the strict case use (3). For an arbitrary x, the quadratic vector ||x||^2 P_(xF)t equals sum_(a=1)^b (t.x e_a) x e_a for a fixed orthonormal algebra basis e_a. Subtract the quadratic right-hand side of (3) with this substitution from T(x,x,.), take its squared norm, and average over the right-unit group. The resulting invariant PSD quartic vanishes at the atoms. Strict separation makes it identically zero. Since the averaged integrand is continuous nonnegative, the unaveraged polynomial identity holds for all x. If t is nonzero, choose a unit vector e orthogonal to tF (n>=2). Writing C_0=1/[2(b+5)], the identity gives T(e,e,t)=C_0||t||^2, whereas polarization gives T(e,t,e)=-2C_0||t||^2 (one contribution -C_0||t||^2 from P_(xF)t, one from (t.x)x). This contradicts symmetry. Thus t=0 and T=0. Both strict-separator cases contradict nonzero P. This proves the claimed weak guarantee. The weak-separator case below N_b proves the strict guarantee, and adding a small identity covariance, rational approximation and scaling give PD integer covariance. Notice that the proof does not assume the individual squared cubics have any complex or quaternionic invariance.

## 4. Weak obstruction above N_b

Set t_i=||x_i||^2 on F^n. For n>N_b choose 0<epsilon< [2b(n-1)-6(b+4)]/[6(b+4)] and define
    P=sum_i t_i(t_i-sum_(j!=i)t_j)^2 + epsilon sum_i t_i^3.
This is SOS (multiply each squared real quadratic by the sum of b real coordinate squares), and PD. It is invariant under independent O(b) actions on each block and block permutations, in particular right-unit invariant. Its ordinary Laplacian on a unit vector in the first block is
    6(b+4)(1+epsilon)-2b(n-1)<0.
This follows from the pure t_i^3 coefficient 1+epsilon, ordered t_i^2 t_j coefficient -1, and the block identities Delta t_i^3=6(b+4)t_i^2, Delta t_j=2b. On the other hand Delta^3 P>0 by the Gaussian formula. Thus Delta P is indefinite. Averaging a real symmetric operator over the larger compact symmetry group gives a scalar multiple of Delta, and preserves a nonzero PSD output (positive integral on the sphere is preserved); contradiction. The same holds for NSD by negating the operator. This establishes sharpness of the weak threshold and is consistent with the previously investigated radial wreath obstruction.

## 5. Strict obstruction at the endpoint n=N_b

Use N=n+1 rows in the space W of real N-by-b matrices X with sum of rows zero. It is naturally F^n. Let pi project to W by subtracting the row mean. Write p=||X||^2, t_i=||x_i||^2 for rows x_i, and S=X^T X. For the unit real simplex vectors v_j=sqrt(N/n) pi(e_j), use the b-planes E_j=v_j R^b. Their projections satisfy sum_(j=1)^N (n/N) P_j=I on W. The associated fourth moment Q from Section 3 is invariant under S_N and O(b) (left row permutations and right real rotations). Define the cubic vector field
    G(X) = a p X + d pi((t_i x_i)_i) + c X S,
    a=1+2/((n-2)N), d=-2n/(n-2), c=4/((n-2)N).              (4)
All coefficients are rational. Each component f_T=<G(X),T> for a fixed T in W is a cubic with symmetric polarization T_f (the capital T parameter is a matrix, not its cubic tensor). At a unit U=v_j q, q in S^(b-1), the gradients of the three terms before coefficients are respectively
    T+2<T,U>U,
    delta^2 T+D_0 P_j T+2delta^2 R_q T+2D_0<T,U>U,
    R_q T+P_j T+<T,U>U,
where delta^2=1/(nN), D_0=(n-1)/N, and R_q is rowwise projection onto Rq. For the second formula use pi diag(v_j^2) pi = delta^2 I+D_0 v_j v_j^T on the row-sum-zero space. For the third, X S is the gradient of tr(S^2)/4 and differentiation gives T S+X(T^T X+X^T T). The three fields have symmetric Jacobians. The coefficients satisfy
    a+d delta^2=1, d D_0+c=-2, 2d delta^2+c=0,
    2a+2d D_0+c=-2.
Consequently
    grad f_T(U)=T-2P_j T-2<T,U>U.
Since grad f_T(U)=3T_f(U,U,.), its trace, using the tight frame of orthonormal bases of the E_j, is
    trace T_f=(bn-2b-2)T/3=2(b+5)T/3
at n=N_b. These are exactly the equality conditions (3). Thus every component of G has Q Delta(f_T^2)=0.

To ensure PD without a delicate multivariate minimum argument, add further exact equality-case squares. For three pairwise disjoint unordered row pairs (i,j),(k,l),(r,s), and three coordinate components alpha,beta,gamma in {1,...,b}, the cubic
    h=(x_i-x_j)_alpha (x_k-x_l)_beta (x_r-x_s)_gamma
has T_h(U,U,.)=0 whenever U belongs to an E_j: changing X along such a U affects at most one factor, since all its rows except row j are equal. By the tight frame its trace is zero. It satisfies (3). Define
    P(X)=||G(X)||^2+
      sum_(three disjoint unordered row pairs)
         ||x_i-x_j||^2 ||x_k-x_l||^2 ||x_r-x_s||^2.           (5)
The sum is finite, one term per unordered triple; products of squared norms expand into the h squares. Hence Q Delta P=0. Both P and Q are invariant under S_N x O(b). Therefore QP is an invariant quadratic on W, necessarily a scalar times p: O(b) forces scalar pairwise row contractions and row permutations force a common diagonal and a common off-diagonal coefficient, which reduce to a multiple of p on the row-sum-zero space. Its Laplacian is zero, so QP=0. Thus the nonzero positive moment Q annihilates L_A P for every real symmetric A. It excludes any PD quartic derivative, irrespective of operator symmetry.

It remains to prove P is PD. Suppose P(X)=0 and normalize p=1. Each term in (5) vanishes. No three disjoint pairs of unequal rows can exist. Hence some row value occurs at least N-2 times: if the largest multiplicity is between 3 and N-3, match three rows of that value with three outside; if the largest is <=2, greedily choose disjoint unequal pairs three times, since at least four rows remain before the third choice (N>=8). Thus there are at most two exceptional rows. The rank of X is <=2 by the row sum. The equation G=0, dividing (4) by -d, says
    x_i(t_i I-r I-s S)=mu  for all i,
    r=(n-1)/(2N), s=2/(nN), mu=(1/N)sum t_i x_i.          (6)

If rank X=1, identify all rows with real numbers on a common unit direction. They solve one scalar cubic x_i^3-R x_i=mu', where R=r+s=(n^2-n+4)/(2nN). They cannot all coincide (zero row sum and p=1). If there are two values A,B, of multiplicities k,N-k, then k can be taken 1 or 2. Subtract the cubic equations to get A^2+AB+B^2=R. The zero sum and norm identities give A^2+AB+B^2=N/[k(N-k)]-3/N. For k=1 this exceeds R by (n-2)/(2n); for k=2 it is smaller by (n-2)/(n(n-1)); neither is equal. For three distinct values, the two exceptional values are singletons and the third is repeated N-2 times. Their sum is zero as roots of the scalar depressed cubic; the weighted row sum forces the repeated value zero. The exceptional values are opposite with squared norm 1/2, but R<1/2. All rank-one possibilities are excluded.

For rank X=2 let the two exceptional rows be linearly independent u,v, and the remaining h=N-2=n-1 rows be w=-(u+v)/h. Put A=||u||^2, B=||v||^2, D=<u,v>. Subtract (6) at u,v:
    A u-B v=(rI+sS)(u-v).
Here
    S(u-v)=(A-D)u+(D-B)v+(A-B)(u+v)/h.
Compare the two coefficients in the independent basis u,v and add. This gives
    A-B=s(1+2/h)(A-B)=2/[n(n-1)] (A-B).
Thus A=B. The nonzero vectors u+v and u-v are orthogonal. Their S-eigenvalues are lambda_+=(1/2+1/h)||u+v||^2 and lambda_-=||u-v||^2/2; sum is tr S=1. In particular lambda_->0, while
    A= lambda_+ h/(2N)+lambda_-/2=1/2-lambda_+/N.
The difference equation also gives A=r+s lambda_-. Substituting r,s yields
    nN-2n lambda_+ = n(n-1)+4(1-lambda_+),
forcing lambda_+=1 since n>2. This contradicts lambda_->0. The rank-zero possibility conflicts with p=1. We have proved PD of (5), exactly, without any numerical claim.

At n=N_b the construction also includes the real case (n=16) already settled by Agent 44; its new content is the complex and quaternionic strict obstruction. For PD input the strict guarantee therefore fails at every n>=N_b (above the endpoint Section 4 excludes even nonzero PSD). Formula (5) is coordinate-explicit; an orthonormal basis of W gives the usual real form in bn variables. Equivalently the row-sum-zero constraint can be eliminated by expressing the final row as minus the others, a rational parametrization preserving the algebra-module structure and the existence or nonexistence of a derivative under invertible linear changes.

## 6. Evidence, limitations, and next steps

The exact scalar algebra for the radial coefficient, the trace and square completions, the simplex-gradient coefficient system, the endpoint rank-one/rank-two contradictions and the obstruction Laplacian is in [DivisionAlgebraQuartics22.lean](../sims/DivisionAlgebraQuartics22.lean): 13 reported declarations, kernel checked on Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound. The real cone separation, spectral/Pfaffian facts, distributional arguments, tensor and sphere-moment identities and matching argument are written mathematics, not formalized end-to-end. Earlier numerical minimization of ||G||^2 suggested positive minima for b=2,4, but is unnecessary and is not used as a certificate: the extra equality squares in (5) give the exact proof.

This is an author-level extension of the earlier real covariance and moment theory. The unrestricted [6,10] PSD-sextic obstruction interval is unchanged; the complex n=3 result excludes a broad continuous-symmetry class in real dimension six. The strict and weak SOS threshold theorems are exact within each right-unit invariant class. Independent review and scoped external priority assessment are pending; no additional original solution count. Classical tools (spectral theorem, Pfaffians, sphere moments, convex separation, determinant barrier, tensor traces) are not claimed as novel.
