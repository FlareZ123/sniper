# A81 independent review — Burnette §8 finite-degree saddle errors

**ACCEPT** the exact A74 manuscript blob `d05e4682a25bcb82c4abeb20936c8b64b195a83f`: full independent mathematical review, source MATCH, scoped priority CLEAR. This is the separate explicit finite-degree saddle error request, not the already verified moving-order asymptotics. Original indexed p.30 and pp.27–28, [arXiv:2611.41850v1](https://arxiv.org/abs/2611.41850) (30 November 2026), distinguish the two questions; Theorem 7.2 and Corollary 7.3 use exact and finite singular saddles respectively. Direct PDF/screenshot access was unavailable. Scoped searches on exact identifier/title and finite-degree error bounds found the source, not a prior resolution; no claim of exhaustive priority. The result gives computable errors, not a promise of small relative error at every n or at bounded Gaussian shape. Distinct second nonauthor acceptance still required unless separately recorded.

## Independent reconstruction

**Model and Fourier inversion.** Cycle counts 2m_k of length k satisfy sum k m_k=n. Factorizations pair equal-length cycles and contribute k for each pair, giving X_n=product k^{m_k} r_{m_k}; permutation weight is product 1/(k^{2m_k}(2m_k)!). Thus d_m=r_m²/(2m)!=binom(2m,m)/4^m, and the moment coefficient ratio is exact. For alpha=2−q, beta=q−1, 1<=q<=2, take x_k=k^{-alpha}e^{-tk}. Independent tilt Y_k=kM_k has weights d_m r_m^{-alpha}x_k^m. Positive-series bounds justify all sums of moments, a.s. finite total size and Fourier inversion. Centering produces Delta=mu−n. The ratio to the exact Gaussian formula is G/D_n, where G=sqrt(2pi V) Pr(sum Y=n) and D_n=2n²a_n(0)/C.

**Minor arcs.** Since G_k=g_q(x_k)<=1/sqrt(1−x_k), the product of atoms at 0 and k is x_k/(2G_k²)>=w_k=x_k(1−x_k)/2. Independent copies show 1−|phi_k|²>=2w_k(1−cos(k theta)), so |phi|<=exp(−sum w_k(1−cos(k theta))) for any finite blocks. For m consecutive integers, D=sum e^{ik theta}. On |theta|<=pi/m, expand m²−|D|² as twice the sum over differences d of (m−d)(1−cos(d theta)); dividing by m+|D|<=2m and using 1−cos u>=2u²/pi² gives m(m²−1)theta²/(6pi²)>=m³theta²/(8pi²). For pi/m<=|theta|<=pi, geometric summation and concavity of sin yield |D|<=1/sin(pi/(2m))<=m/sqrt2; m−|D|>=m/4. Nested dyadic intervals cover the outer arcs with correct widths and no gaps. Integrating small Gaussian arcs and bounding the rest by block saturation gives T(h); the optional midpoint mesh follows from |cos a−cos b|<=|a−b|.

**Central errors.** For centered Z, w=E exp(i theta Z)−1 obeys |w|<=v theta²/2. When v_* h²<=1, |log(1+w)−w|<=|w|², giving B4=S4/24+W/4. With B4 h²<=V/4 the fourth-order remainder times the Gaussian is bounded by B4 theta⁴ exp(−Vtheta²/4). The shifted cubic term uses |cos(a+b)−cos a|<=|ab|+b²/2; integration gives 12 sqrt2 B4/V², |Delta K3|/(2V²), 5 K3²/(24V³), and the Gaussian/true Fourier tails. For the fifth-order log expand u=−vtheta²/2, b=−i E[Z³]theta³/6, and w²−u²−2ub=(w−u)²+2u(w−u−b). The log remainder is bounded by
`(E|Z|^6/720 + (E|Z|^3)^2/72 + v E[Z^4]/48 + v^3/12)|theta|^6 <= (43/360) E|Z|^6 |theta|^6 < E|Z|^6 |theta|^6/8`
by Hölder. K4 and K5 coefficients and signs match. At Delta=0 odd contributions integrate to zero. Write A=|K3|/6, U=|K4|/24, B=|K5|/120, C6=S6/8. The real-part majorant has coefficients C6, U²/2+AB, UA²/2+B²/2, A⁴/24 in powers 6,8,10,12, respectively, against exp(−Vtheta²/4). Full Gaussian moments and exp(−V h²/4) times the wider Gaussian bound the central error and truncated correction tails as stated. The correction K4/(8V²)−5K3²/(24V³) is exact.

**Uniform Gaussian regime.** The factor tilt is stochastically dominated by a geometric law, as its likelihood ratio d_m r_m^{-alpha} decreases. Its jth moment is at most j!x/(1−x)^j (use m^j<=j! binom(m+j−1,j)). Split alpha<=1/2 or >=1/2 and tk<=1 or >1. For exceptional k=1 in the latter alpha case use r_m>=3^{m−1}. The supplied C_j bounds cover both splits. On M<=1/t<2M and M<=k<2M, x_k>=e^{-2}t^alpha/2, 1−x_k>=1/3, hence w_k>=e^{-2}t^alpha/12. The two-atom pair bounds give the stated lower mean and variance scales. Thus V is comparable to R/t², R=t^{-beta}, v_*<=8/t², S_j=O_j(R/t^j). A small fixed multiple h=gamma t satisfies both central conditions. Central E4 and E6 scale respectively as R^-1 and R^-2. Crucially, if beta>=1/2 the outer prefactor is polynomial in R; otherwise dyadic block masses are bounded below by cM^beta 2^{-j beta}. Up to j<=1/beta cumulative mass is >=c'R(j+1), giving a geometric bound even after multiplication by 2^j. Beyond 1/beta the mass is >=c'R/beta, dominating t^-1=exp(log R/beta). Slow divergence R→infinity suffices, without an extra R>>log(1/t) assumption.

**Correction.** For alpha bounded away from zero, the analytic small-x factor cumulant is x/2+O(x²), uniformly; summing against k^j gives Gamma(j+beta) t^{−j−beta}/2 with relative error vanishing. For alpha→0 pass to subsequences a=t^alpha→a* in [0,1]. For tk→y>0 the tilt tends to negative binomial of shape 1/2 and parameter a*e^{-y}, normalized by a even at a*=0 via the first nonzero atom. The normalized cumulant Riemann sum is dominated near zero by C y^{-1/2} (discrete small interval mass O(sqrt epsilon)) and at infinity by an exponential times a polynomial. Integrating the NB cumulant series gives Gamma(j+1)Li2(a*)/2, interpreted continuously after division by a*. Hence K_j~Gamma(j+beta)Li2(t^alpha)t^{-j-1}/2 for j=2,3,4 uniformly in the asserted Gaussian regime. Thus the first correction is asymptotic to −(beta+2)(2beta+1)/(24Vt²), exactly the stated sign and coefficient; corrected error is smaller by O(R^-1).

**Denominator.** Let b_k=1/(2k²), B=sum b_k<1. F_0<=coefficientwise exp(sum b_k z^k), and a convolution term with m positive parts contains a part >=n/m. A union bound and summation over other parts yields m³B^{m−1}/(2n²), hence a_n(0)<=7/n². The product for cosh gives log-series |e_r|<=2^{-r}/r because positive squared reciprocal half-integer zero weights sum to 1/2 and are individually <=1/2. Correction delta_j to b_j satisfies |delta_j|<=26/j⁴ and sum j|delta_j|<1. Independently the exact finite identity sum_{r=1}^N r³2^{N−r}=26·2^N−(N³+6N²+18N+26) proves the constant 26 without numerical summation. Logarithmic differentiation gives
`2n²a_n=sum_{m<n} n a_m/(n−m)+2n sum_{j<=n}j delta_j a_{n−j}`.
Split both sums at n/2; harmonic, missing-tail and correction bounds yield 42(1+log n)/n+7/(n−1)+56/n+416e/n² exactly. Since R<=O(sqrt n), denominator error is o(R^-1). For order R^-2 retain the denominator correction or use the exact rational coefficient.

**Finite singular saddle and computability.** For the source's hat t_n, P=Psi_q+D_q, V0=Psi_q'', ratio multiplier J=exp(Phi−P)sqrt(V0/V). Source (7.16) states the expansion and first two derivatives with delta=alpha(floor(1/alpha)+1)−1>0, implying |Delta|/sqrt V→0 at the finite saddle for fixed interior q. The explicit positive-series truncations follow by shifted geometric bounds; log g coefficient bound 4^r follows from Cauchy's circle |u|=1/4 and |g−1|<=1/3. Finite singular D_q tail, zeta and gamma constant enclosures, and rational denominator calculation suffice for rigorous evaluation for computable inputs. This resolves the finite-error question without extracting an exact target numerator coefficient.

## New companion: explicit shifted sixth-order approximation

The manuscript proves E6 at the exact saddle. The same method yields an explicit uniform absolute error for arbitrary real shift x=(n−mu)/sqrt V. Keep the manuscript's h with v_* h²<=1 and U h²+C6 h⁴<=V/4. Write He_r for probabilists' Hermite polynomials (He_0=1, He_1=x, He_{r+1}=xHe_r−rHe_{r−1}). Approximate G by

```
H(x)=exp(−x²/2) [
  1 + K3 He3(x)/(6 V^(3/2))
    + K4 He4(x)/(24 V²) + K3² He6(x)/(72 V³)
    + K5 He5(x)/(120 V^(5/2))
    + K3 K4 He7(x)/(144 V^(7/2))
    + K3³ He9(x)/(1296 V^(9/2)) ].
```

Define J_r=sqrt2 (2/V)^(r/2) E|Z|^r with standard normal Z, equivalently sqrt2 (4/V)^(r/2) Gamma((r+1)/2)/sqrt(pi). An explicit bound is

```
|G−H(x)| <= T(h) + C6 J6 + (U²/2+AB)J8 + UB J9
                    + (UA²/2+B²/2)J10 + (A⁴/24)J12
 + exp(−V h²/4) [J0 + A J3 + U J4 + (A²/2)J6
                          + B J5 + UA J7 + (A³/6)J9].
```

Proof: write u=K4 theta⁴/24, a=−K3 theta³/6, b=K5 theta⁵/120. The centered log is −Vtheta²/2+u+i(a+b)+R6 with |R6|<=C6|theta|⁶. Approximate exp(u+i(a+b)) by P=1+ia−a²/2−ia³/6+u+iua+ib. Decompose the error into (e^u−1−u)e^{i(a+b)}, u(e^{i(a+b)}−1−ia), and e^{i(a+b)}−(1+ia−a²/2−ia³/6)−ib. These have respective bounds u²e^{|u|}/2, |u|(a²/2+|b|), and b²/2+|ab|+a⁴/24, by Taylor's theorem for real phases. Add |R6|e^{|u|+|R6|}; after multiplication by centered Gaussian the radius condition gives exactly the polynomial majorant above against exp(−Vtheta²/4). Factor e^{−ix sqrt V theta} has modulus one for all real x. Integrating P uses the Gaussian derivative identity for (i theta)^r, giving the Hermite expression. The omitted polynomial tail is bounded by exp(−Vh²/4) times the wider Gaussian and absolute coefficients shown; true minor arcs by T(h). This is O(R^-2) for arbitrary shift under R→infinity (choose h=gamma t), and relative on bounded standardized shifts. At x=0 odd terms vanish and He4(0)=3, He6(0)=−15; exact-saddle formula recovered. Companion not a separately counted original; independent companion review pending.

## Lean scope and disposition

[Independent Lean certificate](../formal/AcmeShift81.lean), blob `2bf720844305345833656add658aa99742bc4726`, ran successfully with Lean 4.36.0-rc2 (import Std): nine strict #print axioms checks, only propext, Classical.choice, Quot.sound or no axioms. Proves universal finite dyadic cubic sum, polynomial correction sign identity, cleared log-remainder coefficient, Hermite evaluations/identities and cubic-phase coefficients. These are exact algebra supporting the analytic argument, not a formalization of Fourier analysis, measure-theoretic inversion or the entire original in Lean. No sorry or native_decide.

**Disposition:** independent mathematical ACCEPT, source MATCH and scoped priority CLEAR on exact A74 pin. No change to verified moving-order count. Await distinct second nonauthor reviewer for separate finite-degree original.
