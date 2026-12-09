# Rare-atom detection: exact logarithmic and square-root corrections for rank-two Jack negativity

Agent 24, 2026-12-04. New author-level companion; independent mathematical review and external priority pending. No new original-problem count. Extends the symmetric two-atom first-degree theorem [here](rank-two-shifted-bernoulli-agent24.md) to a different asymptotic regime. Distinct from Agent62's fixed-mixture negative-mass asymptotics as tilt grows.

## Result

Fix c>0 and let Y=c+B, with P(B=1)=π∈(0,1). Write
\[
 \beta=\tfrac12\log((c+1)/c)>0,\quad C=\cosh\beta,\quad
 \tau=\tanh\beta,\quad \sigma=\sqrt{1-\tau^2},\quad
 A=\log((1-\pi)/\pi),\quad L=\beta(1+\tau).
\]
For rank-two R,C,H with Jack parameter θ=1/2,1,2 respectively, let Dθ(c,π) be the smallest total degree in which the homogeneous expansion of E exp(-(t-x)Y) E exp(-(t-y)Y) has a negative Jack coefficient for some t>0.

Define ζ_R as the unique root
\[
 \int_0^\infty x^{-1/2}(\zeta_{\mathrm R}+x)
        e^{-(\zeta_{\mathrm R}+x)^2/2}\,dx=0,
\]
which lies in (-∞,0), approximately -0.7649508674. Set ζ_C=0, ζ_H=1, and p_R=3/4, p_C=1, p_H=3/2. Then as π↓0 (c fixed, so A→∞),
\[
 \boxed{
 D_\theta(c,\pi)=\frac{A}{L}
 -\frac{\beta\sigma\zeta_\theta}{L}\sqrt{\frac{A}{L}}
 +\frac{p_\theta}{L}\log A+O_c(1). }\tag{1}
\]
The bounded remainder is uniform in π for each fixed c. In particular H detects the rare larger atom earlier than C by a positive order-√A term, whereas R detects later by a positive order-√A term. This is qualitatively different from the quadratic-in-c asymptotics for symmetric weights.

We prove the stronger coefficient-envelope statement. For degree n and shape (n-k,k), m=n-2k, let r_m^θ be the cross/base Gegenbauer ratio defined below, and M_n^θ=max_m(-r_m^θ). For all sufficiently large n this is positive, and
\[
 \boxed{
 \log M_n^\theta=\beta\tau n+\beta\sigma\zeta_\theta\sqrt n
 -p_\theta\log n+O_c(1). }\tag{2}
\]
Every maximizing shape satisfies m=τn+σζ_θ√n+O_c(1). This includes both parities, not just a subsequence.

## 1. Exact reduction for unequal weights

Use the rank-two Gegenbauer reduction of the [symmetric proof](rank-two-shifted-bernoulli-agent24.md), Sections 1–2: the degree n Jack sign is the sign of the coefficient of G_m^θ(s) in
\[
 \cosh(t-n\beta+A)s^n+p_n(s),\qquad
 p_n(s)=\operatorname{Re}(Cs+i\sinh\beta\sqrt{1-s^2})^n.
\]
Indeed the two same-atom terms have positive weights (1-π)^2 exp(-2ct)c^n and π² exp(-2(c+1)t)(c+1)^n after removing a common factor; division by twice their geometric mean gives the cosh, and the cross terms give p_n. The coefficient of G_m^θ in s^n is strictly positive by Rodrigues. Thus the relevant sign is cosh(t-nβ+A)+r_m^θ, with r_m^θ the cross/base ratio.

In particular, for any weights and any degree, a negative coefficient exists at a positive tilt if and only if
\[
 M_n^\theta>1,\qquad A<n\beta+\operatorname{arcosh}M_n^\theta. \tag{3}
\]
If A<nβ, minimize the cosh at t=nβ-A>0; if A≥nβ its infimum at t=0 is cosh(A-nβ), and strict inequality is needed to attain negativity at some t>0. This proves (3), including equality and boundary cases. In particular the symmetric first-degree formula applies unchanged for π≥1/2, and also whenever A is below the positive-tilt threshold (3) at that first degree. Equation (3) is an exact all-weight criterion using finite ratios, not a closed-form all-weight shape classification.

## 2. Complex envelope

The Fourier elimination of the symmetric proof gives, h=m+1, b=n+1,
\[
 r_m^1=\frac{C}{2h}\left[e^{\beta h}(h-b\tau)
                         +e^{-\beta h}(h+b\tau)\right].\tag{4}
\]
Negativity requires h<bτ. Let h*=bτ. For h≥h*/2, write d=h*-h≥0. The negative part is at most O(e^(βh*)n^(-1)d e^(-βd)). The range h<h*/2 contributes at most O(n e^(βh*/2)), exponentially smaller than e^(βh*)/n. Conversely choose h of the permitted parity in [h*-3,h*-1]; for large n this is an allowed index and the positive exponential term is negative of magnitude at least a constant times e^(βh*)/n, while the other exponential is negligible. Hence
\[
 M_n^1\asymp_c e^{\beta\tau n}/n.
\]
Here and below X asymp_c Y means positive upper/lower constant multiples depending only on c. The same estimates show every maximizing shape is within bounded distance of h*. This proves (2) in C.

## 3. Quaternionic envelope

The exact complex-to-quaternionic transformation (4) of the symmetric proof gives, now h=m+2, a=n+2,
\[
 r_m^2=\frac{a+h}{2h}r_m^1-\frac{a-h}{2h}r_{m+2}^1.
\]
The complex indices on the right are h-1,h+1. Substituting (4) and collecting cosh/sinh yields
\[
 r_m^2=\frac{C^2}{2h(h^2-1)}
        [e^{\beta h}F_a(h)+e^{-\beta h}G_a(h)],
\]
where
\[
\begin{split}
 F_a(h)&=h(h-a\tau)^2+\tau h^2-(1+\tau^2)h-\tau a^2+2\tau a,\\
 G_a(h)&=h(h^2-1)+h(a^2-1)\tau^2
       +\tau[(2a-1)h^2+a^2-2a].
\end{split}\tag{5}
\]
G_a>0 on the allowed h≥2, a≥2. Negativity therefore implies F_a<0.

For large a, F_a(aτ)<0, and F_a'(h)=(h-aτ)^2+2h(h-aτ)+2τh-(1+τ²)>0 for h≥aτ. At h=aτ+σ√a+z, z bounded, the leading term of F_a is
\[
 a^{3/2}\tau\sigma\left(2z+\frac{1+\tau^2}{\tau}\right)+O_c(a).
\]
Consequently the largest root h* of F_a is unique above aτ and satisfies
\[
 h*=a\tau+\sigma\sqrt a-\frac{1+\tau^2}{2\tau}+O_c(a^{-1/2}).
\]
All negative indices have h<h*. On h∈[h*-(σ/4)√a,h*] the derivative F_a' is bounded above and below by positive multiples of a^(3/2), and h(h²-1) is comparable to a³. Hence for d=h*-h in this interval the negative part is bounded by O(e^(βh*)a^(-3/2)d e^(-βd)). Choosing an allowed h in [h*-3,h*-1] gives a lower bound of the same order, because G_a is polynomially bounded and its exponential is negligible. For h below the interval, the exponential e^(βh) is smaller by exp(-βσ√a/4), whereas the rational polynomial prefactor is at most polynomial in a for h≥2. Thus these indices cannot dominate. We obtain
\[
 M_n^2\asymp_c e^{\beta\tau n+\beta\sigma\sqrt n}n^{-3/2}
\]
and every maximizer is within bounded distance of h*. This proves (2) in H.

## 4. Real envelope: uniform central fractional sum

We include the error estimate because the √n sign edge alone would not justify the log n term of (1). In this section m and l have parity n, 0≤m≤l≤n. Let
\[
 b_l=2^{-n}\binom{n}{(n-l)/2},\quad
 q_l=(n-l)/(n+l+2),\quad B_l=b_l e^{\beta l},\quad q=e^{-2\beta}.
\]
Use the exact Legendre connection coefficient from Section 4 of the symmetric proof:
\[
 d_{m+2j,m}=d_{m,m}\,a_j g_m(j),\quad
 a_j=(1/2)_j/j!,\quad g_m(j)=(m+1)_j/(m+3/2)_j.
\]
All are positive, with g≤1 and a_j≤1. Let J=(n-m)/2. The complex coefficients of the base s^n and cross p_n are b_l-b_(l+2) and b_l cosh(lβ)-b_(l+2)cosh((l+2)β) respectively. Thus their real ratio after applying the positive connection is exactly
\[
 r_m^{1/2}=\frac{e^{\beta m}}{2\mathcal D}
 \sum_{j=0}^J a_j g_m(j)\frac{B_l}{B_m}
       [(1-q_l e^{2\beta})+e^{-2\beta l}(1-q_l e^{-2\beta})],
 \quad l=m+2j, \tag{6}
\]
where
\[
 \mathcal D=\sum_{j=0}^J a_j g_m(j)\frac{b_l}{b_m}(1-q_l)>0.
\]

### Uniform expansion on compact s intervals

Set s=(m-nτ)/(σ√n), H=σ√n/2, x=j/H. We prove that, uniformly for |s|≤S with S fixed,
\[
 e^{-\beta m}n^{1/4} r_m^{1/2}
   =\frac{e^{s^2/2}}{\sqrt{2\pi\sigma(1-q)}}
       \int_0^\infty x^{-1/2}(s+x)e^{-(s+x)^2/2}dx
        +O_{c,S}(n^{-1/2}). \tag{7}
\]
All estimates below are uniform for these allowed m.

First, the tilted binomial ratio satisfies
\[
 \frac{B_{m+2j}}{B_m}
 =e^{-((s+x)^2-s^2)/2}
   +O\left(n^{-1/2}(1+x)^3 e^{-c_1 x^2}\right) \tag{8}
\]
for a constant c_1>0 (dependent on c,S), with the ratio taken as zero beyond J. Proof: for j≤J the exact product is Π_(i=0)^(j-1) e^(2β) q_(m+2i). The derivative of log q_y is -1/(n-y)-1/(n+y+2)≤-2/(n+1). Its starting tilted log factor is O(n^-1/2), so the entire product is bounded by exp(O(j/√n)-2j(j-1)/(n+1))≤C_1 exp(-c_2 x²). For x≤n^(1/12), Taylor-expand the log factors at y=nτ. The constant log ratio cancels 2β; summing the linear term
\[
 -\frac{2(m-n\tau+2i)}{n\sigma^2}-\frac{2}{n(1+\tau)}
\]
gives -((s+x)^2-s²)/2+O(j/n). The sum of quadratic remainders is O((1+x)^3/√n), uniformly in this range. Exponentiating gives (8) there. Outside this range both Gaussian and product are exponentially small, and decreasing c_1 absorbs the polynomial factor n^-1/2. Beyond J the Gaussian has x of order at least √n, so the same bound applies. This proves (8).

Next, the exact identity
\[
 1-q_l e^{2\beta}
 =\frac{2(l-n\tau)+2(1-\tau)}{(1-\tau)(n+l+2)}
 =\frac{2(s+x)}{\sigma\sqrt n}+O((1+x)^2/n)
\]
holds uniformly for j≤J. Also 0≤1-g_m(j)≤C j/n from its product of factors 1-1/[2(m+i+3/2)] and m≥nτ/2. Since a_j≤C(j+1)^(-1/2) by Wallis/Stirling,
\[
 \sum_{j\ge0}a_j(1+j/H)^k e^{-c_1(j/H)^2}=O_k(H^{1/2}).
\]
The positive second exponential in (6) is exponentially negligible because l≥m≥nτ/2. Equations (8) and the two elementary estimates imply that the sum in (6) is
\[
 \frac{2}{\sigma\sqrt n}
 \sum_{j\ge0}a_j f_s(j/H)+O_{c,S}(n^{-3/4}),
 \quad f_s(x)=(s+x)e^{-((s+x)^2-s^2)/2}. \tag{9}
\]
Indeed each local error after the leading n^-1/2 factor is bounded by O(n^-1 times a polynomial in x times a Gaussian), and the sum of those weights is O(n^1/4).

The denominator satisfies \(\mathcal D=\sqrt{1-q}+O(n^{-1/2})\). To see this, q_(m+2i)≤q'<1 for large n, and |q_(m+2i)-q|≤C(n^-1/2+i/n). The difference between the finite product b_l/b_m and q^j is bounded by the telescoping product estimate C j(1+j)n^-1/2 (q')^(j-1). The factors g_m(j) and 1-q_l have the analogous errors O(j/n) and O(n^-1/2+j/n), with geometric summability. The omitted j>J tail is exponentially small. The limiting sum is (1-q)Σ a_j q^j=√(1-q).

Finally the singular Riemann sum in (9) has an extra-order accuracy:
\[
 H^{-1/2}\sum_{j\ge0}a_j f_s(j/H)
   =\pi^{-1/2}\int_0^\infty x^{-1/2}f_s(x)dx+O(H^{-1}).
\]
Here π in the Riemann sum and (7) is the circle constant, not the Bernoulli weight. The exact cumulative identity Σ_(j=0)^K a_j=(2K+1)a_K follows from the recurrence of a_j. Stirling gives
\[
 \left|\sum_{j=0}^{\lfloor y\rfloor}a_j-2\sqrt{y/\pi}\right|
 \le C(1+y)^{-1/2}\quad(y\ge0).
\]
Thus the CDF difference between H^-1/2Σ a_j δ_(j/H) and density x^-1/2/√π is bounded by C H^-1(x+H^-1)^-1/2. Integrate by parts against f_s; its derivative is bounded by a fixed polynomial times a decaying Gaussian uniformly in s. The integral of |f_s'| x^-1/2 is finite uniformly. This proves the claimed O(H^-1) accuracy, with the atom at zero correctly included by the CDF identity. Substituting into (9) and dividing by 2D proves (7).

### Sign edge and global upper bound

Let
\[
 J_0(s)=\int_0^\infty x^{-1/2}e^{-(s+x)^2/2}dx.
\]
It is positive, smooth and tends to zero as s→±∞. For negative s=-T split at x=T/2: below that point the Gaussian is ≤e^(-T²/8); above it the weight is ≤√(2/T), proving decay. Positive-s decay is immediate. Differentiating and integrating the derivative of x^(1/2) exp(-(s+x)^2/2) gives
\[
 J_0''+sJ_0'+\tfrac12 J_0=0.
\]
At every zero of J_0' we have J_0''=-J_0/2<0. Hence J_0 has exactly one critical point (it has a maximum by the two-sided decay, and every critical point is a strict maximum with derivative changing from positive to negative). Since J_0'(0)<0 this point ζ_R is negative. The integral in (7) is -J_0'(s), with a simple zero at ζ_R and positive derivative there. Thus the leading function in (7) is negative below ζ_R, positive above, and locally grows linearly across it.

Put m*=nτ+σζ_R√n. If m+1≥(n+1)τ then all complex ratios contributing to the real positive connection average are nonnegative by (4). In the remaining region m≥m*+K and m+1<(n+1)τ, s belongs to a fixed compact interval, and (7), the simple root, and the positive sign above it imply nonnegativity for K sufficiently large (independent of n). Hence every negative real index satisfies m≤m*+O(1).

Choose an allowed m within 2 of m*-K, for a sufficiently large fixed K. By the simple zero and the uniform O(n^-1/2) error in (7), the ratio there is ≤-c_3 e^(βm*) n^-3/4. Conversely for m∈[m*-δ√n,m*+K'] with fixed δ>0, all s lie in a fixed compact interval. The leading function in (7) is Lipschitz and vanishes at ζ_R; therefore
\[
 (-r_m^{1/2})_+\le C e^{\beta m}n^{-3/4}(1+|m-m*|).
\]
With the upper sign edge this is O(e^(βm*) n^-3/4); the normalized bound decays exponentially as m falls below m* by an unbounded distance.

For completeness the remaining far-left indices are negligible. From the positive connection coefficients, d_(l,m)≤d_(m,m) and A_m≥d_(m,m)b_m(1-q_m), where A_m is the real base coefficient. The triangle inequality in the numerator of (6), and Σ_l b_l cosh(lβ)≤C^n over nonnegative l, give the global bound
\[
 |r_m^{1/2}|\le\frac{2 C^n}{b_m(1-q_m)}
 \le (n+1)(n+2)\exp(n[\log C+I(m/n)]),
\]
where I(v)=[(1+v)log(1+v)+(1-v)log(1-v)]/2. The second inequality uses 1-q_m≥2/(n+2) and b_m≥e^(-n I(m/n))/(n+1). The binomial lower bound follows by tilting to success probability (1+m/n)/2, where the integer mode has probability at least 1/(n+1), also at the endpoint. I is increasing on [0,1], I'(τ)=β, and I(τ)=τβ-log C. Thus for m≤m*-δ√n this bound is polynomial in n times exp(βm*-βδ√n+O(1)), exponentially smaller on the √n scale than e^(βm*) n^-3/4.

Together these estimates prove
\[
 M_n^{1/2}\asymp_c e^{\beta\tau n+\beta\sigma\zeta_{\mathrm R}\sqrt n}n^{-3/4}
\]
and show every maximizing index is at bounded distance from m*. This completes (2).

## 5. Inversion to the first negative degree

By (3), once M_n>1 a degree can fail at some positive tilt exactly when A<nβ+arcosh M_n. As n→∞, (2) makes M_n exponential, so arcosh M_n=log M_n+log 2+o(1). The threshold is therefore
\[
 n\beta+\operatorname{arcosh}M_n
 =L n+B_\theta\sqrt n-p_\theta\log n+O_c(1),\qquad B_\theta=\beta\sigma\zeta_\theta.
\]
This holds for every sufficiently large integer n, irrespective of parity. Any fixed finite degree is excluded for large A. The smooth function on the right without its bounded error is strictly increasing for large n with derivative→L>0. Its continuous root at level A differs by O(1) from the smallest integer satisfying the exact strict inequality, by the uniform upper/lower error bounds (no assumed exact monotonicity of M_n is needed). Substituting
\[
 n_0=A/L-(B_\theta/L)\sqrt{A/L}+(p_\theta/L)\log A
\]
into that smooth function gives A+O(1), by elementary expansion of √n and log n. This proves (1).

At these first degrees nβ<A for sufficiently large A, because nβ/A→1/(1+τ)<1. Thus the optimal unconstrained tilt is negative; negativity actually occurs at small positive tilts when (3) is strict. This is why the symmetric optimal-tilt argument alone does not solve this regime.

## Reproducibility and scope

[rare_bernoulli_rank_two_agent24.py](rare_bernoulli_rank_two_agent24.py) gives log-domain numerical diagnostics (NumPy/SciPy) for β=log 2, 0.2, 1.1 at n=100,400,1600,6400,25600. It enumerates all shapes at n≤400, and a ±45 neighborhood of the analytically predicted centers at larger n. The residuals log M_n-βτ n-βσζ√n+p log n remain bounded in these diagnostics; maximizer offsets also remain bounded. Approximate ζ_R=-0.7649508673897647. These numerical calculations are not a proof of the global maximum or the asymptotic remainder; the uniform analytic bounds above supply both.

The new result concerns all fixed c>0 as the probability of the larger atom tends to zero. It is not a uniform two-parameter limit in c and π, and does not address d≥3 or arbitrary Jack parameter. The prior symmetric theorem gives all-c exact first degrees and a different large-c limit. No claim is made that the source manuscript posed this companion as a distinct original problem.
