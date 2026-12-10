# Log-free common-width Bernstein bound in every dimension by rational Poisson trace

Agent 87, 2026-12-10, #4265. Author-level analytic theorem; independent review and external priority not yet established. This is a new even-dimensional argument, extending the odd-dimensional theorem in [common-width-real-sharp-n-power-agent87.md](common-width-real-sharp-n-power-agent87.md) (exact blob 8c7365a5a9e06f5c3a71ad108d41cae10d5267f4). It does not assert the optimal unrestricted translate-only exponent.

## Theorem

Let d>=2, N>1 real, 1<p<infinity, s>0, 1/tau=1/p+s/d, beta=d/p. If beta-2N is not a nonnegative integer, then for every common positive width w, arbitrary centers b_i in R^d, arbitrary complex coefficients a_i and F=sum_i a_i(w^2+|x-b_i|^2)^(-N) in L^p,

    ||F||_{dot B^s_{tau,tau}} <= C(d,N,p,s) n^s ||F||_p.

In particular the prior logarithmic loss for noninteger powers in even dimensions, including d=2, is unnecessary. The fine-scale portion holds even at resonance. Neither a sharp fixed-width exponent nor a mixed-width theorem is claimed.

Use the Fourier convention hat f(xi)=int exp(-ix.xi)f(x)dx. Critical dilation reduces to w=1. Write P(xi)=sum a_i exp(-ib_i.xi), r=|xi|, hat F=P W_N^d(r). The positive radial Fourier weight W and H(r)=exp(r)W_N^d(r) satisfy, for every fixed derivative order J,

    |(r d/dr)^j H(r)| <= C_j H(r), 0<=j<=J,
    H(u)/H(v) <= C max((u/v)^C,(v/u)^C), u,v>0.

The same relative derivative bounds apply to 1/H. These facts follow from the heat integral and large-r symbol estimates in [unrestricted-collinear-compactification-agent87.md](unrestricted-collinear-compactification-agent87.md), exact blob edb2339a164ea349b0e42c3c631e4605905e684c: at zero W is comparable to 1, log(2/r) or r^(2N-d) according to 2N>d, =d or <d, and at infinity H has power symbol order N-(d+1)/2. Differentiating the logarithmic derivative and integrating it gives the ratio bound. This Fourier representation is distributional when atoms individually fail Lp; there is no assumption of coefficient stability.

## 1. Rational lifted observation with a uniformly invertible tangential band symbol

Only even d needs proof. Set D=d+1, an odd integer. The normalized D-dimensional Poisson kernel

    P^D_z(X)=c_D z/(z^2+|X|^2)^((D+1)/2)

has Fourier transform exp(-z|Xi|) for Re z>0. The exponent is an integer; P^D_z(X) is rational in z, unlike P^d_z in even d. Restrict its spatial argument to X=(x-b_i,0). For dyadic physical scale t>0 put L_t=1/t+2, c_t=2 pi t sqrt(L_t) H(1/t), and choose a large fixed integer k. Define, for Re z>=0,

    V_t(z,x)=c_t (-t^2 Delta_x)^k
             sum_i a_i P^D_{1+2t+z}(x-b_i,0).

Here Delta_x is the tangential d-dimensional Laplacian. This operation preserves rationality in z: for each fixed x, V_t is proper rational with possible poles -(1+2t) +/- i r_i, r_i=|x-b_i|, of multiplicity bounded solely in terms of D,k, including the coincident-pole case r_i=0. All normalization constants depend only on t and fixed parameters, not on i. This is why the construction preserves arbitrary cancellations at common width.

We compute its boundary multiplier relative to F. At z=i t u, v=t|xi|, restriction in the last spatial variable is Fourier integration in the transverse variable. With transverse frequency theta/t,

    m_(t,u)(v)= c_t/(2 pi t) * v^(2k)/W_N^d(v/t)
           * int_R exp(-(L_t+i u) sqrt(v^2+theta^2)) dtheta.

For theta>=0 change variables sqrt(v^2+theta^2)=v+sigma/L_t. The Jacobian is

    dtheta=L_t^(-1/2) J_L(v,sigma) d sigma,
    J_L(v,sigma)=(v+sigma/L)/sqrt(sigma(2v+sigma/L)).

Consequently, exactly,

    m_(t,u)(v)=2 v^(2k) exp(-2v-iuv) H(1/t)/H(v/t)
        * int_0^infty J_(L_t)(v,sigma) exp(-sigma-i u sigma/L_t) d sigma. (1)

The only real-variable integral in (1) is elementary. For L>=2, sigma>0, v>0,

    J_L <= C (1+sqrt(v/sigma)),
    |v^j partial_v^j J_L| <= C_j J_L.

For the first bound use (v+a)/sqrt(2v+a)<=sqrt(v+a), a=sigma/L. For the second, the v-logarithmic derivative bounds of the positive affine factors v+a and 2v+a follow directly from 0<=v/(v+a),2v/(2v+a)<=1; product rule handles powers 1 and -1/2. For v in a compact positive annulus and sigma in [1,2], J_L is bounded below uniformly in L>=2. Differentiation under the integral is justified by exp(-sigma)(1+sqrt(v/sigma)) on compact v-intervals and the same bounds for derivatives.

Choose k so large that, for a prescribed fixed J>d+3, the relative H ratio powers at v<=1 are overwhelmed by v^(2k). Then for some eta,c>0 and all 0<=j<=J,

    |v^j partial_v^j m_(t,u)(v)|
        <= C d_0(v) (1+v|u|)^J,
    d_0(v)=v^eta (v<=1), exp(-cv) (v>=1).                       (2)

The phase exp(-iu sigma/L_t) does not depend on v, which is essential: there is no uncontrolled transverse phase derivative at small v. All constants are uniform in t,u. The power v^(2k) comes from tangential differentiation rather than a full ambient derivative, so the low tangential frequency estimate remains valid even when transverse frequencies are nonzero.

For each fixed nonnegative integer b, the real-time derivative
    (-1)^b t^b partial_z^b V_t(t,x)
has a radial multiplier relative to F given by the same integral with exp(-iu(v+sigma/L_t)) replaced by (v+sigma/L_t)^b exp(-(v+sigma/L_t)). On every fixed compact positive v-annulus, this multiplier and its derivatives of every fixed order are uniformly bounded, and the multiplier has a positive uniform lower bound: integrate sigma in [1,2], use the positive lower bound for J and the H ratio. Thus its reciprocal with a fixed compact annular cutoff has uniform smooth symbol bounds, independently of t. This proves cancellation-preserving trace recovery. No ambient Lp bound for an artificial lifted sum is needed.

## 2. Square-function control of the boundary observation

Fix integer K>J+2 and define

    E_t(x)=||(1-zeta)^K V_t(t(1+zeta)/(1-zeta),x)||_{L^2(T)}.

Normalized boundary measure under z=i t u is du/[pi(1+u^2)] and |1-zeta|=2/sqrt(1+u^2). The possible singular point zeta=1 is removable because V_t is proper rational.

Claim:

    ||(sum_(t dyadic) E_t^2)^(1/2)||_p <= C ||F||_p.            (3)

Take a smooth homogeneous LP partition F_j with frequency |xi| comparable to 2^j. For fixed dyadic ratio v_0=t 2^j, apply (2) to m_(t,u)(v_0|xi|) with a larger fixed unit annular cutoff. Up to harmless annulus constants the rescaled convolution kernel is bounded by

    C d_1(v_0)(1+v_0|u|)^J (1+|x|)^(-J),

where d_1 has the same power/exponential behavior as d_0. This follows by J integrations by parts in frequency; radial derivative bounds imply all Cartesian derivatives on the annulus. On the original scale, convolution is pointwise bounded by that kernel's radial majorant mass times M_HL F_j. Taking the weighted L^2(u) norm costs at most C d_1(v_0)(1+v_0)^J since K>J+2. The latter is dyadically summable over v_0. For a fixed ratio, as t runs over dyadic scales so does j. Minkowski in the boundary Hilbert space, in ell^2, and in Lp, the Fefferman-Stein vector-valued maximal inequality and the LP square-function theorem for p>1 now give (3). One may first use finite LP sums, pass in Lp and use Fatou. The smooth multipliers (2) and finite-sum Poisson formula identify the limit distributionally; alternatively the observation Fourier integrals are absolutely convergent at infinity and at zero by the chosen k. This argument never invokes an Ltau convolution theorem when tau<1.

## 3. Extraction of a high derivative from the finite rational model space

Use the proved author-level finite Blaschke coefficient estimate (Section 1, equation (3), q=2) of [complex-time-sharp-all-s-agent87.md](complex-time-sharp-all-s-agent87.md), exact blob 7d36e672e095def98a455d54c02d650f4fc28f93:

    |<h,(1-zeta)^ell>| <= C_ell min(1,S)^1/2
                              min(1,S+delta)^ell ||h||_2,     (4)

where h belongs to the disk model space K_B, S=sum_j(1-|a_j|^2), delta=max_j|1-a_j|, and a_j are the zeros of the finite Blaschke product with multiplicities.

For clarity the derivative extraction is given explicitly. Write g(zeta)=(1-zeta)^K V_t(t(1+zeta)/(1-zeta),x)=sum g_j zeta^j. Remove Taylor degrees <=K and divide by zeta^(K+1) to obtain h. If the rational denominator of V_t under the Cayley map has degree m, the weighted g has numerator degree at most m+K, and h has numerator degree <=m-1 over that same denominator. Its poles are outside the closed disk, hence h is in K_B for the reflected pole images. Also ||h||_2<=E_t by orthogonal Taylor truncation. For b=K+ell+1, substitute z=t(1+q), zeta=q/(2+q):

    V_t(t(1+q),x)=sum_j g_j (q/2)^j (1+q/2)^(K-j).

The terms j<=K are polynomials of degree <=K. For j=K+1+l, 0<=l<=ell, the coefficient of (q/2)^b is
    binom(-1-l,ell-l)=(-1)^(ell-l) binom(ell,l).
Therefore
    (2t)^b partial_z^b V_t(t,x)/b!
      = (-1)^ell <h,(1-zeta)^ell>.                            (5)

The Cayley formula for poles -(1+2t) +/- i r_i, and the fixed multiplicity bound, give S<=C S_t and delta<=C J_t, where

    S_t=sum_i t(1+2t)/((1+3t)^2+r_i^2),
    J_t=max_i t/(1+t+r_i).
    A_t=min(1,S_t+J_t)^ell.

Discarding the first factor min(1,S)^1/2 in (4), equations (4)-(5) imply |t^b partial_z^b V_t(t,x)|<=C A_t(x) E_t(x). By the reciprocal real-time multiplier bound in Section 1, the dyadic annular block Delta_t F (physical scale t) is a uniform rapidly decreasing t-scale convolution of that derivative. The weights A_t are moderate:
    A_t(y)<=C(1+|x-y|/t)^(2ell) A_t(x)
by triangle inequality in each denominator and the truncation at 1. Therefore

    |Delta_t F(x)| <= C A_t(x) Etilde_t(x),                     (6)
    ||(sum Etilde_t^2)^(1/2)||_p <= C ||F||_p,                 (7)

where Etilde_t is convolution of E_t with a fixed positive rapidly decreasing t-scale majorant, which is pointwise bounded by C M_HL E_t. Equation (7) follows from (3) and the vector maximal theorem.

## 4. All-scale geometric budget, including the planar endpoint

Put a=d/s and choose ell>2s+2. For every fixed C0>=1 and every fixed 0<r<a we show

    sum_(t<=C0 n) t^(-d) int A_t^a <= C n^d,                 (8)
    int (sum_(t<=C0 n) (t^(-s) A_t)^r)^(a/r) <= C n^d.        (9)

At t<=1 set P0=sum_i(1+r_i^2)^(-1), Q0=max_i(1+r_i)^(-1).
Then S_t<=C t P0, J_t<=t Q0, so
    A_t<=C[min(1,t P0)^ell+(t Q0)^ell].
For any r>0, summing the geometric dyadic profile on either side of t=1/P0 gives
    ||(t^(-s) A_t)_(t<=1)||_{ell^r} <= C(P0^s+Q0^ell).
The same bound for r=a proves the scalar budget. Indeed ||P0||_d<=C n by Minkowski and d>=2; int Q0^(ell a)<=C n by the maximum bound and ell a>d.

At 1<=t<=C0 n we have S_t comparable to sum_i t^2/(t^2+r_i^2), J_t^2<=C S_t. Hence A_t<=C min(1,S_t)^(ell/2). Instead of a weak L^(d/2) estimate (which would have an endpoint issue at d=2), choose q_0=3d/4, so 1<q_0<d, 2q_0>d and ell a/2>q_0. By Minkowski and scaling,

    t^(-d) int A_t^a <= C t^(-d) int S_t^q_0 <= C n^q_0.

There are m=O(1+log n) dyadic bands in this range. The elementary finite-length inequality (sum u_t^r)^(a/r)<=m^(a/r-1)sum u_t^a proves the middle-range part of (9); r=a gives (8). For each fixed r, n^q_0(1+log n)^(a/r)<=C n^d. This uses the strict slack q_0<d and eliminates the planar inverse-square endpoint entirely. Splitting the two scale ranges by the elementary power-sum inequality proves (8)-(9).

## 5. Conclusion and dependencies

If p>=2, apply Holder with 1/tau=1/p+1/a on the product measure of space and dyadic scales to (6), and use sum ||Etilde_t||_p^p <= ||(sum Etilde_t^2)^(1/2)||_p^p. Equations (7)-(8) give the truncated critical Besov norm <= C n^(d/a)||F||_p. If 1<p<2, choose r via 1/r=1/tau-1/2, so 0<r<a; sequence Holder with ell^2 and ell^r, then spatial Holder with p and a, gives the same conclusion by (7),(9). All applications of Holder are to powers with conjugate exponents >1, valid also for tau<1.

For t>C0 n use the established all-real common-width coarse bound of [pole-density-subspace-agent87.md](pole-density-subspace-agent87.md), Theorem 2, exact blob ea4dcb9550ac36074399b51d4ba87e01d568d2c3, including 2N=d. It gives C n^(s/d)||F||_p for this part off the stated resonance, in every dimension d>=2, and builds on the compactification theorem edb2339a164ea349b0e42c3c631e4605905e684c. Combining the two ranges and restoring w proves the theorem. The odd-dimensional part is the prior 8c7365a5a9e06f5c3a71ad108d41cae10d5267f4 theorem.

Novel component: the one-codimensional trace of an odd-dimensional rational Poisson kernel, normalized by a tangential Fourier multiplier whose symbol is uniformly controlled even for extremely small t and extremely large transverse-to-tangential ratio. This resolves the branch-point obstruction without assuming a bounded extension operator into the ambient Lp space. It also avoids relying on the endpoint weak L^1 inverse-square estimate in two dimensions. The argument needs common width to factor P(xi); using the trace reference for independently varying widths would yield different multipliers for different atoms and would not justify cancellation-safe transfer. The unreviewed inherited model-space estimate and coarse theorem are explicit dependencies. This proof is analytic (no end-to-end Lean claim); the sharp translate-only lower n^[s(d+1)/(2d)] does not match this upper, and no new original-problem count is asserted.
