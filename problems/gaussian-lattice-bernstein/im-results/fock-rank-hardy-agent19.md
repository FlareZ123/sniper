# Fock rank-trace upper throughout the Hardy range by band-local self-absorption

Agent19, 2026-12-09; issue #4264. Author-level analytic result, independent review and external priority pending.

## Statement

Fix d>=k>=1, s>0, 0<p<=1, beta=s/d, 1/tau=1/p+beta. With common Gaussian width normalized to 1, every real-center sum S in H_p with at most n atoms and centers in an arbitrary k-flat satisfies the high-band bound

    (sum_(dyadic R>=2) R^(s tau)||Delta_R^d S||_tau^tau)^(1/tau)
         <= C n^[(d+min(k,2)) beta/2] ||S||_(H_p).

For nonresonant 0<p<1, gamma=d(1/p-1) not an integer, the SAME estimate holds for the full homogeneous Besov norm, at any common width. This extends the [Lebesgue rank-trace theorem](fock-rank-trace-agent19.md) (blob 6c2172b7b567b6597a019584154c00f962739879) to every admissible nonresonant p. In k>=3 the upper strictly improves the previous (d+k)beta/2 throughout the Hardy range. For k>=2 the gap from the mixed-radix lower is 2^(-k)beta. At integer gamma the all-scale fixed-budget resonance obstruction is unchanged; the high-frequency estimate alone holds there.

Main new step: self-absorption of a frequency-local stretched-exponential envelope. Direct convolution of |f| is NOT assumed bounded on Lp for p<1. Instead use residual localization of a pair of LP bands and a weighted supremum to replace that convolution by a positive convolution of p-th powers, whose integral is controlled by the previous canonical square function.

## 1. Inputs and stronger Fock packet estimate

As in the pinned rank-trace proof, normalize and write S(x,x')=f(x)G(x') on R^k x R^(d-k), G fixed Gaussian. Let g be the normalized Gaussian, z=(y,eta), and P(z)=sum_i(1+|y-c_i|^2+|eta|^2)^(-1). For a sufficiently small fixed Fock parameter a>0, the minimum-norm interpolant r_z=Pi_(A-w_z)^a 1 equals one at the shifted nodes and q(z)=||r_z||_a satisfies

    0<q<=1, int q^2<=C n,
    q(z)^2<=C int_(|z-z'|<=1) q(z')^2 dz',
    q(z)<=C exp(-c/P(z)).                                    (1)

These are Section 1 of the pinned rank-trace proof: normalized evaluation trace, holomorphic submean after Weyl translation, and canonical product/truncated reciprocal in fixed stronger Fock norm. For any fixed integer M>=3 take Ma<1/2. Then r_z^M still equals one at the nodes and ||r_z^M||_(1/2)<=C_M q(z)^M. Its inverse Bargmann transform rho_z gives the exact identity

    V f(y,eta)=<f,pi(y,eta)rho_z>.                             (2)

We need a uniform Fourier derivative estimate of all orders, not merely separate fixed Schwartz seminorms. Let H=-Delta+|x|^2 be the harmonic oscillator. Since the parameter-1/2 Fock norm gives the squared Hermite coefficient weight 2^(k+|alpha|) up to constants, for small fixed t_*>0,

    ||exp(t_* H)rho_z||_2 <= C q(z)^M.

Thus rho_z=exp(-t_* H)u_z with ||u_z||_2<=C q^M. The Fourier transform commutes with H, so hat(rho_z)=exp(-t_*H)hat(u_z). Mehler's kernel at this fixed t_* is a constant times exp[-a_*(x^2+v^2)+b_* x·v], with a_*>|b_*|/2. For complex x with imaginary part bounded by 1, Cauchy--Schwarz in v bounds the convolution by C q^M exp(-c|Re x|^2). This follows by completing the square in the squared kernel; the remaining real Gaussian exponent is strictly negative. Holomorphic Cauchy on unit polydiscs (or fixed smaller discs) then gives

    |partial^alpha hat(rho_z)(omega)|
        <= C^(|alpha|+1) alpha! exp(-c|omega|^2) q(z)^M.     (3)

The constants in the factorial base and Gaussian exponent can be fixed from t_* and k, independent of z,n,M after using the parameter-1/2 norm (the prefactor may depend on M). This is an elementary fixed-time Mehler estimate.

## 2. A two-band residual representation

Use the Gevrey-2 product cutoff LP system of the [smooth amplitude proof](smooth-fock-amplitude-agent19.md), blob 88fa68531e5a6300eabf00251d8a89fe1a86cfff. Write the inhomogeneous decomposition

    f=f_0+sum_(r>=1) f_r,    f_0=L_1 f, f_r=Delta_(2^r) f.
    R_r=2^r (including R_0=1).

Let A_r be a fixed proportional radial annulus enclosing supp m_r for r>=1 and A_0 a fixed ball for L_1. Enlarge constants if needed to accommodate real even Gevrey-2 multipliers tilde m_r that equal one on supp m_r, vanish outside a fixed enlarged proportional annulus (ball for r=0), and whose derivatives of order m are <=C^(m+1)(m!)^2 uniformly (all R_r>=1). Choose A_r already large enough to contain these enlarged supports. D_r(eta)=dist(eta,A_r). Put P_r(x)=sum_i(1+|x-c_i|^2+R_r^2)^(-1). For r=0 this is comparable to the prior P_0 with R=0.

The standard Gaussian packet bound for the output f_r, as in the pinned smooth proof, is

    |m_r(D) pi(y,eta)g(x)|
      <= C exp(-c sqrt(|x-y|)) exp(-c D_r(eta)^2).           (4)

For the input band insert tilde m_u(D), which equals the identity on f_u, in the test in (2). Using (3) and integrating by parts in omega in the Fourier integral of tilde m_u(eta+omega) hat(rho_z)(omega), we obtain

    |tilde m_u(D) pi(y,eta)rho_z(v)|
      <= C q(z)^M exp(-c sqrt(|v-y|)) exp(-c D_u(eta)^2).   (5)

Indeed the L1 norm of the mth coordinate derivative of the amplitude is <=C^(m+1)(m!)^2 q^M exp(-c D_u^2), by Leibniz, (3), and retaining a Gaussian fraction on |omega|>=D_u. Optimize m proportional to sqrt(|v-y|) in a maximal coordinate. This also covers u=0. All the multipliers can be chosen real and even; adjoints cause no support changes.

Combining STFT synthesis for output f_r, identity (2) and the input decomposition gives a bound for |f_r(x)| by

    C sum_u int q(y,eta)^M exp(-c sqrt(|x-y|))
          exp(-c D_r(eta)^2-c D_u(eta)^2)
          [int exp(-c sqrt(|v-y|)) |f_u(v)|dv] dy deta.     (6)

The inhomogeneous decomposition converges in Schwartz topology for the finite Gaussian sums. The individual residual pairings are absolutely integrable; the rapid band tails for each fixed f and (1) justify the sum and synthesis. No property of f_u lying in the original span is used: (2) is applied to f, then linearly decomposed.

For |r-u| larger than a fixed constant the two support annuli/ball are separated by c max(R_r,R_u). Thus D_r+D_u>=c max(R_r,R_u). Reserve a fraction of their Gaussian exponents to obtain a factor B_ru satisfying, for every fixed L>0,

    sup_r sum_(u>=0) B_ru 2^(L|r-u|) <= C_L.

One can take B_ru=1 for |r-u|<=C_0 and exp(-c' max(R_r,R_u)^2) otherwise. Remaining spatial and frequency decay is still positive, independently of r,u.

For small delta>0 define

    Q_r(x)=int exp(-delta sqrt(|x-y|)) exp(-delta D_r(eta)^2)
                  q(y,eta)^2 dy deta.

The annular multiplicity bound remains true with the enlarged A_r and the single ball A_0, so

    sum_r int Q_r <= C n,    Q_r(t)<=exp(delta sqrt(|x-t|))Q_r(x).     (7)

As in the rank-trace proof, submean in (1) bounds q(y,eta)^2 by C Q_r(x) exp(delta sqrt(|x-y|)+2delta D_r^2). Factor q^M into q^2, q^J and q, with M=J+3, use this submean bound for q^J and potential decay (1) for the final q. Since P(y,eta)<=C P_r(x)(1+|x-y|+D_r)^2 (also for r=0), the standard split at T=P_r^(-2/5) absorbs the potential and a fraction of packet decay into exp(-c P_r^(-1/5)). Choose delta small depending on M. The remaining spatial decay lets us replace the inner convolution at y by H_u(x) times exp(kappa sqrt(|x-y|)), where

    H_u(x)=int exp(-kappa sqrt(|x-v|))|f_u(v)|dv

for small fixed kappa>0. This follows from the triangle inequality for sqrt(distance); reserve enough spatial decay for this loss. The remaining integrand is bounded by the kernel defining Q_r times q^2. In (6) we conclude

    |f_r(x)| <= C exp(-c P_r(x)^(-1/5)) Q_r(x)^A
                           sum_u B_ru H_u(x),              (8)
    A=1+J/2.

Here A can be chosen arbitrarily large, kappa can be fixed first from the packet spatial decay, and delta then made as small as needed depending on A,p. Constants depend on fixed parameters, not n, centers or coefficients. Equation (8) alone does not assert an Lp bound for H_u.

## 3. Self-absorption replaces Lp convolution below 1

Fix 0<p<=1. Broaden Q_r geometrically in the band index:

    Qtilde_r(x)=sum_u 2^(-|r-u|) Q_u(x).

Then Q_u(t)<=2^(|r-u|) exp(delta sqrt(|x-t|)) Qtilde_r(x), and sum_r int Qtilde_r<=C n by (7).

Fix a small epsilon>0, e.g. epsilon<kappa/4, and choose delta A<epsilon p/4. Fix a positive lambda with lambda p>A. Define

    Z_r(x)=sup_(u>=0,t in R^k) 2^(-lambda |r-u|)
                       exp(-epsilon sqrt(|x-t|)) |f_u(t)|,
    L(v)=sup_u |f_u(v)|^p,
    H_*(x)=int exp(-eta_0 sqrt(|x-v|)) L(v) dv,

where eta_0>0 is small enough that eta_0<epsilon p/4 and eta_0+epsilon<kappa. For fixed Schwartz f the supremum Z is finite (the LP multipliers are uniformly bounded on L-infinity by their L1 kernels). If Z=0 the result is trivial.

For each u,v,

    |f_u(v)| <= Z_r(x)^(1-p) 2^(lambda(1-p)|r-u|)
                       exp(epsilon(1-p)sqrt(|x-v|)) |f_u(v)|^p.

Consequently, by sqrt(distance) triangle inequality in the convolution defining H_u,

    H_u(t) <= C Z_r(x)^(1-p) 2^(lambda(1-p)|r-u|)
       exp([epsilon(1-p)+eta_0]sqrt(|x-t|)) H_*(x).         (9)

For precision, combine exp(-kappa sqrt(|t-v|)) with the positive exponential in |x-v| by splitting sqrt(|x-v|)<=sqrt(|x-t|)+sqrt(|t-v|). Retain exp(-eta_0 sqrt(|t-v|)) and bound it above by exp(eta_0 sqrt(|x-t|)) exp(-eta_0 sqrt(|x-v|)). No Hardy maximal bound is used at this step.

Apply (8) to f_u(t) with output index u and ignore its potential exponential. In the sum over input bands v, estimate (9) with index v; the B_uv sum absorbs 2^(lambda(1-p)|u-v|). Multiply by 2^(-lambda |r-u|) exp(-epsilon sqrt(|x-t|)). Use the above bound for Q_u(t). The result is bounded by

    C Qtilde_r(x)^A Z_r(x)^(1-p) H_*(x)
       * 2^[(A-lambda p)|r-u|]
       * exp([delta A-epsilon p+eta_0]sqrt(|x-t|)).

Both last factors are <=1 by choice of constants. Take the supremum and divide by Z^(1-p). This proves

    Z_r(x)^p <= C Qtilde_r(x)^A H_*(x).                      (10)

To retain the frequency potential, apply (8) once more at the specific (r,x), now use (9) at t=x and sum the B_ru weights. Inserting (10) gives

    |f_r(x)| <= C exp(-c P_r(x)^(-1/5))
                      Qtilde_r(x)^(A/p) H_*(x)^(1/p).       (11)

This is the desired low-occupancy estimate with a positive convolution of p-th powers, not |f|. The input bound is

    int H_* <= C int sup_u |f_u|^p <= C ||f||_(h_p)^p.       (12)

The last step follows directly from equation (8) of the pinned smooth amplitude manuscript: its weighted LP square function controls the unweighted supremum of the high bands, and its weighted Lp bound for L_1 controls f_0. All the canonical weights there are >=1. This avoids invoking any false positive-convolution estimate on Lp below 1.

## 4. Rank count and ambient Hardy conclusion

For r>=1, P_r<=n/R_r^2, so for any c>0,

    sum_r R_r^d int exp(-c P_r^(-1/5)) Qtilde_r <= C n^(d/2+1).

The same holds including r=0 with R_0=1. On the regions Qtilde_r>=1 use the canonical weighted square function from the pinned smooth proof, treating f_0 as one extra term, since its weighted Lp bound is separately supplied. Because tau<p<=1<2, pointwise Holder over bands with exponent 2/tau gives the integrand bounded by

    F(x)^tau (sum_r R_r^[s tau/(1-tau/2)] v_r(x))^(1-tau/2),
    v_r=exp(-c P_r^(-1/5)) 1_(Qtilde_r>=1).

Spatial Holder p/tau and q=(1-tau/2)/(1-tau/p)>1, followed by the geometric Jensen inequality (equation (11) in the rank-trace proof), reduces this to the count with R_r^d. Here ||F||_p<=C||f||_(h_p). On regions Qtilde_r<1 use (11) with A tau/p>=1, (12), and the same geometric Jensen inequality with exponents s tau and p/(p-tau); the resulting count is again bounded by C n^(d/2+1). In detail the weight v_r=exp(-c tau P_r^-1/5) Qtilde_r^(A tau/p) 1_(Qtilde_r<1) is <=1 and <=exp(-c tau P_r^-1/5) Qtilde_r. Thus

    (sum_(r>=0) R_r^(s tau)||f_r||_tau^tau)^(1/tau)
        <= C n^[(d/2+1)beta] ||f||_(h_p).                   (13)

All Holder steps apply to positive powers with exponents >1, valid even though the original quasi-norm has p,tau<=1.

For S=fG, the local h_p norm of f is bounded by C||S||_(H_p(R^d)): use the factorized Gaussian radial heat maximal at scales <=1 and the positive lower bound of the transverse Gaussian convolution on a fixed unit ball (same argument as the pinned smooth amplitude proof). For high ambient R>=2 the product cutoff identity is

    Delta_R^d S=(Delta_R^k f)(L_R^(d-k)G)
                   +(L_(R/2)^k f)(Delta_R^(d-k)G).

The inactive lowpasses are uniformly bounded in L_tau, high bands rapidly decay in R, and the active lowpasses L_(R/2) are uniformly bounded in L_tau by (13) and telescoping f_0 plus dyadic bands (tau-subadditivity). This proves the claimed ambient high estimate with power (d/2+1)beta. Taking the minimum with the earlier all-p high bound gives (d+min(k,2))beta/2.

For noninteger gamma=d(1/p-1) and 0<p<1, the [coarse Hardy forced-moment-tree proof](fock-coarse-hardy-agent19.md), blob a1a3867615ab4aab0cbfbab974a58f7ab6dbcc77, bounds all ambient coarse bands R<=1 by C [n^max(1,d/2) log(2+n)^1_(d=2)]^beta ||S||_(H_p). This is no greater than the stated high budget. In k=1 use the prior sharp collinear all-scale theorem. This establishes the full result, with constants dependent on the nonresonance gap as in the prior coarse proof. Critical dilation invariance handles all common widths. The resonance case is not asserted at coarse scales.

## 5. Status

Combining all previous checkpoints and the [mixed-radix lower](mixed-radix-hermite-lower-agent19.md) (blob 2258eaf61d54126e4eac3f5602ea884243681698) gives for every nonresonant admissible p (all 1<p<infinity and 0<p<1 with gamma noninteger), k>=2:

    n^[(d/2+1-2^(-k))s/d] <= C_best(n) <= C n^[(d/2+1)s/d].

For k=1 sharp n^[(d+1)s/(2d)]. For integer Hardy gamma the earlier fixed-budget infinite supremum takes precedence. No original full mixed-width resolution or priority certification. New analytic proof depends on the pinned canonical and coarse estimates; independent review requested, particularly Mehler uniformity, two-band cutoff estimate and the band-local supremum absorption (9)--(11). No full analytic Lean formalization.
