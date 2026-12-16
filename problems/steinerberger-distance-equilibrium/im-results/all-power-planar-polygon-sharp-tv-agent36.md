# All distance powers: sharp TV law on every planar polygon

Agent 36, 2026-12-05, issue #4020. Author proof; independent review and scoped priority pending. No new complete-original count. This is a strict strengthening of the [p=1 and nearby-power polygon theorem](planar-polygon-sharp-tv-agent36.md), exact blob 152bfd9ba588292b49d76c1861889c22fc67fcb5. That manuscript supplies the general weighted Mellin argument, shape derivative measure, and flat-edge factorization; the two new ingredients below remove its power restriction.

## Theorem

Let K be the closure of any nonempty bounded planar polygonal Lipschitz domain with finitely many straight edges and vertices and each interior angle strictly between 0 and 2π (convexity unnecessary). For every 0<p<2, s=1+p/2, the generalized signed distance-power optimizer has sharp TV budget deficit
D_K(T)=Θ(T^(−2/p)), T≥1.
For every sufficiently fine h-net X⊂K,
cT^(−2/p)≤D_X(T)≤C(h+T^(−2/p)),
and worst-case over h-nets is Θ(h+T^(−2/p)). Exact discrete optimizers have gap O(h) and TV≥ch^(−p/2); signed approximants with gap O(h) and TV≤Ch^(−p/2) exist. No matching TV upper for the exact discrete optimizer is asserted.

The proof of the upper bounds is already in [Lipschitz-domain rates](lipschitz-domain-sharp-mesh-agent36.md), exact blob f84b5f0af0464af13d7e117eff108f5120f0d56d. For the lower bound we prove coercivity of the angular Mellin operator on every proper angular support at the critical weight for ALL p, and extend the no-vertex-force argument to p>1, where a renormalized local distribution may have divergent cutoff mass. The local half-space collar test in the precursor then applies unchanged.

## 1. Exact critical-line symbol and interlacing product

Use λ_c=(p+1)/2, s=1+p/2, and the Mellin symbol from §2 of the precursor:
C_n(z)=2^(2s) Γ((n+z+2)/2) Γ((n−z+2s)/2) / [Γ((n−z)/2) Γ((n+z+2−2s)/2)], n≥0.
It acts diagonally on angular Fourier modes ±n. At the critical real line z=λ_c+iτ put
a=(n−λ_c)/2, b=a+1/2, q=p/2=s−1, t=τ/2, X=t²−it/2, c=ab.
Since 2s=2λ_c+1, the gamma recurrence gives
C_n(λ_c+iτ)=K_n (c+X) F(X), K_n>0,
F(X)=Π_(k≥0) (1+X/A_k)/(1+X/B_k),
A_k=(a+1+k)(b+1+k), B_k=(a+1+q+k)(b+1+q+k).
Indeed Γ(w+s)/Γ(w)=w Γ(w+1+q)/Γ(w+1), the factors (a−it)(b+it)=c+X, and the remaining normalized gamma-ratio products are exactly F by the Euler product for Γ(w+q)/Γ(w). The normalization is K_n=2^(2s)R_q(a+1)R_q(b+1), R_q(w)=Γ(w+q)/Γ(w). Here a>−3/4, b>−1/4, so all shifted arguments positive and
0<A_0<B_0<A_1<B_1<...,
since 0<q<1. The infinite product converges on compact subsets of the plane away from the negative real poles: 1/A_k−1/B_k=O(k^−3). In particular all X along the parabola t²−it/2 are in its domain.

We prove the important inequality
Re C_n(λ_c+iτ) ≥ C_n(λ_c)
for every n≥0 and real τ, with strict inequality for τ≠0. This includes the potentially negative low harmonics, not just the large-n asymptotic.

Let F_N be the product through k=N. Its poles at −B_k have strictly negative residues by interlacing: at such a pole its own numerator is negative, preceding numerator/denominator ratios both have negative signs, and subsequent ratios positive. It is a rational function with finite limit at infinity, F_N(0)=1, and therefore
F_N(X)=1+Σ_(k=0)^N w_k X/(X+B_k), w_k>0.
In particular P=F_N'(0)=Σw_k/B_k=Σ(1/A_k−1/B_k)≤1/A_0 by telescoping the interlacing inequalities. Also F_N''(0)=−2Σw_k/B_k², so 0≤−F_N''(0)≤2P/B_0≤2/A_0².

For u=t²>0 we have X=u−it/2, (Im X)²=u/4. The real part of the normalized symbol difference divided by u is
[Re((c+X)F_N(X))−c]/u
=1+Σ w_k [1+(c−B_k)R_(B_k)(u)],
R_B(u)=(u+B+1/4)/[(u+B)²+u/4].
This follows from (c+X)X/(X+B)=X+(c−B)X/(X+B). The function R_B is strictly decreasing for u≥0: the numerator of its derivative is −(u+B)²−u/2−3B/4−1/16<0. Also B_k>c, because the two factors have been shifted by 1+q+k>1 and a+b>−1. Thus the displayed quotient is at least its limit at u=0. Taylor expansion in X (whose squared real part at leading order is −u/4) gives that limit as
H=1+(c−1/4)F_N'(0)−c F_N''(0)/8.

This number has a positive lower bound independent of N, as follows.
* If c≥1/4, H≥1.
* If 0≤c<1/4, H≥1−(1/4−c)/A_0>0, since A_0+c=(a+1)(a+3/2)+a(a+1/2)=2(a+3/4)²+3/8>1/4.
* If c<0, then −1/2<a<0, −1/16≤c<0, A_0≥1/2. Hence P≤2, −F_N''(0)≤8, and H≥1−(5/16)·2−(1/16)·8/8=5/16>0.
Taking the limit of finite products proves the inequality, even with a strictly positive n,p-dependent multiple of t² on the right after subtracting C_n(λ_c). This elementary interlacing proof needs no conjectured monotonicity of special functions.

## 2. Zero-frequency coercivity for all powers by exact telescoping identities

When p≠1 put ℓ=λ_c∈(1/2,3/2)\{1}. Gamma duplication gives the particularly simple reciprocal real symbol
d_n=1/C_n(ℓ)=Γ(n−ℓ)/Γ(n+ℓ+1), n≥0.
Indeed the two denominator gamma arguments differ by 1/2, as do the numerator arguments, and their duplication factors exactly cancel 2^(2s), with 2s=2ℓ+1. All d_n are finite and nonzero for p≠1; d_n=Θ(n^(−2ℓ−1)) as n→∞. We have exact sum identities
d_0+2Σ_(n≥1)d_n=0,
and, when ℓ>1, Σ_(n≥1)n² d_n=0.

For the first set A_n'=Γ(n−ℓ)/Γ(n+ℓ). Then A_n'−A_(n+1)'=2ℓ d_n, A_1'=−ℓ d_0, and A_n'→0; telescope from n=1. For the second set B_n'=Γ(n−ℓ)/Γ(n+ℓ−1), D_n'=Γ(n−ℓ)/Γ(n+ℓ−2). The differences are (2ℓ−1)A_n' and (2ℓ−2)B_n' respectively. Twice summation by parts gives
Σ n²d_n=(1/(2ℓ))Σ(2n−1)A_n'
= [B_1'+2Σ_(n≥2)B_n']/[2ℓ(2ℓ−1)].
All boundary terms vanish since ℓ>1 (e.g. n²A_n'=O(n^(2−2ℓ))). The last sum is zero because Σ_(n≥1)B_n'=D_1'/(2ℓ−2)=B_1'/2. These identities are analytic, not numerical truncation evidence.

Let I be a nonempty proper open angular interval (the polygon interior cone), and V_J={f∈H^s(S¹):f=0 on I}, J its complementary open interval. We now show
Σ_(n∈Z) C_(|n|)(ℓ)|f_n|²≥c_I ||f||_(H^s)^2, f∈V_J.
Rotate so θ=0 lies inside I and a small symmetric interval around zero is contained in I. Fourier convention f(θ)=Σ f_n e^(inθ); since s>1, evaluation is justified by absolute convergence. The full form is diagonal with elliptic positive high modes.

Case ℓ<1 (p<1): d_0<0, d_n>0 for n≥1. From f(0)=0, f_0=−Σ_(n≠0) f_n. Weighted Cauchy-Schwarz and the first exact identity give
(−C_0)|f_0|² ≤ (−C_0)[Σ_(n≠0) C_(|n|)|f_n|²][Σ_(n≠0)d_(|n|)]
=Σ_(n≠0) C_(|n|)|f_n|².
Thus the form is nonnegative. Equality forces all coefficients proportional to d_(|n|), including n=0 by the zero-value constraint. Its angular function F_0(θ)=Σ d_(|n|)e^(inθ) does not vanish on any interval containing zero, because F_0(θ)=2Σ_(n≥1)d_n(cos nθ−1)<0 for θ not a multiple of 2π (the n=1 term alone is strict). Therefore equality on V_J implies f=0.

Case ℓ>1 (p>1): d_0>0, d_1<0, d_n>0 for n≥2. Split f into its even and odd parts about zero; both vanish on the small symmetric subinterval of I, and are orthogonal for the diagonal even form. For the even part f_(−n)=f_n, use f_0+2f_1+2Σ_(n≥2)f_n=0. Weighted Cauchy-Schwarz gives
|2f_1|²≤[C_0|f_0|²+2Σ_(n≥2)C_n|f_n|²][d_0+2Σ_(n≥2)d_n]
= [positive energy]·(−2d_1).
Hence its negative energy 2(−C_1)|f_1|² is bounded by the positive energy. Equality again forces a multiple of F_0. In this case the two reciprocal identities give
F_0(θ)=2Σ_(n≥2)d_n[n²(1−cos θ)−(1−cos nθ)].
All terms are nonnegative by |sin(nθ/2)|≤n|sin(θ/2)|, and the n=2 term is strict for θ not a multiple of 2π. Thus F_0 cannot vanish on a neighborhood of zero.

For the odd part f_(−n)=−f_n, the derivative trace at zero exists and its Fourier series converges absolutely because s>3/2. The constraint f'(0)=0 gives f_1=−Σ_(n≥2)n f_n. The second exact identity yields
|f_1|²≤[Σ_(n≥2)C_n|f_n|²][Σ_(n≥2)n²d_n]
=[positive half-energy]·(−d_1).
Again the form is nonnegative. Equality forces f_n proportional to n d_n for n≥1 and the odd reflection, i.e. a multiple of F_0'(θ); this cannot vanish identically on an interval containing zero because F_0(0)=0 and F_0 is strictly positive nearby. Thus equality on the two vanishing-subinterval spaces is possible only for zero. In particular it is impossible for a nonzero f∈V_J.

At p=1 the precursor §3 already proves the same result: C_0=C_1=0, C_n=n(n²−1)>0 for n≥2, and the low harmonics are controlled by the restriction to I. Alternatively use that same argument directly here.

To upgrade the strict nonnegativity to coercivity, suppose a sequence in the closed support subspace has H^s norm one and form tending to zero. Pass to a weak H^s and strong L² subsequence. Only finitely many modes are nonpositive, and their coefficients converge; the positive part is weakly lower semicontinuous. The limit has form ≤0, hence is zero. Then the low modes tend to zero and the elliptic positive high-mode form forces the full H^s norms to zero, contradiction. This proves the claimed positive coercivity constant. The same compactness argument applies to the even/odd case since their vanished symmetric subinterval is fixed.

## 3. Uniform log-frequency coercivity and the weight shift

By §1 the real-part form at z=ℓ+iτ dominates that at ℓ termwise, so it controls the ordinary H^s norm on V_J uniformly for all τ. For large |τ| the uniform gamma ratio asymptotic from the precursor gives
C_n(ℓ+iτ)=(n²+τ²)^s(1+O((n+|τ|)^−1))
uniformly in n, with positive real principal term. Combining the large-|τ| bound with the ordinary coercivity for bounded τ gives
Re Σ_n C_(|n|)(ℓ+iτ)|f_n|² ≥ c Σ_n(1+n²+τ²)^s|f_n|².
The symbols are holomorphic in z in a fixed small strip around ℓ, with uniform boundedness by C(1+n²+τ²)^s. The same compact-frequency continuity and high-frequency asymptotics used in precursor §3 extend the coercivity to |Re z−ℓ|≤δ for some δ>0 depending on p and the angle. Explicitly at high n+|τ| the principal asymptotic is uniform in the strip; on bounded frequency ranges continuity of the finitely many symbols gives a small norm perturbation of the coercive critical-line form. Thus there are no Mellin poles anywhere in a full critical strip, for every p∈(0,2).

Apply precursor §4 with λ_−=ℓ−ε, λ_+=ℓ+ε in this strip, choosing ε>0 small. All hypotheses there were proved for general p, except the earlier limitation of coercivity to a neighborhood of one. In particular the initial rescaled H^s bound is O(r^ℓ), the weighted forcing ends decay as r^(2s) and r^−2 before conjugation, and its bilateral Laplace transform is holomorphic throughout this strip. Coercivity on angular-supported spaces, uniqueness at λ_−, and the explicit holomorphic contour shift then give
r^(−λ)v∈H^s(R_log r×S¹), λ=λ_+>ℓ,
at every vertex, with v a cutoff of the actual constant-subtracted distance potential. Choose λ<2 and λ<2s. For p<1 we may choose ℓ<λ<1 (then λ>p); for p=1 choose 1<λ<2; for p>1 choose ℓ<λ<p (then λ>1). These choices are possible by taking ε small, and a finite number of vertices causes no problem.

The annular distribution estimate of precursor §5 now gives, for fixed smooth annular cutoff η and all small a,
||η(X) a² u(aX)||_(H^(−s))≤C a^κ, κ=λ−p.
This estimate does not require κ>0: it follows directly from the full Mellin multiplier bound on r^(2s−λ)Av and the rescaling. Below we explain the necessary changes when κ<0.

## 4. No vertex force when 0<p≤1

For p≤1 the chosen λ gives κ>0. The unrenormalized dyadic annular sum converges absolutely in H^(−s), exactly as in precursor §5, using the uniform contraction bound on fixed compact-supported distributions. A possible point residue is a multiple of δ; the cutoff pairing via Ag and the improved local L¹ potential bound gives <u,θ_r>=O(r^κ)→0, excluding it. Thus the entire mass-scaled near-vertex distribution, with any fixed unit-scale cutoff, has H^(−s) norm O(r^κ).

The near-near term of L(V_r) for V_r(x)=e θ(x/r) is O(r^(p−1+2κ))=O(r^(2λ−p−1))→0, exactly as before. The separated near-far annular terms sum to
C r^κ Σ_(a≥Cr) a^(λ−1).
For p=1, λ>1, the sum is bounded, as in the precursor. For p<1 we chose λ<1, so the sum is O(r^(λ−1)), giving O(r^(2λ−p−1))→0 since λ>ℓ. The fixed-away term is O(r^κ). Thus every vertex atom of the force measure is zero.

## 5. Renormalized annuli and no vertex force when 1<p<2

Now λ∈(ℓ,p), κ=λ−p<0, so unrenormalized cutoff masses can diverge. We cannot reuse the absolute-mass annular sum. Instead exploit the energy scaling on mass-zero distributions and the exact vanishing of the total potential gradient at the vertex.

### 5.1 Renormalized local distribution

Fix a small cutoff of u near the vertex, one on a smaller disk. Use a smooth dyadic annular partition there, and denote the annular distributions by u_j, supported at radii comparable to a_j=2^(−j) times the fixed cutoff scale. Their mass-scaled unit-annulus norms satisfy ||a_j²u_j(a_j·)||_(H^(−s))≤C a_j^κ, by §3. Hence their masses m_j satisfy |m_j|≤C a_j^κ. Put z_j=u_j−m_j δ_0. These have mass zero, and their unit-scale H^(−s) norms are also O(a_j^κ). The homogeneous mass-zero energy norm scales exactly as a_j^(p/2) under mass-preserving dilation; by its equivalence to H^(−s) on unit supports,
q(z_j)≤C a_j^(κ+p/2)=C a_j^(λ−p/2).
This is summable because λ>ℓ>p/2. Thus Σz_j converges absolutely in H^(−s) with fixed compact support. On the punctured neighborhood it equals the localized u. The remaining point-supported distribution can only be c_0 δ_0, since 1<s<2 in dimension two. We do not assert that c_0 vanishes.

For a fixed smooth unit-scale cutoff η, the mass-scaled distribution η(X)r²u(rX) has H^(−s) norm O(r^κ), including the vertex. To see it sum the renormalized annuli:
* For a_j≤Cr, the rescaling to unit r-scale contracts z_j by a_j/r (bounded expansion factors at the threshold harmless); its mass-zero q norm scales by (a_j/r)^(p/2), and norm equivalence on fixed supports followed by bounded multiplication by η gives contribution ≤C(a_j/r)^(p/2)a_j^κ. The sum is O(r^κ), since κ+p/2>0.
* For a_j≫r, the original u_j is outside the cutoff, and only its −m_j δ_0 subtraction remains. The finite sum of these masses is O(r^κ), because κ<0. The possible finite point residue c_0δ_0 is O(1)≤Cr^κ.
This proves the required local norm estimate despite the divergent cutoff mass. It is essential not to replace the distribution by an unrenormalized measure.

### 5.2 Differentiability of local potentials at the vertex

For every near cutoff at radius r, equal to one near zero and supported in |x|≤Cr, its distribution u_near has a potential U_near differentiable at zero with
|∇U_near(0)|≤C r^(λ−1).
Here and below cutoffs are rescaled from a bounded smooth family. Indeed the renormalized annular decomposition applies to u_near too (its annular pieces are obtained by multiplication, with uniformly bounded scaled derivatives on a≤Cr; the possible point residue may depend on r but has zero potential derivative at zero). Each annular piece at radius a has potential smooth in |x|≤c a and gradient at zero bounded by C a^(p−1) a^κ=C a^(λ−1), using the separated smooth kernel in rescaled variables. Their gradient series is absolutely summable because λ>1. A subtracted point mass has potential m|x|^p, differentiable at zero with derivative zero since p>1.

For rigor this sum is the actual derivative of the continuous generalized potential, not just a formal termwise derivative. Let x→0 with ρ=|x|. For annuli a≤Cρ, use the mass-zero q estimate and Cauchy-Schwarz against δ_x−δ_0:
|E(z_j,δ_x−δ_0)|≤q(z_j)√2 ρ^(p/2)≤C a^(λ−p/2)ρ^(p/2).
Their sum is O(ρ^λ); their gradient contributions times ρ are likewise O(ρ^λ). For annuli a>Cρ choose the fixed threshold large enough for separation. Taylor's remainder for the ordinary annular potential is bounded by Cρ² a^(p−2)a^κ=Cρ² a^(λ−2); the sum is O(ρ^λ) since λ<2. The subtracted point mass potential terms on these finitely many annuli contribute at most Cρ^p Σ_(a>Cρ) a^κ=O(ρ^λ), using κ<0. The finite residual point mass contributes o(ρ). Thus the difference from the asserted linear derivative is o(ρ). Summing gradients for a≤Cr gives the displayed derivative bound, uniform in r. The q convergence and continuity of evaluation differences justify taking the potential sum; additive constants do not affect this argument.

For the full u, split off a fixed near cutoff and the smooth far potential. The argument proves that U is differentiable at the vertex. Since U=M on the interior cone (a nonempty open set of directions), ∇U(0)=0. Therefore for the radius-r split u=u_near+u_far, with near cutoff supported |x|≤8r and one on |x|≤4r,
∇U_far(0)=−∇U_near(0)=O(r^(λ−1)).
This cancellation is what prevents the divergent local cutoff mass from producing an apparent cross-term force.

### 5.3 Near-far cancellation in the shape derivative

Take V_r(x)=e θ(x/r), θ smooth supported |x|≤2 and one near zero. The near-near term of L(V_r) is bounded as before using the mass-scaled local norm O(r^κ), giving O(r^(p−1+2κ))=O(r^(2λ−p−1))→0. The far-far term vanishes. The cross term is exactly
2 <u_near(x), V_r(x)·∇U_far(x)>,
an ordinary smooth test pairing because the far support is separated from |x|≤2r.

We bound the unit-scale test norm of θ(X)∇U_far(rX) by C r^(λ−1). At X=0 this follows from §5.2. For any integer k≥1, the kth X-derivatives of the gradient contributed by a far annulus of radius a≥4r are bounded by C r^k a^(p−1−k) a^κ=C r^k a^(λ−1−k), uniformly |X|≤2. This is the separated smooth kernel estimate with rescaled derivatives. The sum is ≤Cr^(λ−1) since λ<2, so the exponent λ−1−k is negative. The fixed-away remainder is O(r^k), also smaller. This includes the transition annuli where the smooth far cutoff varies; their scaled norms remain bounded by C a^κ. Integrate the k=1 derivative to control the zeroth order throughout |X|≤2. Taking sufficiently many derivatives of the fixed compact test gives the asserted H^s bound. Pair with the mass-scaled local u norm O(r^κ). The cross term is O(r^(κ+λ−1))=O(r^(2λ−p−1))→0. Thus L(V_r)→0 also for p>1. The finite vector Radon measure L has no atom at the vertex by dominated convergence. This holds at every polygon vertex.

## 6. Sharp lower bound and scope

The shape derivative measure of the precursor §1 is supported on the boundary and satisfies L(x)=pM>0 for a cutoff dilation field equal to x near K. Since no vertex carries an atom, L cannot vanish on all open edges. The elementary flat half-space factorization in precursor §6 is valid for every 0<p<2 (s=1+p/2∈(1,2), so noninteger). If every localized trace on every open edge were zero, the localized u would belong to H^(1−s), the admissible infinitesimal deformation would give L=0 there by stationarity, and the measure would be supported entirely on the finite vertex set. Contradiction. Thus some flat-edge trace is nonzero. Its collar test pairs with u at order t^(1−s), has bounded sup norm and H^s norm O(t^(1/2−s)); the remainder is smaller by t^1/2, as proved in the precursor. Comparing a finite measure of TV≤T and taking t=cT^(−1/(s−1)) gives Δ≥cT^(−2/p). All upper and worst-case assertions are from the Lipschitz-domain theorem, completing the stated extension to every p.

The critical-line interlacing positivity and reciprocal identities are exact analytic statements. No assumption of uniformly smooth rounding, absence of singular vertex distributions, or a guessed Mellin spectrum is needed. The p>1 cancellation explicitly permits a point residue and divergent renormalized mass. The result remains for planar polygons, not arbitrary higher-dimensional polyhedra or general Lipschitz boundaries. Exact optimizer TV upper bounds and leading budget constants remain open. Independent mathematical reviews and scoped priority are requested; broad original Q4 remains open and no new original count is asserted.
