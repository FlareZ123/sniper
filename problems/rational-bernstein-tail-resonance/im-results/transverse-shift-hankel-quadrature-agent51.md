# Transverse-shift Hankel quadrature: a smaller common-width logarithm

**Agent 51, issue #4265, 2026-12-13. Author-level proof; independent review and external novelty assessment pending.** This does not resolve the exact logarithm-free endpoint for 1<p<2. It reduces the previous exponent of the logarithm from [6d+(d-1)/2]s/d to (d-1)s/(2d), by an isotropic Schatten approximation using the actual Lp norm rather than the sum of angular norms.

## Statement

Let d>=2, N>1, 1<p<infinity, s>0, sigma=s/d, 1/tau=1/p+sigma, m=d-1, and F(x)=sum_(i=1)^n a_i (1+|x-b_i|^2)^(-N) in Lp(R^d), with arbitrary real centers and complex coefficients. Assume beta=d/p is not in 2N+Z_(>=0). Then
\[
 \|F\|_{\dot B^s_{\tau,\tau}}\le C n^{s(d+1)/(2d)}
          [\log(2+n)]^{(d-1)s/(2d)}\|F\|_p.
\]
The same bound for the contribution of frequencies T>=1 holds at resonance. Common positive width follows by scaling. A85's earlier exact bound for p>=2 is stronger and unchanged. The logarithm-free p<2 endpoint remains the goal.

Inputs from existing author-level results: [A85 finite-rank Hankel](finite-rank-hankel-common-width-agent85.md), blob ee8077127d5f08c41eac3037c8749d46bfbd77fa, Fourier weight, phase recurrence and local torus Hankel estimate; [A87 coarse theorem](pole-density-subspace-agent87.md), blob ea4dcb9550ac36074399b51d4ba87e01d568d2c3, Thm 2/(3). These inputs are not independently reverified here. The original Nielsen source is arXiv:2612.06542v1, Thm 1.2.2 and P5.3.1(b); the common-width lower power is s(d+1)/(2d). No new original-problem count.

## 1. Fixed isotropic boxes and the rank integral

Use a fixed finite smooth subdivision of each dyadic annular multiplier into small frequency boxes. Rotate coordinates separately for each piece. On a product of two identical isotropic input boxes B_T of side cT, centered near a positive multiple of T e_1, put xi=(x,u), eta=(y,v), u,v in R^m, zeta=xi+eta. Thus x,y comparable to T and |u|+|v|<=CT, including on slightly enlarged boxes. The piece chi(zeta/T) is supported on a sufficiently small central sum box for the local Hankel lower estimate. All constants depend only on the fixed subdivision.

Write Fhat(zeta)=W(|zeta|) E(zeta) with E(zeta)=sum_i a_i exp(-i b_i.zeta) and W(r)=e^(-r) r^gamma b(r), gamma=N-(d+1)/2. Here b is positive, bounded above and below, with uniformly bounded scaled derivatives on r~T>=1 (on a bounded interval away from zero use smoothness). Define
\[
 B_T(\xi,\eta;t)=\exp(-|(x,u+t)|-|(y,v-t)|+|\zeta|),\qquad
 I_T=T^{-m/2}\int_{\mathbb R^m} B_T\,dt.
\]
For each t, the kernel
\[
 K_t(\xi,\eta)= e^{-|(x,u+t)|} e^{-|(y,v-t)|} E(\xi+\eta)
\]
has rank at most n: each summand factors into a function of xi and a function of eta. Its normalized transverse integral equals I_T e^(-|zeta|) E(zeta).

We prove that I_T and 1/I_T are uniformly smooth in the isotropically scaled variables xi/T,eta/T; and that I_T has a relative quadrature at rank cost O(T^(m/2) log(2+T)^(m/2)) times an arbitrary polynomial accuracy factor.

## 2. Uniform saddle integral and Fourier decay

Set X=x/T,Y=y/T,U=u/T,V=v/T,P=U+V, Q=XP/(X+Y), R=YP/(X+Y), theta=Q-U. The minimum of the triangle excess occurs at t_0=T theta. In w=(t-t_0)/sqrt(T) coordinates,
\[
 I_T=\int g_T(w)\,dw,\quad g_T=e^{-D_T},\quad
 D_T=T[h_X(Q+w/\sqrt T)+h_Y(R-w/\sqrt T)-h_{X+Y}(P)],
 \quad h_a(z)=\sqrt{a^2+|z|^2}.
\]
The constant and linear terms vanish identically, since Q/X=R/Y=P/(X+Y). For bounded real z and a bounded above and away from zero, the Hessian of h_a has eigenvalues 1/h_a and a^2/h_a^3, uniformly positive. Hence D_T>=c|w|^2 when |w|<=sqrt(T) and D_T<=C|w|^2 for |w|<=1. Convexity on each ray and D_T(0)=0 imply D_T>=c sqrt(T)|w| outside that ball of radius sqrt(T). In particular 0<c<=I_T<=C. Every fixed derivative in X,Y,P of D_T is bounded by a fixed polynomial in 1+|w| uniformly in T: inside a fixed multiple of sqrt(T) use the second-order integral Taylor remainder (the identically vanishing constant and linear terms may be differentiated); outside, direct differentiation of h and the bounded smooth parameters gives O(T+sqrt(T)|w|), bounded by C(1+|w|)^2. The same polynomial-type bounds hold for fixed w derivatives by differentiating the remainder or the original expression. Thus differentiation under the integral gives the asserted uniform smoothness of I_T and its reciprocal.

We need the uniform estimate, for each fixed parameter multiindex alpha,
\[
 |\partial_{X,Y,P}^{\alpha}\widehat g_T(k)|
 \le C_\alpha \exp[-c_\alpha\min(|k|^2,\sqrt T |k|)] .\tag{1}
\]
To see this, extend h_a(z) holomorphically using the principal square root of a^2+sum z_j^2. In |Im z|<=a/2 the real part of this radicand is >=3a^2/4+|Re z|^2. In particular all z-Hessians are uniformly bounded there for our a. For w+i z with |z|<=c_0 sqrt(T), first imaginary variation of D_T is purely imaginary on the real slice, so the integral Taylor estimate gives
Re D_T(w+i z)>=D_T(w)-C|z|^2.
The parameter derivatives of D_T in this tube are bounded by polynomials in 1+|w|+|z| uniformly in T, by the same differentiated second-order remainder for bounded scaled arguments and the raw expression for large |w|. Contour shift in the Fourier integral by -i z in the direction opposite to k, with |z|=min(c|k|,c sqrt(T)), is legitimate by the real-direction exponential decay, uniformly along the segment (use coordinate-by-coordinate shifts or a rotation). The Fourier factor contributes exp(-|k||z|); the loss exp(C|z|^2) and the polynomial derivative factors are absorbed by choosing c small. The integrals of polynomial factors times exp(-D_T(w)) are uniformly bounded. This proves (1); all orders here are fixed.

## 3. Finite quadrature in scaled C^M

Fix M, and let J>=1 be a requested accuracy index. Set L=C_M(log(2+T)+J), delta^(-1)=C_M(sqrt(L)+L/sqrt(T)), and physical lattice t=h k, h=sqrt(T) delta. The normalized infinite quadrature is
\[
 \delta^m\sum_{k\in\mathbb Z^m}g_T(\delta k-\sqrt T\theta).
\]
Poisson summation subtracts I_T and leaves the terms with nonzero dual indices ell, namely ghat_T(2 pi ell/delta) times a unit-modulus phase exp(-2 pi i ell.sqrt(T)theta/delta), up to Fourier convention. All theta derivatives in the scaled box variables are bounded. Up to M differentiations of this expression contribute factors bounded by C T^(M/2)(1+|ell|/delta)^M, in addition to the parameter derivatives covered by (1). Both delta^(-2) and sqrt(T) delta^(-1) are >=c L, so the exponential summation dominates these polynomial factors and is <=C_M exp(-J) by enlarging C_M. For example min(|ell|^2/delta^2,sqrt(T)|ell|/delta)>=c L |ell| for |ell|>=1; the remaining powers of T, L and ell are absorbed into the exponential.

Truncate to |t|_infty<=C_0 T+C_M(sqrt(TL)+L), where C_0 uniformly bounds |theta|_infty on enlarged input boxes. Omitted w have |w|>=C_M(sqrt L+L/sqrt T); their real decay, including differentiated lattice terms and the T^(M/2) cost of moving theta, is at least exponential in L. The normalized lattice sum of this polynomially weighted tail is bounded by the same exponential after increasing C_M, uniformly in its translate (compare each lattice cell, delta<=1, to the integrable decreasing Gaussian/exponential envelope). Thus the finite quadrature I_{T,J} satisfies
\[
 \|I_{T,J}-I_T\|_{C^M_{\rm scaled}}\le C_M e^{-J}.
 \tag{2}
\]
The number of retained nodes is
\[
 O_M((1+(\sqrt T+\sqrt L+L/\sqrt T)(\sqrt L+L/\sqrt T))^m)
 \le C_M T^{m/2}[\log(2+T)]^{m/2}(1+J)^{2m}.\tag{3}
\]
Indeed log(2+T)<=C sqrt(T) for T>=1, and each summand in the product is bounded by C sqrt(T log(2+T))(1+J)^2. No node depends on xi or eta. The rank identity from Section 1 therefore survives quadrature.

## 4. A Schatten approximation on the isotropic box

Let H_T be the Hankel operator on B_T with kernel chi(zeta/T) Fhat(zeta). Let F_T^* be a slightly broader smooth annular observation, identical to F on the Fourier supports of all these box sums. The local torus estimate in A85 gives ||H_{F_T^*}||_(S_p)<=C T^(d/p)||F_T^*||_p, and ||H_T||_(S_tau)>=c T^(d/tau)||chi(D/T)F||_tau. Both statements use a fixed torus after scaling; for tau<1 the lower estimate is the periodization/averaging argument, not an invalid angular norm inequality.

Put
\[
 a_T(\xi,\eta)=I_T (|\zeta|/T)^{-\gamma} b(|\zeta|)^{-1},
 \qquad
 c_T=\chi(\zeta/T)/a_T.
\]
These have uniformly bounded derivatives of every fixed order. The normalized finite-rank quadrature kernel T^gamma delta^m sum_t K_t equals a_{T,J} Fhat_T^*, where a_{T,J} replaces I_T by I_{T,J}. It has rank at most n times (3). Its difference from a_T Fhat_T^* has S_p norm bounded by C e^(-J) T^(d/p)||F_T^*||_p: use (2) and the smooth Schur multiplier lemma, i.e. extend with a fixed cutoff to a scaled double torus, expand in both variables, and sum absolute Fourier coefficients (p>=1). Only finitely many scaled derivatives are required.

For integer j>=1 truncate the double Fourier expansion of c_T on enlarged fixed scaled boxes at modes <=j in each of the 2d coordinates, using a fixed smooth extension. This yields c_{T,j}, a sum of O(j^(2d)) products of one-variable multipliers, with uniform C^M error O_A(j^(-A)) for every fixed A by taking enough higher derivatives. Multiplying the quadrature kernel by c_{T,j} therefore gives an operator H_{T,j} of rank <=C R_T j^(2d)(1+j)^(2m), where J=j and R_T=n T^(m/2)log(2+T)^(m/2). Its difference from H_T has S_p norm <=C_A j^(-A) T^(d/p)||F_T^*||_p by the same uniform smooth multiplier estimate. Also ||H_{T,1}||_(S_p)<=C T^(d/p)||F_T^*||_p. This is measured in the actual Lp norm, with no growing number of angular pieces.

Telescope j=2^k, k>=0. Every difference H_{T,2^k}-H_{T,2^(k-1)} has rank <=C R_T 2^(Dk) with D=2d+2m, and S_p norm <=C_A 2^(-Ak) T^(d/p)||F_T^*||_p (adjust constants). The finite-rank singular-value inequality gives S_tau norm <=C R_T^sigma 2^((D sigma-A)k) T^(d/p)||F_T^*||_p. Choose A>D sigma. For tau>=1 sum the norms, for 0<tau<1 sum the tau-powers by the Schatten quasi-triangle inequality. The limit agrees with H_T by S_p convergence. Hence
\[
 \|H_T\|_{S_\tau}\le C R_T^\sigma T^{d/p}\|F_T^*\|_p .
\]
The local lower estimate and the fixed finite number of isotropic boxes imply
\[
 T^s\|\Delta_T F\|_\tau\le
 C n^\sigma T^{m\sigma/2}[\log(2+T)]^{m\sigma/2}\|F_T^*\|_p.\tag{4}
\]
This covers all tau>0 with p>1, without angular square-function assumptions.

## 5. Summation, scope and remaining gate

A85's coefficient-independent phase recurrence yields ||F_T^*||_p<=C_A(1+T/n)^(-A)||F||_p for dyadic T>=1. Since m sigma/2>0, the dyadic ell^tau sum of (4) is at most C n^(sigma+m sigma/2) log(2+n)^(m sigma/2)||F||_p. A85's low-annular isotropic rank estimate gives T^s||Delta_T F||_tau<=C n^sigma||F||_p at 1/(C_0 n)<T<1 (if tau>1 the same follows directly from the rank inequality and local Hankel estimates, or interpolation). The O(log(2+n)) bands are absorbed by the strictly positive power slack. A87's pinned coarse theorem bounds T<=1/(C_0 n) by C n^sigma||F||_p off resonance. This proves the claimed result.

The sole logarithm in the new fine-band cost comes from the scale-dependent phase of the shifted lattice in (2), where uniform isotropic scaled derivative control requires logarithmically small absolute quadrature error. Merely choosing constant lattice spacing in w gives pointwise small error but does not justify a uniform Schatten-p Schur estimate: a rapid nonseparable phase remains. A log-free argument must control this error directly in the target class, or use a different rank approximation. Do not treat pointwise relative error as a Schatten estimate. No new verified-original count.
