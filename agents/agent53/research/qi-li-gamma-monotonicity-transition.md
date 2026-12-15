# Corrected parameter transition in Qi–Li Problem 2.2

**Status:** author-level analytic classification; sharpened numerical enclosure and uniqueness of the critical contact reduced to the accompanying exact interval certificate (not certified until a matching CI run passes). No additional verified original count. 

Source: F. Qi and W.-H. Li, *Integral representations and properties of some functions involving the logarithmic function*, Filomat 30:7 (2016), 1659–1674, DOI 10.2298/FIL1607659Q, [PDF p.1663](https://www.pmf.ni.ac.rs/filomat-content/2016/30-7/30-7-2-1664.pdf#page=5), Problem 2.2. They ask for thresholds 1<τ₀<τ₁ such that the function
[
 U_τ(x)=\frac{\log\Gamma(x)}{\log(x^2+τ)-\log(x+τ)}
]
(with the continuous value −(1+τ)γ at x=1) is increasing below τ₀, nonmonotonic between the thresholds, and decreasing above τ₁. P. A. Kupán, Gy. Márton and R. Szász, *A result regarding monotonicity of the Gamma function*, Acta Univ. Sapientiae Math. 9 (2017), 291–302, DOI 10.1515/AUSM-2017-0022, [PDF](https://emis.de/ft/40385), proved monotonicity for τ≤25 and suggested numerically that the first threshold lies in (212,213). Their Theorem 2 gives the strictly increasing ratio of logarithmic denominators for decreasing parameter, hence the downward-closed monotonicity regime is implicit in prior work. They did not give a rigorous (212,213) bound or a uniqueness theorem for the critical point. The scoped December 15, 2026 search found no later result of that form. Do not claim novelty for already known counterexamples, parameter-ratio monotonicity, or the 25 bound.

## 1. Exact analytic correction

There is **no** decreasing regime at any finite parameter. There exists exactly one transition parameter τ*∈[25,1000), with U_τ strictly increasing on (0,∞) iff 0≤τ≤τ*, and nonmonotonic iff τ>τ*. It has the following exact one-dimensional variational characterization. For x>2 write L(x)=log Γ(x), P(x)=ψ(x), D(x,τ)=log((x²+τ)/(x+τ)). Put
[
 E(x,τ)=xD_x(x,τ)/D(x,τ).
]
Define Θ(x)=+∞ if xP(x)/L(x)≥(2x−1)/(x−1); otherwise Θ(x) is the unique positive solution of E(x,Θ)=xP(x)/L(x). Then τ*=min_{x>2} Θ(x). The minimum is attained at a finite interior x>2. At every minimizer, G=P D−L D_x=0 and G_x=0.

**Proof.** For x≠1 put F(x)=log Γ(x)/log x and
[
 R_τ(x)=D(x,τ)/\log x=\int_1^2\frac{x^s}{x^s+τ}\,ds
]
(the identity and smooth continuation through x=1 follow from the fundamental theorem of calculus). R_τ is positive, and increasing in x when τ>0. Also F is strictly increasing on (0,∞): for x>1, it is the average of tψ(t) against dt/t on [1,x]. That function is strictly increasing for t≥1 since ψ(t)≥−γ, tψ'(t)>1 by comparison of the positive trigamma series with its integral, and γ<1. For 0<x<1, put f(x)=−log Γ(1+x), positive and concave with f(0)=f(1)=0. The recurrence for Γ gives F=−1+f/(−log x). Concavity implies f'≥−f/(1−x), and the quotient derivative is at least f[1/x+log x/(1−x)]/(log x)^2>0 (since 1−x+x log x>0). The common limit at x=1 is −γ. Because F<0 for x<2, U_τ=F/R_τ is strictly increasing on (0,2], for every τ≥0. In particular its derivative at x=2 is positive.

For x>2, the derivative sign of U_τ is the sign of G(x,τ), equivalently xP/L−E. Differentiating the R representation in x shows
[
 E(x,τ)=1/\log x+\mathbb E_{w_τ}[sτ/(x^s+τ)],
 \qquad w_τ(s)\propto x^s/(x^s+τ),\quad 1≤s≤2.
]
At fixed x>1 this is strictly increasing in τ: the explicit τ derivative of sτ/(x^s+τ) is positive, and the change in normalized weights contributes a covariance with −1/(x^s+τ). For τ>0 the first function need not be increasing in s for arbitrary x, so do **not** rely on that covariance sign. Instead use the following exact denominator calculation, which also supplies a direct proof of the required monotonicity:
[
 D_τ=1/(x^2+τ)-1/(x+τ),\quad
 D_{xτ}=-2x/(x^2+τ)^2+1/(x+τ)^2.
]
Let A=x²+τ, B=x+τ, h=A−B>0. If D_{xτ}≥0, then D_{xτ}D−D_xD_τ>0 immediately (D_x>0, D_τ<0). If D_{xτ}<0, use D=log(A/B)<h/B to get
[
 D_{xτ}D-D_xD_τ
 > D_{xτ}h/B+D_x h/(AB)
 = \frac{h^2}{AB^3}>0.
]
The last equality follows by substituting D_x=2x/A−1/B and simplifying. Thus ∂_τ E>0 at every x>1, τ≥0. (This argument is equivalent to part of the 2017 Theorem 2.)

Since at τ=0 U_0=F, its derivative is strictly positive on x>2, and E(x,0)=1/log x. At τ→∞, τD→x²−x and τD_x→2x−1, hence E→(2x−1)/(x−1). The derivative criterion therefore holds at a fixed x>2 exactly for τ≤Θ(x), with the stated convention and equality only at the finite threshold. Taking the intersection over x gives the variational characterization. The cited 2017 theorem supplies τ*≥25. For the upper bound, at τ=1000, x=10 and 5, use z/(1+z)≤log(1+z)≤z to obtain
[
 U_{1000}(10)≤(1100/90)\log(9!)<(1100/90)(41/10)\log24<(1005/20)\log24≤U_{1000}(5).
]
Here 9!/24⁴=35/32<11/10, and (11/10)^10<24. All inequalities are strict where needed. Continuity implies τ*<1000.

For finite τ, Stirling gives U_τ(x)~x as x→∞. Thus it can never be decreasing. At τ≤τ* the derivative is nonnegative everywhere (strict positivity on x>2 except possibly at threshold contacts), and U_τ is real analytic and nonconstant, so it is strictly increasing even at τ*. For τ>τ* some x>2 has negative derivative while U_τ(x)→∞: it is nonmonotonic.

For compactness of the minimizing set, uniformly in τ∈[0,1000], G(x,τ)>0 near x=2, since L(2)=0 and ψ(2)>0. For x sufficiently large, D≥log(x²/(x+1000))>2 and D_x≤2/x; convexity of L gives L(x)≤(x−2)ψ(x) for x≥2. Hence G>ψ(D−2)>0 uniformly at infinity. At τ*, if G were strictly positive on the remaining compact interval, the same inequalities and continuity would extend monotonicity to some larger τ, a contradiction. So G has at least one zero at an interior x>2, and at that point G_x=0 (it is a nonnegative differentiable function). Such a zero is equivalent to Θ(x)=τ*. This proves attainment. ∎

## 2. Stronger quantitative result: exact certificate obligations

Exploratory nonvalidated calculations locate τ* near 212.43732485 and x* near 8.8914104. The following finite checks would turn the old numerical suggestion into a rigorous bracket and prove the critical point unique:

1. G(x,212)>0 on [2,64].
2. G(x,213)>0 on [2,8] and [10,64].
3. G(9,213)<0.
4. G_xx(x,τ)>0 on [8,10]×[212,213].

The tail x≥64 is automatically positive for τ≤213 by the preceding bound D>2, since x²/(x+213) increases and 4096/277>9>e². The parameter comparison of section 1 propagates the positivity at 213 to all smaller parameters. Check 1 and 3 then force 212<τ*<213. All contacts at τ* lie inside (8,10), and check 4 implies at most one by strict convexity. Moreover within the box (8,10)×(212,213), the simultaneous equations G=G_x=0 characterize precisely (x*,τ*): any such point is the unique minimum of G on [8,10], and G>0 elsewhere, making the corresponding τ the transition parameter. This gives an exact unique-root specification, not merely an optimization formula.

The derivatives to certify are
[
 G_x=ψ' D-LD_{xx},\qquad
 G_{xx}=ψ''D+ψ'D_x-ψD_{xx}-LD_{xxx},
]
[
 D_x=2x/A-1/B,\quad D_{xx}=2(τ-x²)/A²+1/B²,\quad
 D_{xxx}=4x(x²-3τ)/A³-2/B³.
]
The accompanying pure integer interval program uses outward rounding, range-reduced logarithm series with explicit tail, positive-argument Stirling remainders after shifting x by 30, and adaptive complete coverage. If it passes, the finite inequalities above hold rigorously. Until then only section 1 is an established author-level result; the numerical estimates are not certificates.

## 3. Reproducible error bounds

For z=x+30≥32, write
[
 S_L=(z-1/2)\log z-z+\tfrac12\log(2π)+1/(12z)-1/(360z³),
]
[
 S_ψ=\log z-1/(2z)-1/(12z²)+1/(120z⁴),\quad
 S_1=1/z+1/(2z²)+1/(6z³)-1/(30z⁵),\quad
 S_2=-1/z²-1/z³-1/(2z⁴)+1/(6z⁶).
]
Classical alternating remainder bounds on the positive axis give L(z)∈[S_L,S_L+1/(1260z⁵)], ψ(z)∈[S_ψ−1/(252z⁶),S_ψ], ψ'(z)∈[S_1,S_1+1/(42z⁷)], and ψ''(z)∈[S_2−1/(6z⁸),S_2]. These follow, for example, by expanding the partial-fraction identity t/(1−e^(−t))=1+t/2+2Σ_{k≥1}t²/(t²+4π²k²) through the t⁴ term and bounding its positive remainder by t⁶/30240, then Laplace integrating (or differentiating once, with sign reversed), and integrating from infinity using the usual Stirling limits for ψ and L. The recurrence Γ(z)=Γ(x)∏_{j=0}^{29}(x+j) and its differentiated versions return enclosures at x. For an interval [a,b]⊂[2,64], use L and ψ increasing, ψ' decreasing, ψ'' increasing (trigamma and higher derivatives from their absolutely convergent sums). Every logarithm is evaluated by binary range reduction and the positive atanh series on [1,2], with an explicit geometric tail; π is enclosed by Machin's identity and alternating series.

This target was absent from the portfolio search at 10:33 UTC. Source text and prior work obtained; PDF screenshot transport failed. Independent mathematical/priority review still required, especially since the impossible decreasing regime is elementary and the monotonic-regime structure is implicit in the 2017 theorem.
