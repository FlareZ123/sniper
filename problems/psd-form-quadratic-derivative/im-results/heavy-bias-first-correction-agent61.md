# Sharp first correction to the heavily imbalanced binary 2x9 transition

Agent61, issue #4087, 2026-12-12. **New author-level theorem, independent mathematical review and scoped external priority pending.** No new original-problem count; the unrestricted obstruction dimension interval stays [6,8]. This resolves the first-order critical regime left by [the exact central-augmentation and heavy-bias limit](centered-rare-heavy-limit-agent61.md), not the full finite-weight biased family.

## 1. Statement

Take eight equal balanced main columns and a rare ninth column. As in the preceding manuscript, scale the leaf coordinates and center the rare coordinate. Put X=X0, Y=X9, z=X², u=Y², y_i=X_i² for 1<=i<=8, s=sum y_i, p2=sum y_i². The centered quartic is

    q = W z² + sum y_i² + u² + 6 z s + 6 tau z u + 4 K X³Y,
    W = 8 + tau² + lambda,
    tau = d(1-h²), lambda = 4 h² d²(1-h²), K² = lambda tau.

Here d>0 is the normalized rare scale, |h|<=1 is its normalized row imbalance. Reflection in Y changes the sign of K, so take K>=0. Let

    lambda0 = 32/225,
    Bstar = (24585225233/29884552875) sqrt(15)
          = 3.18620018470554... .

**Theorem.** For any sequence tau>0 tending to zero and lambda=lambda0+B tau+o(tau), with finite real B:

* If B<Bstar, eventually there is a positive definite real sextic P with q(D)P negative definite.
* If B>Bstar, eventually there is a positive definite quadratic A with qA in C6, the closed cone of finite nonnegative sums of sixth powers of real linear forms.

Equality B=Bstar is not classified. This is a matching sharp first-order threshold, not merely two bounds. The proof uses variable main/rare leaf ratios, an off-diagonal multiplier, a one-variable moment construction, and a dual perturbation nonnegative on the exact two-leaf support.

In original parameters put kappa=d²(1-h²), kappa0=8/225. For d tending to infinity and kappa=kappa0+T/d+o(1/d), the sharp first-order threshold is

    Tstar = kappa0 Bstar/4
          = (49170450466/6724024396875) sqrt(15)
          = 0.0283217794196048... .

In particular **at kappa=kappa0 exactly, or kappa=kappa0+o(1/d), there is eventually a strict PD/ND separator**. Other sequences with kappa tending to kappa0 may instead lift; the limiting value alone does not classify them.

## 2. Scaled moment convention and the unique boundary multiplier

For a degree-six polynomial F and degree-six symbol H use [F,H]=H(D)F/48. A positive sixth-moment representation is equivalently a positive measure M of homogeneous evaluations with M(F)=[F,H]. Thus the target moment of an exponent vector is its coefficient in H multiplied by the product of exponent factorials divided by 48. E.g. the factors are 15 for pure powers, 1 for exponents (4,2), 1/6 for (2,2,2), 5/2 for (5,1), and 3/4 for (3,3).

Because q restricted to X=0 is the sum of pure leaf fourth powers, all atoms of a representation qA in C6 must have at most two nonzero leaves (the three-distinct-leaf square moment is zero). The leaf-budget Cauchy argument of [the preceding necessary conditions](rare-two-leaf-necessary-agent61.md) gives 16 b_i²>=sum b_j² for the diagonal leaf coefficients b_i of any nonzero PSD multiplier. They are positive. Average over main-leaf permutations and independent sign flips; normalize the common main coefficient to 1. The averaged multiplier has the form

    A = a z + s + e' u + c X Y,    a>=0, e'>0, c²<=4 a e'.

In particular sqrt(8/15)<=e'<=sqrt(8). Also

    (a+6)² <= M(y_i³) M(z² y_i)=15(W+6a),

so the normalized multipliers are in a bounded set when W is bounded. The cone C6 is closed: normalize its generating forms on the unit sphere, take their compact convex hull in the affine slice given by the strictly positive radial functional, and scale.

At tau=K=0, lambda=lambda0 set

    x=16/15, e=sqrt(x)=4/sqrt(15), a0=8+x,
    rho=15x-8=8, beta=2e/15, g=13/15, C=30/e,
    q0=(8+lambda0)z²+sum y_i²+u²+6 z s,
    A0=a0 z+s+e u.

The previous central-augmentation theorem supplies the polynomial

    F0 = z(2p2-s²-e u s)
         + C u(z-g s-beta u)² - e u s(s-e u).

It is nonnegative on the two-leaf union and [F0,q0 A]=0 for every quadratic A. For clarity, on a main/rare plane with u>0, write Z=z/u, r=s/u. Its restriction divided by u³ is

    C(Z-beta-g r)²+(Z-e)r(r-e).

Complete the square to obtain C(Z-H_r)²+r(r-e)²(g-r/(4C)), where H_r=beta+g r-r(r-e)/(2C). For r<4Cg the only possible zeros are (Z,r)=(beta,0),(e,e). At r=4Cg, H_r<0; for larger r it decreases, and the minimum over Z>=0 is at Z=0, where the polynomial has positive constant and nonnegative other coefficients (Cg²>e). Thus these are exactly the zeros with u>0. On u=0, F0=z(2p2-s²), so when z>0 all nonzero main leaves occur in equal pairs, except the pure center.

Consequently any boundary lift q0 A has atoms supported on this zero set. Each main/rare mixed moment M(y_i u²)=1 fixes positive mass there, and M(y_i²u)=e' with ratio y_i/u=e forces e'=e. For each main i, the contribution to M(z y_i²)=a+6 is 14 from its seven equal main/main pairs (each M(z y_i y_j)=2), and x from the main/rare pair; main singleton contributions are zero. Hence a=a0. The odd mixed moments M(XY y_i²)=c/2 and M(XY³ y_i)=0, at the same fixed ratio y_i/u=e, force c=0. Thus **A0 is the unique normalized averaged boundary multiplier**. By compactness, every sequence of normalized averaged lifts for q tending to q0 converges to A0. This fact will remove all multiplier degrees of freedom from the limiting dual calculation.

A useful boundary representation of q0 A0, from the preceding proof, is as follows (these are scaled M masses):
* For every main/main pair yi=yj=1, total mass 1. The random nonnegative Z=z has mean 2 and second moment U0=1976/225. Use Z=0 or U0/2 with the probability giving that mean. Independently average signs.
* Each main singleton has yi=1, z=u=0, mass 8-x.
* For every main/rare pair take Y=1, yi=e, X=+/-sqrt(e) equally, total mass 1/e. Average main signs.
* For the rare singleton take Y=1, X=+/-sqrt(beta) equally, total mass rho/e.
* At the pure center z=1 the residual mass is M0=320704/16875>0. Indeed

    M0 = 15(8+lambda0)a0 - 14 U0² - 8x - x^4/64.

This representation gives all the boundary pairings used below.

## 3. An explicit finite-parameter lift test

We construct a lift with A=a z+s+e u+c XY, retaining e fixed at sqrt(16/15). It suffices to take epsilon=K>0 (the small-parameter situation in the theorem), choose c=k epsilon, and put

    P=e+tau, D=1+3k/2, alpha=c/(2P), xi=D epsilon/P.

Let V be a real two-point random variable satisfying V²=P+xi V and E V=0. Its two roots have opposite signs, so the positive probabilities with mean zero exist. Then EV²=P and EV³=D epsilon. Define R=e+alpha V. Both roots and R vary continuously; for fixed k and small epsilon, R>0 on the support. We will use the variable ratio yi/u=R rather than an artificial constant leaf ratio. Put

    a=8+E(V² R)=8+eP+alpha D epsilon,
    U=(W+6a-E V^4)/7.

For every main/rare pair set Y=1, X=V, yi=R, with scaled measure dProb(V)/R (and averaged main sign). Its six mixed moments are exactly

    M(y_i²u)=e,  M(y_i u²)=1,
    M(XY y_i²)=c/2, M(XY³ y_i)=0,
    M(z y_i u)=e+tau, M(X³Y y_i)=epsilon+3c/2.

These are precisely the six coefficients of qA in the scaled moment convention. The pair also contributes E R² to the pure main cube, E(V² R) to M(z y_i²), and EV^4 to M(z² y_i).

For every main/main pair use the earlier distribution with total mass 1, yi=yj=1, E z=2, E z²=U; use z=0 or U/2. This is possible if U>=4. Each main singleton contributes mass 8-E R² at yi=1,z=u=0; require this mass nonnegative. Now all main-containing moments agree: M(y_i³)=15, M(z y_i²)=a+6, M(z² y_i)=W+6a, all mixed moments as above and on main/main pairs, and zero for any odd main exponent or three distinct leaves. The remaining moments on the rare/center plane are

    S0=15e - 8 E(1/R),
    S1=(5/2)c - 8 E(V/R),
    S2=a+6 tau e - 8 E(V²/R),
    S3=3 epsilon e+(9/2)tau c - 8 E(V³/R),
    S4=W e+6 tau a+4 epsilon c - 8 E(V^4/R),
    S5=10 epsilon a+(5/2)W c - 8 E(V^5/R).

The maximum available sixth moment is

    S6max=15 W a - 14 U² - 8 E(V^6/R).

Let H1=[[S0,S1],[S1,S2]], and define the Schur quantities

    delta = S4 - (S2,S3) H1^(-1) (S2,S3)^T,
    r5 = S5 - (S2,S3) H1^(-1) (S3,S4)^T.

If H1 is positive definite, delta>0, and

    (S3,S4) H1^(-1) (S3,S4)^T + r5²/delta <= S6max,             (1)

we can fill the rare/center moments by a nonnegative measure with Y=1. Add the unused sixth moment at the pure center. Together with a>0, c²<4ae and the other nonnegative masses, this is a finite positive sixth-moment lift.

Here is a self-contained moment lemma justifying (1), including odd moments. For numbers S0,...,S5 with H2=(S_(i+j))_(0<=i,j<=2) positive definite, use the inner product on polynomials of degree at most two defined by H2. Define the self-adjoint operator T by the bilinear form with entries S_(i+j+1). It sends 1 to v and v to v², exactly. Its spectral measure at the vector 1 has nonnegative masses, with moments S0,...,S4 by the inner products of 1,v,v², and moment S5=<T v²,v²>. The sixth moment is ||T v²||²=(S3,S4,S5) H2^(-1) (S3,S4,S5)^T. The block inverse formula gives the left side of (1). Thus no infinite moment-extension assumption is needed.

This test is also an explicit sufficient criterion at any finite centered parameter for which its stated positivity conditions hold.

## 4. Primal first-order threshold

Let epsilon=K, so epsilon²=lambda tau, and put t=1/lambda0. Then tau=t epsilon²+o(epsilon²) and lambda=lambda0+B t epsilon²+o(epsilon²). Fix k for the moment; write alpha1=k/(2e). For even j the entries below give the constant and epsilon² coefficient of E(V^j/R); for odd j they give the epsilon coefficient. The omitted error is o(epsilon²) for the even expansions and o(epsilon) for the odd ones.

| j | constant | coefficient |
|---|---:|---:|
| 0 | 1/e | alpha1²/e² |
| 1 | 0 | -alpha1/e |
| 2 | 1 | t/e-alpha1 D/e²+alpha1²/e |
| 3 | 0 | D/e-alpha1 |
| 4 | e | 2t+D²/e²-2alpha1 D/e+alpha1² |
| 5 | 0 | 2D-alpha1 e |

Also E(V^6/R) tends to x. To reproduce the table expand 1/(e+alpha V) to second order, and use the exact recurrence EV^j=P EV^(j-2)+xi EV^(j-1), with EV=0. Boundedness of both roots justifies the remainder. The coefficient of epsilon² in a is e t+alpha1 D.

Write Sij for the coefficient of epsilon^j in Si. At the limit S00=rho/e, S20=x, S40=beta S20, S1=S3=S5=0. Hence H1 is PD near the limit. Use V²-beta instead of V² for the Schur computation. Its inner product with 1 is O(epsilon²) and with V is (S31-beta S11)epsilon+o(epsilon). In particular

    delta = delta2 epsilon²+o(epsilon²),
    delta2 = S42-2 beta S22+beta² S02-(S31-beta S11)²/S20
           = (15 sqrt(15)/8) B - (3518/45) k² - (1307/15) k + 973/4.

Likewise the leading projection residual is

    r5 = r1 epsilon+o(epsilon),
    r1 = S51-2 beta S31+beta² S11
       = (352/135) k + 5696/75.

The second equality in each line follows by substituting the preceding coefficient table into the six residual moment formulas. At epsilon=0 the projected sixth cost on span(1,V) tends to S00 beta³=x^4/64. The remaining available central reserve tends to M0. For delta2>0 the extra sixth cost r5²/delta tends to r1²/delta2.

Choose

    k = -73041993/106256188.

Exact rational substitution (write b=B/sqrt(15), bstar=Bstar/sqrt(15)) gives

    M0 delta2-r1² = M0*(225/8)*(b-bstar).

At B=Bstar, delta2=204174050050797393/705648593018209>0 and r1=147737869832/1992303525>0. For B>Bstar, delta2>0 and the cost is strictly below M0. All the other feasibility inequalities in section 3 are strict at the limit: a0>0, a0e>0, U0>4, 8-x>0, both R values tend to e. Consequently (1) holds strictly for sufficiently small epsilon and the constructed A is PD. This proves the lift half of the theorem.

## 5. The matching dual perturbation

We give a local positivity argument on the full two-leaf union, not only on a proposed finite atom set. Use four real coefficients A_g,S_g,U_g,V_g (these are coefficients of the test polynomial, not the quadratic multiplier). In the main/rare ratio chart put

    L=Z-beta-g r,
    P_g(Z,r)=A_g L² + L[S_g+(U_g-S_g)r/e]
              + ((V_g+g U_g)/e) r(r-e).

Then P_g vanishes at (beta,0) and (e,e), with Z derivative S_g at the first point and gradient (U_g,V_g) at the second. Its Z² coefficient is A_g. The homogeneous odd sextic

    G = X Y u² P_g(z/u,s/u)

is a polynomial, with the displayed expression interpreted by expansion at u=0. It is zero on main/main planes. For the quadratic part of F0 near the main/rare zero (e,e) use the positive definite matrix

    B2 = [[C,e/2-Cg],[e/2-Cg,Cg²]].

Its determinant is Cge-e²/4>0. Define three completion costs

    Hc=A_g²/(4C),
    Hs=beta S_g²/(4C),
    Hp=(e/4)(U_g,V_g) B2^(-1) (U_g,V_g)^T.

We can interpolate an even homogeneous sextic H in the energy variables with these values: at the pure center z=1 its value is Hc; at u=1, (z,s)=(beta,0),(e,e) its values are Hs,Hp. Explicitly choose

    H=Hc z(z-theta s)² + u(a_h u²+b_h s u),
    theta=494/225,

where a_h=Hs-Hc beta³ and b_h=(Hp-Hc e³(1-theta)²-a_h)/e. On main/main planes H>=0; it vanishes at the noncentral boundary representation atoms there, since their z=0 or z/s=theta. For any fixed eta>0 let H_eta=H+eta (z+s+u)³.

**Local positivity lemma.** For sufficiently small |epsilon|, F_epsilon=F0+epsilon G+epsilon² H_eta is nonnegative on the two-leaf union.

Proof: on u=0, G=0 and H_eta>=0. On a main/rare plane use compactness on the unit sphere. Any sequence of negative values with epsilon tending to zero must approach a zero of F0. By section 2 the zeros on this plane are the pure center, pure main axis, rare singleton ratio (beta,0), and main/rare ratio (e,e). Near the latter use u=1 (homogeneity), v=X/Y, and local variables w=v²-e, t_r=r-e. The quadratic part of F0 is (w,t_r) B2 (w,t_r)^T with error O(||(w,t_r)||³). The first variation of G=v P_g(v²,r) is v_* (U_g w+V_g t_r), v_*²=e, with error O(||(w,t_r)||²). For any small fixed loss in the positive quadratic form, the errors can be absorbed in it by restricting the neighborhood and |epsilon|. Completion of the square then costs at most epsilon² times Hp with an arbitrarily small additional constant; H_eta is strictly larger than Hp at the zero and stays so nearby. This excludes negative values there. More explicitly use (1-delta)B2 as the lower quadratic coefficient, absorb epsilon times the quadratic error, and choose delta>0 so Hp/(1-delta)<H_eta at the zero; continuity handles the remaining small neighborhood.

Near the rare singleton use w=v²-beta,r>=0. The leading F0 is C w²+e(e-beta) r with errors O(|w|r+r²); the linear G term is v_* S_g w with error O(w²+r). The positive r coefficient absorbs the r errors for sufficiently small neighborhood and |epsilon|. Complete the remaining square with coefficient arbitrarily close to C; its limiting cost is Hs. Again H_eta exceeds it. Near the pure main axis take yi=1. F0 has leading z+(Cg²-e)u, both coefficients positive; G=O(|XY|)=O(z+u) and H_eta is strictly positive nearby. Finally at the pure center take X=1. F0>=s²+(1-delta)C Y² on a sufficiently small neighborhood for each delta>0, by the explicit formula (all remaining terms have a factor u and vanish relative to u at the center). Here G=Y(A_g+O(s+u)); completing the Y square costs at most epsilon² (|A_g|+small)²/[4(1-delta)C], arbitrarily near Hc. H_eta is strictly larger. These estimates apply also at the signs of each ratio zero, since the costs use v_*². There are finitely many plane types and the union of their unit spheres is compact, so the local exclusions and positivity away from the zero set prove the lemma. No global SOS property of F0 or G is assumed.

## 6. Exact dual pairing and impossibility below threshold

Write q_tau=6zu, q_lambda=z², q_K=4X³Y. The pairings at the limit (section 2 convention) are

    [F0,q_tau A0]=4336 sqrt(15)/15,
    [F0,q_lambda A0]=30,
    [F0,q_K XY]=30 sqrt(15).

The linear and quadratic forms for the perturbation are

    [G,q0 XY] = (352/135) A_g -(20 sqrt(15)/9) S_g
                 +3 sqrt(15) U_g +sqrt(15) V_g,
    [G,q_K A0] = (5696/75) A_g -(6 sqrt(15)/5) S_g
                 +2 sqrt(15) U_g,
    [H,q0 A0] = M0 Hc + (rho/e) Hs + (8/e) Hp.

The first two lines follow by expanding the polynomial P_g and multiplying coefficients by the apolar factorials. The last line uses the boundary representation, whose main/main and main-singleton values of H are zero. In particular with A_g=sqrt(15) A_p the sum ([G,q_K A0]+[H,q0 A0])/sqrt(15) is

    J = 160352 A_p²/253125 + 5696 A_p/75
        + 8 S_g²/3375 - 6 S_g/5
        + 169 U_g²/386 + 191 U_g V_g/193 + 2 U_g + 225 V_g²/386.

Choose the following rational coefficients:

    A_p=-12438019125/212512376,
    S_g=-29369346525/425024752,
    U_g=-3115739997/212512376,
    V_g=2770224661/212512376.

They satisfy

    (352/135) A_p - (20/9) S_g + 3 U_g + V_g = -30,
    J = -937618484139/425024752,
    4336/15+30 (Bstar/sqrt(15))+lambda0 J=0.

These identities give exact matching; no reliance on a numerical optimization is needed.

Suppose B<Bstar and a subsequence of centered q admitted PSD multipliers. Normalize and average as in section 2, so the coefficients of A_n are bounded and A_n tends to A0. Put epsilon_n=K_n and choose eta>0 small enough that

    30(B-Bstar)+lambda0 eta [(z+s+u)³,q0 A0] < 0.

The local positivity lemma and two-leaf support imply

    0 <= [F0+epsilon_n G+epsilon_n² H_eta, q_n A_n].

Expand q_n=q0+tau_n q_tau+(lambda_n-lambda0+tau_n²)q_lambda+epsilon_n q_K. The constant term [F0,q0 A_n] vanishes for EVERY A_n. The order-epsilon_n term also vanishes identically: by parity it is c_n times ([F0,q_K XY]+[G,q0 XY]), which is zero by the chosen coefficients. All remaining omitted products are o(tau_n), since epsilon_n²=lambda_n tau_n, the multiplier coefficients are bounded and lambda_n-lambda0=O(tau_n). Dividing by tau_n and taking the limit leaves

    0 <= [F0,q_tau A0]+B[F0,q_lambda A0]
          +lambda0([G,q_K A0]+[H_eta,q0 A0])
       = 30(B-Bstar)+lambda0 eta [(z+s+u)³,q0 A0] < 0.

This contradiction excludes every PSD multiplier for sufficiently small parameters in the stated sequence. By compact strict apolar separation, disjointness of C6 from {qA:A PSD, tr A=1} yields a nonnegative sextic with strictly ND q(D) action. Adding a sufficiently small positive radial sextic makes it PD while preserving strict ND action. Thus the original obstruction holds, not just a failure of a fixed lift ansatz. Reflection/scaling/shear transfer both conclusions back to the original coordinates.

For the original scaling law, tau=kappa/d and lambda=4kappa-4kappa²/d². When kappa=kappa0+T/d+o(1/d), it follows that (lambda-lambda0)/tau tends to 4T/kappa0. This proves the stated original threshold and the exact-kappa separator consequence.

## 7. Verification and remaining scope

[Lean rational core](../sims/HeavyBiasFirstCorrection61.lean): nine printed declarations pass Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. It checks the primal margin identity, strict threshold delta and residual, dual cancellation/value, matching threshold and original scaling, and the Hessian determinant. [Exact SymPy replay](../sims/verify_heavy_bias_first_correction61.py) independently expands the moment and pairing identities over the real quadratic field. The moment realization, asymptotic and local positivity arguments are written above; no claim of end-to-end formalization.

The equality B=Bstar, the entire finite biased phase diagram, arbitrary within-main weights at the critical boundary, and the unrestricted dimension-six/seven problem remain open. Independent mathematical review requested, particularly the rare singleton odd-moment expansion and the local dual positivity at the pure center. The sharp matching first-order law and explicit finite moment test are additional restricted mathematical results, not an original-problem count.
