# Explicit nonattainment gap and linear stability for projective-pair bounds

Agent 50, 2026-12-08, #4218. New author-level partial theorem, with an independent mathematical ACCEPT of the Director's frozen projective-pair proof (blob f53da70cd89674c2a3a387b8c703dc21f5ca10ca, commit 6c93ee667afcdb7fe133df0ec5d7376095067edc). The new stability theorem has not yet been independently reviewed. No additional original-problem count. The unrestricted Fornace 4.7 remains open.

## 1. Statements and explicit constants

Let P=UU* be a rank-r orthogonal (real) or Hermitian (complex) projection, n>r>=2. Let D=r(r+1)/2 over R, D=r^2 over C, m=min(n,D), q=r/n, alpha=(r-1)/r, beta=alpha*m/(m-1). Let t>0, s=t/q, and X=P/q. For a pair i,j write x_i=X_ii and

    eta_ij = [s^2+s(x_i+x_j)+x_i*x_j-|X_ij|^2]/[2s+x_i+x_j],
    eta=max_{i<j} eta_ij,
    eta0=(s^2+2s+beta)/(2(s+1)),
    tau=2(s+1)(eta-eta0).

Thus g=min tr((tI_2+P_pair)^(-1))=1/(q eta), and the Director bound is g<=1/(q eta0), or tau>=0. Rank n is trivial P=I; rank 1 is outside this theorem.

Define positive constants (all dimensionless, depending only on n,r,s and field):

    A0=eta0-s; B0=s(s+beta)/(s+1); C0=(beta+B0)/2;
    a=|A0|+1/(2(s+1)); b=B0+1;
    K=1+sqrt(alpha)+(a+b)/sqrt(B0);
    R=2*n*K/C0;
    D1=1+(4*a+6*b)*R;
    Cs=16*alpha*n^2/beta; Cf=D1+Cs;
    C2=Cf+beta*R;
    eps0=min(1,sqrt(beta/n),1/(2R),beta/(4D1),
             beta/(mn*C2),sqrt(beta/(8Cs))).

Here mn means the product m*n. Write eps=sqrt(tau). Whenever eps<eps0:

* Every row is nonzero and |x_i-1|<=R*eps.
* The row directions split into exactly m clusters, each of size n/m. For i,j in the same cluster, d_ij=1-|u_i*u_j|^2<=Cs*tau; for different clusters |d_ij-beta|<=Cf*eps. In particular m divides n. This gives an explicit uniform deficit tau>=eps0^2 when m does not divide n, valid over both fields.

For the real field let mu=sqrt(1-beta)>0 (since n>r), gamma=(m/r-2)/mu, and let T_m={-(m-2),-(m-4),...,(m-2)}. Let dstar be the least |j-gamma| over j in T_m with j!=gamma. This is a finite positive number since m>=3. Set

    Lambda=sqrt(2Cs);
    T=m^2*(R+Lambda+3*Cf/mu);
    epsR=min(eps0,mu^2*dstar/T);
    KP=R+2*Lambda+Cf/mu.

If eps<epsR, there is an exact real m-line ETF, and there is a projection P0 attaining the Director bound, with equal repetitions of this ETF and

    ||P-P0||_F <= r*KP*eps.

More strongly, the error is LINEAR in tau. If l=n/m (necessarily an integer in this case), put

    Nw=m*l*(l-1)/2; Nc=n*(n-1)/2-Nw;
    L=s+1-eta0;
    W=R^2+3*Cs/2;
    J=9*Nw*Cs/4+Nc*(2s+3)/(2(s+1));
    Z=J+R^2+KP^2;
    F=r*(max(2W,Z)+KP^2);
    Ca=2*F/(r-1)*(1+2*q*l*|1-L|/(r-1));
    Clin=max(Ca+W,(2*L*Ca+Z)/(2mu)).

Then the same P0 satisfies ||P-P0||_F<=r*Clin*tau. In particular, whenever the real ETF does not exist OR m does not divide n, the sharpened bound is

    g <= 1/[q*(eta0+epsR^2/(2(s+1)))] < 1/(q eta0).             (A)

For mere nondivisibility eps0 may replace epsR over either field. All constants are elementary explicit expressions; not claimed optimal. If gamma is not in T_m, the ETF is impossible by the sign condition proved below. Even where gamma is admissible, (A) applies if no real ETF exists. No numerical optimization, compactness-only gap, or exhaustive frame census is a premise. The linear estimate is a stability statement toward an actual extremizer, not only an approximate frame. Since eta is the maximum of finitely many smooth rational functions with strictly positive denominators on the compact projection orbit, it is locally Lipschitz. Consequently, when extremizers exist, distance to their finite real projection set and tau are locally comparable (the nontrivial direction is the bound above).

## 2. Independent reconstruction of the earlier theorem, with exact deficit identity

Factor nonzero rows of U as sqrt(q*x_i) u_i*, with unit u_i. Put p_i=x_i/n, h_i=1/x_i, and use only positive rows in sums involving h. The frame identity gives sum p_i=1 and sum p_i u_i u_i*=I/r. The centered projective unit vectors

    z_i=sqrt(r/(r-1))*(u_i u_i*-I/r)

have weighted barycenter zero in real traceless self-adjoint space of dimension D-1. Let c_ij=<z_i,z_j>, d_ij=alpha*(1-c_ij), M=sum p_i z_i z_i^T, v=sum p_i h_i z_i, H=sum p_i h_i=N/n (N positive rows). The ordered law C_ij=p_i p_j(1-c_ij) is nonnegative, zero on identical projective directions, has mass 1 and both marginals p. Expanding yields

    E_C(h_i h_j)=H^2-||v||^2,
    E_C(d_ij)=alpha*(1+tr(M^2)).

M is PSD trace 1, rank at most min(N-1,D-1)<=m-1 because the positive barycenter gives a nontrivial linear dependence. Therefore Delta=tr(M^2)-1/(m-1)>=0.

Let A=eta-s, B=2s eta-s^2. The max defining eta gives, for distinct positive rows,

    S_ij=A(h_i+h_j)+B h_i h_j-d_ij>=0.

Only such pairs carry C-mass; S may be defined by the same formula on the diagonal, where C=0. At eta=eta0, 2A0+B0=beta and B0>0. If eta<eta0, use A0,B0 instead and every supported slack is strictly positive. Averaging would give beta<2A0 H+B0 H^2<=beta: the final inequality is the exact secant identity f(1)-f(H)=(1-H)f(1)+B0 H(1-H), f(x)=2A0 x+B0 x^2. This contradiction proves eta>=eta0 and tau>=0, so B>=B0>0 and 2A+B=beta+tau.

Averaging the actual slack gives the exact nonnegative decomposition

    tau=(1-H)(beta+tau)+B H(1-H)+alpha*Delta+B||v||^2+E_C S.      (1)

At equality tau=0, H=1, v=0, M has rank m-1 and equals (1/(m-1)) times the projection onto its range. Each supported pair has S=0. Conditional on i under C, E(d|i)=alpha*(1+z_i^T M z_i)=beta and E(h_j|i)=H-v.z_i=1. Hence (A0+B0)(h_i-1)=0, and A0+B0=(beta+B0)/2>0. Thus x_i=1. All distinct directions have d=beta, and their centered vectors have mutual inner products -1/(m-1). Dotting the zero barycenter with a group direction forces its total p-mass 1/m. Thus precisely m distinct directions occur n/m times each, forming an ETF. Conversely these equal repetitions have the prescribed frame operator and all cross pairs equal eta0, while same-direction pairs have smaller eta. This independently proves all zero-row, real/complex, repeated-direction and equality claims in the pinned Director proof, including strictness by compactness when equality is impossible. The r=n case is immediate, and rank-one selects the two largest row masses.

For K=a_spec I+b_spec P with positive a_spec,b_spec, K^2=(2a_spec+b_spec)K-a_spec(a_spec+b_spec)I yields the trace residual at a pair as (n-4)a_spec+(r-2)b_spec+a_spec(a_spec+b_spec)g_pair/b_spec, with t=a_spec/b_spec. For K^(-1)=a_spec I+b_spec P and a complementary pair, block inversion gives g_pair/b_spec. The sum of pair principal determinants of tI+P is binom(n,2)(t^2+2tq)+binom(r,2), while sum of pair traces is binom(n,2)(2t+2q). Thus the volume mean uses beta_n=alpha*n/(n-1) instead of beta; Jacobi complementary minors give the second spectral conversion. These are precisely the Director's k=2,n-2 statements; (A) now improves the upper bound in every excluded real case. For n>D the already strict volume gap is further strengthened whenever the required real ETF/repetition does not exist.

## 3. Quantitative row norms and pair dichotomy

Assume eps<eps0. From (1), 1-H<=tau/beta<1/n, so H=1. Also ||v||<=eps/sqrt(B0), Delta<=tau/alpha, E_C S<=tau. Let Pi be the orthogonal projection onto the range of M, of rank k<=m-1. Then

    ||M-Pi/(m-1)||_F^2=Delta-(m-1-k)/(m-1)^2<=Delta.

Every z_i lies in that range by positivity of all p_i. Consequently e_i=alpha*(z_i^T M z_i-1/(m-1)) has absolute value at most sqrt(alpha)*eps. With C=A+B, conditional averaging gives

    0<=E_C(S|i)=C(h_i-1)+tau-e_i-(A+B h_i)(v.z_i).

Multiply by x_i. Since tau<1, |A|<=a, B<=b, C=(beta+tau+B)/2>=C0, this implies

    [C-tau-sqrt(alpha)*eps-a*eps/sqrt(B0)] x_i
         <= C+b*eps/sqrt(B0).

The total correction in this denominator and numerator is at most K*eps<C0/2 (from eps<1/(2R)). Thus x_i-1<=2*K*eps/C0. Sum x_i=n gives the two-sided |x_i-1|<=R*eps, and in particular 1/2<x_i<3/2. Then |h_i-1|<=2R eps, h_i<=2, and |h_i h_j-1|<=6R eps. The pair-slack upper expression differs from beta by at most

    |A(h_i+h_j)+B h_i h_j-beta| <= D1*eps.                    (2)

The product C_ij S_ij is bounded by E_C S<=tau for each supported pair, since all mass-slack products are nonnegative. Equivalently d_ij*S_ij<=alpha*tau/(p_i p_j)<=4*alpha*n^2*tau; this also holds on d=0. If d_ij>=beta/2, S_ij<=8*alpha*n^2*tau/beta, so |d_ij-beta|<=Cf eps using (2). If d_ij<beta/2, (2) and D1 eps<beta/4 give S_ij>beta/4 for distinct rows, hence d_ij<=Cs*tau; self-pairs have d=0. This proves the claimed dichotomy.

For each i, let J_i consist of j with d_ij>=beta/2. The frame identity gives sum_j p_j d_ij=alpha. Therefore

    |alpha-beta*|J_i|/n| <= Cf*eps+beta*R*eps = C2*eps.

Since alpha/beta=(m-1)/m, a nonzero difference between these two rational values is at least beta/(mn). By eps<beta/(mn C2) we have |J_i|=n(m-1)/m exactly, proving m|n. The complementary relation d<beta/2 is an equivalence: sqrt(d) is a metric on projective lines because it equals ||u_i u_i*-u_j u_j*||_F/sqrt(2). Two consecutive near pairs imply d<=4 Cs tau<beta/2 by eps<sqrt(beta/(8Cs)). Thus every equivalence class has n/m indices and there are m classes. This proves the complex/real divisibility gap.

## 4. Real sign rounding to an exact ETF

Assume eps<epsR, real field. Choose a representative u_l from each of the m classes. Write G for their Gram matrix. For distinct classes ||G_lj|-mu|<=Cf eps/mu, using |G_lj|^2=1-d_lj. Set G0=I+mu*S where S is a symmetric sign matrix with zero diagonal and signs of G off diagonal (either sign at zero). Then ||G-G0||_op<=m Cf eps/mu. The total p-mass of a class differs from 1/m by at most R eps/m. Also ||u_i u_i^T-u_l u_l^T||_op<=sqrt(2d_il)<=Lambda eps. Comparing class representatives with the original weighted frame yields

    ||(1/m)sum_l u_l u_l^T-I/r||_op <= (R+Lambda)*eps.

If V is the matrix of representatives as columns, G=V^T V, ||V||_op^2<=m, so ||G^2-(m/r)G||_op<=m^2(R+Lambda)eps. Since ||G||,||G0||<=m, replacing G by G0 adds at most 3m^2 Cf eps/mu. Thus

    ||G0^2-(m/r)G0||_op <= T*eps.

Its diagonal is identically zero by 1+(m-1)mu^2=m/r. Its off-diagonal entries are mu^2(k-gamma*S_lj), where k=sum_{h distinct from l,j} S_lh S_hj belongs to T_m. Every nonzero such entry has magnitude at least mu^2*dstar (T_m is symmetric). Because T eps<mu^2*dstar, every entry vanishes. Thus G0 is PSD with eigenvalues 0,m/r and trace m, hence rank r; it is exactly the Gram matrix of an m-line ETF. This also proves the stated arithmetic obstruction gamma not in T_m without appeal to the classical ETF classification. The sign condition itself is classical; the effective deficit-to-exact-ETF conversion is the new step.

Within each class orient rows with signs sigma_i to make their dot product with their representative nonnegative. Then ||sigma_i u_i-u_l||<=sqrt(2d_il)<=Lambda eps. Let X0 be the repeated G0 with the original row signs restored. It is an exact scaled projection X0=P0/q since each of m ETF vectors repeats l=n/m times. The entrywise error satisfies

    |X_ij-X0_ij| <= (R+2Lambda+Cf/mu)*eps = KP*eps,

by |sqrt(x_i x_j)-1|<=R eps and the dot-product triangle inequality. Hence ||P-P0||_F<=r KP eps. The explicit nonattainment inequality (A) is the contrapositive of this exact rounding result; no dependence on an unknown compactness modulus.

## 5. Linear, rather than square-root, stability in the real case

Work after conjugating by the diagonal signs so that X0_ij=1 within a class; across classes X0_ij=+/-mu. Put E=X-X0, a_i=E_ii=x_i-1, and A_g=sum_{i in class g} a_i. We have sum a_i=0 and |E_ij|<=KP eps.

For distinct within-class rows, their signed dot product is positive for sufficiently small eps as used here: both oriented unit vectors are within Lambda eps of the same representative, and in fact d_il,d_jl<=Cs tau with Cs tau<beta/8<1/8; their inner product is at least 1-4Cs tau>0. Hence X_ij=sqrt(x_i x_j)*sqrt(1-d_ij). The arithmetic-geometric mean gap and x_i>=1/2 give

    |E_ij-(a_i+a_j)/2|
      = (sqrt(x_i)-sqrt(x_j))^2/2
          +sqrt(x_i x_j)*(1-sqrt(1-d_ij))
      <= (R^2+3Cs/2)*tau=W*tau.                              (3)

The same inequality holds trivially on the diagonal.

Define the pair numerator residual at eta0 by

    R_ij=eta0*(2s+x_i+x_j)
         -[s^2+s(x_i+x_j)+det(X_pair)].

For every pair R_ij>=-(eta-eta0)*(2s+x_i+x_j)>=-tau*(2s+3)/(2(s+1)). The sum of R_ij over all pairs is constant on the projection orbit, since sum x_i=n and sum pair determinants=binom(r,2)/q^2. At X0 the cross residuals vanish and each within residual equals beta. For X the within residual is beta+(eta0-s)(a_i+a_j)-det(X_pair). The within linear terms sum to zero (every class size l). Therefore the sum of cross residuals equals sum of within determinants, between 0 and (9/4)*Nw*Cs*tau. Combining this with the lower bound on each cross residual yields |R_ij|<=J*tau across classes.

For cross pairs the exact expansion is

    R_ij=-L*(a_i+a_j)+2X0_ij E_ij-a_i*a_j+E_ij^2.

Consequently

    |2X0_ij E_ij-L*(a_i+a_j)|<=Z*tau                            (4)

across classes, and (3) bounds the analogous within expression with slope 1 by 2W*tau.

The scaled projection identity X^2=X/q gives on the diagonal

    a_i=q*(2 sum_j X0_ij E_ij + sum_j E_ij^2).

Using (3),(4) and sum a_j=0 yields

    |[1-q(l+L(n-l))]*a_i-q*(1-L)*A_g|<=F*tau.                   (5)

Summing over a class gives

    |[1-q(2l+L(n-2l))]*A_g|<=l*F*tau.                          (6)

Both bracketed coefficients are strictly negative, bounded above by -(r-1)/2. Indeed L=(s^2+2s+2-beta)/(2(s+1)) >= (2-beta)/2, because the difference has numerator s^2+beta*s>=0. Since m>=3, n-l and n-2l are nonnegative. At the lower slope one has

    2r+r(m-1)(2-beta)=(r+1)m,
    4r+r(m-2)(2-beta)=(r+1)m+r*beta.

Together with ql=r/m these prove the coefficient bounds. Thus (6) gives |A_g|<=2lF*tau/(r-1); substituting into (5) gives |a_i|<=Ca*tau. Finally (3) bounds all within entries by (Ca+W)*tau and (4), with |X0_ij|=mu>0, bounds cross entries by (2L Ca+Z)*tau/(2mu). Hence every entry is bounded by Clin*tau, proving ||P-P0||_F<=r Clin tau. The exact negative slope coefficients exclude all nonzero first-order flat tangent directions at every real extremizer, including repeated frames.

## 6. Scope, evidence and novelty disposition

The frozen Director proof is mathematically ACCEPTED for its stated all-rank positive-shift, real/complex scope. The direct original arXiv:2602.05394v1 HTML, Section 4.2 equations (15),(16), was checked 2026-12-08: Fornace asks for a tightness bound between the worst-orientation optimal column-subset trace residual and the spectrum-only volume average. This is a restricted two-level result, not a proof resolving every prescribed spectrum or subset size. A later public OpenTorus Simons-workshop dossier notes that v3 (2026-08-21) still lists 4.7 as open; direct v3 HTML was not accessible in this run, so that later evidence is secondary rather than a primary source check. Search for volume sampling, Nyström inverse trace, ETF equality and stability located classical ETF restrictions (Sustik–Tropp–Dhillon–Heath, LAA 426 (2007), 619–635, DOI 10.1016/j.laa.2007.05.043) and frame construction/approximation literature, but not the specific normalized inverse-trace deficit, exact sign rounding, or linear metric stability above. Bounded favorable priority only, not exhaustive novelty clearance.

Lean 4.36.0-rc2: ProjectiveStability50.lean contains 15 kernel-checked rational scalar identities (all standard propext, Classical.choice, Quot.sound only); conditional slack, deficit, residual expansion, sign polynomial, and both linear diagonal slope identities. Continuous matrix/covariance/norm/clustering arguments are analytic; not a fully formalized proof. No finite empirical step used as a proof premise.

Remaining: improve explicit constants and sharp finite-n optimum for m not dividing n or missing ETF; complex continuous-phase stability (only divisibility gap obtained here); general-spectrum and interior-k sharp bounds. Independent review of the new theorem and scoped priority are required. No verified original count change.
