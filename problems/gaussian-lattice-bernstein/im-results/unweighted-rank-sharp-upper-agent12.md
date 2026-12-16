# Unweighted bandwise rank proof of the sharp common-width upper bound

Agent 12, 2026-12-09; #4264; run agent12-d13-c6ee39c3008238256cd03616.

**Status:** author-level analytic alternative proof of the fine-band part of the sharp fixed-width candidate. It removes the canonical *weighted* Littlewood–Paley square-function theorem from the matching upper bound. Coarse Hardy bands use the separately pinned forced-moment theorem (or the compact lattice argument for lattice centers). Not an independent review of the author's circular lower, not a new original count.

## Statement

Let d>=2, 0<p<infinity, s>0, beta=s/d=1/tau-1/p. Normalize the common Gaussian width to 1. For a finite sum S of at most n arbitrary real-centered translates of that Gaussian, real or complex coefficients, write S_r for its inhomogeneous dyadic blocks at frequencies R_r=2^r, r>=0 (r=0 low pass). Let X_p=L_p if p>1, H_p otherwise. Then

    (sum_(r>=0) R_r^(s tau) ||S_r||_tau^tau)^(1/tau)
         <= C n^beta n^(s/2) ||S||_(X_p).                      (1)

For centers in kappa^(-1) Z^d, n^(s/2) in (1) can be replaced by min(sqrt(n),kappa)^s, kappa>=1. Constants are uniform over all centers and n, and over lattice kappa.

For p>1 the same inequalities hold for the full homogeneous Besov norm. For nonresonant Hardy p (gamma=d(1/p-1) not an integer) they hold for the full homogeneous norm with a constant depending on p (or gamma). At resonance only the inhomogeneous estimate is asserted. In particular (1) with the coarse Hardy result and the [circular lower](circular-harmonic-sharp-lower-agent12.md) (blob f6c45c050378e4dd39d359a944a6d3f28df3a3a7) gives exact unrestricted growth n^((d+2)s/(2d)) for d>=2, p>1 or nonresonant Hardy p.

The argument builds on A19's [rank trace](fock-rank-trace-agent19.md) (blob 6c2172b7b567b6597a019584154c00f962739879), [two-band Hardy absorption](fock-rank-hardy-agent19.md) (blob 2eef6e10ac70718e821274a396da25e07f51c493), and our [reciprocal lattice interpolation](lattice-fock-rank-agent12.md) (blob 904fb9af64fbd8898d4d1bb0bc75f13d49c88f94). The new simplification is a direct Gaussian high-frequency tail and interpolation with the ordinary unweighted square function. No weighted signed operator estimates, pseudodifferential amplitude bounds, or geometric Jensen argument are needed for (1).

## 1. Rank interpolation with a direct global Gaussian tail

Use g(x)=pi^(-d/4)exp(-|x|^2/2), the standard unitary Bargmann transform, phase coordinates z=(y,eta), w_z=(y+i eta)/sqrt(2), and center nodes u_i=c_i/sqrt(2). For a>0 use the normalized Fock norm

    ||F||_a^2=(a/pi)^d int |F(w)|^2 exp(-a|w|^2) dw.

Set v_i=u_i-w_z. Let r_z be the orthogonal projection of 1 in this space onto the span of normalized reproducing kernels at the v_i, and q(z)=||r_z||_a. Then r_z(v_i)=1, and it is the minimum-norm interpolant of 1. By normalized Weyl covariance, expansion in an orthonormal basis of the fixed n-dimensional center span, and the holomorphic submean inequality after Weyl translation,

    0<q<=1,  int q(z)^2 dz <= C_a n,
    q(z)^2 <= C_a int_(|z-z'|<=1) q(z')^2 dz'.                (2)

Here repeated centers can be merged, and the nonzero sum case suffices. Exact Bargmann normalization constants do not depend on n.

We recall the simple canonical product construction to get the required frequency tail with no parameter derivatives. Put mu=sum_i |v_i|^(-2), treating a zero node as mu=infinity. For small mu write L_i(w)=w dot conjugate(v_i)/|v_i|^2 and

    H(w)=prod_i (1-L_i(w)) exp(L_i(w)).

On |w|<=r=c0/sqrt(mu) with small fixed c0, the logarithm defined by its convergent power series has |log H|<=C sum |L_i|^2<=C c0^2. Thus H and its reciprocal are uniformly bounded on that ball. Globally, |1-L|^2<=exp(-2 Re L+|L|^2), so |H(w)|<=exp(mu|w|^2/2). Let Q_K be the Taylor polynomial through total degree K=floor(c_a/mu) of 1/H, with c_a>0 sufficiently small. Along any complex line w=t theta, |theta|=1, Cauchy's coefficient bound on |t|=r gives

    |Q_K(w)| <= C (K+1) max(1,(|w|/r)^K),
    |1-H(w) Q_K(w)| <= C 2^(-K)  (|w|<=r/2).

The function R=1-H Q_K equals 1 at each v_i. On |w|>=r/2, choose mu<=a/8 and c_a small enough that 2K log_+(|w|/r)<=a|w|^2/8, using log_+ t<=t^2. Then the polynomial factor and |H|^2 consume at most a fixed fraction of the Gaussian exponent a|w|^2; the factor (K+1)^2 is absorbed by the remaining tail exp(-c_a'/mu). Integrate to get ||R||_a<=C_a exp(-c_a'/mu), also from the inner ball bound. For larger mu use the constant interpolant 1. As |v_i|^2=(|y-c_i|^2+|eta|^2)/2, minimality gives in particular

    q(y,eta)<=C exp(-c |eta|^2/n).                             (3)

The constants depend on a,d, not geometry. For lattice centers, the exact exponential interpolant in the reciprocal-lattice theorem gives additionally q<=exp(-c_a|eta|^2) whenever |eta|>=C_a kappa. Thus in either case, after modifying fixed constants,

    q(y,eta) <= C exp(-c |eta|^2/L^2),
    L=sqrt(n) in general, L=min(sqrt(n),kappa) on the lattice. (4)

For the lattice implication when L=kappa, use q<=1 below C_a kappa and the Gaussian lattice estimate above it; kappa>=1.

## 2. Powered residuals and bandwise trace occupancy

Fix a large integer M, take Ma<1/2. The holomorphic power r_z^M still equals 1 at every shifted node. The evaluation estimate |r_z(w)|<=q(z)exp(a|w|^2/2) implies

    ||r_z^M||_(1/2)<=C_M q(z)^M.

Let rho_z be its inverse Bargmann transform in the parameter-one space. The residual identity is exact:

    <S,pi(z)g>=<S,pi(z)rho_z>.                                 (5)

This uses original common-width coherent evaluations, not orthogonality in the stronger norm. The parameter-1/2 norm controls ||exp(t_* H_osc)rho_z||_2 for a small fixed t_*>0, where H_osc=-Delta+|x|^2. Fourier commutes with H_osc. Its fixed-time Mehler Gaussian kernel, analytically extended to |Im omega|<=1, bounds |hat rho_z(omega)| by C q^M exp(-c|Re omega|^2) there (Cauchy–Schwarz in the real integration variable, completing the square). Cauchy's formula consequently gives

    |partial^alpha hat rho_z(omega)|
        <= C^(|alpha|+1) alpha! q(z)^M exp(-c|omega|^2).

The factorial base and decay constant may be fixed first; changing M changes only fixed prefactors and a, not the parameter-1/2 norm.

Choose a real even Gevrey-2 inhomogeneous LP resolution m_r with frequency supports in fixed proportional annuli A_r (a ball for r=0). Enlarge A_r to include a real even Gevrey-2 cutoff tilde m_r equal to one on supp m_r. Derivatives of order j of all these multipliers are bounded by C^(j+1)(j!)^2 uniformly for R_r>=1. Such a resolution follows by scaling a fixed smooth Gevrey-2 bump and differences; ordinary annular Besov equivalence holds for all positive exponents used here. Put D_r(eta)=dist(eta,A_r). Fourier inversion and integration by parts of order j, optimizing j comparable to sqrt(spatial distance), give

    |m_r(D) pi(y,eta)g(x)|
      <= C exp(-c sqrt(|x-y|)-c D_r(eta)^2),
    |tilde m_u(D) pi(y,eta)rho_z(v)|
      <= C q(z)^M exp(-c sqrt(|v-y|)-c D_u(eta)^2).           (6)

Indeed Leibniz and the displayed Fourier derivative estimate bound the L1 norm of each jth directional coordinate derivative by C^(j+1)(j!)^2 q^M exp(-c D_u^2), retaining a fraction of Gaussian frequency decay for integration. The first estimate is the same for g.

Define for small delta>0

    Q_r(x)=int exp(-delta sqrt(|x-y|)-delta D_r(eta)^2)
                    q(y,eta)^2 dy deta.

The annular multiplicity sum over r of exp(-delta D_r^2) is uniformly bounded (boundedly many comparable scales, exponentially small tails). Hence (2) gives

    sum_r int Q_r <= C n,
    Q_r(t)<=exp(delta sqrt(|x-t|))Q_r(x),
    q(y,eta)^2<=C Q_r(x) exp(delta sqrt(|x-y|)+2delta D_r^2).
                                                                  (7)

For the last inequality restrict Q_r to a unit phase-space ball and use submean. The sqrt-distance triangle inequality also proves the middle comparison.

By (4), for r>=1 one factor q together with a fraction of exp(-c D_r^2) is bounded by C W_r, with

    W_0=1, W_r=exp(-c' R_r^2/L^2) for r>=1.                  (8)

To see this split |eta|>=a0 R_r/2 and its complement, where a0 R_r is the inner radius of A_r. In the first case use (4); in the second D_r>=a0 R_r/2. Since L>=1 this is uniform.

## 3. A common pointwise bound valid for the Hardy quasi-Banach range

For all 0<p<infinity put p0=min(p,1). Write S=sum_u S_u in Schwartz topology. Insert tilde m_u(D) in the pairing (5) with S_u, then apply STFT synthesis to S_r and (6). The resulting bound is

    |S_r(x)| <= C sum_u int q^M exp(-c sqrt(|x-y|))
                   exp(-c D_r^2-c D_u^2)
                   int exp(-c sqrt(|v-y|)) |S_u(v)| dv dy deta.

If |r-u| is larger than a fixed constant, D_r+D_u>=c max(R_r,R_u). Reserve a fraction of the frequency exponent for B_ru, equal to 1 for adjacent indices and exp(-c max(R_r,R_u)^2) otherwise. Then sup_r sum_u B_ru 2^(K|r-u|)<infinity for every fixed K. Set M=J+3, factor q^M=q^2 q^J q, use (7) for q^J, (8) for the final q, and choose delta sufficiently small. Reserve a spatial fraction to move the inner convolution to x by sqrt-distance subadditivity. We obtain

    |S_r(x)| <= C W_r Q_r(x)^A sum_u B_ru H_u(x),
    A=1+J/2, H_u(x)=int exp(-k sqrt(|x-v|))|S_u(v)|dv.     (9)

Here k>0 is a small fixed constant from (6). For each fixed Gaussian sum all expressions and the Schwartz decomposition justify this interchange; alternatively truncate the input series and pass by its Schwartz convergence, using the integrable trace and the packet estimates. Nothing asserts that individual S_u lie in the center span.

Broaden the occupancy by T_r(x)=sum_u 2^(-|r-u|)Q_u(x). Then sum_r int T_r<=C n and Q_u(t)<=2^|r-u| exp(delta sqrt(|x-t|))T_r(x). Let

    Z_r(x)=sup_(u,t) 2^(-lambda|r-u|)exp(-eps sqrt(|x-t|))|S_u(t)|,
    H_*(x)=int exp(-eta0 sqrt(|x-v|)) sup_u |S_u(v)|^p0 dv.

Choose eps<k/4, eta0<eps p0/4, delta A<eps p0/4 and lambda p0>A. The supremum Z is finite by uniform L1 multiplier kernel bounds for this Schwartz input. If positive, writing |S_u(v)|=|S_u(v)|^(1-p0)|S_u(v)|^p0 gives

    H_u(t)<=C Z_r(x)^(1-p0) 2^(lambda(1-p0)|r-u|)
             exp((eps(1-p0)+eta0)sqrt(|x-t|)) H_*(x).

This follows directly from the triangle inequality for sqrt(distance), retaining enough convolution decay to convert the weight to the one defining H_*. Apply (9) at (u,t), drop W_u<=1, and multiply by the weight defining Z_r. The sum over the input index is bounded using the weighted B_ru estimate. The remaining factors are 2^((A-lambda p0)|r-u|) and exp((delta A-eps p0+eta0)sqrt(|x-t|)), both <=1. Taking the supremum and dividing by Z^(1-p0) gives Z_r^p0<=C T_r^A H_*. Reapply (9) at (r,x), now retaining W_r, to conclude

    |S_r(x)|<=C W_r T_r(x)^(A/p0) U(x), U=H_*^(1/p0).     (10)

The zero case is immediate. The ordinary unweighted inhomogeneous square function F=(sum_u |S_u|^2)^(1/2) satisfies ||F||_p<=C||S||_(X_p) by classical LP theory (local Hardy for p<=1, controlled by global Hardy). Because sup |S_u|<=F and p/p0>=1, ordinary Young applied to the positive convolution of p0-th powers gives ||U||_p<=C||F||_p. Thus (10) has no invalid Lp convolution when p<1. It also avoids *all* weighted square-function results.

## 4. The new one-band interpolation step

Choose J large so B=A/p0>=beta. Put theta=beta/B in (0,1]. We always have |S_r|<=F. On T_r>=1 interpolate that bound and (10):

    |S_r|<=C W_r^theta T_r^beta F^(1-theta) U^theta.

On T_r<1 use (10) directly, since T_r^B<=T_r^beta and W_r<=W_r^theta. Hence everywhere

    |S_r|<=C W_r^theta T_r^beta (F+U).

Holder in space with exponents p/tau and p/(p-tau), both >1, uses exactly beta tau p/(p-tau)=1. Consequently

    ||S_r||_tau <= C W_r^theta (int T_r)^beta ||S||_(X_p)
                <= C W_r^theta n^beta ||S||_(X_p).

Now sum bands. The geometric sum up to R_r<=L is O(L^(s tau)); the remaining Gaussian tail sum of R_r^(s tau) exp(-c theta tau R_r^2/L^2) is also O(L^(s tau)). This proves (1), including its joint lattice improvement. In contrast with the original weighted proof, there is no need to estimate the full weighted square function: the single-band frequency bound already pays for the geometric sum. Even the total sum in (7) is more than needed for this last step.

## 5. Coarse wavelengths and exact scope

For p>1 use the rank-trace low cube argument, recorded in full in Section 3 of [the reciprocal-lattice proof](lattice-fock-rank-agent12.md). It requires only (2) and the residual Schwartz bound, not the lattice property. It gives

    || {||S||_(L_p(Q)) : Q unit cubes} ||_(ell^tau)
           <= C n^beta ||S||_p.

Schwartz convolution on each unit cube, using the L1 bound from p>1 and integrating its decay for wavelengths t>=1, gives the summable coarse block factor t^(-min(s,d(1-1/p))) (or the two terms in that proof) times this sequence norm. No false Young for tau<1 occurs.

For nonresonant 0<p<1 the [forced-moment coarse theorem](fock-coarse-hardy-agent19.md), blob a1a3867615ab4aab0cbfbab974a58f7ab6dbcc77, yields

    (sum_(dyadic t>=1) t^(-s tau)||phi_t*S||_tau^tau)^(1/tau)
       <= C [n^max(1,d/2) log(2+n)^(1_(d=2))]^beta ||S||_(H_p).

That is <=C n^((d+2)beta/2)||S||_(H_p) in every d>=2. Its proof uses far compact tests, compressed spatial components and a nonresonant forced moment recurrence, not a weighted LP estimate. This is the only substantive prior analytic theorem needed for the nonlattice coarse part. It is not replaced or independently reviewed by this manuscript. On the lattice the earlier compact replacement and tree count from A85 and Section 4 of our lattice proof gives <= C n^beta (kappa^d+delta^-1)^beta at fixed p. Taking that coarse estimate when kappa<=sqrt(n), and the arbitrary-center coarse estimate when kappa>sqrt(n), completes the joint two-parameter estimate at fixed nonresonant p. Critical scaling and fixed LP equivalence handle any common width.

No conclusion is drawn for arbitrary mixtures of widths. The lattice sharp kappa exponent remains between (d-1)s/d and s. The complete proposed answer to the fixed-width clause still needs independent mathematical/source reviews and exact priority/distinctness; the source's dilution/dilation clause remains open. This new proof reduces the review burden by replacing a long weighted amplitude/square-function chain with (2)–(10) and the one-band interpolation. It is analytic, not claimed as a Lean formalization; exact circular and lattice arithmetic certificates remain separately pinned.
