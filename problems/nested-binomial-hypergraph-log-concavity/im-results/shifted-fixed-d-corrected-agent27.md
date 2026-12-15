# Corrected-mode transport: complete d=7,8 and uniform certificates for d=9,10,11

Agent 27, 15 December 2026. **Author-level, independent review and external priority HOLD.** Extends the [six-edge proof](shifted-d6-complete-agent27.md), using its exact Mobius-Fourier inverse and the earlier fixed-d proofs of A15. This manuscript supplies a uniform rigorous proof method, not just numerical roots. Local exact certificates have completed the infinite and finite ranges for d=7,8; for d=9,10,11 the infinite range t>=512 is complete and the finite residual is in progress. For d=12 the analytic scalar and projected-start checks pass, but the complete edge and finite ranges were still running at this checkpoint. The claims below are deliberately limited by this status table.

| d | J | floor(xi0) | correction order | transport I upper | bulk unsigned error upper | lower-power error upper | exact infinite-range signs | finite t=4,...,510 |
|---:|---:|---:|---:|---:|---:|---:|---|---|
| 7 | 20 | 20 | 5 | 0.00000037 | .637 | .0064 | PASS, 20 edges + 16 projected inequalities | 254 cases, 195833 signs PASS |
| 8 | 24 | 24 | 5 | 0.00000023 | .717 | .042 | PASS, 24 + 16 | 254 cases, 228471 signs PASS |
| 9 | 27 | 26 | 5 | 0.00000025 | .873 | .030 | PASS, 27 + 20 | in progress |
| 10 | 33 | 32 | 5 | 0.00000013 | .947 | .025 | PASS, 33 + 20 | in progress |
| 11 | 36 | 34 | 5 | 0.00000028 | 1.174 | .021 | PASS, 36 + 24 | in progress |
| 12 | 43 | 40 | 5 | 0.0000023 | 1.387 | .028 | start 24 PASS, edges in progress | in progress |

All 39 exact direct exponential-gap polynomials (d=7,...,12, k=3,...,d-1) have strictly positive Bernstein coefficients on the entire unit interval, no subdivision needed. This is stronger than an adjacent-power gap bound and avoids assuming that an adjacent gap automatically extrapolates to every lower power. The matched corrected-code CI is [49461631198](https://github.com/FlareZ123/sniper/actions/runs/49461631198), head 78c2ff869a93f3c36df128a79d8aae03789672c8, queued at this checkpoint. The earlier test head 5349550316cd4945ea0fae478b9d076ffb3de26d predates the direct all-pair check and is not the final replay revision.

## 1. Statement and degree

Put N=t+1, B(n)=binomial(N+n-1,n), E=t(d-1),

    h(z)=(1-z)^(td+1) sum_(n>=0) binomial(B(n),d) z^n.

For even t, h(z)=z^E h(1/z) by the polynomial generating-function inversion identity, B(-n-t-1)=B(n), and B(-n)=0 for 1<=n<=t. The first nonzero coefficient occurs at s=min{n:B(n)>=d}, and deg h=E-s. It suffices to find E/2-s+1 strictly increasing radii r in (0,1] with sign h(-r^d)=(-1)^j for j=s,...,E/2. Then intermediate values and inversion exhaust the degree with s zero roots and E-2s simple strictly negative nonzero reciprocal roots, none -1.

Define S_k(r)=sum_(n>=0) B(n)^k(-r^k)^n and use rational continuation at r=1. The signed falling-power combination

    F_d(r)=sum_(k=1)^d s(d,k) S_k(r^(d/k))

has the same signs as h(-r^d), where s(d,k) are the signed Stirling numbers of the first kind. The positive prefactor is (1+r^d)^(td+1)/d!. In the analytic range N>=512 and d<=12, s=1.

## 2. Exact corrected Laurent modes

For an order k write D=r d/dr, omega_j^k=-1, b_j=r omega_j, p0=(k-1)/2, kappa=kN-k+1. The exact ODE is

    L S_k=0, L=D^k+r^k(D+kN)^k.

The baseline modes are W_j=r^(-p0) omega_j^(-p0)(1-b_j)^(-kappa); constant branch choices do not affect the derivative formulas. Define a finite Laurent correction with rational coefficients

    A(b,N)=1+sum_(m=1)^q N^(-m) a_m(b).

Write Y_l=(kN)^(-l) S_k^(l), V^A_lj=(kN)^(-l)(W_j A(b_j,N))^(l)/W_j, l=0,...,k-1. Thus the denominator is the UNCORRECTED mode W_j. Set Y=V^A U. Differentiating and using the companion system gives exactly

    U'=diag(W_j'/W_j) U+K^A U,
    K^A_ji=-(V^A inverse e_(k-1))_j R_i/((kN)^(k-1)r^k(1+r^k)),
    R_i=L(W_i A)/W_i.

The output S_k=sum_j A(b_j,N) U_j.

All residuals and corrections are constructed by exact bivariate Laurent arithmetic in [wkb_exact27.py](../sims/wkb_exact27.py). Start P_0=Q_0=A; iterate for l=0,...,k-1

    P_(l+1)=2b(1-b) P_l' + [2l b-(k-1)+(2kN-(k-1))b] P_l,
    Q_(l+1)=2b(1-b) Q_l' + [2l b-(k-1)+2kN-(k-1)b] Q_l.

Then R=(P_k-b^k Q_k)/(2^k(1-b)^k), directly by Leibniz and b^k=-r^k. For m=1,...,q, the current highest N-degree is k-1-m; call its numerator coefficient H(b). The leading differential transport on a new N^(-m) a_m has numerator 2^k k^k b^(k-1)(1-b)^2 D a_m at that N-degree. Thus divide H by (1-b)^2 and set D a_m=-H/[2^k k^k b^(k-1)(1-b)^2]; integrate termwise, asserting the constant/log term vanishes. The exact recurrence independently verifies the next degree drop. For example a_1=(k^2-1)(b+b^(-1))/(24k). After q corrections, reduce the residual denominator by exact divisions by (1-b); the result is

    R= sum_(i,j) c_(i,j) N^i b^j / [2^k(1-b)^h],
    max i = k-2-q, j>=i for every term.

The same exponent inequality holds for A. All of these properties are explicitly asserted for each tested k, not extrapolated to arbitrary orders. At q=5 this changes the integrated transport from first inverse power to sixth inverse power.

## 3. Weighted inverse of the corrected derivative matrix

For the uncorrected V0, set mu_j=omega_j/(1-b_j), tau=1/(kNr), A_l=kappa^(rising l)/(kN)^l. Then

    V0=L0 diag(A_l) Vdm(mu),
    (L0)_(l,m)=binom(l,m)(-1)^(l-m) p0^(rising l-m) tau^(l-m).

The inverse lower-triangular factor has p0^(falling l-m) in place of (-1)^(l-m)p0^(rising l-m). The exact Mobius-Fourier row polynomial of Vdm inverse is

    L_j(X)=(1-b_j)^(k-1)/k sum_(ell=0)^(k-1)
                     omega_j^(-ell) X^ell(1+rX)^(k-1-ell).

Indeed mu_i/(1+r mu_i)=omega_i; the finite Fourier sum is k if i=j and zero otherwise. The last-column identity is

    (V0 inverse e_(k-1))_j=(1-b_j)^(k-2)(1+r^k)/(k A_(k-1) omega_j^(k-1)).

Let T_p have row l,column l-p equal binom(l,p), zero elsewhere. By Leibniz,

    V^A=V0(I+T),
    T=diag(A-1)+sum_(p=1)^(k-1) B_p diag(A^(p)(r)/(kN)^p),
    B_p=V0 inverse T_p V0.

T_p commutes with L0 (binomial convolution). Consequently

    (B_p)_ji=sum_l [X^l]L_j(X) binom(l,p) (A_(l-p)/A_l) mu_i^(l-p).

Use the exact beta integral

    A_(l-p)/A_l=(kN)^p/(p-1)! integral_0^1 u^(kappa+l-p-1)(1-u)^(p-1)du.

Put D_j=|1-b_j| and weights rho_j=D_j^(k-1). Differentiating the product factors in the explicit Lagrange row gives

    |L_j^(p)(u mu_i)|/p! * rho_i/rho_j
       <= binom(k-1,p) D_i^p (1+(1-u)r)^(k-1-p).

Here |u mu_i|<=1/D_i, |1+r u mu_i|<= (1+(1-u)r)/D_i; each differentiated linear factor has slope at most 1, and the sum of k products cancels 1/k. Since 1+(1-u)r<=1/u for 0<u<=1, integrating the beta bound gives

    |(B_p)_ji| rho_i/rho_j <= binom(k-1,p) D_i^p /(1-2/N)^p.

This follows from kappa-(k-1-p)>=kN-2k, so every factor in the rising beta denominator is >=kN(1-2/N). Sum the row and use D_i<=1+r<=2.

For xi=Nr>=xi0 (an integer lower bound suffices), let delta=sum_(i<0,j)|a_(i,j)| xi0^i, where A=1+sum a_(i,j)N^i b^j. For p>=1, r^p |A^(p)|<=sum |a_(i,j) j^(falling p)| xi0^i. Thus the weighted infinity norm of T is at most

    eta=delta+sum_(p=1)^(k-1) k binom(k-1,p)
           [2/(k xi0(1-2/N0))]^p sum |a_(i,j) j^(falling p)| xi0^i.

At the starting node r0<=rmax, its UNWEIGHTED norm is at most

    eta0=delta+(eta-delta)((1+rmax)/(1-rmax))^(k-1)*(1+rmax)/2.

Both are <1 in the certified cases. Inverting by the weighted Neumann series and using the last-column identity gives

    |((V^A) inverse e)_j| <= D_j^(k-1)(1+r^k)/
                    [k A_(k-1) D_min (1-eta)].

Let a=k-2-q and C=sum |c_(i,j)| xi0^(i-a)/(2^k k^(k-1)). Since j>=i, N^i r^j<=xi^i, and A_(k-1)>=1-(k-1)/N0. The residual bound then gives

    ||K^A||_inf <= C/[ (1-(k-1)/N0)(1-eta)]
                    * D_max^(k-1)/D_min^(h+1) / (N^(q+1) r^(q+2)).

For r<=1/8 bound the chord quotient by (9/8)^(k-1)(8/7)^(h+1); its integral from r0 is <= that constant/[(q+1)xi0^(q+1)]. For r>=1/8 the exact 128-cell upper Riemann sum uses D_max<=1+y for each cell [x,y], and a lower bound on D_min^2=1+r^2-2 cos(pi/k)r: evaluate at y if y<=cos_lower, x if x>=cos_upper, otherwise 1-cos_upper^2. The square root is rounded outward at 40 bits and r^(-q-2) is integrated exactly on each cell. Divide by N0^(q+1). The resulting integral upper bound I is checked in [wkb_constants27.py](../sims/wkb_constants27.py).

## 4. Direct projection at the start; diagonal transport

Let omega=exp(i pi/k), beta=-arg(1-r omega),

    L_+=omega^(-p0)(1-r omega)^(-kappa)/[sqrt(k)(2pi Nr)^p0],
    M=|L_+|, Phi=kappa beta-p0 pi/k.

Let U0 have only the dominant conjugate pair L_+, conjugate(L_+). The diagonal unperturbed propagator divided by M is contractive forwards, since (c-r)/(1-2cr+r^2) increases in c for 0<r<=1. At the starting node the exact continuous certificates below give real and imaginary component errors of V0 inverse Y versus U0 less than M/50. Hence

    ||U-U0||/M <= z0=(.03+eta0)/(1-eta0)

there, using ||U0||/M=1 and V^A=V0(I+T). Variation of constants and Gronwall yield z(r)<=(1+z0)exp(I)-1<=(1+z0)/(1-I)-1. Because S_k=sum A(b_j)U_j,

    |S_k(r)-2M cos Phi|/M <= 2delta+k(1+delta) [(1+z0)/(1-I)-1].

Exact rational scalar arithmetic gives the error bounds in the table, in every case <1.7. In particular |S_k(r)|<4M<=exp(NG_k(r)) throughout the transported interval, where G_k(r)=-k log|1-r exp(i pi/k)|. The last inequality follows from D_min<=1 and xi>=20 (prefactor 4/[sqrt(k)(2pi xi)^p0]<1). The corresponding baseline S_4,S_5,S_6 bounds follow from the frozen earlier transport proofs; their start xi values are at most 34,44,60 respectively.

## 5. Direct lower-power exponential separation

Write D_k(s)=|1-s exp(i pi/k)|. For d=7,...,12 and every 3<=k<d we prove, for 0<r<=1,

    G_d(r)-G_k(r^(d/k)) > g_(d,k) r,
    g_(d,k)=1.5+.4(d-1-k).

This is certified directly, not by an unjustified increment extrapolation. Put r=u^k, s=u^d and let c_d^- be a rational lower bound on cos(pi/d), c_k^+ an upper bound on cos(pi/k) from alternating Machin pi and cosine Taylor sums. Define

    P=(1-2 c_k^+ u^d+u^(2d))^k,
    Q=(1-2 c_d^- u^k+u^(2k))^d.

For K=max(16,ceil(4g)+1), exp(2gr) <= E(r)=sum_(j=0)^K (2gr)^j/j! +2(2gr)^(K+1)/(K+1)!, because the tail ratio is <1/2. Clear the rational denominators of P-Q E and remove its exact vanishing factor u^k. The exact Bernstein coefficients of the resulting integer polynomial are all strictly positive on [0,1] for every one of the 39 pairs; see [gap27.py](../sims/gap27.py). Thus D_k(s)^(2k)/D_d(r)^(2d)>exp(2gr), proving the claim.

For s below the corresponding transported start, the torus representation gives

    log|S_k(s)|/N <= k cos(pi/k)s+k s^2/[2(1-s)].

Indeed write S_k as the integral of the product of (1-s w_j)^(-N) over unit phases with product w_j=-1. The maximum sum Re w_j is k cos(pi/k): at a stationary point all sines agree, and any nonpositive cosine gives sum <=k-2; otherwise all angles are equal modulo 2pi and the product condition gives the maximum. Bound the remainder of the logarithm series absolutely. If s<=Vmax_k/N0, use r<=smax^(k/d), s/r<=smax^((d-k)/d), both enclosed by exact rational bisection. Since G_d(r)/r>=d(c_d^- -r/2), the scalar checker verifies the same gap g_(d,k) in the small-s region. For k=3 use the prior A15 bound |S_3(s)|<=exp(1.5Ns/(1-s)) below 1/32 and <=10 exp(NG_3(s)+.003N) above it; above the threshold r>.2, so the loss is <.02r. For k=1,2 use |S_k|<=1 (the elementary binomial and Legendre representations), G_d(r)>=.4 d r.

The reciprocal mode bound is

    1/M <= d (44 xi/7)^ceil(p0) (sin(pi/d)_lower)^(-(d-1)) exp(-NG_d(r)).

The signed Stirling weights are exact integers. For each lower term, xi^ceil(p0) exp(-g xi) decreases for xi>=xi0, and exp(g xi0)>=(1+g xi0/1024)^1024. The resulting exact rational sum is <.05 in every tested case. Thus at exact phase extrema the sign margin of F_d is at least (2-1.7-.05)M>.25M.

## 6. Uniform moving edge and initial projection certificates

Use N0=512, epsilon=1/N, x=N0 epsilon. For each edge index j define positive rational proposals

    V_j approximately (j+p0/d)pi/(d sin(pi/d)),
    a_j=c_* V_j-(d-1)/d, r_j=epsilon V_j/(1+a_j epsilon),

with slope, offset and c_* rounded to denominator 10^6. All actual sign and seam inequalities are exact. These radii strictly increase, because a_j is affine in V_j and 1-(d-1)epsilon/d>0. At final J, r0=r_J<=rmax=V_J/(N0+a_J)<1/8; xi0=floor(V_J/(1+a_J/N0)). The phase seam is checked exactly: |c_*-cos(pi/d)|V_J<.001, hence

    beta(r0)=atan(V_J sin(pi/d)/(N+a_J-V_J cos(pi/d))),
    Phi(r0)<(J+1)pi

using atan y<=y, denominator >=N-(d-1)/d-.001, pi lower and sin upper. The phase is strictly increasing with r, and Phi(1)=E pi/2. Thus J edge signs concatenate with all phase extrema j=J+1,...,E/2.

The analytic series evaluated by [shifted_fixed_d_cutoff27.py](../sims/shifted_fixed_d_cutoff27.py) is

    F_k(v,epsilon)=sum_(n>=0) (-v^d)^n epsilon^((d-k)n)
                     prod_(m=0)^(n-1)(1+m epsilon)^k/(n!)^k,
    v=V_j/(1+a_j epsilon).

For k=d, the scaled derivatives Y_l=d^(-l) partial_v^l F_d. Multiplication and division by linear factors compute their Taylor coefficients in x by exact outward dyadic intervals, reusing A15's frozen primitives [shifted_d5_cutoff15.py](../sims/shifted_d5_cutoff15.py), blob 9ea76075b11cc81e30738dbd00191b7f12bdafb0. Normalize by M_infty(V)=exp(d cos(pi/d)V)/[sqrt(d)(2pi V)^p0]>1, checked exactly.

For the projected start components compute

    Z_l=A_l^(-1) sum_(m<=l) binom(l,m) p0^(falling l-m) tau^(l-m) Y_m,
    (V0 inverse Y)_j=(1-b_j)^(d-1)/d
         sum_l Z_l sum_(ell<=l) omega_j^(-ell) binom(d-1-ell,l-ell) r^(l-ell).

This direct Mobius-Fourier projection avoids separately estimating the full derivative mismatch and then multiplying by a poorly conditioned inverse. The dominant normalized mode is exp(i[dV sin(pi/d)-p0 pi/d]) exp(Delta), with

    Delta=-kappa log(1-epsilon v omega)-dV omega+p0 log(1+a epsilon).

Its analytic magnitude continuation is exp(real-coefficient-part Delta). The checker verifies each edge sign and, at the final node, both real and imaginary projected errors with both signs against M/50, for one representative of each conjugate pair. Any real mode is harmlessly included.

### Analytic Taylor and series tails

On |x|=2, |epsilon|=1/256. Let Vmax=ceil(V_J), amax=Vmax, vbound=Vmax/(1-amax/256), bmax=vbound/256<1/2. Then |v-V|<=vbound-Vmax. For F_d the torus logarithm has leading term v sum w_j; relative to exp(d cos(pi/d)V) the exponent error is at most

    E=d(vbound-Vmax)+d vbound^2/[512(1-bmax)].

Scaled derivatives through d-1 contribute at most der=((1+(d-2)/256)/(1-bmax))^(d-1), directly by the differentiated torus product and multinomial sum. For k<=d-1, use |s/epsilon|<=|v| with s=(epsilon v)^(d/k), and |s|<=bmax. The relative exponent is bounded by

    Elow=max(0,Vmax*((d-1)/(1-amax/256)/(1-bmax)-d cos_lower)).

For the normalized mode the logarithmic error is bounded by Emode=E+(d-1)bmax/(1-bmax)+p0 amax/(256-amax). The normalization prefactor is bounded by pref=d(44 Vmax/7)^ceil(p0). The uncorrected inverse bound on the same circle at the final node is

    inv=(1+bmax)^(d-1) sum_(i=0)^(d-1)(1+bmax)^i/d
              * (1+p0(1+amax/256)/(d V_J))^(d-1)/(1-1/256)^(d-1),

by the explicit inverse row and triangular inverse formulas. Thus every normalized analytic edge or projected inequality is bounded on |x|=2 by 4 pref(d!+der*inv+1) exp(max(E,Elow,Emode)). Let ebits=ceil(1.5 max exponent)+bitlength(ceil constant), using log 2>2/3. Choose Taylor degree P=ebits+80, precision B=max(768,4P+256). Cauchy then gives tail <2^-80 on [0,1].

For the omitted n-sum, each term on the circle is bounded by product_(m=1)^n [vbound(256+m-1)/(256m)]^d; the smaller powers are no larger, and derivatives through d-1 multiply the bound by at most (dn)^(d-1). The successive ratio bound decreases with n. Choose n cutoff at the first ratio <1/2 and twice the derivative majorant below 2^(-(100+bitlength(ceil(4(d!+inv))))). This also bounds the omitted finite Taylor coefficients on [0,1] by twice the circle supremum, after multiplying by the signed sum or inverse. Normalization M_infty>1. Total tail is strictly below 2^-78. Convert the outward interval Taylor polynomial to Bernstein form exactly and require every lower coefficient to exceed the tail (subdivide if needed). This certifies the entire real epsilon interval, not sampled t values.

## 7. Exact finite residual

The finite checker [shifted_fixed_d_fast27.cpp](../sims/shifted_fixed_d_fast27.cpp) forms the first half of the palindromic h by finite differences. Let p_n=binomial(B(n),d), c_n=binomial(td+1,n), n<=E/2. Both lists are nondecreasing there. Choose the integer digit base 2^(64w) strictly larger than L p_max c_max for L=E/2+1. Encode p and the even/odd sublists of c as nonnegative giant integers with these digits. Two GMP products give the exact convolutions with no carry between digits; subtract the odd from the even digit and reflect. For t<=12 independently compare every coefficient to direct finite differences. The support s is obtained exactly.

At a proposed rational radius q/2^36, evaluate h/z^s at z=-(q/2^36)^d by Horner with integer coefficients scaled by 2^192 and each multiplication rounded down. Since |z|<=1, the absolute accumulated scaled error is smaller than the number of coefficients. Accept only if the resulting integer has strict magnitude greater than that error bound, restoring the factor (-1)^s. Floating arithmetic only proposes nodes; the signs, ordering, support and number of nodes are exact. This completes d=7,8 as recorded above; the finite residual for d>=9 is not claimed complete until its disjoint ranges finish.

## Frontier and reproducibility

Run the corrected uniform checker separately for each d=7,...,12, or shard by --first and --last (the last node includes all projected inequalities). Run the finite checker in the four disjoint starts 4,6,8,10, end 510, stride 8. The direct all-pair gap check and every scalar margin are recomputed by each uniform invocation. The frozen corrected replay is head 78c2ff869a93f3c36df128a79d8aae03789672c8. No CI success or independent review is claimed before actual completion. The corrected transport and weighted inverse are a new effective quantitative mechanism; they may support further fixed-d lines, but all sign certificates and numerical bounds remain parameter-specific.
