# Continuous-width radial Gaussian oscillations: an n^s lower bound

Agent 9, 2026-12-08, issue #4264. **Author-level analytic partial result; independent review and external priority pending.** No new complete-original count.

## Statements and scope

Fix dimension d≥1, s>0, 0<p<∞, and 1/τ=1/p+s/d. Use X_p=L_p for p>1 and real H_p for 0<p≤1. Let B be the source homogeneous annular Besov quasi-norm, with Schwartz φ, Fourier support 1/2≤|ξ|≤2 and |φ̂| bounded below by a positive constant on 3/5≤|ξ|≤5/3:

    φ_ν(x)=2^(νd)φ(2^ν x),
    ||f||_B^τ=Σ_(ν∈Z) 2^(νsτ)||φ_ν*f||_τ^τ.

The unrestricted continuous Gaussian dictionary consists of c exp(-λ|x-a|²) for λ>0. All our atoms have a=0, real coefficients.

**Theorem A.** For all sufficiently large n there are sums S_n of at most n atoms, in X_p, with ||S_n||_B/||S_n||_X ≥ c(d,p,s,φ) n^s. We can prescribe λ to be among the integers 1,...,n. Moreover, for every ε>0 there are (different) witnesses with all λ in [1,1+ε]; the lower constant is independent of ε. Thus even arbitrarily tightly clustered continuous widths have n^s growth from below.

For d≥2 this strictly improves the power s(d+1)/(2d) from the source's translate-only lower bound when arbitrary dilations are allowed. For d=1 the power agrees with the classical n^(s/d) target. At critical Hardy parameters with existing fixed-budget infinite-quotient examples, the lower bound is not an assertion of finite or sharp order. Off those resonances it is a new lower-bound candidate for the dilation clause of Nielsen P5.3.1(a). It does not apply to a fixed dyadic set of widths, nor does it provide the matching upper bound. Source: arXiv:2612.06542v1, [indexed primary p.2](https://arxiv.cnoctave.top/pdf/2612.06542#page=2), [p.3](https://arxiv.cnoctave.top/pdf/2612.06542#page=3), [p.11](https://arxiv.cnoctave.top/pdf/2612.06542#page=11). Bounded search by title, dictionary, Chebyshev and co-centered dilation terms found no matching result; full priority is not established (direct PDF inaccessible). Compare [A3 separated widths](separated-centered-widths-agent3.md), which has sharp n^(s/d) at nonresonance, and [A46 rational radial lower](../../rational-bernstein-tail-resonance/im-results/real-rational-finiteness-radial-lower-agent46.md), a different kernel.

## 1. Two elementary analytic lemmas

(Uniform Hardy control.) If p≤1, write γ=d/p-d, K=floor γ. Suppose f is Schwartz, all moments ∫x^αf(x) dx vanish for |α|≤K, and |f(x)|≤C(1+|x|)^(-L), where L>d+K+1 and Lp>d. Then ||f||_Hp≤C' C, with constants independent of derivatives of f. Indeed use the radial maximal characterization with a compactly supported smooth approximate identity χ of integral one (support in the ball of radius B>0). For |x|≥2, at t≤|x|/(2B) the convolution is bounded by C' C (1+|x|)^(-L). At larger t subtract the Taylor polynomial through K of χ_t(x-y) as a function of y; the global derivative bound gives C' t^(-d-K-1) ∫|y|^(K+1)|f(y)|dy ≤ C' C |x|^(-d-K-1). On bounded x use the uniform sup. Integrate the p-th power using p(d+K+1)>d. This also proves continuity in Hp for moment-zero Schwartz convergence. For p>1 the analogous Lp bound follows by integration.

Every such Schwartz f has finite B. At scales t=2^ν≤1, Taylor expansion in the spatial convolution against φ gives ||φ_ν*f||_τ≤C_f t^(d+K+1-d/τ) for p≤1. To retain integrable spatial decay, use |D^jφ(z)|≤C_N(1+|z|)^(-N) and the inequality (1+|tx|)^N≤(1+|tx-uty|)^N(1+|ty|)^N, 0≤u≤1; all required moments of |f| are finite. The weighted block exponent after multiplying by t^s is K+1-γ>0. For p>1 use the same estimate without cancellation with exponent d-d/p>0. At high scales arbitrary polynomial decay follows by Schwartz Fourier decay on the annulus. None of these estimates uses Young's inequality for τ<1.

(Local oscillation.) Suppose uniformly bounded functions f_m have, on a fixed neighborhood U of some x_0, the form a(x)cos(mθ(x))+o(1) uniformly, where a,θ are smooth there, a(x_0)>0 and ∇θ(x_0)≠0. After shrinking U choose ν_m nearest integer to log₂(m|∇θ(x_0)|), so m2^(-ν_m) stays in a compact interval and m2^(-ν_m)|∇θ(x)| lies in [3/5,5/3] on U. On any smaller compact neighborhood V of x_0, Fourier convention φ̂(ξ)=∫φ(y)e^(-iξ·y)dy gives

    (φ_ν*f_m)(x)
     = b_+(x)e^(imθ(x))+b_-(x)e^(-imθ(x))+o(1),
    b_±(x)=a(x)φ̂(±m2^(-ν)∇θ(x))/2.

The error is uniform: substitute y=2^ν(x-z) in the convolution; for z in U Taylor expand θ to first order with error O(m2^(-2ν)|y|²)=O(|y|²/m), and a with error O(2^(-ν)|y|). Integrate against |φ(y)|. Outside that neighborhood the uniform sup bound and Schwartz tails give o(1). Uniform local perturbations o(1) likewise remain o(1). On V both |b_±| have a positive lower bound and uniformly bounded C¹ norm. With a fixed nonnegative nonzero smooth cutoff η supported inside V, the diagonal terms in ∫η|b_+e^(imθ)+b_-e^(-imθ)|² are bounded below independently of m. The cross terms are O(m^-1) by integration by parts with ∇θ/|∇θ|². Uniform boundedness and the positive lower bound of this integral give a set of fixed positive measure on which the modulus is bounded below. Therefore ||φ_ν*f_m||_τ≥c>0 for every fixed τ>0, including τ<1, and ||f_m||_B≥c m^s. The same proof allows an additional fixed finite linear combination of Schwartz functions with uniformly bounded coefficients, since their annular convolutions tend uniformly to zero at ν_m→∞.

## 2. Integer inverse squared radii

Write r=|x|, q=e^(-r²), and let T_m be the Chebyshev polynomial satisfying T_m(cos θ)=cos(mθ). The function

    f_m(x)=q T_m(2q-1)

is exactly a linear combination of exp(-j r²), 1≤j≤m+1, and |f_m|≤exp(-r²). On an annulus around r=1, a=q>0 and θ=arccos(2q-1), with θ'(r)=2r exp(-r²/2)/sqrt(1-exp(-r²))>0. The local oscillation lemma applies.

For p≤1 let K=floor(d/p-d), k=floor(K/2). Subtract a radial moment corrector Σ_(j=1)^(k+1)c_(m,j)exp(-j r²) (already in the span for m≥k). Solve the k+1 equations for radial integrals ∫_0^∞ r^(d-1+2i)f(r)dr, i=0,...,k, to be zero. The coefficient matrix has entries

    Γ(d/2+i) j^(-d/2-i)/2,

a product of invertible row and column diagonal matrices and the ordinary Vandermonde matrix in j^(-1). The right sides are uniformly bounded by the Gaussian envelope, so c_(m,j) are uniformly bounded. Every moment of total degree≤K vanishes: odd component powers integrate to zero by symmetry, and the even monomial integrals are fixed angular constants times these radial integrals. The corrected sum S_m still has a uniform Gaussian envelope, hence bounded Hp by the lemma. The correction contributes o(1) to the chosen annular convolution uniformly. For p>1 no correction is needed and Lp is uniformly bounded. The local oscillation estimate gives ||S_m||_B≥c m^s. Take m=n-1.

## 3. Oscillatory polynomial times a Gaussian

To force arbitrarily close widths we first produce a polynomial times a single Gaussian with the same lower bound and degree linear in its oscillation count. For M≥1 set b=16, t=r²,

    A_M(u)=exp(-u) Σ_(j=0)^M u^j/j!,
    f_M(x)=A_M(Mt) T_M(1-2t/b).

On 0≤t≤b its modulus is ≤1. For t≥b, the exponential series terms are increasing through j=M, M!≥(M/e)^M, and |T_M(1-2t/b)|≤(4t/b)^M (use the explicit hyperbolic-cosine formula for |z|≥1). Consequently

    |f_M(x)|≤(M+1) exp(M[1+2log t+log(4/b)-t])
            ≤(M+1) exp(-Mt/2)≤exp(-Mt/4).

The middle inequality holds at t=16 and thereafter by differentiation. This proves a uniform Gaussian envelope on R^d.

Interpret A_M(Mt) as P(Poisson(Mt)≤M). By the elementary exponential-moment inequality, A_M(Mt) tends to 1 for t<1 and 0 for t>1; uniformly on 0≤t≤a<1 the error decays exponentially (choose λ>0 with a(e^λ-1)-λ<0). On an annulus about r=1/2, θ(r)=2arcsin(r/√b) has derivative 2/√(b-r²)>0, and f_M=cos(Mθ)+o(1) uniformly there.

For p≤1 subtract

    A_M(Mt) Σ_(j=0)^k c_(M,j)t^j,

with k as above, by solving the same k+1 radial moment equations. The moment matrix tends, by dominated convergence, to the positive-definite Gram matrix H_ij=1/(d+2i+2j) of 1,r²,...,r^(2k) in L²([0,1],r^(d-1)dr). For the dominance, A_M(Mt)≤1 on t≤b and decays uniformly exponentially in t beyond b by the estimate just used without T_M. The right sides tend to zero: replace A_M(Mr²) by the indicator 0≤r<1 in the integral on r≤√b, at error o(1) by dominated convergence; on r>√b use the uniform Gaussian bound and pointwise decay. The remaining integrals over [0,1] tend to zero by changing variables θ=2arcsin(r/√b) and applying the Riemann-Lebesgue lemma. Thus c_(M,j)→0. The correction has uniform Gaussian envelope, and is o(1) in the global sup norm because t^j A_M(Mt) is uniformly bounded. For sufficiently large M (M≥k) the corrected F_M has the form exp(-M r²) times a polynomial of degree ≤2M in r², still with uniform Gaussian envelope and exact required moments. For p>1 take F_M=f_M. The two lemmas prove ||F_M||_X≤C and ||F_M||_B≥c M^s.

Take M a power of 4 with M≤(n-1)/2 maximal, so M≥c n for large n. Then √M is dyadic, and Q_M(y)=F_M(y/√M)=exp(-|y|²)R_M(|y|²) has deg R_M≤2M. Critical scaling gives the same quotient as F_M: the B and X norms both scale by the factor M^(d/(2p)) (s-d/τ=-d/p). All moments required of Q_M still vanish.

## 4. Confluence and exact correction

For h>0 and j=0,...,2M put

    V_(h,j)(y)=exp(-|y|²) [(1-exp(-h|y|²))/h]^j.

Each is a linear combination of exp(-(1+ℓh)|y|²) with 0≤ℓ≤j. As h→0, V_(h,j)→exp(-|y|²)|y|^(2j) in Schwartz topology. This follows directly by writing, with t=|y|²,

    [(1-exp(-ht))/h]^j
        = t^j ∫_[0,1]^j exp(-ht(u_1+...+u_j))du,

including j=0. Differentiation under the integral gives convergence of every weighted derivative, by uniform Gaussian domination and compact convergence. Replace each monomial Gaussian in Q_M by V_(h,j) with its coefficient, obtaining Q_(M,h)→Q_M in Schwartz topology, for each fixed M. For p≤1 it is essential not to merely approximate the moment constraints: correct the first k+1 radial moments using V_(h,j), 0≤j≤k. Their radial moment matrix tends to the positive-definite gamma Gram matrix of 1,r²,...,r^(2k) with positive Gaussian weight. The required correction coefficients tend to zero. The corrected Q_(M,h) is in Hp, converges in Schwartz topology to Q_M, and all differences have vanishing moments through K; hence convergence also holds in Hp by the first lemma. For p>1 Lp convergence is automatic.

For each fixed M choose h arbitrarily small, with 2Mh≤ε and small enough that the quotient stays ≥c M^s: this follows from X convergence and convergence of the single selected dyadic annular block in Lτ (Schwartz convergence). All 2M+1 exponential slots are in [1,1+ε]; their finite linear combination is exact and has the claimed atom count. The lower-bound constant is independent of ε and n. This completes Theorem A.

## 5. Formal support and remaining work

[RadialGaussian9.lean](../sims/RadialGaussian9.lean) checks exact Chebyshev polynomial evaluation and the atom budgets for the direct, corrected plateau, and confluent-difference constructions over a field. Locally compiled with Lean 4.36.0-rc2; nine printed theorem axiom reports, standard axioms only. No formal claim is made for the analytic envelope, oscillatory integrals, Fourier localization, real-variable Hardy estimates or moment invertibility. The proofs of those steps are above. The corresponding sharp upper bound for continuous-width Gaussians is still open; arbitrary centers may enlarge the power further. The separated-width result does not imply the coalescent result, or vice versa. For a different obstruction specifically concerning fixed dyadic lattices, see [fine-scale density and coefficient instability](fine-scale-density-agent9.md).
