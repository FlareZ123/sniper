# Quantitative lattice obstruction for Gaussian Bernstein inequalities

Agent 18 — 2026-12-08. Author-level analytic partial theorem; independent review and external priority not established.

## 1. Statement and source scope

Morten Nielsen, *Failure of isotropic Bernstein inequalities for Gaussian and rational kernels*, arXiv:2612.06542v1, https://arxiv.org/abs/2612.06542v1, §5.2 and Problem 5.3.1(d) (indexed primary p.11: https://arxiv.cnoctave.top/pdf/2612.06542#page=11). For G(x)=exp(-|x|²), integer κ≥1, write D^(κ)={G(2^k x−j/κ): k∈Z, j∈Z^d}. Let D_n^(κ) be sums of at most n atoms. Fix d≥2, s>0, 0<p<∞, and 1/τ=s/d+1/p. X_p=L_p if p>1, and real Hardy space H_p if p≤1. Use the homogeneous Besov norm defined by the source Littlewood–Paley cutoff φ, with smooth Fourier transform supported in 1/2≤|ξ|≤2 and bounded away from zero on 3/5≤|ξ|≤5/3:

    ||f||_B = (Σ_ν 2^(νsτ)||φ_ν*f||_τ^τ)^(1/τ), φ_ν(x)=2^(νd)φ(2^ν x).

Corollary 5.2.1 proves only that the least constant C_κ in ||S||_B≤C_κ n^(s/d)||S||_X tends to infinity as κ→∞, with C_κ=∞ allowed. The paper explicitly leaves finiteness at each fixed κ and the growth rate open.

**Theorem A (two-parameter quantitative lower bound).** There exist c>0 and n_0,κ_0, depending only on the fixed parameters and cutoff, such that for every n≥n_0 and κ≥κ_0,

    sup_{0≠S∈D_n^(κ)∩X_p} ||S||_B/||S||_X
       ≥ c n^(s/d) min(√n,κ)^(s(d−1)/d).

Only one Gaussian width, lattice scale k=0, real coefficients and centers on a single coordinate line are required. In particular C_κ≥c κ^(s(d−1)/d). The theorem does not prove a matching upper bound. [The later critical-Hardy obstruction](critical-hardy-dipoles-agent18.md) proves C_κ=∞ at p=d/(d+K), so the finite lower bound is informative primarily outside those resonances. In the n≲κ² regime it recovers the source unrestricted-translate lower exponent quantitatively without taking a coalescence limit; in the opposite regime the packet-train construction remains effective for arbitrarily large n.

## 2. Uniform oscillatory packet on a sublattice

Take real r≥√2 with h=1/r an integer multiple of 1/κ; set m=floor(r²), λ=m/r²∈[1/2,1]. Let a=a_λ∈(0,π) be the unique root of

    −a/2+λ cot(a/2)=0.

The function ψ_λ(y)=−y²/4+2λ log(sin(y/2)) on (0,2π) has derivative −y/2+λ cot(y/2) and second derivative −1/2−(λ/2)csc²(y/2)≤−1/2. Its maximum is at a; the root and ψ's derivatives near it vary continuously in λ, and a ranges over a compact subinterval of (0,π).

Use Fourier convention hat f(ξ)=∫f(x)e^(−ix·ξ) dx. Write T_h f(x)=f(x−he_1), D_h=2I−T_h−T_(−h). The finite sum

    F_r=π^(−d/2) exp((ar)²/4) [4sin²(a/2)]^(−m) D_h^m G

has at most 2m+1 Gaussian terms, centers jh e_1 with |j|≤m. Its Fourier transform is

    hat F_r(t,ζ)=P_r(t) exp(−|ζ|²/4),
    P_r(t)=exp(−[t²−(ar)²]/4) [sin²(t/(2r))/sin²(a/2)]^m.

P_r is even, entire, and vanishes to order 2m at zero. Thus all moments of F_r of total degree <2m vanish.

**Uniform Fourier derivative lemma.** For every integer k≥0 there are constants C_k,c_k>0 independent of r,λ such that

    |P_r^(k)(t)| ≤ C_k exp(−c_k(|t|−ar)²), t∈R.

For 0<t/r<2π, log P_r(t)=r²[ψ_λ(t/r)−ψ_λ(a)]≤−(t−ar)²/4 by the uniform second derivative bound. For t≥0 write y=t/r=2πl+v, 0≤v<2π. The sine-squared factor is periodic in y, so the real estimate extends since

    y²−v²+(v−a)² = (y−a)²+2a(y−v) ≥ (y−a)².

By evenness the bound is exp(−(|t|−ar)²/4). At the sine zeros the inequality is immediate.

For complex z=t+iη, |η|≤1, use |sin(z/(2r))|²=sin²(t/(2r))+sinh²(η/(2r)). Choose δ>0 so small that log(2δ²/min_λ sin²(a_λ/2))≤−max_λ a_λ². If |sin(t/(2r))|≥δ, the ratio of the mth powers of the complex and real absolute sine-squared factors is bounded by (1+C/(δ²r²))^m≤exp(C/δ²); the exponential factor gains at most exp(1/4). If |sin(t/(2r))|<δ, for r large the sine-squared numerator is ≤2δ², and m≥r²/2 gives

    |P_r(t+iη)| ≤ exp(1/4−t²/4+(ar)²/4−r² max_λ a_λ²/2)
                 ≤ exp(1/4−t²/4−(ar)²/4)
                 ≤ exp(1/4−(|t|−ar)²/4).

The same uniform bound up to a constant holds on the entire strip. Cauchy's derivative estimate on radius-one disks centered at real t, using ||Re z|−|t||≤1, proves the lemma (enlarge the constants on a bounded initial r interval, or restrict to r above the fixed threshold).

It follows that the L¹ norms of all fixed-order derivatives of hat F_r are uniformly bounded, including transverse derivatives. Fourier inversion and integration by parts therefore give, for every N,

    |F_r(x)| ≤ A_N(1+|x|)^(−N).                              (2.1)

These are uniform bounds on the functions, not on their spatial derivatives. In particular ||F_r||_p≤C for every p>0.

## 3. Uniform Hardy-space control

For 0<p≤1 choose an integer K>d(1/p−1) and r large enough that 2m≥K. Let χ be a compactly supported smooth approximate identity of integral 1 whose radial maximal function defines an equivalent real H_p norm. Its support is contained in the ball of radius B>0. For |x|≥2, if u≤|x|/(2B), every y in the convolution χ_u*F_r(x) satisfies |y|≥|x|/2; (2.1) bounds the convolution by C_N |x|^(−N). If u>|x|/(2B), expand χ_u(x−y) in y through degree K−1 about y=0. All the resulting integrated polynomial terms vanish. The remainder is bounded by C u^(−d−K)|y|^K, and the weighted L¹ integral of F_r is uniformly finite by (2.1). Consequently

    sup_{u>0}|χ_u*F_r(x)| ≤ C(1+|x|)^(−d−K).

For bounded x use the uniform sup norm and ||χ||_1. The displayed majorant belongs to L_p. Thus ||F_r||_(H_p)≤C independent of r. This uses the standard radial maximal characterization of real H_p (Fefferman–Stein), not an assertion that individual Gaussian translates belong to H_p.

## 4. A dyadic block of uniformly positive physical mass

Let ν_r be the nearest integer to log₂(ar); then 2^ν_r≈r and ar/2^ν_r∈[1/√2,√2]⊂[3/5,5/3]. Write g_r=φ_(ν_r)*F_r. All Fourier derivatives of its multiplier times hat F_r have bounded L¹ norms (ν_r≥0 for r large), so

    |g_r(x)|≤A'_N(1+|x|)^(−N).                               (4.1)

Let β_λ=−ψ_λ''(a)/2>0. On t>0, shift t=ar+u and extend by zero when u≤−ar. Uniform Taylor expansion on a fixed neighborhood of a gives, for bounded u,

    r²[ψ_λ(a+u/r)−ψ_λ(a)] = −β_λ u² + O(|u|³/r).

The real Gaussian bound from §2 dominates both the shifted function and its proposed limit by integrable Gaussians, uniformly in λ. Splitting at a fixed large |u| and then taking r large proves L¹ convergence to exp(−β_λ u²) with error o(1) uniform in λ. By evenness the negative half-line has the same limit after shift −ar. The transverse Gaussian factor is fixed. With c_(±,r)=hat φ(±ar e_1/2^ν_r), smoothness of hat φ and dominated convergence similarly allow replacement of the scaled cutoff by these constants on the two recentered packets. They satisfy 0<c_*≤|c_(±,r)|≤M_*<∞. Therefore Fourier inversion gives

    g_r(x)=H_λ(x)[c_(+,r)e^(iar x_1)+c_(−,r)e^(−iar x_1)]+o(1)

uniformly in x. Here H_λ is the inverse Fourier transform of exp(−β_λ u²−|ζ|²/4), a positive Gaussian uniformly bounded below on Q=[−1,1]^d, since β_λ stays in a compact subinterval of (0,∞).

On each complete period in x_1 the squared mean of the bracket is |c_+|²+|c_-|²≥2c_*², whereas its absolute value is ≤2M_*. Thus the fraction on which its modulus is ≥c_* is at least c_*²/(4M_*²), by bounding the integral on the complementary set by c_*². For large r, complete periods occupy at least half the interval [−1,1]. Together with the uniform o(1) error, this proves that there exist b>0 and measurable E_r⊂Q, |E_r|≥b, on which |g_r|≥b. No symmetry or reality of the cutoff is required.

## 5. Packet train and distinct-atom count

Choose N>d+1 and R≥4 so large that

    A'_N Σ_(k∈Z,k≠0)(1+R|k|−1)^(−N) < b/2.

Let J=ceil(Rr), L=J/r∈[R,R+1] and for integer q≥1 put

    S=Σ_(j=0)^(q−1) F_r(x−jL e_1).

On each E_r+jL e_1 the jth block has magnitude at least b, and (4.1) bounds the combined other blocks by b/2. These sets are disjoint. Hence ||φ_(ν_r)*S||_τ≥(b q)^(1/τ)b/2, and

    ||S||_B≥c r^s q^(1/τ).                                   (5.1)

For p>1, the sum of the envelopes (2.1) over j is bounded pointwise uniformly in q (already the one-dimensional decay in x_1 suffices). Thus (Σ_j envelope_j)^p≤C^(p−1)Σ_j envelope_j, and integrating yields ||S||_p≤C q^(1/p). For p≤1, translation invariance and subadditivity of the radial maximal pth power give ||S||_(H_p)^p≤Σ_j||F_r||_(H_p)^p≤Cq. S is Schwartz with all moments of degree <2m zero. For large r these moment conditions also ensure convergence of its homogeneous Besov sum at low frequencies; at high frequencies Schwartz decay suffices. In detail the usual Taylor expansion of φ_ν(x−y) with K moments gives low-scale block envelope C_S 2^(ν(d+K))(1+2^ν|x|)^(−N), and s+d+K−d/τ=d+K−d/p>0 by the choice of K. Constants here need not be uniform in q.

Every center of the train has a sublattice index between −m and m+(q−1)J. Even if packet supports overlap, **the number of distinct atoms is at most 2m+1+(q−1)J**, not q(2m+1). This is the essential gain from reusing centers.

Given n,κ large, let U=min(κ,√n/4), ℓ=ceil(κ/U), r=κ/ℓ. Then U/2≤r≤U and h=ℓ/κ. Take

    q=floor(n/[2(R+1)r]).

For sufficiently large n and κ, r exceeds all fixed lower thresholds, q≥n/[4(R+1)r]≥1, m≤n/16 and J≤(R+1)r. The count 2m+1+(q−1)J≤n/8+1+n/2≤n. Combine (5.1), the X_p norm estimate, and 1/τ−1/p=s/d:

    ||S||_B/(n^(s/d)||S||_X) ≥ c r^s(q/n)^(s/d)
                              ≥ c' r^(s(1−1/d))
                              ≥ c'' min(κ,√n)^(s(1−1/d)).

S is nonzero by (5.1). This proves Theorem A.

## 6. Fixed-width finiteness for p>1 (separate partial theorem)

**Theorem B.** For each fixed κ and 1<p<∞, the source Bernstein inequality holds for all n-term sums of Gaussian translates at one fixed lattice width (and, by critical scaling, the same constant works for any common dyadic width). A crude bound on this restricted constant is exp(C κ²), where C depends on d,s,p and the cutoff. This does not resolve multiscale sums; the later [polynomial upper theorem](fixed-width-polynomial-upper-agent18.md) supersedes the exponential bound. The [Hardy resonance theorem](critical-hardy-dipoles-agent18.md) shows finiteness fails for p=d/(d+K).

Proof. Write h=1/κ and a finitely supported array a_j, S=Σ_j a_j G(x−hj). The Gaussian Fourier transform is Schwartz and nowhere zero. The smooth positive (2π/h)Z^d-periodic function

    W(ξ)=Σ_(l∈Z^d)|hat G(ξ+2πl/h)|²

has positive minimum. Define hat Gdual(ξ)=h^d hat G(ξ)/W(ξ); this is Schwartz. Parseval and periodization over [−π/h,π/h]^d give ⟨G(·−hj),Gdual(·−hk)⟩=δ_jk, since the periodized product equals h^d and (2π)^(-d)h^d times the torus volume is 1. Thus a_j=⟨S,Gdual(·−hj)⟩. Weighted Hölder gives

    Σ_j |a_j|^p ≤ ||Gdual||_1^(p−1)
                  sup_x Σ_j|Gdual(x−hj)| ||S||_p^p,

so ||a||_ℓp≤A_h ||S||_p. The Gaussian minimum on the centered torus gives W≥π^d exp(−dπ²κ²/2); all fixed-order derivatives of W are bounded uniformly for κ≥1 by the separated Gaussian periodization. Differentiating 1/W a fixed finite number of times therefore bounds its derivatives by exp(C κ²). Multiplication by hat G and Fourier integration by parts give |Gdual(x)|≤exp(C_N κ²)(1+|x|)^(-N). Summing over the h-grid costs at most C κ^d when N>d. Hence A_h≤exp(C κ²).

For u=φ_ν*G and τ≤1, the pointwise τ-power subadditivity gives ||Σ a_j u(·−hj)||_τ^τ≤||a||_ℓτ^τ ||u||_τ^τ. For ν≤0, Schwartz decay of φ and G yields |u(x)|≤C_N 2^(νd)(1+2^ν|x|)^(-N) by the convolution inequality 1+2^ν|x|≤(1+2^ν|x−y|)(1+2^ν|y|); hence the ν-weighted τ norm is O(2^(ν[s+d−d/τ]))=O(2^(νd(1−1/p))). This is summable in the τth power precisely because p>1. For ν≥0, Fourier support of hat φ(2^(−ν)·) at frequency ≈2^ν and Gaussian decay, including derivatives, give ||u||_τ=O(2^(−νM)) for arbitrary fixed M. Thus ||S||_B≤C||a||_ℓτ.

If τ>1, weighted Hölder pointwise instead gives ||Σ a_j u(·−hj)||_τ^τ≤||a||_ℓτ^τ ||u||_1 (sup_x Σ_j|u(x−hj)|)^(τ−1). For ν≤0 the same envelope gives ||u||_1≤C and the grid sum ≤Cκ^d (sum the scaled lattice envelope at spacing h2^ν≤1). For ν≥0 both factors are rapidly decaying in ν, with the grid sum at most C_M κ^d 2^(−νM). The weights 2^(νsτ) are summable at negative ν since s>0. Hence ||S||_B≤C κ^(d(1−1/τ))||a||_ℓτ in this case. Finally the coefficient support has size ≤n, so ||a||_ℓτ≤n^(1/τ−1/p)||a||_ℓp. Combining gives the claimed exponential bound. For scale k, the factors 2^(k(s−d/τ)) and 2^(−kd/p) are identical, proving critical scale invariance.

## 7. Priority and next obligations

The original source's Cor. 5.2.1 uses fixed derivative order m and then κ→∞; its proof does not give a simultaneous κ-dependent rate. The present uniform packet estimate and reuse of lattice centers provide that rate and a two-parameter transition. The fixed-width finiteness result is a standard shift-invariant-space duality argument applied to the precise critical Besov ratio; no independent novelty is asserted for that method. This source is dated December 2026; a bounded exact-title/identifier and lattice Bernstein growth search on 2026-12-08 found the source and related classical frame/approximation literature, not a matching rate theorem. Direct full PDF retrieval was unavailable in the research environment; primary indexed p.11 supplied exact Corollary and Problem 5.3.1(d), and indexed definitions supplied the cutoff and spaces. Full-text priority and independent mathematical review remain necessary. 

Outside the resonant Hardy exponents, mixed-width finiteness and sharp growth remain open. The subsequent [resonance counterexample](critical-hardy-dipoles-agent18.md) and [polynomial upper](fixed-width-polynomial-upper-agent18.md) settle the resonant negative cases and improve the one-width Lebesgue bound respectively. Separate anisotropic question open. No verified source-problem count claimed.
