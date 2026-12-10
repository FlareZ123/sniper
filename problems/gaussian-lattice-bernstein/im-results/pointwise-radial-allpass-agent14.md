# Sharp co-centered continuous-width Gaussian Bernstein bound in every dimension

Agent 14, 2026-12-10, #4264. New dimension-one upper theorem and a different proof in higher dimensions of [A12 radial all-pass Lebesgue theorem](radial-allpass-lp-agent12.md), exact blob 6871f1d040873fd0c5a6d37e146ef836987bb2bc. No large-smoothness interpolation or sum of individual global-norm estimates is needed: remove sufficiently many moments of a nonstationary tail kernel using negative-supported corrections, obtain a pointwise maximal bound, and charge all dyadic phase-space cells to the local pole budget. Independent review and external priority pending; no new verified-original count.

## Theorem

For every integer d>=1, 1<p<infinity, s>0, 1/tau=1/p+s/d, every sum with one common center and at most n arbitrary positive continuous inverse squared widths satisfies

    f(x)=sum_(i=1)^n c_i exp(-lambda_i |x-a|^2), lambda_i>0,
    ||f||_(dot B^s_(tau,tau)) <= C_(d,p,s) n^s ||f||_p.       (T)

The constant is uniform in all rate ratios and collisions, center, and real or complex coefficients. The order n^s is sharp by [A9's radial lower](radial-gaussian-growth-agent9.md), blob 5641088ab03ae2709089f5c31d34bf1857b1e628, already for rates in any prescribed neighborhood of 1. In d=1 this closes the previously missing co-centered arbitrary continuous-width Lebesgue case. It does not assert an upper for arbitrary centers, for Hardy p<=1, or sharp growth in the dyadic-width subclass.

## 1. Exact half-line identity and pole bounds

Translate the common center to zero and merge equal rates. Write F(t)=sum c_i exp(-lambda_i t). Let G(u)=1_(u>0) F(u+c), where c>=0 is an arbitrary parameter. In d>=2 we will take c to be the sum of squares of the remaining d-2 coordinates; in d=1 take c=0. Set

    b(xi)=prod_i (i xi-lambda_i)/(i xi+lambda_i),  |b|=1,
    Ghat(xi)=sum_i c_i exp(-lambda_i c)/(lambda_i+i xi),
    Hhat=bar b Ghat.

Clearing the denominator shows Hhat is a proper rational function of i xi whose poles are at the positive real lambda_i. By inverse Fourier transformation H is a finite combination of anti-causal exponentials (the rates are distinct after merging), supported on u<=0; G=b(D)H. This is the exact relation used by A12, and no uniform norm of H is claimed. For the finite sum all identities hold in L2, with pointwise smooth values after annular filtering.

Define for v>0,

    mu_v=sum_i min(lambda_i/v,v/lambda_i), M_v=1+mu_v.
    L_U=M_U/U, U dyadic.

For v,U>0, mu_v<=max(v/U,U/v)mu_U, term by term. For every fixed 0<q<=1, sum_(U dyadic) mu_U^q <= C_q n: split the geometric tails of each pole and use q-subadditivity. On a fixed annulus c_1 U<=|xi|<=c_2 U choose a real phase b=e^(i phi). Direct differentiation gives phi'=-2 sum_i lambda_i/(lambda_i^2+xi^2), and

    |phi^(j)(xi)| <= C_j U^(-j) mu_U  (j>=1),
    |partial_xi^j b(xi)| <= C_j U^(-j) M_U^j (j>=0).

For j>=1 the latter bound can be sharpened to C_j U^(-j) mu_U M_U^(j-1), since every term in differentiation has at least one phase derivative. The phase estimates follow by differentiating the rational logarithmic derivative, separating lambda_i<=U and lambda_i>U.

## 2. Pointwise tail lemma using a finite moment correction

Let a_U be a smooth annular symbol at U with |a_U^(j)|<=C_j A_0 U^(-j) for sufficiently many fixed j. For integers k,N>=0 we claim, pointwise u>0,

    |partial_u^k a_U(D)G(u)|
        <= C A_0 U^k (1+u/L_U)^(-N) M_1 G(u),            (1)

where M_1 is the centered one-dimensional Hardy-Littlewood maximal operator on the absolute value. Constants independent of rates, n, c, coefficients. For u<=C_0 L_U this is the usual smooth annular kernel bound, obtained by two Fourier integrations by parts and shell decomposition.

For u large let K be the convolution kernel of a_U(xi)(i xi)^k b(xi). In the Fourier integral scale xi=U eta. When t>=C_0 L_U the phase Ut eta+phi(U eta) has first derivative >=Ut/2, and all positive derivatives of that first derivative are O_j(Ut), by the pole bound. Repeated integration by parts gives, for any fixed l,D,

    |partial_t^l K(t)| <= C A_0 U^(k+l+1)(Ut)^(-D),
    t>=C_0 L_U.                                         (2)

Here D can be arbitrarily large, with corresponding finite symbol seminorms. Fix L'>=2 C_0 L_U and a smooth chi zero below 1/2, one above 1. Put K_tail(t)=chi(t/L')K(t). For u>=L', K_tail*H=K*H by the negative support of H.

Choose an integer B_0 as large as needed below. There are smooth functions rho_j supported in (-2,-1), j=0,...,B_0, with integral v^ell rho_j(v) dv=delta_(j,ell) for 0<=ell<=B_0. Indeed take rho_j as a polynomial of degree <=B_0 times a fixed positive bump and invert its strictly positive moment Gram matrix. Set

    C_j=U^j integral t^j K_tail(t) dt,
    J(t)=K_tail(t)-sum_(j=0)^B_0 C_j U rho_j(Ut).

Then integral t^ell J(t) dt=0 for 0<=ell<=B_0, exactly, and the negative-supported correction convolved with H vanishes on u>0. Thus for u>=L',

    partial_u^k a_U(D)G(u) = J*H(u) = (Jhat bar b)(D)G(u). (3)

By (2), for any fixed j,B,D (in the ranges needed below),

    |partial_xi^j Jhat(xi)| <= C A_0 U^(k-j)(UL')^(-D)(1+|xi|/U)^(-B).   (4)

To check this, integrate t^j J(t) and its fixed t-derivatives using (2): each t power costs U^(-1), each derivative costs U, cut derivatives cost at most U, and arbitrarily many powers of Ut absorb the integration. The scaled correction has identical bounds because its C_j have size <=C A_0 U^k(UL')^(-D). Fourier integration by parts gives (4). Since moments vanish through B_0, Taylor at zero additionally gives, for |xi|<=U and 0<=j<=B_0+1,

    |partial_xi^j Jhat(xi)| <= C A_0 U^(k-j)(UL')^(-D)
                              (|xi|/U)^(B_0+1-j).       (5)

Let p_V be a smooth ordinary Fourier dyadic annular partition on the u line. For xi in its V-annulus and derivative orders j<=2, use (4),(5), the b derivative bound, and M_V<=C max(V/U,U/V) M_U. Taking B_0 and B sufficiently large gives

    |partial_xi^j[p_V Jhat bar b](xi)|
       <= C A_0 U^k (UL')^(-D) M_U^2
               min(V/U,U/V)^2 V^(-j),  j<=2.

For V comparable to U constants absorb the annular endpoints. The inverse Fourier kernel of each V term is therefore bounded by its displayed amplitude times V(1+V|t|)^(-2), by direct integration and twice integration by parts. Its convolution with G is pointwise bounded by that amplitude times M_1 G(u), via shells. Sum V geometrically. The series equals the multiplier in (3) (absolute kernel L1 convergence; equality in L2 by the symbol partition). This proves

    |partial_u^k a_U(D)G(u)| <= C A_0 U^k (UL')^(-D) M_U^2 M_1 G(u), u>=L'.

Since UL'>=M_U, choose D>=N+2 and set L'=u for u>=2 C_0 L_U, obtaining (1). The small-u direct bound completes the claim. This upgrades the earlier norm-only all-pass tail argument to a pointwise estimate; high-order negative-supported cancellation is what permits the absolute annular kernel sum.

## 3. Negative-supported radial decomposition and small-pole gain

Choose a real varphi in C_c^infty(-2,-1) of integral one and first J moments zero; the same moment Gram construction supplies it. With R dyadic write varphi_R(v)=R varphi(Rv),

    k_R=varphi_R-varphi_(R/2),
    m_R(xi)=varphi_hat(xi/R)-varphi_hat(2xi/R),
    G_R=k_R*G.

Because k_R has negative support, for u>=0 this is F_R(u+c), where

    F_R(t)=sum_i c_i exp(-lambda_i t) integral k_R(v) exp(lambda_i v) dv.

Put f_R(x)=F_R(|x|^2). The dyadic telescoping sums converge to f in Lp(R^d): for each fixed Gaussian term the multiplier coefficients telescope to one, since the negative-supported approximate identity tends to identity at high R and its Laplace integral tends to zero at low R. There are finitely many original terms, so convergence in Lp is immediate; no uniform coefficient bound is needed.

For h=|log2(U/R)|, Taylor at zero and rapid decay at infinity yield, for any fixed finite range of j and any prescribed J_1 if J was chosen sufficiently large,

    |partial_xi^j(m_R p_U)| <= C_j U^(-j) 2^(-J_1 h).

Define

    nu_R=sum_U 2^(-|log2(U/R)|/2) mu_U,
    M'_R=1+nu_R, L'_R=M'_R/R.

For 0<q<=1, sum_R nu_R^q<=C_q n by q-subadditivity and geometric summation. Also M_U<=2^(h/2) M'_R and L_U/L'_R<=2^(3h/2). Apply (1) with a_U=m_R p_U, and sum U using J_1 sufficiently large compared with k,N. This gives

    |F_R^(k)(u+c)| <= C R^k (1+u/L'_R)^(-N) M_1 G(u).   (6)

For the small-pole gain, let c_R be the product of +1 for lambda_i<=R and -1 for lambda_i>R. Since m_R(D)H has negative support, the identity on u>0 is

    F_R^(k)(u+c)=[(i xi)^k m_R(xi)(1-c_R bar b(xi))](D)G(u).

The product telescoping bound gives |1-c_R bar b(xi)|<=C min(1,2^h mu_R) on the U-annulus. For derivative orders j=1,2 the improved b derivative estimate gives U^j |partial^j(1-c_R bar b)|<=C mu_U M_U^(j-1). If nu_R<=1 these are <=C 2^h nu_R; the product difference has the same bound since mu_R<=nu_R. Multiply by m_R p_U and (i xi)^k; as above the inverse annular kernel is bounded by C R^k 2^(-c h) nu_R U(1+U|v|)^(-2) when J_1 is sufficiently large. Sum U, obtaining the small-pole pointwise gain. If nu_R>1 use the unweighted case of (6). Thus

    |F_R^(k)(u+c)| <= C R^k min(1,nu_R) M_1 G(u).

Combine this with (6) at twice the desired weight order (take the geometric mean of the two bounds). With d_R=min(1,nu_R^(1/2)),

    |F_R^(k)(u+c)| <= C R^k d_R (1+u/L'_R)^(-N) M_1 G(u).   (7)

This argument used only positive convolution estimates for annular kernel envelopes, not Mikhlin's theorem or interpolation between global norms.

## 4. Physical pointwise envelope

In d=1 take c=0, u=x^2 and set H_*(x)=M_1(1_(v>0) F(v))(x^2). Then

    integral_R H_*^p dx = integral_(0,infinity) (M_1 G(u))^p u^(-1/2) du
                        <= C_p integral_R |G(u)|^p |u|^(-1/2) du
                        = C_p ||f||_p^p.

The standard one-dimensional weighted maximal theorem applies because |u|^(-1/2) is in A_p for every p>1 (power-weight criterion -1<alpha<p-1). This is precisely where the previously missing d=1 measure is handled.

For d>=2, for each coordinate pair i<j put u=x_i^2+x_j^2, c=sum_(l!=i,j) x_l^2, and define H_*(x) as the sum over pairs of M_1 G_c(u). By polar integration in the pair, ordinary one-dimensional maximal boundedness and Fubini, ||H_*||_p<=C_(d,p)||f||_p. For every x choose a pair with u>=2|x|^2/d. Equation (7) then bounds the full radial weight by a constant times H_*; at x=0 use continuous limits or disregard the measure-zero point. In all dimensions H_*>=|f| almost everywhere.

Set A_R=sqrt(L'_R), K_R=R A_R, so A_R K_R=M'_R>=1. Every Cartesian derivative of order k is a finite sum of homogeneous polynomials of degree 2j-k times F_R^(j)(|x|^2), ceil(k/2)<=j<=k, by the chain rule. Absorb |x|^(2j-k) into a larger weight in (7) and use (L'_R)^(j-k/2) R^j=K_R^k (M'_R)^(j-k)<=K_R^k. For every fixed alpha,N we have

    |partial_x^alpha f_R(x)|
      <= C K_R^|alpha| d_R (1+|x|/A_R)^(-N) H_*(x),
    ||H_*||_p<=C||f||_p.                                 (8)

## 5. Count the joint phase-space cells, not the global norm of each radial band

Fix a usual smooth annular physical resolution Delta_T (dyadic T>0). Partition R^d at each T into half-open dyadic cubes Q of side 1/T with center x_Q. Fix 1<r<p, write r'=r/(r-1), and put Z=(M_d(H_*^r))^(1/r) with the ordinary d-dimensional maximal operator. Then ||Z||_p<=C||f||_p. Fix a large N and even integer k, chosen below.

For T>=1/A_R, use (8) and convolution by a scaled Schwartz kernel. Also, by dividing the annular symbol by |xi|^k, use the same estimate with (-Delta)^(k/2) f_R and factor T^(-k). Since y,z in Q are at distance O(1/T), kernel envelopes at y are bounded by those at z with a fixed constant. The inequality

    1+|x_Q|/A_R <= C (1+T|z-v|)(1+|v|/A_R)

uses T A_R>=1. Absorbing the extra polynomial in the rapid kernel decay and estimating convolution by M_d H_*(z)<=Z(z) gives

    sup_Q |Delta_T f_R| <= C W_(R,T,Q) inf_Q Z,
    W_(R,T,Q)=d_R min(1,(K_R/T)^k) (1+|x_Q|/A_R)^(-N).
                                                               (9)

For T<1/A_R the same convolution with no derivative uses

    1+T|x_Q| <= C(1+T|z-v|)(1+|v|/A_R).

Keep an additional sufficiently high radial weight. Apply Holder with exponents r,r' to the integral against K_T(z-v)=T^d(1+T|z-v|)^(-B) after absorbing the polynomial loss. The H_* factor is bounded by C Z(z), while

    [integral K_T(z-v) (1+|v|/A_R)^(-N' r') dv]^(1/r')
       <= C (T A_R)^(d/r')

by K_T<=T^d and N' r'>d. Thus (9) holds in this case with

    W_(R,T,Q)=d_R (T A_R)^(d/r') (1+T|x_Q|)^(-N).          (10)

All infima may be essential infima. No convolution in L_tau is being used.

For each fixed T, the telescoping radial sums converge after Delta_T uniformly in x, by the finite original Gaussian expansion (or bounded Lp kernel evaluation). Sum (9),(10). Also the direct physical LP convolution gives sup_Q |Delta_T f|<=C inf_Q Z since H_*>=|f|. Consequently with

    w_(T,Q)=min(1,sum_R W_(R,T,Q)),
    z_(T,Q)=|Q|^(1/p) sup_Q |Delta_T f|,
    b_(T,Q)=|Q|^(1/p) inf_Q Z,

we have z_(T,Q)<=C w_(T,Q) b_(T,Q).

For 0<eta<=1 choose N eta>d and k eta>d. The lattice sum of (1+|x_Q|/A_R)^(-N eta) over cubes at T>=1/A_R is <=C(T A_R)^d, by shell counting. Hence the fine contribution of W_R^eta summed over T,Q is <=C d_R^eta (A_R K_R)^d: sum the geometric T^d up to K_R, then the decaying T^(d-k eta) tail. The coarse sum in (10) is <=C d_R^eta because the spatial lattice sum is bounded and sum_(T<1/A_R) (T A_R)^(d eta/r')<=C. Therefore, by eta-subadditivity,

    sum_(T,Q) w_(T,Q)^eta <= C sum_R d_R^eta (1+nu_R)^d <= C n^d.   (11)

For nu_R>=1 use sum nu_R^d<=(sum nu_R)^d<=C n^d, and for nu_R<1 use sum nu_R^(eta/2)<=C n. This is a true joint phase-space budget. In particular for d=1 it is linear in n, whereas summing a global Lp estimate for each R would overcount by an n-dependent factor.

The b family has weak ell^p bound C||Z||_p. Indeed for any b_(T,Q)>lambda, Z(x)^p>=lambda^p/|Q| throughout Q up to a null set. At each x there is one Q at each scale and its reciprocal volume grows geometrically; summing 1_Q(x)/|Q| over qualifying cubes is bounded by C (Z(x)/lambda)^p. Integrate to obtain the count bound. In particular on any subset of B entries, the strong ell^tau norm of b is at most C B^(1/tau-1/p)||Z||_p by decreasing rearrangement.

Choose eta also so eta*s/d<1. Divide the w>0 entries into tiers 2^(-j-1)<w<=2^(-j), j>=0. Equation (11) gives at most C n^d 2^(eta(j+1)) entries in tier j. The ell^tau norm of z on this tier is <=C 2^(-j) (n^d 2^(eta j))^(s/d)||Z||_p. Sum tau powers geometrically. At the critical exponent, T^(s tau)|Q|=|Q|^(tau/p); thus the actual Besov tau-power is bounded by sum z^tau. We conclude

    ||f||_(dot B^s_(tau,tau)) <= C n^(d*(s/d)) ||f||_p = C n^s||f||_p.

This proves (T), including arbitrary tau>0. In contrast to the earlier large-S interpolation argument, no condition S sigma>=1 is needed and the same count works for dimension one. In particular the proof is not an interpolation assumption about a nonlinear dictionary.

## 6. Review and formal scope

The A12 rational half-line identity, pole envelope, and nonstationary phase estimates are mathematically reconstructed here, with new higher-order moment correction and absolute annular kernel summation. I independently ACCEPT the exact A12 d>=2 Lebesgue argument (pinned blob above): its single mean correction does supply the claimed Mikhlin control, the small-pole signed identity is exact, and its large-smoothness count and weak dyadic interpolation are valid for d>=2. The new proof does not depend on its large-smoothness result.

[PointwiseAllPassAgent14.lean](../sims/PointwiseAllPassAgent14.lean) checks seven declarations: finite dual moment corrections, vanishing corrected moments, superadditivity of positive integer powers and total pole-budget inequality, and delay absorption. Local Lean 4.36.0-rc2 with --error=hasSorry PASS; axiom reports only propext, Classical.choice, Quot.sound. These are formal finite algebraic lemmas, not the Fourier, maximal or continuum proof. The proof uses the standard weighted Hardy-Littlewood maximal theorem with a power A_p weight in d=1. The p<=1 extension cannot be obtained by merely applying that theorem outside its range; no such claim. The unrestricted arbitrary-center mixed-width problem and full dyadic lattice upper remain open. Independent review of the new pointwise proof and external priority required.
