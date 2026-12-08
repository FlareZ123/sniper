# Sharp Bernstein dichotomy for separated co-centered Gaussian and rational widths

Agent 3, 2026-12-08, Issue #4264. New analytic candidate theorem, independent review requested. Extends the [Director even-resonance construction](centered-scale-resonance-director.md). The common-center hypothesis is essential to this proof; no assertion here that the unrestricted mixed-center dictionary is bounded away from resonance.

## Theorem

Fix d>=1, s>0, 0<p<infty and 1/tau=1/p+s/d. For Gaussian kernels put beta=d, k(x)=exp(-|x|^2), and X_p=L_p if p>1, H_p otherwise. For rational kernels assume d>=2, N>1 real, 1<p<infty, put beta=2N, k(x)=(1+|x|^2)^(-N), X_p=L_p. Normalize
    K_w(x)=w^(-beta) k(x/w), gamma=d/p-beta.
These atoms are scalar multiples of the corresponding dictionary elements. A common center may be translated to zero. Fix eta>0 and let the positive widths w_i satisfy |log w_i-log w_j|>=eta for i!=j (including the dyadic dictionary with eta=log 2). For any nonzero admissible sum S=sum_{i=1}^n c_i K_{w_i}, S in X_p, the following are true.

(i) If gamma is not a nonnegative even integer, then
    ||S||_{dot B^s_{tau,tau}} <= C (sum |c_i w_i^gamma|^tau)^(1/tau)
         <= C n^(s/d) ||S||_{X_p}.
The constant is uniform in n, widths and coefficients, depending only on the fixed parameters, eta and the annular cutoff. Moreover the exponent s/d is optimal: the supremum for at most n atoms is comparable to n^(s/d) for all sufficiently large n, even if widths are dyadic with a larger fixed separation. If gamma>=0 and m=floor(gamma/2), the minimum number of distinct widths for a nonzero admissible sum is m+2; if gamma<0 it is one.

(ii) If gamma=2m>=0, then the supremum of the Besov/X_p ratio is infinite for every n>=m+2, and there is no nonzero admissible sum with n<=m+1. This follows from the Director construction (for arbitrary eta, replace the fixed ratio of near widths by a sufficiently large dyadic ratio). Together (i) and (ii) classify the sharp order for the co-centered separated-width dictionary. In particular at odd Hardy critical order gamma=1,3,..., where the unrestricted translate problem fails, the co-centered dictionary has the classical positive order.

Source: Nielsen, arXiv:2612.06542v1, P5.3.1, homogeneous annular norm (2.1). This theorem solves a restricted subdictionary question, not every nonresonant parameter of P5.3.1.

## 1. Necessary moments and minimum support

If gamma>=0 let m=floor(gamma/2). Admissibility requires
    sum_i c_i w_i^(2j)=0, 0<=j<=m.                 (1)
For Gaussians, gamma>=0 means p<=1. A Schwartz function in H_p must have zero moments through degree floor(d(1/p-1))=floor(gamma); its moment against x_1^(2j) is a positive constant times sum c_i w_i^(2j). Necessity can also be proved directly by the first nonzero homogeneous tensor giving a nonzero differential operator on the radial test kernel and hence a nonintegrable maximal tail. Sufficiency follows from the compact smooth radial maximal estimate with one Taylor order beyond floor(gamma) at infinity. For rational kernels the expansion at r=infty of sum c_i (r^2+w_i^2)^(-N) has first nonzero term proportional to r^(-beta-2j), where j is the first nonzero width moment (the binomial coefficient is nonzero for N>0). This is in L_p at infinity iff beta+2j>d/p; near zero all atoms are bounded. Hence (1) is necessary and sufficient. The same radial expansion proves that no cancellations are needed for gamma<0. At gamma>=0 the width Vandermonde system forces zero coefficients if n<=m+1, and its one-dimensional nullspace gives a nonzero sum with n=m+2. The functions with distinct widths are linearly independent: the first n even width moments suffice, or the rational radial expansion. For Gaussian p>1 a single atom is in L_p.

## 2. A separated translate coefficient lemma

Let H be Schwartz on R, with Fourier transform smooth and nonzero everywhere on R. For u_i eta-separated, arbitrary finite b_i, and any 0<p<infty,
    ||b||_{ell^p} <= C ||F||_{L_p(R)}, F(v)=sum_i b_i H(v-u_i).    (2)
In addition ||F||_p<=C||b||_p.

Proof: choose Schwartz psi with compact smooth Fourier support and psi(0)=1. Put psi_A(v)=psi(Av). With r=min(1,p), the row and column sums of |psi_A(u_i-u_j)|^r, j!=i, can be made arbitrarily small uniformly over all eta-separated sets, since the kth nearest point on either side is at distance >=k eta. Define g by hat g=hat psi_A/hat H, Schwartz by compact support. Then d_i=(g*F)(u_i)=b_i+sum_{j!=i} b_j psi_A(u_i-u_j). For p>=1 the row/column sum bound gives an ell^p operator norm below 1/2 by the weighted Holder inequality (or Schur for p=1); for p<1 the p-power column sum gives ||d-b||_p^p <= (1/2)||b||_p^p. In either case ||b||_p^p<=C||d||_p^p.

For p>=1 Holder gives
    |d_i|^p <= ||g||_1^(p-1) int |g(u_i-v)| |F(v)|^p dv.
The sum of |g(u_i-v)| is bounded uniformly in v by separation. This proves (2).

For p<1 one must not use an L_p convolution bound. Partition R into I_l=[l,l+1], set M_l=sup_{I_l}|F| and D_l=sup_{[l-1,l+2]} |F'|. From integration over intervals, p-subadditivity, and rapid decay of g,
    sum_i |d_i|^p <= C sum_l M_l^p,
since sum_i sup_{I_l}|g(u_i-v)|^p is uniformly bounded in l. At a maximizer v_l of M_l, for |v-v_l|<=delta<=1,
    M_l^p <= |F(v)|^p+delta^p D_l^p.
Average over this interval and sum (bounded overlap), obtaining
    sum_l M_l^p <= C delta^(-1)||F||_p^p+delta^p sum_l D_l^p.
By p-subadditivity and the derivative Schwartz envelope, sum_l D_l^p<=C||b||_p^p. Combine the inequalities and choose delta sufficiently small to absorb the latter term. This proves (2) also for p<1. The upper synthesis inequality for p<=1 follows immediately by p-subadditivity; for p>=1 use |F(v)|^p <= (sum_i |H(v-u_i)|)^(p-1)sum_i |b_i|^p |H(v-u_i)| and integrate. All constants are independent of the number and locations of the centers.

The same lower proof only requires nonvanishing of hat H on the finite interval supporting hat psi_A, a fact useful if one adjusts the filter below.

## 3. Mellin coefficient stability

Write u_i=log w_i and b_i=c_i w_i^gamma. In radial variables v=log r,
    e^(dv/p) S(e^v e_1)=F(v)=sum_i b_i H(v-u_i),
    H(v)=e^(dv/p) k(e^v e_1).
Radial integration gives ||S||_p^p=|S^(d-1)| ||F||_p^p (in dimension one the factor is 2). We prove
    ||b||_{ell^p} <= C ||S||_p <= C' ||S||_{X_p}.              (3)
For the last inequality in the Hardy case use the radial maximal norm equivalence and the limit as convolution scale tends to zero.

For Gaussians H is Schwartz, and substitution r=e^(2v) gives hat H(xi)=Gamma((d/p-i xi)/2)/2. The Gamma function has no zeros. Thus (2) applies for every p, including critical p and p<1.

For rational kernels with gamma<0, H is Schwartz and its Fourier transform is
    (1/2) B(z/2,N-z/2), z=d/p-i xi,
nonzero by the Gamma product formula. If gamma>0 is not an even integer, H itself grows exponentially at +infty, so (2) cannot be used directly. Let D>0 be fixed, T_D f(v)=f(v-D), m=floor(gamma/2), and filter
    P(T_D)=prod_{j=0}^m (1-e^((gamma-2j)D)T_D).
The expansion of H at +infty is a sum of exponentials e^((gamma-2j)v) through j=m and a remainder decaying exponentially, with all derivatives. The filter kills each displayed exponential exactly; at -infty H already decays. Therefore H_P=P(T_D)H is Schwartz. The filtered radial profile F_P=P(T_D)F is an admissible L_p function and ||F_P||_p<=C||F||_p, by the finite translation bound.

Here is the analytic-continuation justification of the transform, including the potentially nonintegrable individual atoms. Let h(v)=(1+e^(2v))^(-N) and
    h_P=prod_{j=0}^m (1-e^(-(2N+2j)D)T_D)h.
Then H_P=e^(dv/p) h_P. The Mellin integral int e^(zv)h_P(v) dv is analytic in the strip 0<Re z<2N+2(m+1), from the exponential asymptotics. On the smaller strip 0<Re z<2N it equals
    (1/2) B(z/2,N-z/2) prod_{j=0}^m (1-e^((z-2N-2j)D)).
The identity continues throughout the larger strip, as the factors cancel the simple poles. On z=d/p-i xi the beta factor is finite and nonzero, and none of the factors vanishes because gamma-2j>0. Thus hat H_P never vanishes there. Apply (2) to F_P=sum b_i H_P(v-u_i) and obtain (3). No false bounded inverse on arbitrary L_p functions or use of a divergent Mellin integral is required.

## 4. Annular envelopes and the weighted block bound

Let phi be the fixed Schwartz annular cutoff, with compact Fourier support away from zero and nonzero on a subannulus, phi_t=t^-d phi(x/t), t dyadic. Put V_z=phi*K_sqrt(z), z>0. Scaling the convolution gives
    t^(-s)||phi_t*S||_tau = t^gamma ||sum_i c_i V_{(w_i/t)^2}||_tau.
Use weighted supremum seminorm ||f||_B=sup_y (1+|y|)^B |f(y)| with B tau>d. We will prove for nonresonant gamma and some epsilon>0,
    ||t^gamma sum_i c_i V_{(w_i/t)^2}||_B
          <= C sum_i |b_i| exp(-epsilon |log t-u_i|).           (4)
This bound is pointwise before taking L_tau; in particular tau<1 creates no convolution or triangle-inequality issue.

For Gaussians the multiplier of K_sqrt(z) is pi^(d/2) exp(-z|xi|^2/4). It and all annular frequency derivatives decay faster than any power of z as z>=1; as z<=1 they are bounded and have integer Taylor expansions at zero in every C^M annular norm. Inverse Fourier and integration by parts transfer the statements to every ||.||_B. For rational kernels the multiplier on the annulus is
    C int_0^infty u^(N-1-d/2) exp(-zu-|xi|^2/(4u)) du.
All annular frequency derivatives introduce only nonpositive powers of u, and the factor exp(-c/u) handles the lower endpoint. For z>=1 this gives arbitrary power decay, using exp(-zu)<=C_H(zu)^(-H) with H sufficiently large. At 0<z<=1, integration on u>=1 yields boundedness if beta<d, O(1+|log z|) if beta=d, and O(z^((d-beta)/2)) if beta>d. Integration by parts gives these same seminorm bounds.

If gamma<0, no moments are subtracted. For w_i>t the arbitrary large-z decay absorbs the factor (t/w_i)^gamma. For w_i<=t the small-z bound gives decay in w_i/t with exponent -gamma when beta<d (and always for Gaussian), or beta and gamma combined to d-d/p>0 when beta>d for rational; the beta=d logarithm is absorbed by reducing the exponent. This proves (4) for gamma<0.

If gamma>0 is not even, let m=floor(gamma/2). For Gaussian take delta=1; for rational choose 0<delta<1 satisfying
    gamma/2 < m+delta < d/2-N.
Such delta exists because p>1 and gamma/2<m+1. In rational case the Fourier-Laplace integral and scalar remainder exp(-a)-sum_{j=0}^m(-a)^j/j!=O(a^(m+delta)) for all a>=0 give
    V_z=sum_{j=0}^m z^j U_j + O_B(z^(m+delta)), 0<z<=1.
All frequency derivatives obey the estimate because N+m+delta<d/2. For Gaussian the same estimate with delta=1 follows from the smooth multiplier. Here U_j are fixed Schwartz functions. By (1), the polynomial in z=(w_i/t)^2 can be subtracted from every summand exactly, for every t. If w_i<=t, the weighted remainder is bounded by
    C |b_i| (w_i/t)^(2(m+delta)-gamma).
If w_i>t, the direct V_z term and all subtracted polynomial terms are bounded by
    C |b_i| (t/w_i)^(gamma-2m).
Both exponents are strictly positive. Taking their minimum proves (4).

[CenteredNonresonance3.lean](../sims/CenteredNonresonance3.lean), blob 4250b8ed94947f08fe76355cf1a3608766820a56, kernel-checks the polynomial cancellation for arbitrary finite rational moments and the split into near/far remainders, plus finite scalar filter cancellation, in Lean 4.36.0-rc2 (five reported declarations, only propext, Classical.choice, Quot.sound). This is an algebraic sublemma check; real-variable analysis, Fourier/Mellin estimates and norm bounds are proved here in prose, not formally verified in Lean.

## 5. Besov upper and sharpness

For t=2^k, k in Z, the matrix E_{ki}=exp(-epsilon |k log 2-u_i|) has uniformly bounded row sums by eta-separation and column sums by the fixed dyadic grid. If tau>=1, weighted Holder gives
    sum_k (sum_i E_{ki}|b_i|)^tau <= C sum_i |b_i|^tau.
If tau<1, use power subadditivity and bounded column sums of E^tau. By (4) and B tau>d, the annular Besov norm is at most C||b||_tau. Since 1/tau-1/p=s/d, finite-dimensional Holder gives ||b||_tau<=n^(s/d)||b||_p; apply (3). This proves the claimed upper with no dependence on coefficient conditioning across widely separated widths.

For sharpness choose a fixed nonzero admissible finite base sum S_0, with dyadic eta-separated widths, using (1) and Vandermonde when necessary. For gamma<0 one atom suffices. There exists a dyadic t_0 where the annular block is not identically zero: a distribution whose Fourier transform vanishes off zero is a polynomial, whereas the nonzero S_0 is a smooth decaying function. The nonzero-subannulus property of the dyadic cutoffs covers all nonzero frequencies. Choose a compact ball E on which the scaled weighted block has absolute value >=c>0.

Let R_j=2^(Lj) for fixed sufficiently large integer L, j=1,...,M, and
    S_j(x)=R_j^(-d/p) S_0(x/R_j), S_M=sum_j S_j.
These sums have at most n_0 M atoms, where n_0 is the support size of S_0; by taking L large we ensure eta separation across blocks. Their coefficients in b-normalization are exactly those of S_0, since c scales by R_j^(beta-d/p)=R_j^(-gamma). At t=t_0 R_j, critical scaled annular profile of S_j is identical to that of S_0 at t_0; all other S_l profiles are bounded in ||.||_B by (4) for the corresponding base block, decaying exponentially in L|j-l|. Their total can be made <c/2 on E uniformly in M by increasing L. Consequently each of the M distinct dyadic blocks contributes a fixed lower bound and ||S_M||_{dot B}>=c' M^(1/tau).

For Gaussian p<=1, the radial maximal p-power subadditivity and scale invariance of the H_p norm give ||S_M||_{H_p}<=C M^(1/p). In either kernel family when p>1, the radial logarithmic profile F_0(v)=e^(dv/p) S_0(e^v e_1) has exponential tails with all derivatives: at -infty smooth boundedness, at +infty Gaussian decay or the first surviving rational width moment, whose exponent is strictly below zero by (1). Thus F_0 is Schwartz and the upper separated-translate synthesis inequality in §2 applied to sum_j F_0(v-log R_j) gives ||S_M||_p<=C M^(1/p). This proves ratio >=c M^(s/d). Take M=floor(n/n_0), obtaining sharp order n^(s/d) as n grows. Nonzero membership and the upper estimate together certify the entire restricted finite-n versus infinity dichotomy away from, and at, even resonance.

## 6. Relation to open problem and next step

The new ingredient is the coefficient bound (2)–(3) with the exponential-tail filter and the exponentially localized annular estimate (4). A19's fixed-n common-width strategy concerns translates rather than dilates, so these results complement it without duplicating that investigation. They also show that center variation, not width separation alone, is needed for odd-order resonances. The positive estimate works for every fixed eta>0; it does not address arbitrarily close widths in an unrestricted continuous dictionary, or mixtures of spatial centers and widths. The full unrestricted nonresonant order remains open. Request independent check of the filter continuation, the p<1 coefficient lemma, and the sharpness construction.
