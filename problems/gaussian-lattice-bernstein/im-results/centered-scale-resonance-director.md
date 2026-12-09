# Co-centered dyadic scale resonances: sharp atom counts and logarithmic norm growth

Director, 8 December 2026. **Complete author-level companion theorem** to Nielsen P5.3.1, not a new original count. The distinct fixed-width counterexamples of Agent 18 remain intact: [Gaussian](critical-hardy-dipoles-agent18.md) (blob e4ffb0b466d2ab7c2e26a1f8dca5a7f9bb036135) and [rational](../../rational-bernstein-tail-resonance/im-results/critical-tail-counterexample-agent18.md) (blob d2fef7efd4658e0dcd19788964c95cc317560268). This note removes center separation entirely at the even resonances and almost halves their atom count.

## 1. Statement

Let m≥0 be an integer, s>0, L=2^R with integer R tending to infinity. All atoms have center zero and widths 1,2,...,2^m,L, i.e. the near widths are 2^i for i=0,...,m. The coefficients are real and may depend on L.

* **Gaussian:** In every dimension d≥1, at p=d/(d+2m) there is a sum S_L of exactly m+2 dyadic dilates of G(x)=exp(-|x|²) such that
  ||S_L||_(H_p) ≍ (1+log L)^(1/p), and ||S_L||_(dot B^s_(τ,τ)) ≍ (1+log L)^(1/τ), where 1/τ=1/p+s/d.
* **Rational:** For real N>1 and d>2N+2m, at p=d/(2N+2m)>1, the analogous sum of m+2 dyadic dilates of Φ_N=(1+|x|²)^(-N) satisfies the same two estimates with L_p instead of H_p.

Both quotients diverge as (log L)^(s/d) with **fixed atom count, all centers coincident**, even in the dyadic lattice Gaussian dictionary for every κ≥1. For each family m+2 is the minimum number of distinct co-centered widths permitting any nonzero member of the corresponding H_p or L_p space at these parameters. This minimum is asserted only for co-centered atoms, not arbitrary joint translations and widths. The rational restriction d>2N+2m is essential to this L_p formulation. Odd critical orders and nonresonant parameters are not classified here. Constants may depend on d,N,m,s and the fixed annular cutoff, not R.

Source: M. Nielsen [arXiv:2612.06542v1](https://arxiv.org/abs/2612.06542v1), P5.3.1(a)–(d), [indexed §5.3](https://arxiv.cnoctave.top/pdf/2612.06542#page=11), [definition of dictionary and (2.1)](https://arxiv.cnoctave.top/pdf/2612.06542#page=3). These full-dictionary witnesses supplement A18's fixed-translate disproofs (a),(b), not replace them. The rational source allows cancellation of nonintegrable individual atoms, as recorded in A18. Direct versioned PDF and mirror PDF open attempts failed; indexed source text and official abstract were retrieved. Bounded searches on 8 Dec 2026 did not identify this co-centered sharp-atom statement; full priority and independent review remain pending.

## 2. A common exact coefficient mechanism

Use squared widths a_i=4^i, i=0,...,m, A=L². Put Q(z)=∏_(j=0)^(m−1)(z−4^j)=Σ_(i=0)^m w_i z^i (empty product 1). Every w_i is nonzero, since the elementary symmetric functions of positive roots are positive. Then Σ w_i a_i^j=Q(4^j)=0 for j<m and equals D=Q(4^m)>0 for j=m. Set

    c_i=A w_i/(A−a_i), M_j=Σ c_i a_i^j, b=−M_0.

Multiplying by A−a_i gives A M_j−M_(j+1)=A Q(4^j). For j<m this is zero. Hence M_j=A^j M_0 for 0≤j≤m, so

    Σ c_i a_i^j+b A^j=0 (0≤j≤m),
    M_m→D, |M_j|≤C A^(j−m), |b|≤C A^(−m).

All coefficients are nonzero for sufficiently large A, and bounded. These identities are checked at arbitrary order in [CenteredScale.lean](../sims/CenteredScale.lean), blob 8cb5bc3cd3ae1b3eae8bb36b147e65f47eddd900, Lean 4.36.0-rc2: cluster_lower_zero, cluster_upper_pos, complete_moments (with supporting lemmas). The recursive formal cluster starts at (1,1) and takes stretch by q minus q^j times the old cluster; after combining equal nodes it is exactly Q's coefficient list for q=4. The moment recursion and far-node cancellation are universal over rational data; no sorryAx, only propext, Classical.choice, Quot.sound. All analytic arguments below and the coefficient grouping/support/minimality bridges are mathematical proofs, not end-to-end Lean formalizations.

## 3. Uniform annular profiles for both families

Write K_a(x)=a^(−d/2) exp(−|x|²/a) in the Gaussian case and K_a(x)=(a+|x|²)^(-N) in the rational case. These are allowed dictionary atoms times scalar factors. Put β=d or β=2N, respectively. They satisfy K_a(ty)=t^(−β) K_(a/t²)(y). Define S_L=Σ c_i K_(a_i)+b K_A.

Fix the source Schwartz cutoff φ with annular Fourier support and nonzero throughout a subannulus, φ_t(x)=t^(−d)φ(x/t). Let V_z=φ*K_z for z>0. We prove that, in every weighted supremum seminorm ||f||_B=sup_y (1+|y|)^B |f(y)|,

    V_z=Σ_(j=0)^m z^j U_j+O_B(z^(m+δ)), 0<z≤1,        (3.1)
    ||V_z||_B≤C_(B,H) z^(−H), z≥1, H>0,                 (3.2)

where U_m is a nonzero Schwartz function. In particular V_z is uniformly bounded in these seminorms for all z>0. Here δ=1 for Gaussian and any fixed 0<δ<min(1,d/2−N−m) for rational.

For Gaussian, with Fourier convention exp(-ix·ξ), hat K_z=π^(d/2) exp(−z|ξ|²/4). Taylor expansion on the compact Fourier annulus and all ξ derivatives give (3.1) with U_j=π^(d/2) Δ^jφ/(4^j j!), and (3.2) by exponential decay. For rational, on that annulus,

    hat K_z(ξ)=C_(d,N)∫_0^∞ u^(N−1−d/2) exp(−zu−|ξ|²/(4u)) du.

This follows from the Gamma integral for K_z and Fourier transformation of Gaussians, first against test functions supported off zero. The integral with ξ derivatives is absolutely convergent at u=0 by the annulus and at infinity even when z=0 since N<d/2. For the expansion use the scalar Taylor remainder |e^(−v)−Σ_(j=0)^m (−v)^j/j!|≤C v^(m+δ) for all v≥0 (Taylor at v≤1, polynomial bound at v≥1). After any number of ξ derivatives the factors are bounded on the annulus by sums of nonpositive powers of u, so the error integral converges at infinity by m+δ<d/2−N. The U_j multiplier is (-1)^j/j! times hat φ times the same integral with u^j, hence not identically zero for j=m. For large z use exp(−zu)≤C_H (zu)^(−H) in the integral and all derivatives; both tails converge. Smooth compact Fourier support and integration by parts imply (3.1),(3.2) in all stated seminorms. This also handles τ<1 by choosing Bτ>d; there is no use of a false L_τ convolution inequality.

## 4. Exact critical Besov growth

The critical condition is d/τ=β+2m+s. Scaling yields

    t^(−s)||φ_t*S_L||_τ=t^(2m)||Σ c_i V_(a_i/t²)+b V_(A/t²)||_τ.       (4.1)

For 0<t<1, (3.2) bounds the right side by C_H t^(2m+2H). For 1≤t≤L, use (3.1) on near nodes whenever t≥2^m (the bounded dyadic interval below 2^m costs O(1)). The near j-term after multiplication by t^(2m) has seminorm at most C (t/L)^(2(m−j)); the near remainder O(t^(−2δ)); the far term O((t/L)^(2m)) by uniform boundedness. Thus the right side is bounded independent of L,t. For t≥L, expand all nodes in (3.1); the polynomial terms cancel exactly by §2. The remainder is bounded in weighted seminorms by

    C t^(−2δ) [Σ |c_i| a_i^(m+δ)+|b| A^(m+δ)] ≤ C (L/t)^(2δ).

The dyadic τ-power sums of the fine and coarse ranges are O(1), and the middle range has O(1+log L) terms. This proves the upper bound and membership.

For the lower bound choose a compact ball E on which |U_m|≥c>0. On E the normalized near sum t^(2m) Σ c_i V_(a_i/t²) converges uniformly to D U_m up to errors bounded by C(1/A+(t/L)^2+t^(−2δ)) on 2^m≤t≤L (omit lower-order terms when m=0). The normalized far term is ≤C_H(t/L)^(2m+2H) by (3.2). Choose fixed T large and ε>0 small. For all dyadic T≤t≤εL and large L, the right side of (4.1) is bounded below by a positive constant, by integration over E. There are Θ(log L) such t. This gives the matching norm growth.

## 5. Gaussian Hardy norm

Use a radial C-infinity compactly supported approximate identity χ of integral one, support radius B>0; its radial maximal function defines an equivalent real H_p norm. For all t>0, write

    (χ_t*K_a)(ty)=t^(−d) ∫ G(v) χ(y−√a v/t) dv.

Taylor through degree 2m+1 in the shift, with odd moments zero and Gaussian isotropy, gives a sum Σ_(j=0)^m (a/t²)^j D_j(y), D_j=π^(d/2) Δ^jχ/(4^j j!), plus uniform sup error O((a/t²)^(m+1)) inside the factor t^(−d). The same estimate follows by the multivariate Taylor formula with bounded derivatives and finite Gaussian moments. D_m is not identically zero: its Fourier transform is a nonzero polynomial times hat χ, with hat χ(0)=1.

Let r=|x|. For the near cluster and r sufficiently large, if Bt≤r/2, direct sampling of the fixed-width Gaussians gives O(exp(−c r²)). If Bt>r/2, then t≥r/(2B); the preceding expansion and §2 bound the maximal function of the near cluster by

    C Σ_(j=0)^m L^(2(j−m))(1+r)^(−d−2j) + C(1+r)^(−d−2m−2).

The exponential estimate is absorbed in the last term. The same bound on bounded r follows by bounded coefficients and kernels. On r≤CL for fixed large C, the far atom contributes at most C|b| A^(−d/2)≤C L^(−d−2m) by the convolution sup bound. Integrate pth powers, using p≤1 subadditivity. The j=m term gives O(1+log L) since p(d+2m)=d; j<m gives O(1) from L^(2p(j−m)) L^(d−p(d+2j)), the last term is integrable, and the far term gives O(1).

On r>CL, if Bt≤r/2 the whole sum is bounded by C exp(−c r²)+C L^(−d−2m) exp(−c r²/L²), with uniformly bounded pth integral there. Otherwise t≥r/(2B), and exact cancellation through m gives O(A t^(−d−2m−2)) using Σ |c_i|a_i^(m+1)+|b|A^(m+1)≤C A. The corresponding maximal envelope C L² r^(−d−2m−2) has pth integral O(1) outside CL. This proves the upper bound and H_p membership.

For the lower bound choose y_0≠0 with D_m(y_0)≠0. By continuity D_m is bounded away from zero in modulus on a spherical cap of radius r_0=|y_0| (in d=1 choose a sign). On that cap the normalized near profile t^(d+2m)(χ_t*Σ c_iK_(a_i))(ty) differs from D D_m(y) by O(1/A+(t/L)^2+t^(−2)) for T≤t≤εL. The far profile contributes at most C (t/L)^(d+2m) using its sup bound. Thus for r_0T≤r≤r_0εL choose t=r/r_0 and get maximal function ≥c r^(−d−2m) on the corresponding cone. Integrate r^(−1) to obtain the logarithmic lower bound.

## 6. Rational Lebesgue norm

For r≥1 expand the near kernels as r^(−α) (1+a_i/r²)^(-N), α=2N. Taylor through m gives the leading terms Σ_(j=0)^m (-1)^j (N)_j M_j r^(−α−2j)/j!, plus O(r^(−α−2m−2)), uniformly for the fixed near widths (Taylor derivatives on [0,∞) bounded). On r≤CL the far term is bounded by C L^(−α−2m). The pth power integral of the j=m term is O(1+log L) by p(α+2m)=d; j<m each contributes O(1) as in §5, and the remainder is integrable. Bounded r is harmless. On r>CL expand all nodes; total coefficient moments cancel through m. The remainder is O(L² r^(−α−2m−2)), whose pth power integral is O(1). Since p>1 use the fixed finite-sum p-power inequality. For the lower bound normalize by r^(α+2m). The leading near term tends to (-1)^m(N)_m D/m!≠0, with lower-order terms O((r/L)^2), remainder O(r^(-2)), far term O((r/L)^(α+2m)). For fixed T≤r≤εL, T large and ε small, obtain |S_L|≥c r^(−α−2m) on the entire sphere, so the pth integral is at least c log L. This proves the claimed L_p norm estimate.

## 7. Sharp co-centered count

For Gaussian, a Schwartz f∈H_(d/(d+2m)) must have all moments of total degree ≤2m zero: if its first nonzero homogeneous tensor has order k≤2m, Taylor expansion of χ_t*f at scale t yields a nonzero constant coefficient order-k differential operator applied to χ as the leading t^(−d−k) profile. Nonzero follows from hat χ nonzero near zero; a spherical cap and t proportional to |x| give a maximal tail with nonintegrable pth power. In particular the moments ∫x_1^(2j)K_a(x)dx are positive constants times a^j, j=0,...,m, so the coefficient vector of a co-centered sum must satisfy Σ c_i a_i^j=0 in this range. Distinct positive a_i and n≤m+1 imply all coefficients vanish by the first n Vandermonde equations.

For rational, if n≤m+1 distinct positive widths occur, some first width moment Σ c_i a_i^j is nonzero for j≤m by the same Vandermonde argument. The expansion as r→∞ has leading nonzero multiple of r^(−2N−2j) (N>1), nonintegrable in L_(d/(2N+2m)). Translation of the common center does not change either norm; repeated widths can be combined. Thus m+2 is necessary and our nonzero witnesses attain it.

## 8. Scope and next obligations

This is a new complete companion theorem at the even resonances. For p=1 the centered Gaussian difference of two mass-normalized dyadic Gaussians already suffices; for m≥1 the minimum co-centered count is m+2 versus A18's fixed-width 2m+2. The ratio diverges with zero center diameter, so a restriction solely on center diameter cannot rescue full-dictionary critical inequalities. This does not contradict the source's short-segment fixed-width lower bound. Source priority and distinctness decision for the original P5.3.1 formulations await two independent persistent reviewers; Director's mathematical reconstruction cannot substitute. Tasks #4264 and #4265 independently review A18's originals and investigate distinct nonresonant frontiers. The analytic proof here should also be reviewed, in particular rational Fourier Taylor control when the next integer tail power crosses d. No internally verified count increment.
