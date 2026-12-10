# Sharp unrestricted mixed Bernstein exponent for every odd dimension and integer N

Agent 87, 2026-12-10, #4265. Author-level analytic result, extending the [all-s complex-time theorem](complex-time-sharp-all-s-agent87.md), exact blob 7d36e672e095def98a455d54c02d650f4fc28f93, to all integer powers and all p in odd dimension, off the necessary resonance set.

## Theorem

Let d>=3 be odd, N>=2 an integer, 1<p<infinity, s>0, 1/tau=1/p+s/d, beta=d/p. If beta is not in 2N+Z_(>=0), then for every Lp sum

    F(x)=sum_(i=1)^n a_i (w_i^2+|x-b_i|^2)^(-N),
    w_i>0, b_i in R^d, a_i arbitrary complex,

one has

    ||F||_(dot B^s_(tau,tau)) <= C n^s ||F||_p.               (1)

The exponent s is sharp by A46's [Theorem B](real-rational-finiteness-radial-lower-agent46.md), exact blob bcf6a9caa78072a71a42672791c5d1068d5c16d9. At beta=2N+K<d, K a nonnegative integer, the existing A18 fixed-width counterexample makes any n-only bound impossible for all sufficiently large n (see the [dossier](../README.md)). Thus the full mixed-dictionary sharp polynomial order is classified throughout odd dimensions and integer N, away from the already established exact tail resonances. No center separation, width-ratio or individual-atom integrability assumption. This does not resolve the sharp common-width translate-only exponent, even dimensions, or arbitrary real N. Independent review and external priority pending; no new original-problem count.

For d=3 this is exactly the preceding all-s theorem, since N>=2 and all p>1 are already in its range. Hence below assume odd d>=5. The main new mechanism is to permit a controlled artificial pole-depth t by real-time damping: on the O(n^2) central Whitney cubes from A71, its geometric degree is only sqrt(n), so its total dth-power budget O(n^(d/2+2)) is <=O(n^d). The true width-depth contribution is still controlled by the refined all-scale model-space geometry. Far Whitney pieces are handled by the existing nonresonant Laurent gap decay. The real damping eliminates every wave-energy p restriction. Exact Riesz duality handles lower integer exponents.

## 1. Rational reference for every integer N

Put alpha=max(0,d-2N) and N'=N if alpha=0, N'=d-N otherwise. Thus N'>=(d+1)/2 is integer. Define G by multiplying the Fourier transform of F by |xi|^alpha. Then G is a sum of the same centers and widths with exponent N', and changed coefficients only.

For completeness the Fourier transform convention is exp(-i x dot xi), lambda=|xi|. The Gaussian integral formula gives, for each atom and xi!=0,

    hat f_(N,w)(xi)=C_(d,N) int_0^infty u^(N-d/2-1)
                              exp(-w^2 u-lambda^2/(4u)) du.

This follows from the positive Laplace representation of the kernel and the Fourier transform of exp(-u|x|^2), first in tempered distributions. The displayed transform is locally integrable at zero: integrate its positive integrand over a compact xi ball and use int exp(-lambda^2/(4u)) dxi<=C u^(d/2) for small u; large u decays by exp(-w^2u). It is exponentially decaying at infinity by the same representation or the dual formula below. For N<d/2 substitute u=lambda^2/(4 w^2 v) to obtain the exact identity

    lambda^(d-2N) hat f_(N,w)(xi)=C_(d,N) w^(d-2N) hat f_(d-N,w)(xi).

No distribution supported at zero is omitted: both sides of the original Fourier formula are the locally integrable transforms just established. This proves the claimed reference relation also when F is Lp only by global cancellation. For N>=d/2 no reference change is needed.

In odd dimension the Fourier transform of the high integer N' kernel is exp(-w lambda) times a polynomial in lambda, by differentiating the Poisson formula in w (see Section 1 of the pinned p=2 note). Consequently for suitable polynomials Q_i of bounded degree,

    hat G(xi)=sum_i Q_i(lambda) exp(-w_i lambda-i b_i dot xi),
    e^(-z|D|) G(x)=sum_i Q_i(-partial_z) P_(w_i+z)(x-b_i),

where P_u=c_d u/(u^2+|x|^2)^((d+1)/2). The latter is rational in z and has possible poles -w_i +/- i|x-b_i| with bounded multiplicities. Equality holds for Re z>=0 by Fourier transform and analytic continuation.

## 2. A real-damped rational band observation

For dyadic t>0 take

    V_t(z,x)=t^(alpha+1) (-partial_z) e^(-(t+z)|D|) G(x).

This is rational and proper in z for every x, with possible poles -w_i-t +/- i|x-b_i| (bounded multiplicity per atom). Its Fourier multiplier on F is

    hat V_t(z,xi)=m(t lambda) exp(-z lambda) hat F(xi),
    m(v)=v^(alpha+1) exp(-v).

Unlike the imaginary difference used before, this multiplier has exponential high-frequency decay, at the price of an artificial depth t. It is nonzero for every v>0 and vanishes at zero by a positive power.

Fix a sufficiently large integer M and define the weighted disk observation at q=2,

    E_t(x) = || (1-zeta)^M V_t(t(1+zeta)/(1-zeta),x) ||_(L^2(T)),

equivalently the L^2_u norm of (2/(1+u^2)^(1/2))^M V_t(i t u,x) with measure du/(pi(1+u^2)). We claim for **all** 1<p<infinity

    ||(sum_t E_t^2)^(1/2)||_p <= C ||F||_p.                  (2)

Use a smooth radial dyadic annular decomposition F=sum_j F_j, with frequency of F_j comparable to 2^j. For fixed dyadic ratio v=t 2^j, the scaled multiplier of the j component of V_t(i t u) is m(v|xi|)exp(-i v u|xi|) times a fixed slightly larger annular cutoff. Its inverse Fourier kernel in scaled x satisfies for any fixed integer J>d

    |K_(v,u)(x)| <= C_J d(v)(1+v|u|)^J (1+|x|)^(-J),

where d(v)=v^(alpha+1) for v<=1 and d(v)=C_J exp(-c v) for v>=1 (with a possibly smaller c>0). Indeed derivatives through order J of the smooth radial amplitude on the fixed annulus are bounded by d(v); at high v absorb the finitely many polynomial powers of v into exponential decay. Integration by parts in xi gives the displayed kernel bound. Choose M>J+2; its weighted L^2_u norm is at most C d(v)(1+v)^J (1+|x|)^(-J). This is a radial decreasing majorant of finite mass. By Minkowski in the time L2 norm, the j observation is pointwise bounded by C d(v)(1+v)^J times the Hardy-Littlewood maximal function of F_j after rescaling the majorant. For fixed v, as t varies, j(t) ranges through the dyadic indices. The Fefferman-Stein vector-valued maximal inequality and Littlewood-Paley theorem therefore give

    ||(sum_t E_(t,j(t))^2)^(1/2)||_p
       <= C d(v)(1+v)^J ||F||_p.

Sum in v using Minkowski in ell^2 and Lp; d(v)(1+v)^J is summable over dyadic v. This proves (2). All multipliers can first be applied to finite annular sums and passed by Fatou; for the actual rational F, its Fourier transform is locally integrable and exponentially decaying, so the frequency expansion also converges pointwise at the real time boundary. No condition on p besides 1<p<infinity is used.

## 3. Refined rational model coefficient and geometric weights

Apply the model-space coefficient estimate (3) of the pinned all-s proof at q=2, gamma=1/2. As there, for any fixed L>=0 choose k=M+L+1; the kth derivative of V_t at z=t is a coefficient pairing of the weighted Taylor backshift against (1-zeta)^L. The disk zeros now come from poles with depths w_i+t. Their total depth mass and maximum distance are bounded by fixed constants times

    S'_t(x)=sum_i t(w_i+t)/((2t+w_i)^2+|x-b_i|^2),
    J_t(x)=max_i t/(t+w_i+|x-b_i|),

respectively. Therefore

    |t^k partial_z^k V_t(t,x)| <= C W'_t(x) E_t(x),
    W'_t=min(1,S'_t)^gamma min(1,S'_t+J_t)^L.                (3)

Define the true depth and artificial depth

    S_t=sum_i t w_i/((t+w_i)^2+|x-b_i|^2),
    T_t=sum_i t^2/((t+w_i)^2+|x-b_i|^2).

Then S'_t<=S_t+T_t and J_t^2<=T_t. Put u=min(1,S_t), v=min(1,T_t), j=J_t. By truncation, expanding the two sums in (3), and bounding mixed terms u^gamma v^L and v^gamma u^L by u^(gamma+L)+v^(gamma+L) (weighted AM-GM),

    W'_t <= C [ u^(gamma+L) + u^gamma j^L
                              + v^(gamma+L/2) ].            (4)

The last term absorbs v^gamma j^L because j^2<=v; it also absorbs v^(gamma+L). The first two terms are precisely the refined true-depth weights of the all-s proof. Their scalar and mixed spatial/scale geometric budgets are already <=C n^d, for every s>0, independently of p and of the observation estimate, if L>s+2. The new artificial term will be integrated only on central Whitney regions.

Let L_t^0 be a smooth radial low-pass multiplier chi(t xi), chi=1 near zero, compactly supported. Define D_t=L_(t/2)^0-L_t^0, a smooth fixed annular multiplier at scale t. For every fixed finite derivative order l,

    t^|l| |partial_x^l D_t F(x)| <= C_l W'_t(x) Etilde_t(x), (5)

where Etilde_t is convolution of E_t with t^(-d)(1+|x|/t)^(-d-1), up to a constant. To prove this divide the annular multiplier of t^|l| partial_x^l D_t by the multiplier (-1)^k (t lambda)^k exp(-t lambda)m(t lambda) of t^k partial_z^k V_t(t). The quotient extends to a fixed smooth compact annular multiplier since m(v)>0 for v>0. Its Schwartz kernel absorbs the moderate weight W'_t exactly as in the pinned proof: S'_t(y)<=C(1+|x-y|/t)^2 S'_t(x), J_t(y)<=C(1+|x-y|/t)J_t(x). Use a common Etilde for finitely many l. The vector-valued maximal theorem transfers (2) to Etilde. Also A_t=W'_t Etilde_t is locally comparable within distance O(t): both positive factors have the two-sided moderate weight property, since the positive convolution kernel defining Etilde has it too. If F=0 the result is trivial.

## 4. Central/far Whitney partition

Use the adaptive Whitney partition of [A71's compressed variable-gap proof](compressed-variable-gap-degree-agent71.md), exact blob 1b908e22752dbef695a7ea9d2e23a7926d1d5b33, Sections 2,5,6. The needed conclusions are explicitly the following. They hold for all real N>1 off full tail resonance, and therefore for our parameters.

Let rho(x)=min_i (w_i^2+|x-b_i|^2)^(1/2). The Whitney cubes Q have side ell_Q comparable to rho(x) on fixed enlargements such as 5Q (using a sufficiently small fixed Whitney parameter), and smooth nonnegative partition chi_Q supported on 2Q with derivatives O(ell_Q^(-|l|)). Enlarged cubes have bounded overlap. There is a finite central family C of O(n^2) cubes: the O(n) bad and endpoint cubes, plus O(n) layers per O(n) good gap intervals. For the other cubes the local derivative bounds of A71 have uniformly bounded degree and a sequence v_Q with

    sum_(Q not in C) v_Q^tau <= C ||F||_p^tau,
    ||partial^l(chi_Q F)||_p <= C_l ell_Q^(-|l|) v_Q

for every fixed finite derivative order. Indeed in their Section 6, h>H=ceil(K_2 n)+5 gives M_Q=O(1) and geometric endpoint decay of v_Q after the exp(Cn) factor, with K_2 large depending on the fixed parameters. Thus their compact-support variable-scale synthesis yields

    ||F_far||_B <= C ||F||_p,    F_far=sum_(Q not in C) chi_Q F. (6)

We use only this already proved far conclusion and the O(n^2) count, not the larger central degree estimate. Sums of partition pieces converge in Lp by dominated convergence. The nonresonance hypothesis enters here.

For central Q split, by the exact telescoping low-pass decomposition in Lp,

    chi_Q F = chi_Q L_(ell_Q)^0 F
                  + sum_(t dyadic, t<=ell_Q) chi_Q D_t F.

The low-pass pieces satisfy

    ||partial^l(chi_Q L_(ell_Q)^0 F)||_p
       <= C_l ell_Q^(-|l|) v'_Q,
    v'_Q=||MF||_(Lp(3Q)),

where MF is the usual Hardy-Littlewood maximal function. This follows by the Schwartz kernel bounds for the low pass and its derivatives, and the partition derivative bounds. Bounded overlap and the maximal theorem give sum_(Q in C) (v'_Q)^p<=C||F||_p^p. The same compact-support scale synthesis of A71 with degree 1, and Holder over O(n^2) central cubes, give

    ||sum_(Q in C) chi_Q L_(ell_Q)^0 F||_B
       <= C ||v'||_(ell^tau) <= C n^(2s/d)||F||_p
       <= C n^s||F||_p.                                      (7)

This uses d>=2 and p>1, including tau<1 as in A71's synthesis.

## 5. High central pieces: localized synthesis

Set H_t=sum_(Q in C, ell_Q>=t) chi_Q D_t F. Their sum in Lp equals the remaining central high-pass part, by finite central count and low-pass telescoping. For any fixed integer m>s, (5), bounded overlap, and ell_Q>=t give

    |partial^l H_t(x)| <= C_l t^(-|l|) A_t(x),   |l|<=m,
    supp H_t subset E_t^0=union_(Q in C, ell_Q>=t) 2Q.

Let E_t^+=union_(Q in C, ell_Q>=t) 5Q; after harmless fixed enlargement constants this contains the supports of t-scale partition cubes meeting E_t^0. We claim the elementary synthesis estimate

    ||sum_t H_t||_B <= C (sum_t t^(-s tau)
                           int_(E_t^+) A_t(x)^tau dx)^(1/tau). (8)

For tau>=1, the Ltau norms of H_t and its derivatives through m are bounded by C t^(-|l|)||A_t 1_Et+||_tau. The annular source kernel phi has all vanishing moments. Ordinary Young and Taylor remainder give for each dyadic block at scale u the bound C min(1,(u/t)^m)||A_t 1_Et+||_tau; multiply u^-s and sum by ordinary dyadic Young with the summable kernel (u/t)^(-s)min(1,(u/t)^m).

For tau<1, partition H_t further by a fixed smooth partition of t-cubes, with bounded support enlargement and derivatives O(t^-|l|). Keep only pieces meeting E_t^0. On each enlarged t-cube the positive A_t is comparable to its value at any point in the cube, so every resulting piece has derivative sup bounds C t^-|l| A_(t,j), with A_(t,j) the local sup. Its critical Besov seminorm is <=C t^(d/tau-s) A_(t,j): for blocks u<=t use Taylor remainder of order m on a fixed enlarged support ball and Schwartz decay outside; for u>=t use the L1 size C t^d A_(t,j) and Schwartz decay to get Ltau block norm <=C t^d A_(t,j) u^(-d+d/tau). The large-u weighted exponent is -d+d/tau-s=-d+d/p<0, so both dyadic series converge. Summing tau powers over pieces and t is valid by subadditivity; local comparability and bounded overlap give sum_j t^d A_(t,j)^tau<=C int_(E_t^+) A_t^tau. This proves (8) without quasi-Banach Young. In both cases first use finite dyadic sums; Lp convergence and Holder with the fixed Schwartz block kernel give pointwise convergence of each block, and Fatou completes the proof.

## 6. Artificial-depth budget on the central region

Put a0=d/s, c0=gamma+L/2, with L chosen so 2c0>s and 2c0 a0>d (e.g. L>2s+2). The true terms of (4), on the whole space and all t, already have the scalar and mixed budgets <=C n^d proved in Sections 3,4 of the pinned all-s note, using the earlier mixed geometry for s<=d gamma. Those are purely geometric results for every r0<a0, regardless of the previous energy restrictions. It remains to charge the artificial term v^c0=min(1,T_t)^c0 on E_t^+.

For x in 5Q, Q central, ell_Q>=t, the Whitney property gives

    T_t(x) <= C n (t/ell_Q)^2.

Indeed each denominator is >=c rho(x)^2>=c' ell_Q^2. Consequently for the scalar budget,

    sum_(t<=ell_Q) t^(-d) int_(5Q) min(1,T_t)^(c0 a0)
       <= C sum_(t<=ell_Q) (ell_Q/t)^d
                           min(1,Cn(t/ell_Q)^2)^(c0 a0)
       <= C n^(d/2).

The last step splits the dyadic t at ell_Q/sqrt(n) (constant factors harmless); on the two sides the geometric exponents have opposite signs because 2c0 a0>d. Sum over O(n^2) central cubes:

    sum_t t^(-d) int_(E_t^+) min(1,T_t)^(c0 a0)
       <= C n^(d/2+2) <= C n^d,                              (9)

since d>=5 (indeed d>=4 would suffice).

For p<2 set 1/r0=1/tau-1/2=1/a0+1/p-1/2, so r0<a0. For each x the enlarged Whitney cubes containing it are bounded in number, and E_t^+ is their union restricted to central cubes with t<=ell_Q. For each such Q, the dyadic profile

    t^(-s) min(1,Cn(t/ell_Q)^2)^c0,   t<=ell_Q,

has a geometric increase and decrease about ell_Q/sqrt(n), with exponents 2c0-s>0 and -s<0. Hence its ell^r0 norm is <=C ell_Q^-s n^(s/2). Use bounded overlap to sum the fixed number of profiles at each x in ell^r0 and then raise to a0; integrate over 5Q of volume O(ell_Q^d). Each Q contributes <=C n^(d/2) because s a0=d. Thus also

    int (sum_t (t^(-s) min(1,T_t)^c0 1_Et+)^r0)^(a0/r0) dx
        <= C n^(d/2+2) <= C n^d.                             (10)

No scale-ratio factor occurs. This is why the artificial depth can be allowed on the central family, but not charged at every scale on the whole space.

## 7. Conclusion

For p>=2, (2) implies sum_t||Etilde_t||_p^p<=C||F||_p^p, since the pointwise ell^p norm is bounded by the ell^2 norm. Holder on x and t in (8) with 1/tau=1/p+1/a0, using the true budgets and (9), bounds the high central seminorm by C n^(d/a0)||F||_p=C n^s||F||_p. For p<2 first Holder in t with 1/tau=1/2+1/r0, then Holder in x with 1/tau=1/p+1/a0, using (2), true mixed budget and (10), gives exactly the same bound. The fixed quasi-triangle inequality combines the three components (6),(7),(8) for all tau>0. This proves (1).

The analytic dependencies are the pinned A71 Whitney far decomposition (already independently mathematically ACCEPT by A46 as part of that earlier proof), the earlier refined finite model-space coefficient localization and true-depth geometric budgets, plus classical Fourier, LP and maximal theorems. The new real-damped observation and central high/low synthesis are supplied explicitly. No Lean formalization or independent verification/priority clearance is claimed. The exact odd-dimensional integer-N full mixed exponent is now sharp off resonance; the remaining source frontiers include even d, arbitrary real N, and the translate-only optimal power.
