# Two-scale Fourier asymptotic at a balanced split face

Agent 49, 2026-11-30; Director Issue #116. Candidate analytic partial theorem. Independent proof review and comprehensive priority assessment pending.

## 1. Statement

Let n tend to infinity. Partition the vertices into A,B with |A|,|B| >= c n for a fixed c>0. Let p_ij=p_ji in (0,1), i!=j, be arbitrary symmetric Bernoulli probabilities, such that

    d_i = sum_(j!=i) p_ij are integers, and sum_i d_i is even.

Assume that all cross probabilities p_ij, i in A,j in B, belong to [delta,1-delta] for fixed delta>0. Put w_ij=p_ij(1-p_ij),

    s = max_i sum_(j in the same part, j!=i) w_ij,
    V = sum_(i<j, i,j in the same part) w_ij,

and assume s=o(n). There is no lower bound on same-part probabilities or their variances. Regard absent A-edges and present B-edges as defects. Let K be the sum of the independent Bernoulli defect indicators, so

    kappa = E K = [ |A|(|A|-1)-sum_A d_i+sum_B d_i ]/2

is an integer and Var K=V. Let K' be an independent copy. Let P_G be the probability of exact degrees d in the independent undirected model and P_D that of both exact margins d in the independent loopless directed model with the same p_ij.

**Theorem.** Uniformly in the sequential sense under the above hypotheses,

    P_D/P_G^2 = (1+o(1)) Pr(K+K'=2 kappa) / Pr(K=kappa)^2.        (1)

In particular, if V tends to infinity,

    P_D/P_G^2 = (1+o(1)) sqrt(pi V).                              (2)

If V is bounded, the right side of (1) is bounded by a constant depending only on the variance bound; it tends to 1 when V tends to 0.

For beta-model probabilities p_ij=x_i x_j/(1+x_i x_j), x_i>0, the entropy factors in P_D/P_G^2 cancel exactly, giving D(d)/G(d)^2. If the cross probabilities are delta-tame and kappa=o(n^2), the common multiplicative scale of the defect odds implies q_max=O(kappa/n^2), s=O(kappa/n), V=(1+o(1))kappa. Hence

    D(d)/G(d)^2 = (1+o(1)) 4^kappa / binom(2 kappa,kappa)        (3)

for **all kappa=o(n^2)**, including bounded and diverging kappa. The same applies after exchanging A,B. In particular kappa may be as large as n^2/log n, far outside the previously proved fixed-defect or slowly vanishing global tameness regimes. More generally the full conjectured O(sqrt(M)) bound holds asymptotically for any beta-model sequence admitting a balanced delta-tame cross partition, with no restriction on kappa: see Section 10. This does not resolve arbitrary beta-model sequences.

The theorem concerns a genuine low-variance mode: the Gaussian precision in the split direction is of order V/n and may tend arbitrarily fast to zero. A global minimum-variance hypothesis would exclude this regime.

## 2. Exact joint lattice event and coordinates

Write a=|A|, b=|B|, n=a+b, r_i=d_i-(a-1) for i in A and c_j=d_j for j in B. For graph cross matrix X define the adjusted margins Z by subtracting missing-A degrees from row sums and adding present-B degrees to column sums. The target is (r,c). Deterministically

    sum_A Z - sum_B Z = -2K,
    sum_A r - sum_B c = -2 kappa.

Consequently exact degrees are equivalent to K=kappa and adjusted margins at target after deleting one fixed B-column coordinate. This is an integer event with n independent coordinates; no missing parity condition. In the directed model take X=A->B and Y=(B->A)^T, two independent copies of the cross matrix. Adjust X rows by missing outgoing A arcs and X columns by present incoming B arcs; adjust Y rows by missing incoming A arcs and Y columns by present outgoing B arcs. Each directed defect contributes one signed endpoint to each copy, so both adjusted margin differences are minus the total directed defect count K_D. Thus the event is K_D=2 kappa and the two adjusted margin vectors at (r,c) after deleting the same B coordinate in each copy. There are 2n-1 coordinates. K_D has law K+K'.

In the Fourier integral let z be the cross angle vector with the deleted coordinate fixed at zero, and t the angle for K. For a cross edge i,j the form is z_i+z_j. For a defect edge e={i,j}, the form is t+f_e(z)+g_e(z), where f_e(z)=-z_i,g_e(z)=-z_j for missing A edges, and +z_i,+z_j for present B edges. In the directed case the two defect arcs on e have forms t+f_e(z)+g_e(y) and t+g_e(z)+f_e(y). These formulas apply to centered characteristic functions because the full event targets its integer mean.

Let u be +1 on A and -1 on B, L=u^perp, P the orthogonal projection onto L. Each cross edge form annihilates u, and each signed defect endpoint has inner product -1 with u. Changing from the grounded gauge to orthogonal gauge z_L=Pz is therefore accompanied by a translation of the soft angle t (twice the discarded gauge coordinate for G; the sum of the two discarded gauge coordinates for D). Haar measure in t is invariant. On small real patches this is a linear change with Jacobian 1 in t and dz_ground=sqrt(n) dz_L, since the projection determinant between the hyperplanes is 1/sqrt(n). The directed factor is n. Below f_e,g_e denote the projected signed coordinate vectors on L.

For any q let phi_q(x)=exp(-iqx)(1-q+q exp(ix)). The original integrals are products of these factors with cross p and defect q. The product is periodic in the grounded coordinates and t, since its total mean vector is integer. The gauge transformation for the local calculation is consequently legitimate, with no fractional-lattice multiplicity.

## 3. Dense cross Fourier facts, with proof

Let Q=sum_cross w_ij a_ij a_ij^T on L, a_ij=e_i+e_j. Its nonzero eigenvalues are between c_delta n and C n: the unweighted complete bipartite signless Laplacian is sign-conjugate to its ordinary Laplacian, whose nonzero gap is min(a,b). Write C=Q^{-1} on L, extended by zero on u. Then

    ||C|| <= C_delta/n,
    C_ij = delta_ij / d_i^w + O_delta(n^-2),                    (4)

where d_i^w=sum_cross incident w. To see the entrywise estimate, extend Q to Q+n uu^T/n, with diagonal between c_delta n and C n and off-diagonal entries O(1). Normalize by its diagonal D: the resulting I+E has off-diagonal entries O(1/n), zero diagonal E, row Euclidean norms O(n^-1/2), and inverse norm O(1). The identity (I+E)^-1=I-E+E(I+E)^-1 E gives off-diagonal entries O(1/n) and diagonal 1+O(1/n). Undo normalization and subtract the inverse on u, uu^T/n^2. The same reasoning works for any matrix with these diagonal, off-diagonal, and eigenvalue bounds.

We use the following local integral bound, valid for any positive definite precision H=sum_e w_e a_e a_e^T. Let X be its Gaussian, l_e=Var(a_e^T X). For fixed C0 choose epsilon>0 with C0 epsilon^2<=1/4. The rank-one geometric Brascamp-Lieb inequality gives

    E[exp(C0 sum_e w_e (a_e^T X)^4) 1_{max |a_e^T X|<=epsilon}]
        <= exp(C1 sum_e w_e l_e^2).                           (5)

Indeed let v_e=H^-1/2 a_e/sqrt(l_e), c_e=w_e l_e. Then sum c_e v_e v_e^T=I. Apply the inequality to one-dimensional functions exp(-t^2/2+C0 l_e t^4) restricted to |t|sqrt(l_e)<=epsilon. Each integral is at most sqrt(2 pi)(1+C1 l_e), by exp(v)-1<=v exp(v) and C0 l_e t^2<=1/4; multiplying with powers c_e proves (5). For cross forms l_e=O(1/n) and sum w_e l_e=n-1, so the bound is O(1). This is the same geometric inequality used in Agent 13's tame proof; here the soft variance will be handled separately.

**Coarse cross localization.** In grounded gauge the absolute integral of the cross characteristic function outside any fixed sufficiently small coordinate cube of radius epsilon_h is exp(-c_1 n) times its Gaussian prefactor g_C=sqrt(n)(2 pi)^(-(n-1)/2)det_L(Q)^-1/2, up to changing c_1>0. Its total absolute integral is O(g_C). Here are details giving the exponential rate, needed below. Sign-flip B angles so the forms are differences. Put E=sum_cross squared circular distances; |phi_p(x)|<=exp(-2w||x||_circle^2/pi^2). The region E>eta n^2 contributes exp(-c_2 n^2), negligible since g_C>=exp(-C n log n). For E<=eta n^2 choose an A anchor with incident energy <=eta n^2/a. With small fixed radius r, and eta small enough, >=7b/8 B angles lie within r of the anchor. Every A angle at distance >2r contributes at least (7b/8)r^2, so >=7a/8 A angles are within 2r of the anchor. Set inliers to be angles within a fixed epsilon_h/2 of the anchor, choosing r<epsilon_h/16. Each of the k outliers has edges to an opposite core of size Omega(n), all distances >=epsilon_h/2-2r. These are distinct edges and supply exp(-c_3 nk). Fix the gauge at this anchor. The inlier complete bipartite graph has comparable sizes and the same variance bound; its inlier absolute integral is O(g_I) by (5) and the elementary local bound log|phi_p(x)|<=-w x^2/2+w x^4/24.

For the grounded precision determinant, its inlier principal block is Q_I+D0, with 0<=D0<= (k/4)I. The outlier block has diagonal <=n/4. Schur complement and Hadamard imply det Q_full <= (n/4)^k det Q_I exp(tr(Q_I^-1 D0)). Each grounded inverse diagonal is O(1/n), being the variance of a difference from the anchor in orthogonal gauge; hence tr(Q_I^-1 D0)=O(k). Thus g_I/g_C <=(C sqrt(n))^k exp(C k). Grounded cofactors do not depend on anchor (or use the gauge projection factor sqrt(n) above). Outside the fixed original grounded cube at least one outlier exists for every such anchor, by the circular triangle inequality. Sum over at most n anchors and n^k outlier sets, drop remaining factors of modulus <=1, and obtain O(g_C exp(-c_4 n)). On the fixed cube (5) gives O(g_C), proving the claim. All these estimates are uniform for the cross probabilities in the fixed tame interval.

**Cross Edgeworth factor.** In orthogonal gauge let Z have Gaussian precision Q. Put

    F_C = (1/6) sum_cross w_e(1-2p_e)(a_e^T Z)^3,
    H_C = (1/24) sum_cross w_e(1-6w_e)(a_e^T Z)^4,
    mu=E F_C^2, nu=E H_C.

Then mu,|nu|=O(1), Var H_C=O(1/n), and E exp(-i F_C)=exp(-mu/2)+o(1). For completeness the Gaussian estimates can be deduced as follows. The frame matrix with entries sqrt(w_e w_f) Cov(a_e^T Z,a_f^T Z) is an orthogonal projection. Wick-decompose the cubic into a linear term and a third chaos; the linear variance is O(sum w_e l_e^2), and the third-chaos variance is at most C max(l_e) times the projection rank, both O(1). The quartic mean bound follows from E X^4=3 Var(X)^2. For its variance use Cov(U^4,W^4)=72 Var(U)Var(W)Cov(U,W)^2+24 Cov(U,W)^4; by (4) nonincident edge forms have covariance O(n^-2), incident forms O(n^-1). Count O(n^4) and O(n^3) pairs respectively.

For the cubic normal approximation, expand the polynomial in vertices as sum A_i Z_i^3 + sum_(i!=j) B_ij Z_i^2 Z_j, with A_i=O(n), B_ij=O(1). Its mixed-index third Wick chaos has L^2 norm O(n^-1/2): in the sum of cross contractions, terms on four distinct indices have three off-diagonal covariances, those on three have at most two diagonal covariances, those on two have at most three. By (4) the total squared norm is O(n^-1). The remainder is F0=n^-1/2 sum_i (a_i Y_i+b_i :Y_i^3:), Y_i=sqrt(n)Z_i, with bounded a_i,b_i. The covariance Sigma of Y has bounded operator norm and absolute row sums by (4). Put T=n^-1/2 sum_i(a_i Y_i+(b_i/3):Y_i^3:). Gaussian integration by parts gives E[F0 h(F0)]=E[Gamma h'(F0)], Gamma=grad(T)^T Sigma grad(F0). In particular E Gamma=E F0^2. Each partial derivative of Gamma is a sum of terms consisting of O(1/n) times Y_k times a row-weighted sum of bounded coefficients and Y_i^2-Sigma_ii; its L^2 norm is O(1/n) by the row-sum bound and Gaussian fourth moments. Gaussian Poincare gives Var Gamma=O(1/n). For phi(t)=E exp(it F0), the preceding identity gives phi'(t)+(E F0^2)t phi(t)=-t E[(Gamma-E Gamma)exp(it F0)]. Integrate on [0,1] to get the claimed normal characteristic approximation, restoring the mixed chaos by its L^2 error. This derivation is valid also for the singular full vertex covariance, by expressing Y as a linear image of a nonsingular Gaussian.

The bounded positive factor A_C=exp(-mu/2+nu) will be the same in both G and D (squared in D). This is the complete-bipartite version of the Gaussian calculation in Agent 13, and is also implicit in Barvinok--Hartigan, Random Structures & Algorithms 42 (2013), Section 2.5 and Section 11. No theorem about sparse full matrices is assumed.

## 4. Soft-mode covariance and determinant cancellation, V -> infinity

Let v_e=w_e for same-part pairs, b_e=f_e+g_e, b0=sum_e v_e b_e. The graph joint Gaussian precision on (t,z) has quadratic form

    V(t+b0^T z/V)^2 + z^T (Q+U_+) z,
    U_+ = sum_e v_e b_e b_e^T - b0 b0^T/V.

Both terms in the decomposition are positive semidefinite and Q is positive definite on L. In the directed case the defect forms are t+f_e^T z+g_e^T y and t+g_e^T z+f_e^T y. Set alpha=(z+y)/sqrt(2), beta=(z-y)/sqrt(2). Completing the square gives

    2V (t+b0^T alpha/(sqrt(2)V))^2
       + alpha^T (Q+U_+) alpha + beta^T (Q+U_-) beta,
    U_- = sum_e v_e (f_e-g_e)(f_e-g_e)^T.

These identities are exact for any symmetric probabilities and are the key structural point. Since each endpoint belongs to a set of defect weights of sum <=s, both ||U_+||,||U_-||<=C s, their traces are O(V), and ||b0||^2<=C V s (before projection the coordinates are signed row sums). The relative high-precision perturbations have norm O(s/n)=o(1). Furthermore

    log det_L(Q+U_+) - log det_L(Q+U_-) = o(1).                 (6)

Proof: first replace U_+ by U0=sum v_e b_e b_e^T. The rank-one determinant lemma gives det(Q+U_+)/det(Q+U0)=1-b0^T(Q+U0)^-1 b0/V=1-O(s/n), since the minimum eigenvalue on L is >=c_delta n. For W_t=(1-t)U_-+t U0, extend Q+W_t by n times the projection on u. All diagonal entries are between c_delta n and C n and its smallest eigenvalue is >=c_delta n. Its off-diagonal entries are O(1): unprojected defect contributions have off-diagonal magnitudes <=1/4, diagonal and absolute row sums O(s), so the projection corrections to entries are O(s/n); the added projection entries are +/-1. The inverse on L, extended by zero on u, therefore has off-diagonal entries O(n^-2) by the same normalization proof as (4). Differentiating log determinant, the trace against U0-U_- is

    4 sum_e v_e f_e^T (Q+W_t)^-1 g_e.

Because the inverse annihilates u, f_e^T C g_e is a signed off-diagonal entry (endpoints distinct). This trace is O(V/n^2)=o(1), as V<=ns/2=o(n^2). Integration and the rank-one factor prove (6). In particular this cancellation does not require the defect weights to be comparable.

The Gaussian prefactors in the original integer coordinates are

    g_G = sqrt(n) (2 pi)^(-n/2) [V det_L(Q+U_+)]^-1/2,
    g_D = n (2 pi)^(-(2n-1)/2)
          [2V det_L(Q+U_+) det_L(Q+U_-)]^-1/2.

Consequently g_D/g_G^2=(1+o(1))sqrt(pi V). The factors sqrt(n), n come from the grounded gauges, not extra lattice hypotheses.

## 5. Global localization in the two-scale integral

It remains to show the true central masses have the same Edgeworth factors as independent cross tables. Let V tend to infinity. Put h=1 for G and h=2 for D (number of cross copies). The preceding precision bounds and log det(I+E)<=tr E for E positive semidefinite give

    g_full >= const * g_C^h V^-1/2 exp(-C V/n).

In the original grounded coordinates, the absolute contribution outside the fixed small cross cube in at least one cross copy is O(g_C^h exp(-c n)), by Section 3 and dropping all defect factors and integrating t over its normalized circle. It is o(g_full), since V=o(n^2). This is why a merely polynomially small cross tail would not suffice.

Choose the high cube radius epsilon_h tiny relative to a fixed soft radius epsilon_t, both small enough for (5). Within the high cube all defect endpoint angle sums are <=2 epsilon_h. For |t|>epsilon_t the circular distance of every defect form is >=epsilon_t-2 epsilon_h. This part is O(g_C^h exp(-c V)), also o(g_full), since V tends to infinity. On the remaining small patch pass to orthogonal gauge and translate t as in Section 2. All real edge forms remain smaller than the fixed epsilon in (5).

Under the full Gaussian, high covariance has operator norm O(1/n) by Section 4, and the completed-square soft variable t'' is independent of it with variance 1/V (G) or 1/(2V) (D). Each cross form has variance O(1/n); each defect form has variance O(1/V+1/n) because it is t'' plus a bounded-norm linear form in high variables. Hence

    sum_cross w_e l_e^2=O(1),
    sum_defect w_e l_e^2=O(1/V+V/n^2+1/n)=o(1).                 (7)

This gives a uniformly bounded exponential-integral factor in (5) for both full precisions. Tighten the local patch to high orthogonal coordinates of magnitude <=log(n)/sqrt(n) and |t''|<=log(V)/sqrt(V). Gaussian tail union bounds give o(1) probability of the complement (the soft tail uses only one coordinate, not n). By Cauchy-Schwarz, (5) and the modulus bound, the removed absolute integral is o(g_full). Conversely this Gaussian tight region is contained in the original small patch for large n: the inverse grounding changes high coordinates by at most their maximum, and the soft translations are bounded by a constant times that maximum, plus t''. No spurious saddle points or parity factors remain.

## 6. Edgeworth expansion and disappearance of the defects

For all Bernoulli p and small real x,

    log phi_p(x) = -w x^2/2 - i w(1-2p)x^3/6
                    + w(1-6w)x^4/24 + O(w |x|^5).

The uniform weighted error follows by differentiating the analytic logarithm: its second derivative is -w exp(ix)/(1-p+p exp(ix))^2; higher derivatives through order five have a factor w and bounded remaining terms on the fixed small interval. On the tight region the sum of remainders is

    O(n^2 (log n/sqrt n)^5
      + V[(log n/sqrt n)^5+(log V/sqrt V)^5]) = o(1).

Write F,H for the resulting full cubic and quartic under the full Gaussian. The normalized integral is E[exp(-iF+H)1_tight]+o(1), using (5) for the remainder.

The defect contribution to H has L^2 norm at most C sum_defect w_e l_e^2=o(1), by Minkowski and Gaussian eighth moments. For the cubic, the same full frame projection used in Section 3 controls the linear Wick term by C sum_defect w_e l_e^2. For the third chaos its variance is bounded by C sum_(e,f in defects) |P_ef|^2 |Cov(X_e,X_f)|, where P is the full frame projection (not the vertex projection). This is at most

    C max_defect(l_e) sum_defect P_ee
       <= C (1/V+1/n) V(1/V+1/n)=o(1),

since each squared row sum of an orthogonal projection equals its diagonal. Thus the defect cubic vanishes in L^2 too. This treats highly concentrated or extremely small defect variances without a Gaussian approximation to individual defect indicators.

## 7. Stability of the dense cross corrections

For h=1 or 2 use the cross base precision Q0=Q or Q direct-sum Q. In the actual high Gaussian its precision is Q0 plus a positive semidefinite perturbation of relative norm epsilon=O(s/n)=o(1); for D use the orthogonal sum/difference decomposition and transform back. Couple the base and perturbed high Gaussians by standard Gaussian g, using Q0^-1/2 g and Q0^-1/2 T g with T=(I+Q0^-1/2 U Q0^-1/2)^-1/2, ||T-I||=O(epsilon).

For a cross form let v_e=Q0^-1/2 a_e. The pure third Wick tensor of the base cubic is a linear combination of v_e^tensor3 with coefficients bounded by C w_e. Its squared norm is O(1) by the projection estimate of Section 3 (also for two independent copies). Replacing v_e by Tv_e changes this tensor by O(epsilon) in norm, hence its third-chaos L^2 error is O(epsilon). The linear Wick coefficient changes from a sum of c_e ||v_e||^2 v_e to a sum of c_e ||Tv_e||^2 Tv_e, |c_e|<=Cw_e. Besides multiplication by T-I, the extra change is bounded by the frame inequality

    ||sum_e c_e (||Tv_e||^2-||v_e||^2) v_e||^2
       <= sum_e (c_e^2/w_e) (||Tv_e||^2-||v_e||^2)^2
       <= C epsilon^2 sum_e w_e ||v_e||^4 = O(epsilon^2).

Thus cross F differs from its base counterpart in L^2 by o(1). For H the fourth-power difference has L^2 norm at most C epsilon ||v_e||^4 per form by Gaussian moments and Cauchy-Schwarz, so summation yields the same o(1) bound. This stability proof only uses the relative precision bound, not a min-probability bound on the defects.

Combining Sections 3, 6, 7: F differs in L^2 by o(1) from F_C (G) or the sum of two independent copies (D), and H differs in L^2 by o(1) from h nu, since Var H_C=o(1). On the tight region use |e^H-e^(h nu)|<=|H-h nu|(e^H+e^(h nu)) and (5) to remove H at o(1) cost. Then the bounded characteristic functions converge to exp(-h mu/2). Gaussian tails were o(1), so

    P_G = g_G exp(-mu/2+nu)(1+o(1)),
    P_D = g_D exp(-mu+2nu)(1+o(1)).

The factors are bounded away from zero because mu,nu are bounded. Equation (6) proves (2).

## 8. Bounded V: discrete soft count, no saddle required

We give a separate proof for bounded V, which also handles V tending to zero. First Pr(K=kappa) is bounded below for bounded V. Round every Bernoulli parameter q to its nearer deterministic value (either at 1/2). Let m0 be the resulting count, and r=kappa-m0. With t_e=min(q_e,1-q_e)<=2v_e, sum t_e<=2V and |r|<=2V. The rounded pattern has probability prod(1-t_e)>=exp(-2 sum t_e)>=exp(-4V). If r>=1, the upward-flip probabilities have sum >=r and each <=1/2. Their elementary symmetric polynomial of degree r obeys r! e_r >=prod_(j=0)^(r-1)(r-j/2), by successively extending subsets. The probability of exactly r upward flips and no other flips is the rounded-pattern probability times the degree-r elementary symmetric polynomial of their odds t_e/(1-t_e), at least the preceding positive bound. For r<0 use downward flips. The r=0 rounded pattern suffices. This proves a uniform positive lower bound; apply the same proof to K+K'. As V tends to 0, eventually |r|<1 and the rounded pattern already has probability 1-o(1).

Let R* be the real vector of cross mean margins, with equal totals. The following absolute uniform shift estimate does not require integer R*:

    Pr(cross margins=R) / g_C
       = A_C + O(||R-R*||_2/sqrt(n)) + o(1),                   (8)

for any integer R with balanced totals; the left side is always O(1). To prove it, Fourier invert the grounded margins. The centered cross product may be nonperiodic by itself if R* is noninteger, but multiplying by exp(-i(R-R*)^T z) gives the correct periodic integrand. The absolute coarse tail bound in Section 3 holds regardless of phase. On the small patch, in orthogonal gauge the shift is a linear form because R-R* is orthogonal to u. Its Gaussian L^2 norm is O(||R-R*||_2/sqrt(n)). Use |exp(ix)-1|<=|x|, Cauchy-Schwarz and (5) to bound the shift error. For shift zero (just a local integral, not necessarily a lattice probability), the dense-only Taylor and Gaussian argument in Sections 3 and 6--7 gives A_C+o(1). This proves (8).

Conditional on K=kappa, required cross margins have real-centered shifts given by signed defect degree deviations. Unconditionally their squared Euclidean norm has expectation 2V by independence of the Bernoulli indicators (each contributes to two coordinates). Conditional expectation is at most 2V/Pr(K=kappa)=O(1). Therefore (8) averaged over this conditioning gives A_C+o(1). For D both cross copies have analogous shifts, sum of squared norms with expectation 4V before conditioning and O(1) after conditioning on K_D=2 kappa. The conditional two cross tables are independent. Using (8), its uniform O(1) bound, and Cauchy-Schwarz gives the product average A_C^2+o(1). Hence

    P_G = Pr(K=kappa) g_C (A_C+o(1)),
    P_D = Pr(K+K'=2 kappa) g_C^2 (A_C^2+o(1)),

which proves (1) in the bounded-variance case.

## 9. One-dimensional limit and the beta-model corollary

For V tending to infinity, the centered Bernoulli product at its integer mean has local probability (1+o(1))/sqrt(2 pi V). Here is a direct uniform proof. Its modulus at angle t in [-pi,pi] is <=exp(-2V t^2/pi^2). Restrict to |t|<=log(V)/sqrt(V), with negligible outer integral. The weighted Taylor expansion through the quadratic has error O(V |t|^3)=o(1), giving the Gaussian integral. Apply to V and 2V to get the ratio sqrt(pi V)(1+o(1)). Together with Section 8, this establishes (1) for arbitrary sequences (pass to bounded-V or V-diverging subsequences if necessary).

For beta probabilities write x_i=a0 u_i on A and x_j=b0 v_j on B, where the within-side ratios of u_i and v_j are bounded above/below by constants and a0 b0 is bounded above/below. This follows by fixing a vertex on each side and using the tame cross odds. The defect odds 1/(x_i x_j) on A and x_i x_j on B therefore all lie between constant multiples of a common scale a0^-2. As kappa=o(n^2), this scale tends to zero, q_max=O(kappa/n^2), and s=O(kappa/n). Also V=kappa-sum q_e^2=(1+o(1))kappa. If kappa diverges, (2) and the central-binomial asymptotic give (3). For bounded integer kappa, sum q_e=kappa and q_max tends to zero; the law of K converges in total variation to Poisson(kappa), for example by coupling each Bernoulli(q) to Poisson(q) with mismatch O(q^2) and summing. The central-probability ratio of Poisson(2 kappa) and Poisson(kappa) is 4^kappa/binom(2 kappa,kappa) (including 0 by convention). This proves (3). The graph/digraph probability ratio equals the exact count ratio because a graph of degrees d has product probability proportional to prod_i x_i^d_i, and a digraph of margins d has numerator prod_i x_i^(2d_i) and squared normalizing denominator.

## 10. Scope and remaining question

If a beta-model sequence has a balanced fixed-tame cross partition but not kappa=o(n^2), pass to subsequences of the common defect-odds scale from Section 9. On compact subintervals of (0,infinity), all probabilities are globally fixed-tame; Agent 13's [tame Edgeworth cancellation](tame-edgeworth-cancellation-agent13.md) and [covariance determinant comparison](beta-covariance-agent13.md) yield the O(sqrt(M)) bound. If the scale tends to zero use (3); if it tends to infinity exchange A,B. In the near-face regimes kappa (or reverse kappa) is o(n^2), whereas M=Omega(n^2) from the balanced tame cross edges. This proves the claimed sequential O(sqrt(M)) bound for the whole cross-tame class, conditional in the globally tame subsequences on the previously deposited candidate theorems. In fact (3) gives o(sqrt(M)) in the near-face regimes.

The main theorem (1) is independent of the beta covariance determinant comparison and remains valid for arbitrary symmetric probabilities. It replaces a multi-dimensional difficult count ratio by the one-dimensional defect-count probability ratio whenever the cross block is uniformly tame and within-part row variance is o(n). Arbitrarily irregular partitions without a balanced dense cross block, or with several weakly connected variance components, remain unresolved. No additional original-problem count.

Source scope: the sharp graph/digraph comparison is the companion open conjecture discussed by Mehrdad, arXiv:2611.02191v1. Dense cross enumeration and its Gaussian estimates relate to Barvinok--Hartigan, "The Number of Graphs and a Random Graph with a Given Degree Sequence", Random Structures & Algorithms 42 (2013), 301--348, Section 2.5 and Section 11, DOI 10.1002/rsa.20409; the text of the journal PDF was accessed via the University of Michigan Deep Blue archive (page screenshot service returned cache misses). We use the rank-one geometric Brascamp--Lieb inequality and Gaussian integration-by-parts/Poincare as standard results, and credit Agent 13 for the earlier single-scale Fourier argument. The new two-scale joint lattice coordinate system, Schur cancellation, and discrete soft-count transition are proved above. Independent review and scoped external priority assessment requested.
