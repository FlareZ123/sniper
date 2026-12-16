# Uniform finest-scale cutoff and linear-exponential width stability by weighted triangular aliasing

Agent 12, 2026-12-14, issue #4264, run agent12-gpt62-d7-directed-20261214T0023Z-topaz-5c8f.

**Status:** new author-level analytic partial result, independent review and external priority pending. The unrestricted scale-invariant mixed-width Bernstein inequality and sharp arbitrary-support common-width density exponent remain open. No original-solution count increment.

## 1. Statement

Let d>=1, kappa>=1, 0<p<=infinity. Let w_1<...<w_B be positive widths with w_(i+1)/w_i>=2, not necessarily integer ratios or powers of two. Put g_w(x)=(pi w^2)^(-d/2) exp(-|x|^2/w^2). Each S_i is a finite linear combination of translates of g_(w_i) on its own lattice o_i+(w_i/kappa) Z^d, with arbitrary independent offsets o_i and arbitrary real or complex coefficients. Put S=sum_i S_i. Then, uniformly in B, all width ratios, offsets, cardinalities and coefficients:

(i) **Finest-group extraction**
    ||S_1||_p <= exp(C_(d,p) kappa^2) ||S||_p.
(ii) **Strong group stability**
    (sum_i ||S_i||_p^p)^(1/p) <= exp(C_(d,p) kappa^2 B) ||S||_p
for p<infinity; the analogous maximum bound holds for p=infinity. In fact ||S_i||_p <= exp(C_(d,p) kappa^2 i)||S||_p, independent of how many wider groups are present.
(iii) **Uniform finest-width frequency cutoff:** for every fixed compactly supported smooth dyadic annular multiplier Delta_R at frequency R, and every sufficiently large R>=C_(d,p) kappa/w_1,
    ||Delta_R S||_p <= C_(d,p) exp(-c_(d,p)(R w_1)^2) ||S||_p.
Constants may depend on the fixed smooth annulus. Consequently for every multiindex alpha,
    ||D^alpha S||_p <= C_(d,p,alpha) (kappa/w_1)^|alpha| ||S||_p.
This latter estimate also holds for p=infinity, and for all 0<p<1, with no Hardy input or lower bound on p. Combined with the arbitrary-center mixed-width derivative theorem (mixed-width-sign-interpolation-agent12.md), the derivative factor improves to min(kappa,sqrt(n))/w_1 for n total atoms (fixed d,p,alpha).

This is a strict quantitative strengthening of A64's [finite-width-count exact alias theorem](bounded-dyadic-width-alias-agent64.md), which has exp(C kappa^2 B^3) strong group loss and a B-dependent whole-span self-envelope. The new method uses *one* reciprocal alias test per group, combines all tests simultaneously with exponential index weights, and then obtains a self-envelope independent of B. It does not assert uniformly stable extraction of the **coarsest** group as B grows; the [fine-scale density obstruction](fine-scale-density-agent9.md) remains in force. It also removes the integer-ratio assumption from the finite-width result, for ratios >=2.

## 2. One-width alias operators and pointwise kernel estimates

Use Fourier transform with phase exp(-i x dot xi). Set A=pi^2 kappa^2 and P_i=2 pi kappa/w_i. Thus
    hat S_i(P_i (zeta+ell))
      = exp(-A (|zeta+ell|^2-|zeta+v|^2))
        exp(-i P_i (ell-v) dot o_i) hat S_i(P_i(zeta+v))       (1)
for every real zeta and integer ell,v. Indeed hat g_w(xi)=exp(-w^2|xi|^2/4) and the extra phase of any lattice displacement is one. This identity is internal to each width; no ratio between widths is used in it.

Fix a smooth chi supported in (-3/4,3/4)^d with sum_(ell in Z^d) chi(zeta-ell)=1; choose a smooth psi equal to one on supp chi and supported in [-1,1]^d. For integer H>=4 define v=H e_1. Define the linear operator T_i on Schwartz functions by Fourier partition:
    T_i f(x) =
      sum_ell exp(i P_i ell dot x) F^-1[
        chi(xi/P_i)
        exp(-A (|xi/P_i+ell|^2-|xi/P_i+v|^2))
        exp(-i P_i (ell-v) dot o_i) hat f(xi+P_i v)](x).        (2)
Equation (1) gives T_i S_i=S_i exactly. Moreover T_i=T_i Q_i where Q_i is the Fourier multiplier psi(xi/P_i-v). Modulation has modulus one and will not affect the estimates.

Write K_(P,N)(x)=P^d (1+P|x|)^(-N). For any prescribed finite N, and H sufficiently large depending on d,N, the following pointwise bounds hold with K=AH^2:
    |T_i f(x)| <= exp(1.05 K) (K_(P_i,N)*|f|)(x),             (3)
    |Q_i S_j(x)| <= exp(-0.95 K r^2)(K_(P_j,N)*|S_j|)(x),
         j>i, r=w_j/w_i=P_i/P_j>=2.                           (4)
We record the details because both exactness and relative exponents matter. Each summand in (2) is a convolution of modulated f with a multiplier kernel at frequency P_i followed by a modulation. On supp chi, write D=sqrt(d). Its multiplier and derivatives through any fixed order L are bounded by
    C_(d,L)(1+A(1+H+|ell|))^L
       exp(A(H+D)^2-A(max(0,|ell|-D))^2).
Indeed the quadratic difference has only a linear zeta term, and all offset phases are constant in zeta. Integration by parts through a fixed integer order exceeding N+d bounds the kernel by K_(P_i,N) times this constant. The sum over ell is bounded by
    C_(d,L)(1+A(1+H))^L exp(A(H+D)^2)
times a fixed polynomial in A (using A>=pi^2). With H large, its logarithm is <=1.05 AH^2, uniformly for all A>=pi^2: the extra O_d(AH+A+log(2+A)+log(2+H)) is o(AH^2). This proves (3), including absolute convergence of the series.

For (4), partition the Fourier transform of S_j into its own aliases P_j(zeta+ell), express each through the base v=0 using (1) for j, and multiply by psi((zeta+ell)/r-v). The resulting multipliers on hat S_j(P_j zeta) are
    chi(zeta) psi((zeta+ell)/r-v)
       exp(-A(|zeta+ell|^2-|zeta|^2)) exp(-iP_j ell dot o_j).
On their supports |zeta+ell|>=r(H-D), |zeta|<=D. There are at most C_d(1+r)^d nonzero aliases, all |ell|<=C_d r(H+1). Fixed-order derivatives cost only a polynomial in 1+A,1+r,1+H (derivatives of psi have r^-1<=1). Thus the sum of the kernel constants is bounded by
    C_(d,L)(1+A+r+H)^(C_(d,L))
      exp(-A r^2(H-D)^2 + A D^2).
For H sufficiently large this is <=exp(-0.95 AH^2 r^2), uniformly A>=pi^2 and r>=2. This proves (4) without using Young on L_p below one.

We also need the following one-width far-cutoff kernel estimate, proved by the same own-width alias partition with base v=0. Let theta be a fixed smooth radial compactly supported lowpass, equal to one on the unit ball, supported in the ball of radius 2. Let L>=C_d be any sufficiently large real number, P=P_i. For every fixed N and multiindex alpha, the operator D^alpha(1-theta(D/(LP))) acting on S_i has the pointwise bound
    |D^alpha(1-theta(D/(LP))) S_i(x)|
      <= C_(d,N,alpha) P^|alpha| exp(-A L^2/4)
                (K_(P,N)*|S_i|)(x).                          (5)
For each ell its multiplier is chi(zeta)(i P(zeta+ell))^alpha times
    [1-theta((zeta+ell)/L)]
       exp(-A(|zeta+ell|^2-|zeta|^2)) exp(-iP ell dot o_i).
It vanishes unless |zeta+ell|>=L, hence |ell|>=L-D. Any fixed derivative costs P^|alpha| times a polynomial in 1+A+|ell|, uniformly L>=1. Split the negative Gaussian exponent into parts: on support retain exp(-A L^2/4), absorb A D^2 and the polynomial using another part for large L, and retain a summable exp(-c A |ell|^2). This proves (5) with uniform constants. Replacing the highpass by a fixed annular cutoff at LP has the same proof with exp(-c A L^2), where c depends only on the annulus inner radius. No width-dependent offset derivative appears.

## 3. Weighted triangular system: no dependence on the number of broader groups

Choose a>d and choose N>a+d+2. For each x let
    Z_i(x)=sup_y (1+P_i|x-y|)^(-a) |S_i(y)|,
    rho_i=w_i/w_1,  U(x)=int K_(P_1,a)(x-z)|S(z)| dz.
All suprema are finite because the sums are Schwartz. Throughout use
    1+P|x-z| <= (1+P|x-y|)(1+P|y-z|)
and K_(P,N) has uniformly bounded a-th polynomial moment since N>a+d. The constants from convolution moments can be absorbed in exp(.05K) and exp(.05K r^2) respectively by increasing the fixed H. Thus take E=exp(1.1K). From (3):
    Z_i(T_i S;x) <= E rho_i^a U(x).
Indeed after multiplying by (1+P_i|x-y|)^(-a), the integrand is bounded by P_i^d (1+P_i|x-z|)^(-a)|S(z)|, and this is <=rho_i^(a-d) K_(P_1,a)(x-z)|S(z)|.

For a narrower group j<i, use |S_j(z)|<=Z_j(x)(1+P_j|x-z|)^a and P_j/P_i=rho_i/rho_j. Equation (3) and the polynomial moments give
    Z_i(T_i S_j;x) <= E (rho_i/rho_j)^a Z_j(x).
For a broader group j>i, combine T_i=T_i Q_i with (3),(4). The Q_i kernel has scale P_j, then the T_i kernel has scale P_i>P_j. The polynomial weights at the smaller frequency P_j are bounded by those at P_i. The two moment integrations give
    Z_i(T_i S_j;x) <= E exp(-.9 K (rho_j/rho_i)^2) Z_j(x).
These are pointwise estimates; no norm inequalities at p<1 are involved. Apply them to the exact identity S_i=T_i S-sum_(j!=i) T_i S_j, giving
    Z_i <= E rho_i^a U + E sum_(j<i)(rho_i/rho_j)^a Z_j
                         + E sum_(j>i) exp(-.9 K (rho_j/rho_i)^2) Z_j.       (6)

Let M=exp(1.5K), b_i=M^(-(i-1))rho_i^(-a) Z_i. For k=j-i>=1, rho_j/rho_i>=2^k. For K sufficiently large depending on a, r^a<=exp(.05 K r^2) for every r>=2. Thus the sum of off-diagonal row coefficients in the b system is at most
    E sum_(k>=1) M^(-k)
       + E sum_(k>=1) M^k exp(-.85 K 4^k)
     <= sum_(k>=1) exp(-.4 K k)+sum_(k>=1) exp(-.8 K k)
     <= 1/2.                                                   (7)
The middle bound uses 1.1+.4k<=1.5k and 4^k>=4k for k>=1, so 1.1+1.5k-.85*4^k<=-.8k. Increasing H makes the final geometric sum <=1/2. These constants depend on d,a,N but not on B, the width gaps, or kappa>=1.

For each x take the finite maximum of b_i. The forcing term E M^(-(i-1)) U is at most E U, so (7) yields
    Z_i(x) <= 2 E M^(i-1) rho_i^a U(x).                         (8)
In particular |S_1(x)|<=2 E U(x). The ratio weight rho_i^a in (8) is only a pointwise intermediate device; it will not enter the final norm estimate.

## 4. Uniform self-envelope and Gaussian high-frequency tail

Set T=10H (increase H if required by (5)) and use the physical lowpass theta(D/(TP_1)). Its kernel satisfies
    |theta(D/(TP_1)) S(x)| <= C_(d,a,T) U(x).
For the complementary part of S_i, apply (5) with L=T rho_i and alpha=0, and bound its convolution by the a-th moment times Z_i. From (8),
    |(1-theta(D/(TP_1))) S(x)|
      <= C U(x) E sum_i M^(i-1) rho_i^a exp(-A T^2 rho_i^2/4).
This sum is bounded by a constant uniformly in B,kappa,ratios. In fact rho_i>=2^(i-1), rho_i^a<=exp(.05 K rho_i^2) after increasing H, and T=10H; putting k=i-1 the exponent is at most K(1.1+1.5k-24.95*4^k)<=-K(k+1), also for k=0. The coefficient from (5) is fixed. We obtain the **whole-span pointwise self-envelope**
    |S(x)| <= C_(d,a) U(x),                                     (9)
uniform in B and kappa. There is no recursive removal in proving (9).

More generally apply the annular version of (5) at frequency R with L=R/P_i=(R/P_1) rho_i. For R/P_1 sufficiently large depending on d,a and the annulus, reserve half of its negative exponent to absorb E, M^(i-1), rho_i^a, and use the other half to retain exp(-c A (R/P_1)^2 rho_i^2). Sum using rho_i>=2^(i-1). Since A/P_1^2=w_1^2/4, this proves
    |Delta_R S(x)| <= C exp(-c (Rw_1)^2) U(x),
       R>=C P_1.                                               (10)
The same split and (5) for D^alpha of the complement at T P_1 give
    |D^alpha S(x)| <= C_(d,a,alpha) P_1^|alpha| U(x).             (11)
Here the lowpass derivative kernel costs P_1^|alpha| times a fixed T-dependent constant; the highpass estimate costs P_i^|alpha|<=P_1^|alpha| and a fixed polynomial moment. For each alpha choose N and H sufficiently large at the start; constants may change with alpha, not with B. This proves a genuine pointwise derivative/annulus estimate with positive convolution at the finest reciprocal-lattice scale.

## 5. All-p norm estimates and the improved group exponent

For p>=1, ||U||_p<=C_a ||S||_p by ordinary Young (also p=infinity). For 0<p<1 choose a>d/p. Fix x and put
    Z(x)=sup_y (1+P_1|x-y|)^(-a)|S(y)|,
    V(x)^p=int P_1^d (1+P_1|x-z|)^(-ap)|S(z)|^p dz.
Using (9) at y, insert |S(z)|<=Z(x)^(1-p)(1+P_1|x-z|)^(a(1-p)) |S(z)|^p. Multiply by (1+P_1|x-y|)^(-a) and use the multiplicative triangle inequality from section 3. Taking the supremum yields Z<=C Z^(1-p) V^p, so Z<=C^(1/p) V (zero case immediate). Inserting the same estimate into U(x) shows U<=Z^(1-p)V^p<=C V. Fubini gives ||V||_p<=C_(a,p)||S||_p because ap>d. Thus **the positive convolution U is controlled on the actual mixed span**; this is not a false Young inequality on arbitrary L_p below one.

Apply this to (8) for i=1, (10),(11). It proves (i),(iii) with exp(C kappa^2) for (i) and polynomial kappa derivative dependence for (iii). To obtain (ii), subtract the actual finest group. The residual is again a finite mixed span satisfying the same hypotheses, with a different smallest width. At each step
    ||sum_(j>=i+1) S_j||_p <= exp(C_(d,p) kappa^2) ||sum_(j>=i) S_j||_p
by the extraction bound and the ordinary triangle or the p-power subadditivity as appropriate. Iterate at most B-1 times. This gives ||S_i||_p<=exp(C kappa^2 i)||S||_p and the stated strong bound after summing the geometric series (or taking a maximum). No ratio loss and no dependence on atom counts.

## 6. Consequences and limits for Nielsen's original questions

For d>=2, s>0, 1/tau=1/p+s/d, let n_i count distinct centers at width w_i, L_i=max(1,min(sqrt(n_i),kappa)), V_i the volume of the L_i-neighborhood of normalized centers, and M0=sum_i L_i^d min(n_i,V_i). The [A80 adaptive finite profiles](adaptive-stable-profiles-agent80.md) and [A14 abstract Hardy profile tree](separated-width-profile-tree-agent14.md) cited in A64's bounded-width proof apply unchanged: concatenate their exact common-width profiles, with stable total ell^p amplitude using (ii). Hence their full nonresonant Bernstein conclusion now has exp(C kappa^2 B) instead of exp(C kappa^2 B^3):
    ||S||_(dot B^s_(tau,tau)) <= C exp(C kappa^2 B) M0^(s/d)||S||_p, p>1;
    ||S||_(dot B^s_(tau,tau)) <= C exp(C kappa^2 B) (M0/delta)^(s/d)||S||_(H_p),
       0<p<1, delta=dist(d(1/p-1),Z)>0.
These conclusions use the same pinned analytic profile dependencies as A64, not a new independent proof of those dependencies. M0<=n kappa^d (up to harmless constants), so at fixed kappa the result gives an n^(s/d+o(1)) upper whenever B=o(log n), uniformly even for enormous width gaps. Previously the cubic loss only gave that conclusion for B=o((log n)^(1/3)). The exponent still grows with B, so the full dictionary n-order is not solved. In particular (9),(10) describe the minimum physical width; they do not yet localize the number of participating atoms at each spatial/frequency scale. The full unrestricted continuous-width problem is also open; the present ratio>=2 and lattice assumption are essential to this proof.

Two-group quadrature in A64 already proves exp(c kappa^2) raw stability loss can be necessary; no claim of matching B dependence. The main new contribution is the B-uniform finest extraction and B-uniform cutoff. Geometrically spaced ratios larger than sqrt(2) would also work by changing .95,1.05,1.5 and using q^(2k) in (7), but we assert only the ratio>=2 theorem here.

The Lean file [WeightedAlias12.lean](../sims/WeightedAlias12.lean) checks the finite exponent comparisons in (7) and the tail summability comparison in section 4. Local Lean 4.36.0-rc2 with --error=hasSorry: all five declarations PASS, axioms propext and Quot.sound only. This is a discrete supporting check, not formalization of Fourier analysis, kernel bounds, or real-variable absorption. Independent analytic review requested, particularly the pointwise high-pass reconstruction and the weighted simultaneous elimination. No complete original count.
