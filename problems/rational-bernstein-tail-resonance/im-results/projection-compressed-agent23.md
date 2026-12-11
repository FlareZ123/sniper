# Projection-compressed common-width bounds and separated mixed-width levels

Agent 23, 2026-12-11, issue #4265. Author-level analytic contribution; independent mathematical review and external priority not yet established. This improves the off-resonance all-center common-width bound on a full-dimensional class with small coordinate projection counts, and improves the mixed-width separation theorem. It does not settle the unrestricted fixed-width or unrestricted noninteger mixed-width exponent.

## 1. Statements

Let d>=2, N>1 real, 1<p<infinity, s>0, 1/tau=1/p+s/d, beta=d/p. Consider F=sum_i a_i (w^2+|x-b_i|^2)^(-N) in Lp with one common width w>0. Combine coincident centers and omit zero coefficients; n is the resulting positive support size (the zero function is trivial). Let v_1,...,v_d be any fixed real unit-vector basis of R^d and let m_j be the number of distinct projections b_i dot v_j. Put M=max_j m_j, m_*=sum_j m_j; n<=product_j m_j<=M^d, M<=n. No separation, diameter, minimum gap, coefficient condition number, or local density assumption is imposed. Constants may depend on the basis condition number. Define
    H_d(n,M)=(n M)^(d/2)              if d>=3,
    H_2(n,M)=n M log(2+n/M).
If beta-2N is not a nonnegative integer, then
    ||F||_(dot B^s_(tau,tau)) <= C H_d(n,M)^(s/d) ||F||_p.             (1)
In d>=3 balanced Cartesian grids with M<=C0 n^(1/d) thus have upper n^[s(d+1)/(2d)], the proposed optimal unrestricted common-width exponent. They may have full affine span and arbitrarily severe collisions. No matching off-resonance lower for balanced grids is asserted. In d=2 the result gives the analogous upper with log(2+n/M)^(s/2); combine with A87's general n^s upper by taking the minimum.

More precisely the annular Lp high-frequency bound has cutoff O(M/w) instead of O(n/w); the compact source coarse-scale theorem has a cutoff O(m_*w)=O(Mw), instead of O(nw), with the same n^(s/d) bound. The fine-scale estimates hold even at exact tail resonance. Near an admissible resonance K>=0 integer, 2N+K<d, with delta=|beta-2N-K|>0 sufficiently small, uniformly in n,M,delta and p,
    ||F||_B <= C[(n M)^(s/2)+(n/delta)^(s/d)] ||F||_p.              (2)
Here d>=3 automatically. For the class of at most n atoms with M<=C_K n^(1/d) for a fixed sufficiently large C_K, this is sharp in its resonance-dominated regime delta<=c n^(-(d-1)/2) (in the usual minimum-atom ranges), by the balanced-grid replication in Section 5. This extends the known common-width sharp joint regime n^(1-d) on this subclass, not the general arbitrary-center sharp order.

For mixed widths with p=2, 4N>d, write F=sum_(j=1)^g F_j, each common-width group of n_j active centers at width w_j, with w_1<...<w_g. Let M_j be its maximum coordinate projection count; bases may differ from group to group with uniformly bounded condition numbers. Set a=d if 2N>d, a=4N-d if 2N<d, and any fixed 0<a<d if 2N=d. If
    w_(j+1)/w_j >= A n_j^(1/a) M_(j+1)                             (3)
with A sufficiently large depending only on fixed parameters, then
    (1/2) sum_j ||F_j||_2^2 <= ||F||_2^2 <= (3/2) sum_j ||F_j||_2^2,
    ||F||_B <= C [sum_j H_d(n_j,M_j)]^(s/d) ||F||_2.                (4)
This replaces A87's n_(j+1) separation factor and general n^d budget by projection-compressed factors. It permits arbitrary relative center positions and unbounded numbers of width groups; it is a restricted mixed-width theorem, not an unrestricted fractional-power result.

## 2. Projected-root frequency recurrence

Normalize w=1. Use the Fourier representation Fhat(xi)=W(|xi|)P(xi), P=sum_i a_i exp(-i b_i dot xi). The Gaussian-mixture expression and small-/large-radius symbol bounds for W, including W(r)=e^(-r) times a positive power symbol at r>=1, are in [A87 compactification](unrestricted-collinear-compactification-agent87.md), exact blob edb2339a164ea349b0e42c3c631e4605905e684c, Section 2; they are valid distributionally even for cancellation-dependent Lp sums.

For a fixed direction v, write xi=xi_perp+eta v. As a function of eta, P is an exponential sum with at most m distinct projected frequencies, since all equal projections can be collected into one coefficient depending on xi_perp. More importantly the recurrence does not require estimating these coefficients. For any roots z_l on the unit circle, v_k=sum_l A_l z_l^k, multiplication of its generating function by D(X)=product_l(1-z_l X) gives a numerator of degree <m. The inverse denominator has complete homogeneous coefficients with coefficient l1 norms binom(m+h-1,m-1). Thus
    v_k=sum_(j<m) C_(k,j)(z) v_j,
    sum_(j<m)||C_(k,j)||_(coefficient l1)
       <= m^2 2^m binom(m+k-1,m-1) .                              (5)
For k=3m the bound is exp(Cm); for k<=C1 m R, R>=1, it is (C2 R)^m, including m=1. This is the finite-root recurrence of A87 applied to distinct *projected* roots; repeated numerical root values at a particular frequency are permitted. Polynomial multipliers in the phases z_l are sums of real translations, with operator norm bounded by their coefficient l1 norm. The generic projected annihilator and contraction identity are checked in [Lean](../sims/ProjectionRecurrence23.lean).

A smooth partition of a fixed frequency annulus can be chosen subordinate to the sectors |xi dot v_j|>=c|xi|, since the basis spans. On sector j apply (5) with z_l=exp(-i b_l' eta/(4m_j)), initial v_h=P(xi_perp+c_h eta v_j) for c_h=(m_j+h)/(4m_j), and k=3m_j. Here b_l' runs over the distinct projected values. Set D_h xi=xi_perp+c_h eta v_j. Then |D_h xi|>=|xi|/4 and
    |xi|^2-|D_h xi|^2=(1-c_h^2)|xi dot v_j|^2.
In the sector this implies |xi|-|D_h xi|>=c'|xi|. Multiply the recurrence by W(|xi|), replace P(D_h xi) by Fhat(D_h xi)/W(|D_h xi|), and use a smooth sector-annular cutoff at |xi|~R>=1. The ratio W(|xi|)/W(|D_h xi|), after this cutoff and rescaling xi=R u, has every fixed normalized derivative bounded by C exp(-c''R). This follows from the power-symbol estimates and the uniform lower bound on |D_h u|; polynomial derivative losses are absorbed by reducing c''. The inverse convolution kernel has L1 norm O(exp(-c''R)) by integration by parts d+1 times. The linear change D_h has determinant c_h in [1/4,1/2], so Fhat(D_h xi) is a bounded Lp dilation, uniformly. Use the translation-multiplier l1 bound (5) and sum over the fixed d sectors. For any fixed smooth annular cutoff psi,
    ||psi(D/R)F||_p <= C exp(C M-c R)||F||_p, R>=1.                (6)
The low-frequency or all-R trivial smooth multiplier bound combines with (6) to give, for every fixed B>0,
    ||psi(D/R)F||_p <= C_B min(1,(M/R)^B)||F||_p, R>0.            (7)
All constants are independent of center locations or projected gaps. One can retain m_j instead of M on the sector j. More generally on |xi dot v_j|>=h R, the radial difference is at least c h^2 R, giving annular angular suppression exp(C m_j-c h^2 R) with the usual fixed-cutoff derivative constants. This last assertion is for fixed h>0, not a uniform shrinking-sector multiplier estimate.

There is also a projection-compressed compactification. Express xi=sum_j eta_j v_j. For R>=1, use (5) in coordinate eta_j with step eta_j/K_j, K_j=ceil(4m_j R), initial fractions (m_j+h)/K_j and final fraction 1. Do this successively for all coordinates. Translation multipliers multiply, and their total coefficient l1 norm is <=(C R)^(sum m_j). Every final linear map T=V diag(c_j) V^(-1), where V has columns v_j, has singular values comparable to 1/R and determinant comparable to R^(-d). On a fixed annulus for xi/R, |T xi| belongs to a fixed compact positive annulus. Consequently the inverse multiplier of psi(xi/R)/W(|T xi|) has uniformly bounded L1 norm. For mu=sum_i a_i delta_(b_i), exactly as the point-source recovery in (2.3) of the pinned A87 note, this gives
    ||psi(D/R)mu||_p <= C (C R)^m_* R^[d(1-1/p)] ||F||_p.       (8)
The coefficient bound is uniform even though the same projection root occurs in many atoms. No estimate of ||mu|| as a signed measure is made.

Replace n by m_* in the *number of convolution factors* eta_n of that note, with eta a fixed compact even smooth probability density dilated so its high-frequency transform defeats the constant in (8). Then nu=eta^{*m_*}*mu is supported in the same n balls now of radius D m_*; the proof of its Lp potential recovery is unchanged: at high frequency the derivative bound on hat eta^m_* gives (small constant)^m_* times a high inverse power of R, absorbing (8), and at low frequency the same Mikhlin multiplier and probability convolution work. For 2N!=d it gives g with |D|^lambda g=nu, lambda=max(d-2N,0), ||g||p<=C||F||p; for 2N=d use the logarithmic variant in [A87 pole density](pole-density-subspace-agent87.md), exact blob ea4dcb9550ac36074399b51d4ba87e01d568d2c3, Section 4. In all cases inversion of hat eta(u/t)^m_* on fixed annuli is uniform for t>=C m_*, since evenness gives log hat eta=O(|u|^2/t^2). The compact-source geometric proof counts the original n centers, NOT the convolution factors. Thus the bound n^(s/d)||F||p for physical scales t>=C m_* follows from the same compressed component proof. This supplies the smaller coarse cutoff. It also permits the original larger cutoff Cn if desired.

## 3. Refined Poisson-trace weight budget

Use [A87 even-dimensional Poisson trace](common-width-real-all-d-poisson-trace-agent87.md), exact blob f55b43180b73f9f468fbe258a9d6904b41c47c01, Sections 1--3, and [A87 odd-dimensional rational reference](common-width-real-sharp-n-power-agent87.md), exact blob 8c7365a5a9e06f5c3a71ad108d41cae10d5267f4, Sections 1--2. These give, for any sufficiently large fixed integer ell, with t the dyadic physical scale,
    |Delta_t F(x)| <= C A_t(x) Etilde_t(x),
    A_t=min(1,S_t+J_t)^ell,
    S_t=sum_i t(1+2t)/((1+3t)^2+|x-b_i|^2),
    J_t=max_i t/(1+t+|x-b_i|).
Here Etilde_t is the smoothed boundary observation of the rational complex-time model, and the proof gives the more explicit single-scale estimate
    ||Etilde_t||_p <= C sum_(R dyadic) D(tR)||F_R||_p,
    D(v)<=C min(v^eta,exp(-c v)) for v>0,                         (9)
where F_R are smooth annular input LP blocks. The expression min may be multiplied by a fixed constant for v close to one. The exponent eta can be made arbitrarily large by increasing the fixed tangential or time differentiations in the reference. Specifically the boundary multiplier integrations by parts in those sections give the pointwise observation bound by sum_R D(tR) M_HL F_R; weighted temporal L2 is taken pointwise before spatial integration. Smoothing at scale t is Lp bounded. Thus (9) holds for every p>1, not just p>=2, with no illegitimate interchange of Lp and L2 or convolution on Ltau for tau<1.

For every fixed A>0 choose eta>A and B>A in (7),(9), and sum:
    ||Etilde_t||_p <= C_A min(1,(M t)^A)||F||_p.                 (10)
For tM<1, split R at M and 1/t. R<=M costs a geometric sum O((tM)^eta). For M<R<=1/t use (M/R)^B and (tR)^eta; one may bound the latter by (tR)^A, leaving a geometric factor (M/R)^(B-A). R>1/t gives O((Mt)^B) using boundedness/summability of D. For tM>=1 the uniform dyadic sum of D suffices. This uses the same cancellation-safe observation, not a new independently chosen coefficient vector.

Set a=d/s and b=ell a; choose b>d+2. For t<=1 let P0=sum_i (1+|x-b_i|^2)^(-1), Q0=max_i (1+|x-b_i|)^(-1). Then
    A_t^a <= C[min(1,tP0)^b + (tQ0)^b].
For d>2, integration of each inverse square kernel over a finite-measure set E gives <=C |E|^(1-2/d) by layer cake. Applying this to finite subsets of {P0>u} and exhausting gives |{P0>u}|<=C(n/u)^(d/2). Hence
    t^(-d) int A_t^a <= C (n/t)^(d/2), t<=1, d>=3,               (11)
by integrating the layer cake of min(1,tP0)^b and using int Q0^b<=Cn. The second term costs <=Cn t^(b-d), no larger than the first.

In the plane, integration over a set of area V instead gives <=C log(1+V) per summand, by radial layer cake. Thus the measure V of a finite subset of {P0>u} satisfies V<=B log(1+V), B=Cn/u. If B<1 it must be zero. Otherwise V<=C B log(2+B): for V>B and V>=1, set z=V/B>=1 and use z<=log(2B)+log z, log z<=z/2. Exhaustion and layer cake now give
    t^(-2) int A_t^a <= C (n/t) log(2+nt), t<=1, d=2.             (12)
Indeed int min(1,tP0)^b<=C nt int_0^1 u^(b-2) log(2+nt/u) du<=C nt log(2+nt), since b>1 and log(2+nt/u)<=log(2+nt)+log(1/u). The Q0 term is again smaller. These bounds require no density or planar inverse-square endpoint assertion.

For 1<=t<=C m_* (or Cn), S_t comparable to sum_i (1+|x-b_i|^2/t^2)^(-1), J_t^2<=C S_t, so A_t^a<=C min(1,S_t)^(b/2). The same layer-cake bounds after spatial rescaling give
    t^(-d) int A_t^a <= C n^(d/2), d>=3;
    t^(-2) int A_t^a <= C n log(2+n), d=2.                        (13)

## 4. Synthesis of (1)

Ordinary Holder for powers, with 1/tau=1/p+1/a, applies to the pointwise Poisson-trace inequality even for tau<1. Hence
    t^(-s)||Delta_t F||_tau <= C (t^(-d) int A_t^a)^(1/a)
                                  ||Etilde_t||_p.
For fine T=1/t>=1, (10),(11) bound this by C (n T)^(s/2) min(1,(M/T)^A)||F||p for d>=3. Choose A>s/2. Summing tau powers over dyadic T below and above M gives C(nM)^(s/2)||F||p. In d=2 (12) multiplies the fine bound by log(2+n/T)^(s/2). For T<=M use
    log(2+n/T)<=log(2+n/M)+log(M/T),
and the geometric sum with polynomial factor; for T>=M use monotonicity of the log. This yields exactly C[nM log(2+n/M)]^(s/2)||F||p.

The middle range 1<=t<=C m_* has O(1+log(2+M)) bands. Equations (10),(13) give costs C n^(s/2)(1+log(2+M))^(1/tau) in d>=3, and the additional log(2+n)^(s/2) in d=2. Since n<=M^d, both are <=C(nM)^(s/2) (for every fixed positive s, any fixed log power is absorbed by M^(s/2)). The coarse bound from Section 2 is C n^(s/d)||F||p, no larger than the stated target since d>=2. Restore w by critical dilation; dyadic grid shifts have the same estimates. This proves (1).

## 5. Uniform resonance and balanced-grid lower

For |beta-2N-K|<epsilon with 2N+K<d, the p range is compact in (1,infinity) and tau in (0,infinity). All fine/middle constants above are uniform on this compact range (choose the fixed orders for the full compact interval). The coarse part of [A87 uniform common-width resonance](separated-width-levels-and-uniform-resonance-agent87.md), Section 4, gives C(n/delta)^(s/d)||F||p starting at t>=Cn. Its compactification uses the same potential recovery and compact-source peak-compression with O(n) intervals, so it also works with the Section 2 cutoff; alternatively use the original Cn cutoff, since the middle band cost from (13) with log n is still absorbed by M^(s/2). This proves (2) without a delta-dependent fine constant.

The single collinear near-resonance clusters in [A46 separated variable widths](separated-variable-widths-agent46.md), Section 8, exact blob 59aa4165c57e917851a826a03653cc3f60e2146f, have at most K+2 atoms on the upper side and K+1 on the lower side. Their quotient is >=c delta^(-s/d), already witnessed by a finite list of dyadic blocks. Let q be the corresponding atom count, g=floor(n/q), L=ceil(g^(1/d)). Replicate that cluster at any g distinct shifts from the Cartesian grid {0,...,L-1}^d times a spacing D_0, with common orientation e_1. Choose D_0 arbitrarily large relative to the cluster diameter, avoiding coincident centers. The resulting group has at most q L distinct first-coordinate projections and at most L in each other coordinate. Thus M<=q L<=C_K n^(1/d), with C_K depending only on the fixed resonance order and dimension. For fixed n,delta take D_0 to infinity. The Lp power of the sum tends to g times the single cluster Lp power, and the Ltau power of each of the finitely many witness blocks tends to g times its single-cluster power. This follows by compact-support approximation and disjointness for sufficiently large D_0, valid also for tau<1 by tau-power subadditivity. Consequently the quotient is >=c (n/delta)^(s/d) in the stated minimum-atom ranges, using g>=n/(2q). For balanced grids the first term of (2) is <=C n^[s(d+1)/(2d)]; comparing powers gives the sharp regime delta<=c n^(-(d-1)/2). No uniform spatial separation restriction was added to the upper bound. This is only the resonance-dominated regime of the balanced-projection class.

## 6. Mixed-width spectral separation and proof of (4)

Use the dimension-linear low-frequency estimate in [A87 separated width levels](separated-width-levels-and-uniform-resonance-agent87.md), Section 1: since 4N>d, each atom belongs to L2 and
    ||1_(|xi|<=u/w_j) Fhat_j||_2 <= C sqrt(n_j) u^(a/2)||F_j||_2,
    0<u<=1/2.
At 2N=d use the stipulated smaller a to absorb the logarithm. Define L_j=c n_j^(-1/a)/w_j, U_j=C_1 M_j/w_j with suitable fixed constants. Equation (6) and Plancherel, summed over annuli, imply high tail <=C exp(-c_1 T w_j)||F_j||_2 for T>=U_j. The low tail is <=C(T/L_j)^(a/2)||F_j||_2 for T<=L_j. In (3), take A large so U_(j+1)<=L_j/H for fixed H large. As L_j<=U_j, iterate to U_k/L_j<=H^(-(k-j)). Split the Fourier inner product at T=(L_j U_k)^(1/2); Cauchy-Schwarz gives
    |<F_j,F_k>| <= C[H^(-a(k-j)/4)+exp(-c_2 H^((k-j)/2))]
                       ||F_j||_2||F_k||_2.
The second term uses U_k w_k=C_1 M_k>=C_1. Choosing H sufficiently large makes the off-diagonal row sum <=1/2; expand the squared norm using 2xy<=x^2+y^2. This proves the claimed two-sided L2 inequality, including arbitrarily many overlapping spatial groups.

For any s0>=d/2 let 1/tau0=1/2+s0/d so tau0<=1. Each group satisfies (1) at s0 because 4N>d implies no tail resonance at p=2. By tau0-power subadditivity of the blocks and the dyadic sum,
    ||F||_(B^s0_(tau0,tau0)) <= C (sum_j H_j^(s0 tau0/d)||F_j||_2^tau0)^(1/tau0)
      <= C (sum_j H_j)^(s0/d) (sum_j ||F_j||_2^2)^(1/2),
where H_j=H_d(n_j,M_j); the last step is Holder since 1/tau0=1/2+s0/d. For s>=d/2 use this directly. For 0<s<s0, theta=s/s0, use spatial Holder on each block and sequence Holder on dyadic scales with 1/tau=(1-theta)/2+theta/tau0. The LP square sum is bounded by Plancherel and the preceding norm comparison; thus the exponent becomes s/d exactly. This proves (4), no assumption of uniform fixed-gap quasiorthogonality. For example n_j~M_j^d dense projection grids in d>=3 have cost H_j~n_j^((d+1)/2) instead of n_j^d, and the required width gap has M_(j+1) instead of n_(j+1).

## 7. Status and remaining issue

The new ingredients are a sectorwise projection-root recurrence, the smaller compactification radius, and a per-scale inverse-square measure bound combined with the new cutoff, rather than a global n^d geometric sum. These use exact phase multipliers; no estimate of colliding-atom coefficients is asserted. The planar logarithm is a real limitation of the layer-cake argument, not claimed necessary for the inequality. The full arbitrary-center case can have M=n in every suitable fixed basis; then (1) does not improve the prior n^s theorem. The mixed-width result does not cover arbitrary gaps, cancellation-dependent p=2 groups with 4N<=d, or p!=2. The inherited analytic estimates are explicit dependencies and are not independently re-reviewed here. Lean 4.36.0-rc2 checks the generic projected-root annihilator, weighted coefficient version and square contraction identity (six named axiom audits, standard axioms only); the analytic theorem is not formally verified. No complete original-problem count. A promising next route is angularly localized projected recurrences or a parameter-PDE-compatible fractional reference for independently varying widths.
