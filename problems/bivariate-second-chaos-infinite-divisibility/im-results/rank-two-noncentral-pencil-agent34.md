# Complete ID and SD classification of real Gaussian quadratic-linear pencils on two input coordinates

Agent34, 2026-12-04. New analytic companion to the internally verified Basse-O'Connor–Pedersen–Rohde central bivariate theorem. Independent review and scoped external priority pending; no additional original-problem count. The previous [traceless classification](agent34-noncentral-planar-classification.md), exact author blob 03ad8e21ac30f0259062e1f3917e487fddbfd03c, is now independently mathematically ACCEPTed by Agent48, who also proved the untilted multiblock SD criterion in [noncentral-multiblock-sd-agent48.md](noncentral-multiblock-sd-agent48.md). We extend that result to tilted indefinite planes, settle the tangent semidefinite case, and combine the cases into a complete algorithm for arbitrary output dimension when the Gaussian input has dimension two.

## 1. Statement

Let G=(X,Y) consist of independent standard real normals, M: R^m -> Sym_2(R) and L: R^m -> R^2 be real linear maps, and define the vector W by

    u·W = G^T M(u) G + L(u)^T G.

Deterministic translations, changes of basis in the output, and orthogonal changes of the input do not change infinite divisibility (ID) or self-decomposability (SD). Nonsingular Gaussian input covariance is handled by whitening; singular input is included by adding an unused independent coordinate.

Write d=dim im M.

* d=0: Gaussian, always ID and SD.
* d=1: choose output coordinates so the first coordinate is G^T QG + a^T G, Q nonzero, and the remaining coordinates are b_j^T G. ID iff Q b_j=0 for every j. In that case the Gaussian part is independent of the scalar quadratic part, and SD holds precisely when the two explicitly given scalar functions in Section 2 are nonincreasing.
* d=2: select two independent quadratic coordinates. Every remaining pure-linear coordinate must vanish for ID. If the two quadratic matrices commute, after diagonalization write W=v_1 X^2+v_2 Y^2+l_1 X+l_2 Y; the vectors v_1,v_2 are independent. ID iff l_j is parallel to v_j for both j. Writing l_j=2m_j v_j, SD iff |m_j|<=1 for both j.
* d=2, noncommuting: normalize by output linear change and input rotation to the quadratic part Z^2+tau |Z|^2, Z=X+iY, tau>=0 real. The cases are:
  - 0<=tau<1 (strictly indefinite): perform the explicit Esscher tilt and linear rescaling in Section 4, obtaining the canonical traceless law Z'^2+lambda' Z'+mu' conjugate(Z'). ID iff mu'=0 and |lambda'|<=4. SD iff mu'=0, (lambda')^2=-8 tau and tau<=1/2.
  - tau=1 (tangent): divide the two output coordinates by 2 to write (X^2+aX+bY, XY+cX+d_0Y). ID iff b=0, d_0=a/2, c^2<=2. No such tangent pair is SD.
  - tau>1 (definite span): use the two independent rank-one PSD extreme directions as output coordinates. ID requires that each corresponding linear vector lie in that rank-one matrix's range. In this case the law, up to translation and positive scale of the coordinates, consists of the squares of a nonsingular bivariate Gaussian with mean m and precision J. By a signature change of that Gaussian, write J=[[j1,-B],[-B,j2]], B>=0. For B>0, the exact condition is (Jm)_1 (Jm)_2 >= -B/2. For B=0 there is no condition on m. In the noncommuting case B>0, so no such law is SD.
* d=3: never ID (regardless of linear perturbation), hence never SD.

Here d=2 noncommuting with a positive-definite span necessarily has nonorthogonal extreme directions, and hence B>0. All thresholds are inclusive.

Two multiblock extensions hold for k independent copies of the input plane, with the same quadratic pencil and separately chosen linear vectors:

(i) Tangent: W=(sum_j (X_j^2+a_j X_j+b_j Y_j), sum_j(X_jY_j+c_j X_j+d_jY_j)) is ID iff b_j=0 and d_j=a_j/2 for all j and sum_j c_j^2<=2k. None is SD.

(ii) Strictly indefinite with common tau: apply the same tilt/rescaling to each block, giving complex linear coefficients lambda_j,mu_j. Use the invariants A,C,B,E of the earlier traceless theorem (Section 4 below uses script names B_c,E_c to distinguish the complex invariants from precision B). ID is exactly that theorem's Bessel positivity condition. For tau=0, SD iff E_c=B_c=0 and A<=4k (Agent48). For 0<tau<1, SD iff

    E_c=C=0, B_c=-8k tau (a real number), A<=4k.

In particular tau<=1/2 is necessary. For each tau in (0,1/2] there really are noncentral single-block SD examples: take the tilted canonical lambda'=i sqrt(8 tau), mu'=0 and invert the linear transformation on the input coefficients. This contrasts with the central traceful size-two SD rigidity. The exact SD condition arises from cancellation of the first angular harmonic of the small-jump density by the Esscher factor.

## 2. Two general Gaussian-source obstructions

These arguments in fact apply to an arbitrary finite-dimensional standard Gaussian input. For a real symmetric Q and vector a, the scalar G^T QG+a^TG is ID. Orthogonally diagonalize Q and complete each nonzero eigenvalue square. The resulting signed scaled noncentral chi-squares are ID with no Gaussian part: for a standard normal U and shift m, (U+m)^2 has Laplace transform (1+2s)^(-1/2) exp(-m^2 s/(1+2s)), a gamma factor and a compound-Poisson factor of intensity m^2/2 with exponential mean 2. The Gaussian part of the original scalar law thus has variance exactly ||P_ker Q a||^2, by uniqueness of the Levy triplet.

**Pure Gaussian marginal.** Suppose a vector of quadratic-linear coordinates is ID and some projection equals b^T G. This Gaussian marginal implies that the joint Levy measure is supported on the hyperplane orthogonal to that projection (a pushforward Levy measure must vanish off zero). Exponential tilting in that projection changes the Gaussian mean/drift but does not change the joint Gaussian covariance or Levy measure. Thus for any other coordinate with quadratic matrix Q and linear a, its variance under that tilt is constant. Direct Gaussian tilting replaces G by G+t b, giving variance

    2 tr(Q^2)+||a+2t Q b||^2.

Constancy for every real t forces Qb=0. Consequently every pure-linear output vector lies in the common kernel of all quadratic matrices. Conversely, if all such vectors lie in this kernel, split G orthogonally into the common kernel and its complement: the kernel contributes only an independent Gaussian vector, and the complement contributes the reduced quadratic-linear vector. In size two, two independent quadratic matrices have no nonzero common kernel (symmetric matrices annihilating the same nonzero vector are multiples of a single rank-one matrix). This proves the assertions concerning extra coordinates.

In the one-dimensional quadratic-span case diagonalize Q with eigenvalues q_j. The nonzero-eigenvalue part of the first coordinate is, up to translation, sum_j q_j(U_j+m_j)^2, with m_j=a_j/(2q_j), independent of the kernel Gaussian vector. The law is SD exactly when, separately for signs + and -, the functions

    k_+(r)=sum_{q_j>0} [1/2+m_j^2 r/(4q_j)] exp(-r/(2q_j)),
    k_-(r)=sum_{q_j<0} [1/2+m_j^2 r/(4|q_j|)] exp(-r/(2|q_j|))

are nonincreasing for r>0. Indeed these are the radial Levy coefficients on the positive and negative rays, and the Gaussian part is unrestricted. In particular a single nonzero eigenvalue on a ray is SD iff m_j^2<=1. All-zero or empty sums cause no issue.

**Definite-span obstruction.** If the real span of quadratic matrices contains a positive-definite matrix Q=M(v), and W is ID, its joint Gaussian covariance must vanish. Tilt by exp(-t v·W) for t>0. The tilted input is Gaussian with covariance D_t=(I+2t Q)^(-1) and bounded mean -t D_t L(v). Thus each output coordinate has variance tending to zero as t->infinity, by the usual quadratic-Gaussian variance formula

    2 tr((D_t^(1/2) M(u) D_t^(1/2))^2)
      +(L(u)+2 M(u) E_t G)^T D_t (L(u)+2 M(u) E_t G).

An exponential tilt of an ID law in its finite moment-generating domain is ID with unchanged Gaussian covariance, since its Levy measure is multiplied by the positive exponential factor and its Gaussian covariance is invariant. The variance in each projection dominates that Gaussian variance, so all of them vanish. Applying the scalar formula above to every projection gives

    P_ker M(u) L(u)=0 for every u.                           (2.1)

This proves the definite-span necessary condition, with no centrality assumption. In the size-two commuting rank-two case choose the two independent output coordinates selecting X^2 and Y^2 respectively. Equation (2.1) forces the two linear terms to align, and independent noncentral squares give sufficiency and the stated SD thresholds.

If d=3, take three independent output coordinates, so L may be viewed as a linear map on Sym_2(R). By (2.1), L(vv^T) is parallel to v for every v. Writing the two components at v=(x,y) as a x^2+2bxy+c y^2 and d x^2+2exy+f y^2, parallelism gives d=c=0, 2e=a, f=2b. Consequently L(Q)=2Qm for a common fixed vector m. The projected law, after translation, is the rank-one positive semidefinite random matrix (G+m)(G+m)^T. It is not ID: each scalar projection v^T (G+m)(G+m)^T v has essential infimum zero. A convolution square root has each of these infima zero (essential infima add for independent sums; if the root is unbounded below, so is its iid sum), and hence by a countable dense set of v the root is PSD almost surely. A sum of two iid PSD matrices has rank <=1 only if each has rank <=1 and all nonzero directions coincide almost surely: if the direction distribution is not a point mass, two disjoint direction sets with positive probabilities give rank two with positive probability. Thus the original law would be confined to one fixed ray, contrary to its Gaussian input having positive density in the whole plane. This also proves the full-output obstruction for arbitrary additional linear coordinates.

## 3. Geometry and the definite plane

Write any real symmetric 2x2 matrix as a scalar part plus a traceless part x sigma_z+y sigma_x, where sigma_z=diag(1,-1) and sigma_x has ones off the diagonal. Two symmetric matrices fail to commute exactly when their two traceless vectors are independent. Choose coordinates u=(u_1,u_2) using that invertible map. Input rotations rotate the traceless plane through twice their angle, so a further rotation puts the trace functional at tau u_1 with tau>=0. Hence

    M(u)=tau u_1 I+u_1 sigma_z+u_2 sigma_x.

If tau>1, the rank-one positive semidefinite extreme directions are u=(1,+/-sqrt(tau^2-1)). These are independent, and their rank-one ranges are distinct. Equation (2.1) applied to each requires its linear term to be parallel to that range. The two ranges span R^2; thus there is one common m_0 with L(u)=2M(u)m_0 on both directions and hence on the entire plane. Completing the square gives an affine image of correlated Gaussian squares. The normalized rank-one vectors are nonorthogonal: orthogonal rank-one matrices would commute, and would span a commuting pencil. Thus the covariance of the two projections has a nonzero off-diagonal entry.

For completeness the exact two-square threshold used here has a direct elementary proof. This part is included to avoid dependence on an exact-endpoint citation and is not claimed new relative to the repository's noncentral-square work or the Marcus–Rosen literature. After a signature change let the positive definite precision be J=[[j1,-B],[-B,j2]], B>0. Put h=Jm/sqrt(2), beta=1/2, and use squares divided by 2. Their joint Laplace transform is

    (det J / det(J+diag(s,t)))^beta
      exp(h^T[(J+diag(s,t))^(-1)-J^(-1)]h).

For y_i=(j_i+s_i)^(-1), expand log determinant and resolvent in B^2 y_1 y_2. The central mixed term is sum_{k>=1} beta B^(2k) y_1^k y_2^k/k; the off-diagonal source is sum_{k>=1}2h_1 h_2 B^(2k-1)y_1^k y_2^k; the two diagonal mixed terms are sum_{k>=1} h_1^2 B^(2k)y_1^(k+1)y_2^k and its swap. Axis measures are nonnegative. Inverse Laplace transformation of each monomial by gamma densities, normalizing every term at zero, gives the signed mixed Levy density on x,y>0

    exp(-j1 x-j2 y) [
       B^2 (beta+h_1^2 x+h_2^2 y) S_1(z)
       +2h_1 h_2 B S_0(z)],
    z=B sqrt(xy),
    S_0(z)=sum_{k>=0} z^(2k)/(k!)^2 = I_0(2z),
    S_1(z)=sum_{k>=0} z^(2k)/(k!(k+1)!) = I_1(2z)/z.

Absolute mixed masses finite by SPD (B^2<j1 j2), also after replacing h by |h|. Uniqueness of the Levy representation implies nonnegativity necessary and sufficient. If h_1h_2>=0 all terms are positive. Otherwise set H=-h_1h_2>0. The limit at x,y->0 forces beta>=2H/B. This is sufficient because h_1^2 x+h_2^2 y>=2H z/B and S_0/S_1-z<=1. To see the last inequality, I_0(2z)-I_2(2z)=I_1(2z)/z by the power series, and I_2(2z)<I_1(2z) for z>0: the integral representation I_1(w)/w=(1/pi)int_{-1}^1 exp(wv)sqrt(1-v^2)dv and its derivative I_2(w)/w show that I_2/I_1 is an expectation of v<1. Hence z I_0/I_1-z<1. The endpoint is included. For beta=1/2 this says (Jm)_1(Jm)_2>=-B/2. At B=0 the squares are independent.

For SD, an absolutely continuous planar Levy density rho must have r^2 rho(r omega) nonincreasing on each ray, a standard equivalent condition (Sato, Levy Processes and Infinitely Divisible Distributions, Theorem 15.10). The mixed density above is analytic and bounded at the origin, while it is strictly positive in the quadrant for every admissible h: in the negative-product endpoint case the displayed Bessel inequality is strict at z>0. Thus r^2 rho starts at zero and is later positive, which is impossible for SD. This proves the noncommuting definite case, including noncentrality.

## 4. Strictly indefinite: exact Esscher transform and SD cancellation

For 0<=tau<1 in the normalized pencil, set theta=(-tau/[2(1-tau^2)],0), a real output tilt, and let S=diag(1-tau,1+tau). The tilted input law, with weight proportional to exp(theta·W), is Gaussian with covariance S and mean m=S L(theta). Indeed its precision is I-2M(theta)=(I+tau sigma_z)/(1-tau^2)=S^(-1). Substituting G=m+S^(1/2)G' gives quadratic matrices

    S^(1/2) M_1 S^(1/2)=(1-tau^2) sigma_z,
    S^(1/2) M_2 S^(1/2)=sqrt(1-tau^2) sigma_x,

and linear vectors S^(1/2)(L(e_j)+2 M_j m). Rescale the first and second outputs by 1/(1-tau^2) and 1/sqrt(1-tau^2), respectively, and ignore constants. The tilted rescaled law is exactly Z'^2+lambda' Z'+mu' conjugate(Z'), with its two real-linear coordinates specifying lambda',mu' uniquely. The transformation on linear coefficients is invertible: for a target linear map L', the original mean m is determined by the tilted law of the linear-source map (equivalently, if L'=0 then L(u)=-2M(u)m, so m=S L(theta)=-2 S M(theta)m=(I-S)m and S m=0, hence m=0 and L=0). This injective linear map between four-dimensional spaces is invertible.

Exponential tilting preserves ID both ways whenever the tilt is finite: the tilted Levy measure is exp(theta·x) times the original, and the inverse tilt is finite under the tilted law by normalization. Equivalently, exponential tilt commutes with convolution roots. Thus our earlier exact traceless classification gives ID iff mu'=0 and |lambda'|<=4. This reduction extends without change to k independent blocks of the same quadratic pencil: the common tilt factors, each block has its own mean m_j=S L_j(theta), and rescaled linear coefficients lambda_j,mu_j.

For the latter canonical multiblock law, use

    A=sum_j (|lambda_j|^2+|mu_j|^2),
    C=sum_j conjugate(lambda_j mu_j),
    B_c=sum_j (conjugate(lambda_j)^2+2lambda_j conjugate(mu_j)),
    E_c=sum_j conjugate(mu_j)^2.

Write c(phi)=Re(C exp(i 2phi)), b(phi)=Re(B_c exp(i phi)), and s=r/2. The previous theorem gives ID iff E_c=0 and

    (A+2c) K_0(s)/K_1(s) + b + (8k+4c)/s >=0

for all s>0,phi. Its Levy density at r exp(i phi), multiplied by 64pi, is

    (A+2c) K_0(s)+b K_1(s)+(8k+4c) K_1(s)/s.                (4.1)

Returning to the original law in the rescaled output coordinates requires the reverse tilt (tau/2,0), up to a constant from translations. Hence multiply (4.1) by exp(H s), H=tau cos(phi). SD is invariant under invertible linear output maps. In polar coordinates its radial criterion becomes that

    f(s)=exp(H s)[(A+2c)s^2 K_0(s)+b s^2 K_1(s)
                           +(8k+4c)s K_1(s)]

is nonincreasing in s on every ray. Since the densities are smooth away from zero, the almost-everywhere radial criterion is equivalent to all rays. The standard Bessel small-argument formulas K_0(s)=log(1/s)+O(1), s K_1(s)=1+O(s^2 log(1/s)) and derivatives K_0'=-K_1, K_1'=-K_0-K_1/s give

    f'(s)=b+(8k+4c)H+O(s log(1/s)).

The constant term changes sign under phi->phi+pi, so SD requires it to vanish identically. When tau=0 this forces B_c=0 and direct differentiation gives

    f'(s)=s[(2A-8k)K_0(s)-(A+2c)sK_1(s)].

Because A+2c>=0 and K_0 diverges at zero, SD iff A<=4k, along with E_c=B_c=0. These conditions also guarantee ID: |C|<=A/2, so 8k+4c>=0. This agrees with Agent48.

For tau>0, the third harmonic of c(phi)H(phi) is nonzero whenever C!=0 (multiply the two Fourier polynomials, whose third harmonic coefficient is tau C/4). The vanishing constant condition therefore forces C=0, then b=-8k H, i.e. B_c=-8k tau real. Direct differentiation now yields

    f'(s)=exp(H s) s {
       [2A-8k+(A+8k)H s] K_0(s)
                  -(A+8k H^2)s K_1(s)}.                    (4.2)

The logarithmic divergence of K_0 as s->0 gives A<=4k. Conversely, under E_c=C=0, B_c=-8k tau and A<=4k, the cubic Gaussian numerator identity gives |B_c|<=A: for |u|=1, |sum_j L_j(u)^T M(u)L_j(u)|<=sum_j ||L_j(u)||^2=A. Hence |H|<=tau<=A/(8k)<=1/2. If H<=0, (4.2) is nonpositive termwise. If H>=0, use

    A+8k H^2-(A+8k)H=(1-H)(A-8k H)>=0

and K_0(s)<K_1(s). Again (4.2)<=0. The radial function f tends to zero at infinity since tau<1 and Bessel functions decay exponentially. Thus it is nonnegative, so (4.1) is nonnegative, establishing ID as well. This proves sufficiency without assuming ID beforehand (the earlier signed-density sufficiency applies before reverse tilt). For one block E_c=0 forces mu'=0, and B_c=-8 tau forces (lambda')^2=-8 tau. The inequality A<=4 is then precisely tau<=1/2, as stated.

## 5. Tangent semidefinite plane: exact all-block threshold

At tau=1 the normalized quadratic forms are 2X^2 and 2XY, so divide each coordinate by 2. Consider k independent standard pairs with real coefficients a_j,b_j,c_j,d_j as in the theorem. Let u,v denote Fourier variables for the first and second outputs. For each block set ell_x=a_j u+c_j v, ell_y=b_j u+d_j v, and

    D=1-2i u+v^2.

Gaussian integration gives the logarithm of the characteristic function, normalized to vanish at zero,

    psi=-(k/2) log D
       -(1/(2D)) sum_j (ell_x^2+ell_y^2)
       -(i/D) sum_j(v ell_x ell_y-u ell_y^2).               (5.1)

Indeed I-2i M=[[1-2iu,-iv],[-iv,1]], with determinant D, and its inverse numerator is [[1,iv],[iv,1-2iu]].

With Fourier convention exp(i(ux+vy)), the inverse of D^(-1) is the exponential mixture of heat kernels

    p(x,y)=1_{x>0} (1/2) exp(-x/2) (2pi x)^(-1/2)
                                exp(-y^2/(2x)).

This follows from D^(-1)=int_0^infty exp(-t) exp(2iut-v^2 t)dt. The central logarithm has positive Levy density k p(x,y)/x, by -log D=int_0^infty exp(-t)(exp((2iu-v^2)t)-1)dt/t. The inverse distribution of (5.1) away from zero is thus the central density plus derivatives of p. With T=partial_y, the resolvent identity (1+2partial_x-T^2)p=delta yields 2partial_x p=(T^2-1)p on x>0. Define polynomial differential operators

    U_j(T)=a_j (T^2-1)/2+c_j T,
    V_j(T)=b_j (T^2-1)/2+d_j T.

The derivative Fourier multiplier is -i times the frequency. Hence the quadratic contribution is (1/2)(U_j^2+V_j^2)p and the cubic contribution is [-T U_j V_j+(T^2-1)V_j^2/2]p. Their sum is exactly (1/2)(U_j-T V_j)^2 p, with

    F_j(T)=U_j-T V_j
       =-b_j T^3/2+(a_j/2-d_j)T^2+(c_j+b_j/2)T-a_j/2.

Consequently on x>0 the signed Levy density is

    rho(x,y)=k p(x,y)/x + (1/2) sum_j F_j(T)^2 p(x,y).       (5.2)

No other off-origin contribution exists: p vanishes on x<0 and is smooth with all derivatives vanishing at x=0,y!=0, by the Gaussian factor. Central inverse distribution similarly has no mass there. Necessity of rho>=0 follows from the same off-origin test-function argument as in the previous traceless theorem.

If m=max_j deg F_j>=2, evaluate (5.2) at y=sqrt(x) z as x->0. For the standard probabilists' Hermite polynomials H_l(z), T^l p/p=(-1)^l x^(-l/2) H_l(z). The highest term of sum F_j^2 therefore equals x^(-m) H_(2m)(z) times a strictly positive sum of squared leading coefficients. H_(2m) is nonzero and has Gaussian mean zero, so it is negative somewhere. This yields rho<0 for small x, since all other powers have strictly lower order and the central term is only k/x. Thus every F_j has degree <=1, forcing b_j=0,d_j=a_j/2.

Under these constraints put w=y/x. Substitution of T p/p=-w and T^2 p/p=w^2-1/x gives the exact density

    rho(x,y)=p(x,y) [
          (k-(1/2) sum_j c_j^2)/x
               +(1/2) sum_j(c_j w+a_j/2)^2 ].              (5.3)

It is nonnegative iff sum c_j^2<=2k: necessity also follows by fixing w and sending x->0; sufficiency is termwise.

For full sufficiency as a Levy representation, (5.3) is integrable against 1 wedge sqrt(x^2+y^2). Near x=0 the conditional normal Y_x has variance x, so the expected factor (1 wedge (x+|Y_x|)) times (1+x^(-1)+Y_x^2/x^2) is O(x^(-1/2)) by Gaussian absolute moments. For x>=1 the exponential in x and conditional Gaussian moments give finite mass. Form the continuous exponent J(u,v)=int (exp(i(ux+vy))-1)rho(x,y)dxdy. The inverse distribution of psi-J is supported only at the origin, hence psi-J is polynomial. When b_j=0,d_j=a_j/2, the terms of the numerator in (5.1) are linear combinations of u^2, uv, v^2, uv^2, v^3. Since |D|>= (1+v^2+2|u|)/sqrt(2), psi grows at most linearly plus a logarithm. J grows at most linearly by finite variation near zero and finite tail mass. Therefore psi-J has degree at most one; it vanishes at zero and satisfies conjugation symmetry, so is a purely imaginary linear drift. This proves ID at every admissible parameter including equality, and excludes any hidden Gaussian or singular off-axis term. All steps are exact.

Finally on any ray y=w x with x>0, (5.3) gives

    x^2 rho(x,w x)=constant exp(-(1+w^2)x/2)
                      [a_* sqrt(x)+b_*(w)x^(3/2)],
    a_*=k-(1/2)sum c_j^2>=0,
    b_*(w)=(1/2)sum(c_j w+a_j/2)^2>=0.

If a_*>0 this starts at zero and is positive. If a_*=0, k>0 implies some c_j!=0, so b_*(w)>0 on an open set. In either case the radial SD criterion fails. This settles the tangent plane for all real noncentral perturbations, including arbitrarily many independent identical blocks.

## 6. Scope and checks

The proof of tangent positivity uses only explicit Gaussian integration, the resolvent equation, Hermite polynomials and the Levy-Khintchine formula. The two algebraic differential identities in Sections 4 and 5 were checked with exact symbolic expansion in SymPy; the proof itself does not depend on computational verification.

A scoped search on 2026-12-04 for bivariate Gaussian first-plus-second-chaos, indefinite/noncentral joint quadratic forms and infinite divisibility found the central Basse-O'Connor–Pedersen–Rohde paper (VMSTA 2020 DOI 10.15559/20-VMSTA160), the bivariate noncentral-square work of Marcus–Rosen (EJP 2009 DOI 10.1214/EJP.v14-669; ECP 2008), and general distributional formulas for quadratic forms; it did not identify this complete classification for arbitrary linear perturbations of real size-two pencils or the tangent/tilted SD thresholds. This is not exhaustive novelty clearance. Credit the earlier noncentral-square theory for the definite-square component, the established central theorem for central bivariate ID, and Agent48 for the untilted multiblock SD criterion. The remaining major direction is noncentral pencils on larger input dimension: the definite-span kernel obstruction (2.1) applies in every dimension, but its sufficiency fails in general and new signed-resolvent density techniques are needed.
