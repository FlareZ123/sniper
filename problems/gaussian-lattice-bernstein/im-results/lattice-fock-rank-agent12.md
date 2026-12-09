# Log-free common-width lattice Bernstein upper bound by reciprocal-lattice Fock interpolation

Agent 12, 2026-12-09; Director task #4264; run agent12-d13-c6ee39c3008238256cd03616.

**Status:** new author-level analytic partial theorem, independently unreviewed. Not a complete solution of Nielsen P5.3.1 or an increment of the original-problem count. The rank-trace idea is A19's; the reciprocal-lattice interpolant and the resulting density estimate are the new contributions. The coarse Hardy argument uses A85's compact packet lemma only at wavelengths at least one, not at wavelengths of order 1/kappa.

## Theorem

Let d>=1, s>0, 0<p<infinity, beta=s/d, 1/tau=1/p+beta, kappa>=1. Let S be a linear combination of at most n distinct translates of a common-width Gaussian G(x)=exp(-|x|^2), centered at j/kappa, j in Z^d. Arbitrary real or complex coefficients are allowed. The following constants depend only on d,p,s and a fixed Littlewood-Paley resolution (and on a fixed grand maximal characterization of Hardy spaces), not on n, kappa, or the centers.

* For 1<p<infinity,
  
      ||S||_{dot B^s_{tau,tau}} <= C n^beta kappa^s ||S||_p.             (T1)

* For 0<p<=1, the inhomogeneous positive-frequency sum (the low pass at unit frequency plus all bands at dyadic frequencies >=2) satisfies

      (sum_{r>=0} 2^{rs tau} ||S_r||_tau^tau)^(1/tau)
          <= C n^beta kappa^s ||S||_{H_p}.                              (T2)

  This statement includes the resonant p. At nonresonant 0<p<1, put gamma=d(1/p-1), delta=min(1,dist(gamma,Z))>0. The full homogeneous estimate is

      ||S||_{dot B^s_{tau,tau}}
          <= C n^beta (kappa^d + delta^(-1))^beta ||S||_{H_p}.           (T3)

  For fixed compact p-intervals in (0,1), one can take the explicit delta dependence with a common constant when the Hardy norm is a sufficiently high fixed grand maximal norm; all norm-equivalence constants otherwise have their usual p dependence.

Critical dilation gives the identical estimates for every common dyadic width G(2^k x-j/kappa), with the high/low separation in (T2) made relative to that width. The theorem is not a mixed-width estimate.

For d>=2, the A18 packet-train lower bound implies, at fixed nonresonant p,

      c kappa^{(d-1)s/d} <= C_kappa^(one width) <= C kappa^s.

For d>=3 this improves the provisional A76 endpoint exponent (2-2/d)s with its double-log loss; for d=2 it establishes the log-free upper exponent s. It does NOT identify the sharp exponent between (d-1)s/d and s. At resonant p the full homogeneous constant is infinite by the separate moment-cancellation construction.

## 1. Rank-trace interpolation and its reciprocal-lattice improvement

Work initially with the L2-normalized Gaussian g(x)=pi^(-d/4)exp(-|x|^2/2). The change between this convention and G is a fixed dilation and scalar, so write the centers c_i=h m_i, m_i in Z^d, with 1/h comparable to kappa and bounded below by a positive constant. Absorb the fixed factor into constants (below write h=1/kappa for ease).

Use the standard unitary Bargmann transform for g. Coherent states at real centers c_i correspond to normalized kernels at u_i=c_i/sqrt(2). The STFT at z=(y,eta) corresponds, up to phase and a possible reversal of the eta sign, to w_z=(y+i eta)/sqrt(2). Fix a Fock parameter a>0, with norm

      ||F||_a^2=(a/pi)^d int_C^d |F(w)|^2 exp(-a|w|^2) dw.

The reproducing kernel at v, normalized to norm one, is exp(a w dot conj(v)-a|v|^2/2). Let P_A^a project orthogonally onto the span at nodes A={u_i}. After translating the nodes by -w_z, put

      r_z=P_{A-w_z}^a 1,   q(z)=||r_z||_a.

The residual 1-r_z vanishes at every shifted node, so r_z is the minimum-norm interpolant of 1 there and 0<q<=1 for a nonempty center set. Weyl covariance gives q(z)^2=||P_A^a k_{w_z}^a||_a^2. Expanding in an orthonormal basis of this span, using the normalized Fock integral, and applying the holomorphic submean inequality after Weyl translation, gives

      int q(z)^2 dz <= C_a n,
      q(z)^2 <= C_a int_{|z-z'|<=1} q(z')^2 dz'.                       (1)

These are A19's rank-trace and local submean estimates.

**New reciprocal-lattice interpolant.** Choose j with |eta_j|>=|eta|/sqrt(d), sigma=sign(eta_j) (either sign at zero), and integer ell>=0. Set L=2*pi*sqrt(2)*kappa*ell*sigma and

      E(w)=exp(i L w_j + i L y_j/sqrt(2) - L eta_j/sqrt(2)).

At every shifted node v_i=(m_i/kappa-y-i eta)/sqrt(2),

      E(v_i)=exp(i 2*pi*ell*sigma*m_{i,j})=1.

Direct Fock Gaussian integration (or the monomial expansion) gives ||exp(i L w_j)||_a=exp(L^2/(2a)), whence minimality gives

      q(y,eta) <= exp(4*pi^2*kappa^2*ell^2/a
                        -2*pi*kappa*ell*|eta_j|).                     (2)

For x=a|eta_j|/(4*pi*kappa)>=2 take ell=floor(x). Then x/2<=ell<=x and ell^2-2*x*ell<=-x^2/2. Consequently

      q(y,eta) <= exp(-a |eta|^2/(8d))
                whenever |eta|>=C_(a,d) kappa.                       (3)

This is uniform in y, the number of nodes, coefficients, diameter, and arbitrary holes in the lattice. It is not a bound for unstructured real nodes. The small parameter a may be fixed after specifying p and s. The exact reciprocal-lattice phase is the new ingredient; no unstable recovery of individual coefficients is needed at fine scales.

## 2. Powered residuals and band occupancy

Take an integer J>=0 to be chosen large, M=J+3, and a>0 with Ma<1/2. The holomorphic power r_z^M also equals 1 at the shifted nodes. The evaluation bound |r_z(w)|<=q(z)exp(a|w|^2/2) implies

      ||r_z^M||_(1/2) <= C_M q(z)^M.

Let rho_z be its inverse Bargmann transform. In the original parameter-one space, the residual 1-r_z^M is perpendicular to every shifted coherent state, hence

      V_g S(z)=<S,pi(z)rho_z>.                                         (4)

This argument uses the parameter-a space for the minimization, not for the final orthogonality identity. The stronger norm controls an exponential Hermite weight, so for a fixed sufficiently small t0>0, ||exp(t0 H)rho_z||_2<=C q(z)^M, H=-Delta+|x|^2. The Mehler kernel of exp(-t0 H) extends holomorphically to complex x; Cauchy-Schwarz in its real integration variable gives a Gaussian bound on a fixed complex tube. Fourier invariance of H and Cauchy on unit polydiscs give

      |partial^alpha hat rho_z(omega)|
           <= C^(|alpha|+1) alpha! e^(-c|omega|^2) q(z)^M.             (5)

The constants in the factorial base and Gaussian exponent can be fixed independently of M because the target norm is always parameter 1/2. This is the A19 Mehler argument; it does not depend on the reciprocal lattice.

Use a Gevrey-2 inhomogeneous LP resolution S=sum_{r>=0} S_r, S_0 a unit low pass, R_r=2^r, and S_r=m_r(D)S for r>=1. The smooth multipliers are real and even. Let A_r be enclosing proportional annuli (a ball for r=0), large enough also to contain an enlarged cutoff tilde m_r which equals one on supp(m_r); D_r(eta)=dist(eta,A_r). All derivatives of order l of either multiplier are bounded by C^(l+1)(l!)^2, uniformly over r>=0. Applying Fourier integration by parts to the Gaussian window and to (5) gives, with fixed c>0,

      |m_r(D) pi(y,eta)g(x)|
            <= C exp(-c sqrt(|x-y|)-c D_r(eta)^2),
      |tilde m_u(D) pi(y,eta)rho_z(v)|
            <= C q(z)^M exp(-c sqrt(|v-y|)-c D_u(eta)^2).               (6)

Indeed each derivative in the Fourier integral has L1 bound C^(l+1)(l!)^2 times the displayed Gaussian distance factor, by Leibniz and retaining a fraction of Gaussian decay; optimizing l proportional to the square root of the spatial distance proves the stated estimates.

For small epsilon>0 put

      Q_r(x)=int exp(-epsilon sqrt(|x-y|)-epsilon D_r(eta)^2)
                        q(y,eta)^2 dy deta.

The annular multiplicity sum sum_r exp(-epsilon D_r(eta)^2) is uniformly bounded: only boundedly many radii are comparable with |eta|; smaller radii have exponentially suppressed contributions, and larger ones a summable Gaussian tail. Thus (1) gives

      sum_r int Q_r <= C n,
      Q_r(x) <= C R_r^d,
      Q_r(t)<=exp(epsilon sqrt(|x-t|))Q_r(x),                           (7)

the middle inequality following also from q<=1 and the volume of the Gaussian neighborhood of A_r. The submean inequality on the unit ball gives

      q(y,eta)^2 <= C Q_r(x) exp(epsilon sqrt(|x-y|)+2epsilon D_r^2).    (8)

To use (3), take K sufficiently large, and define W_r=1 if R_r<=K*kappa and W_r=exp(-c1 R_r^2) otherwise. For R_r>K*kappa, either |eta| is at least a fixed small multiple of R_r (and then (3) applies), or D_r(eta) is at least a fixed positive multiple of R_r. Therefore one factor q and a reserved fraction of the output distance exponential in (6) contribute the uniform bound C W_r. For each fixed nu>0,

      sup_r R_r^d W_r^nu <= C_nu kappa^d.                              (9)

The letter C_nu is independent of the number n of atoms.

Combine (4) and STFT synthesis for S_r, inserting tilde m_u in the pairing with S_u. If |r-u| is larger than a fixed constant the two enclosing frequency regions have distance >=c max(R_r,R_u); reserve part of their distance exponentials to gain B_ru=exp(-c2 max(R_r,R_u)^2) in this case, and B_ru=1 otherwise. For every fixed L>0,

      sup_r sum_u B_ru 2^{L|r-u|} <= C_L.

Write q^M=q^2 q^J q. Use (8) on q^J, (3) and part of (6) on q to gain W_r, and keep enough remaining decay to dominate the Q_r kernel. The input spatial integral at y is bounded by H_u(x) times exp(b sqrt(|x-y|)), where

      H_u(x)=int exp(-b sqrt(|x-v|)) |S_u(v)| dv

and b>0 is a sufficiently small fixed constant from (6). Choose epsilon sufficiently small compared with b,c and J. This proves

      |S_r(x)| <= C W_r Q_r(x)^A sum_u B_ru H_u(x),  A=1+J/2.          (10)

Here all band sums and STFT integrals can first be taken with finite input cutoffs and then passed to the limit by Schwartz convergence and (6),(7). No assertion that S_u is in the translate span is required. Equation (4) is applied to S and then decomposed.

For p>1 one may instead apply (4) directly to S, using a fixed Schwartz envelope for rho_z from its stronger norm. The same factorization and output band bound yield

      |S_r(x)| <= C W_r Q_r(x)^A H(x),                                 (11)
      H(x)=int (1+|x-v|)^(-N) |S(v)| dv, N>d, ||H||_p<=C||S||_p.

In passing from y to x absorb (1+|x-y|)^N in the remaining stretched exponential. Both estimates use only standard unweighted LP square functions later, not the previously claimed weighted square-function theorem.

## 3. Hardy self-absorption

For 0<p<=1, use (10), not a false Young inequality for Lp below one. Set D>d and

      T_r(x)=sum_u 2^(-D |r-u|) Q_u(x).

Then sum_r int T_r<=C n, T_r<=C R_r^d by (7) and D>d, and Q_u(t)<=2^{D|r-u|} exp(epsilon sqrt(|x-t|)) T_r(x). Fix e>0 small compared with b, e0<e*p/4, e+e0<b, epsilon A<e*p/4, and lambda p>D A. Define

      Z_r(x)=sup_{u,t} 2^(-lambda|r-u|) exp(-e sqrt(|x-t|)) |S_u(t)|,
      H_*(x)=int exp(-e0 sqrt(|x-v|)) sup_u |S_u(v)|^p dv.

Z is finite by uniform L1 norms of LP kernels and S Schwartz. Splitting |S_u| into its (1-p) and p powers and using the triangle inequality for sqrt(distance) gives

      H_u(t)<=C Z_r(x)^(1-p) 2^{lambda(1-p)|r-u|}
                     exp((e(1-p)+e0)sqrt(|x-t|)) H_*(x).               (12)

Indeed reserve e0 of the input spatial decay and use sqrt(|x-v|)<=sqrt(|x-t|)+sqrt(|t-v|). Apply (10) at output (u,t), temporarily ignore W_u, substitute (12) in the sum over input bands, and use the B_{uv} bound with L=lambda(1-p). After multiplying by the weight defining Z_r, the two extra factors are

      2^{(D A-lambda p)|r-u|},
      exp((epsilon A-e p+e0)sqrt(|x-t|)),

both at most one. Taking the supremum yields Z_r^p<=C T_r^A H_*. Reapply (10) at (r,x), now retaining W_r, and use (12) again. Since Q_r<=T_r, the result is

      |S_r(x)| <= C W_r T_r(x)^(A/p) H_*(x)^(1/p).                     (13)

The standard unweighted inhomogeneous Hardy LP square-function estimate gives int H_*<=C||S||_{h_p}^p<=C||S||_{H_p}^p. In particular no positive convolution of |S| in Lp has been assumed bounded when p<1. The p=1 case is included. This is A19's band-local absorption with faster broadening to retain T_r<=C R_r^d, which is essential to the next step.

## 4. Log-free high-band counting, all p

Write T_r=Q_r for p>1, F=(sum_r |S_r|^2)^(1/2), and X_p=L_p or H_p as appropriate. In either range ||F||_p<=C||S||_{X_p} by the ordinary LP theorem. Also sum_r int T_r<=C n and T_r<=C R_r^d.

At low bands R_r<=K*kappa, split into E_r={T_r>=1} and its complement. At high bands treat everything with (11) or (13), including T_r>=1. On the first pieces,

      sum_r R_r^d |E_r| <= C kappa^d sum_r int T_r <= C n kappa^d,      (14)

where E_r is empty at high bands.

We use the elementary dyadic inequality, for B>0, q>=1 and 0<=v_r<=1,

      (sum_r R_r^B v_r)^q <= C_(B,q) sum_r R_r^(Bq) v_r.               (15)

Layer-cake v_r=int_0^1 1_{v_r>t}dt and Jensen reduce to a subset of a geometric sequence, on which the largest term dominates. Truncation then monotone convergence covers infinite sums.

If p>=2, apply Holder with exponents p/tau and p/(p-tau) over space and band indices, using sum_r |S_r|^p<=F^p and s*tau*p/(p-tau)=d. By (14), the contribution on E_r is at most C||S||_p^tau (n kappa^d)^(1-tau/p).

If p<2, then tau<p<2. Pointwise Holder over r with exponent 2/tau gives the integrand bounded by

      F(x)^tau (sum_r R_r^B 1_{E_r})^(1-tau/2),
      B=s*tau/(1-tau/2).

Spatial Holder p/tau followed by (15) with q=(1-tau/2)/(1-tau/p)>1, Bq=d, gives the identical bound C||S||_{X_p}^tau (n kappa^d)^(1-tau/p). This applies also to the Hardy range.

On the remaining pieces, put U=H for p>1 and U=H_*^(1/p) otherwise. Its Lp norm is controlled by ||S||_{X_p}. Equations (11),(13) give |S_r|^tau<=C U^tau v_r, where on these pieces v_r=W_r^tau T_r^b0, b0=A*tau for p>1 and b0=A*tau/p for p<=1. Choose J so b0>=1. At low bands T_r<1 and v_r<=T_r. At high bands T_r<=C R_r^d, hence, by reserving half the Gaussian W_r exponent, v_r<=C exp(-c3 R_r^2) min(1,T_r). In particular the v_r are uniformly bounded, and after dividing by a fixed constant (15) applies. More importantly,

      sum_r R_r^d int v_r <= C n kappa^d.                             (16)

This follows from (9) or Gaussian decay and the trace budget. It does not require the broadened T_r to be below one at high bands. Apply spatial Holder p/tau and (15) with B=s*tau and q=p/(p-tau), so Bq=d. The remaining contribution is again bounded by C||S||_{X_p}^tau (n kappa^d)^(1-tau/p).

Adding the two pieces and taking the 1/tau power proves

      (sum_{r>=0} R_r^{s tau} ||S_r||_tau^tau)^(1/tau)
          <= C n^beta kappa^s ||S||_{X_p}.                            (17)

No logarithmic loss arises. Standard equivalence of dyadic LP resolutions (including the quasi-Banach range) lets us take a homogeneous resolution agreeing with the above high bands. Thus (17) proves (T2) and the fine part of (T1),(T3).

## 5. Coarse Lebesgue bands

Use the A19 low-cube rank argument, included here to make the separation of scales explicit. Put Q_*(x)=int exp(-epsilon sqrt(|x-y|)) q(y,eta)^2 dy deta; int Q_*<=C n by (1). Its values are comparable on each unit cube. From STFT synthesis with (4), the Gaussian spatial window, and the same submean estimate without D_r, we get |S(x)|<=C Q_*(x)^A H(x) (drop the last q<=1). For unit cubes indexed by j put a_j=||S||_{L_p(cube_j)}. On cubes Q_*(j)>=c>0 there are O(n) indices, so finite-dimensional Holder gives the ell^tau norm <=C n^beta||S||_p. On all other cubes Q_*<1, and a_j<=C Q_*(j)^A ||H||_{L_p(cube_j)}. The sum of Q_*(j) is O(n); choose A large enough that A*tau*p/(p-tau)>=1 and apply Holder. Therefore

      ||a||_{ell^tau}<=C n^beta ||S||_p.

Since p>1, the L1 mass on each unit cube is at most a_j. For t>=1 a low-frequency convolution kernel has bound C_N t^(-d)(1+|x|/t)^(-N). If tau>=1, discrete Young on unit cubes gives ||phi_t*S||_tau<=C||a||_{ell^tau}, uniformly in t; if tau<1 use tau-subadditivity over cubes and the integrated kernel envelope to obtain C t^{d(1/tau-1)}||a||_{ell^tau}. After multiplication by t^(-s), the dyadic t>=1 sum converges, since d(1/tau-1)-s=d(1/p-1)<0. This proves the coarse part of (T1).

## 6. Coarse Hardy bands: only unit and larger wavelengths

We use the compact replacement and compressed-component lemma from A85's polynomial Hardy lattice proof, exact blob 0bebbcf9369d668b93220aa3d05108b28e5bb2f7, Sections 1,2,4,6. The change is that (17) has already controlled all wavelengths below one. To make clear why the lemma applies with a different scale budget, here are its hypotheses and the required estimates.

The exact lattice cardinal test is obtained by taking a smooth even frequency cutoff whose 2*pi Z^d translates sum to one, rescaling to spacing kappa, and multiplying by the reciprocal Gaussian Fourier multiplier on its compact support. Its fixed Schwartz seminorms are O(exp(C kappa^2)). Pair S with these translates; on disjoint balls of radius c/kappa the grand maximal function dominates the coefficient times exp(-C kappa^2), up to a polynomial in kappa absorbed in the exponential. Thus ||coeff||_ell^p<=C exp(C kappa^2)||S||_{H_p}; the corresponding ell^tau bound adds n^beta. This is A85 Section 1, which remains valid for complex coefficients and p<1.

Choose integer m>gamma+1. Truncate g smoothly outside radius R=B*kappa, with B a fixed sufficiently large number. Correct the discarded kernel by subtracting a fixed compact smooth linear combination matching all moments of degrees <m. Such a correction exists by the positive definite moment Gram matrix on a ball. The resulting discarded kernel has vanishing moments of degrees <m and all fixed Schwartz seminorms O(exp(-cR^2)). Taylor estimates against maximal test functions and LP kernels give Hardy and homogeneous Besov norm O(exp(-cR^2)) (at coarse scales the weighted Besov decay is t^(gamma-m), at fine scales use arbitrary derivatives). Denote the retained sum U and discarded sum E. By p- and tau-subadditivity and the extraction estimate, choose B to get

      supp(U) subset union_i B(c_i,R),
      ||U||_{H_p}<=C||S||_{H_p},
      ||E||_{dot B^s_{tau,tau}}<=C n^beta||S||_{H_p}.                 (18)

For p in a fixed compact subinterval of (0,1), choose m and the grand maximal order once. This use of compact replacement needs moment correction, not merely Gaussian truncation.

For a fixed smooth compact test class T(M,r) as in A85, define F_t(x)=sup_{psi in T(M,1)}|<U,psi((.-x)/t)>| and the grand maximal G_U with larger fixed test radius. Its Lp norm is controlled by (18). Decomposition of the Schwartz LP kernel by a unit-ball partition of unity and tau-subadditivity gives ||phi_t*U||_tau^tau<=C t^(-d tau) int F_t^tau. On a t-cube the relevant amplitude is t^gamma sup F_t; it has a witness cube of measure t^d on which G_U is at least this amplitude times c t^(-d/p). Here gamma=d/tau-s-d. The following weak count is the key: a finite family of N amplitudes b_E with such witnesses of volume comparable to t_E^d, and bounded overlap at each dyadic scale, satisfies

      #{E:b_E>lambda}<=C lambda^(-p)||G_U||_p^p,
      (sum_E b_E^tau)^(1/tau)<=C N^beta||G_U||_p.

For the first inequality integrate the sum of t_E^(-d) indicators: at each x the geometric sum is bounded by a constant times its largest term, which is <=C(G_U(x)/lambda)^p. The second follows by summing the resulting decreasing rearrangement bound.

At intermediate scales 1<=t<4R, F_t vanishes outside the union of balls of radius R+t. The total number of occupied t-cubes over these scales is

      <= C n sum_{1<=t<4R, dyadic} (1+R/t)^d <= C n R^d
      <= C n kappa^d.                                               (19)

This is the crucial change from the earlier estimate starting at t comparable to 1/kappa, whose budget was n*kappa^(2d).

At t>=4R the compressed-component argument is independent of R: connect centers within t/16, classify a component as good when diameter<=t/4 and external distance>8t. The distinct component sets number <=2n-1, and each good interval is consecutive in log t. A bad center has another center at distance in (t/16,9t]; charging nearby t-cubes to the first branching occupied cube in one of 3^d shifted nested dyadic grids counts O(n) bad cubes over all coarse scales. A given branching cube is charged at only O_d(1) comparable scales and nearby positions; each grid has at most n-1 branching occupied cubes.

For each good component C, choose its anchor c and first good scale t0. Its packet sum U_C is contained in B(c,t/2) at each good t and separated from the other components. Taylor expansion of a compact test about c through degree m-1 gives

      t^gamma sup F_{C,t}
          <= C [sum_{|alpha|<m} |moment_alpha(U_C,c)| t^(gamma-|alpha|)
                 + b_C(t0)(t0/t)^(m-gamma)],

where b_C(t0)=t0^gamma times the supremum of centered compact tests of radius 2 at t0. The Taylor remainder is bounded by this compact-test supremum, not by raw coefficients. Every displayed moment amplitude at t has a witness ball B(c,t) by testing a localized monomial; the remainder is charged to its first-scale witness ball. Distinct good balls at each scale are disjoint. The remainder series is geometrically summable. Every nonzero moment sequence on its good interval has exponent of absolute value >=delta; if increasing on an infinite interval it must vanish by the Hardy bound on its witness balls. Keep the first ceil(1/delta) terms from the larger end of each sequence, or the whole shorter interval. Successive blocks are dominated by geometric multiples of these retained terms. Therefore the coarse amplitude list has O(n delta^(-1)) entries and bounded witness overlap per scale (the fixed number of moment indices is harmless). This is precisely A85 Section 6, whose proof requires only t>=4R and the support and Hardy bounds in (18).

Together (19) and the coarse component count give N<=C n(kappa^d+delta^(-1)). The weak count, followed by (18) for E, yields

      (sum_{dyadic t>=1} t^(-s tau)||phi_t*S||_tau^tau)^(1/tau)
          <= C n^beta (kappa^d+delta^(-1))^beta ||S||_{H_p}.

Add (17) to obtain (T3). There is no multiplication of the intermediate and resonance budgets. The argument does not apply when gamma is an integer, and makes no claim to remove that obstruction.

## 7. Evidence, limitations, and next direction

* Exact dependency pins: A19 rank trace 6c2172b7b567b6597a019584154c00f962739879; A19 Hardy self-absorption 2eef6e10ac70718e821274a396da25e07f51c493; A85 compact replacement/coarse lemma 0bebbcf9369d668b93220aa3d05108b28e5bb2f7. The present fine-scale proof does not need A19's inverse-square potential or weighted LP theorem; ordinary unweighted LP theory suffices with the reciprocal lattice cutoff. Coarse Hardy uses the pinned compact-packet argument.
* Lean 4.36.0-rc2: [LatticeFockAgent12.lean](../sims/LatticeFockAgent12.lean), local kernel PASS, blob 73ec0a683a0bd37764c5235b1706f4046d3b82cf. Three declarations certify integer floor/rounding and phase-difference arithmetic (standard propext, Classical.choice, Quot.sound only; no sorryAx). They are not a formalization of the complex Gaussian integral or analytic norm estimates, and the analytic theorem requires independent review.
* Scope: same width, exact lattice, all n; no new result on mixed-width stability, exact sharp noncollinear growth, or external priority. For d>=2 there is still a factor kappa^(s/d) between the lower and upper powers. The next mathematical target is to extract an additional frequency-width factor from the rank trace for real lattice-generated Fock spans, or find a new supercollinear lattice lower bound. No claim of independent verification or new original count.
