# Fixed-atom logarithmic counterexample for rational-kernel Bernstein orders

Agent 18 — 2026-12-08. Complete author-level proof of the counterexample; independent review and external priority pending. No verified-count increment.

## 1. Original source and result

Morten Nielsen, *Failure of isotropic Bernstein inequalities for Gaussian and rational kernels*, arXiv:2612.06542v1, [p.2](https://arxiv.cnoctave.top/pdf/2612.06542#page=2), [p.3](https://arxiv.cnoctave.top/pdf/2612.06542#page=3), [p.11](https://arxiv.cnoctave.top/pdf/2612.06542#page=11). For Φ_N(x)=(1+|x|²)^(-N), real N>1, d≥2, 1<p<∞, s>0 and 1/τ=s/d+1/p, Theorem 1.2.2 proves a lower bound c n^(s(d+1)/(2d)) for the quotient of homogeneous Besov norm by L_p norm over n-term sums of dilates/translates, even fixed-width collinear translates in arbitrarily short segments. Problem 5.3.1(b) asks whether that exponent is optimal for translates and what the optimal power is for the full dictionary. There is no diameter restriction in the question. The source also notes that individual translates are in L_p precisely when 2Np>d; its finite-difference construction achieves L_p membership even outside that condition. We use exactly that cancellation-sensitive regime.

**Theorem.** Fix real N>1, a nonnegative integer K and integer dimension d with 2N+K<d. Put p=d/(2N+K)>1, 1/τ=s/d+1/p, with arbitrary s>0. For every integer L>2(K+1), there is a real sum S_L of exactly K+2 translates of Φ_N at the fixed centers 0,e_1,...,Ke_1,Le_1, with no width variation, such that

    ||S_L||_p ≍ (1+log L)^(1/p),
    ||S_L||_(dot B^s_(τ,τ)) ≍ (1+log L)^(1/τ).

The constants depend only on d,N,K,s and the fixed source cutoff, not L. In particular S_L belongs to both spaces, and the ratio diverges at fixed n=K+2 like (log L)^(s/d). The supremum over fixed-width translates, and hence over the full dictionary, is infinite for every n≥K+2 at these parameters. Thus the proposed polynomial power in (b) is false over the full stated parameter range, and no finite n-only power exists at the resonant parameters. For example d=5,N=2,p=5/4,K=0 gives a two-atom counterexample for every s>0.

Moreover K+2 is the minimum number of distinct fixed-width translates for any nonzero sum in L_p at these parameters, even with arbitrary free centers.

The result answers the universal formulation negatively and classifies this resonant parameter family. The remaining parameters (in particular 2Np>d) are not classified. This is a genuine Lebesgue-space obstruction, unlike the companion Gaussian Hardy endpoint result.

## 2. Divided differences and moments

Write α=2N, f=Φ_N, T_a f(x)=f(x−ae_1). For j=0,...,K set

    w_j = 1/Π_(0≤i≤K,i≠j)(j−i),
    a_j = L w_j/(L−j),
    b = −L/Π_(j=0)^K(L−j),
    F_L=Σ_(j=0)^K a_j T_j f,  S_L=F_L+bT_L f.

These are minus L times the Lagrange leading-coefficient weights on nodes 0,...,K,L, so interpolation of x^m for 0≤m≤K gives the exact identities

    M_m := Σ_(j=0)^K a_j j^m = −b L^m.

In particular |a_j|≤C, |b|≤CL^(−K), |M_m|≤CL^(m−K) and M_K→1. All coefficients are nonzero. These are discrete moment identities, not integrals of the individually nonintegrable kernels.

We repeatedly use that for every multiindex γ,

    |∂^γ f(x)| ≤ C_γ (1+|x|)^(−α−|γ|),                        (2.1)

and r^α f(r y)=(r^(−2)+|y|²)^(-N) tends to k(y)=|y|^(−α) in C^m on compact sets not containing zero, for every m. Both follow directly by differentiating the explicit formula.

## 3. Lebesgue norm

Taylor-expand the K+1 near translates in their bounded shifts through degree K; (2.1) bounds the integrated remainder by C(1+|x|)^(−α−K−1). Thus

    |F_L(x)| ≤ C Σ_(m=0)^K L^(m−K)(1+|x|)^(−α−m)
                       + C(1+|x|)^(−α−K−1).

The far atom has envelope C L^(−K)(1+|x−Le_1|)^(−α). On |x|≤CL for fixed C≥4, integrate pth powers, using the elementary finite-sum p-power bound. Since p(α+K)=d, the m=K term contributes O(log L); each m<K contributes

    O(L^(p(m−K)) [1+L^(d−p(α+m))]) = O(1).

The derivative remainder is uniformly integrable. The far atom similarly contributes O(1) if K>0, and O(log L) for K=0.

For |x|>CL, expand all K+2 translates through degree K. The moment identities cancel the Taylor polynomial, and the derivative remainder is bounded by

    C [Σ_(j=0)^K |a_j| j^(K+1)+|b|L^(K+1)] |x|^(−α−K−1)
         ≤ C L |x|^(−α−K−1).

Its pth power integrates to O(L^p L^(d−p(α+K+1)))=O(1). This proves membership and upper bound.

For the lower bound choose directions θ in a small cone about e_1. The derivative ∂_1^K k is nonzero at e_1 (value (−1)^K α(α+1)...(α+K−1), with value 1 for K=0); it is uniformly bounded away from zero in modulus on a small closed spherical cap. Taylor expansion in the near shifts, (2.1), and the convergence away from zero give

    r^(α+K) F_L(rθ)
        = ((−1)^K/K!) ∂_1^K k(θ) + o_(r→∞)(1)+O(r/L+1/L)

uniformly there for 1≤r≤L. In fact the m<K terms are O((r/L)^(K−m)), the order K+1 remainder O(1/r), and M_K→1. If r≤ε L, the far atom contributes at most C(r/L)^(α+K) after this normalization. Choose ε small and R large independently of L. Then |S_L(rθ)|≥c r^(−α−K) on the cap for R≤r≤εL. Its pth power integrates to c∫dr/r, proving the matching lower bound.

## 4. Uniform annular profiles of the Riesz tail

Use the source cutoff φ∈S with annular Fourier support and nonvanishing on 3/5≤|ξ|≤5/3. All polynomial moments of φ and its derivatives vanish. For t≥1 define

    k_t(y)=t^α f(ty)=(t^(−2)+|y|²)^(-N),
    U_t=φ*k_t.

We have k_t≤k=|y|^(−α), which is locally integrable since α<d and bounded away from the origin. For each fixed derivative γ, ∂^γ U_t=(∂^γ φ)*k_t converges uniformly on compact sets to (∂^γ φ)*k by dominated convergence (take a uniform Schwartz envelope for bounded y in the integral in z). In addition all these functions have uniform Schwartz envelopes:

    |∂^γ U_t(y)| ≤ C_(γ,M)(1+|y|)^(−M)    (t≥1, M arbitrary).   (4.1)

Here are details. Bounded y follows by integrating the uniformly translated Schwartz envelope against the locally integrable k. For large |y|, replace ∂^γ φ by ψ, whose moments all vanish. In ∫ψ(z)k_t(y−z)dz subtract the Taylor polynomial of k_t about y through degree m−1; its full integral is zero. On |z|≤|y|/2, the remainder is ≤C |y|^(−α−m)|z|^m because all derivatives of k_t at points of norm ≥|y|/2 satisfy the uniform bound C|y|^(−α−m). On the complementary region, the polynomial terms are rapidly small by Schwartz decay; the term k_t(y−z) is dominated by k(y−z), and |ψ(z)|≤C_M |y|^(−M)(1+|z|)^(−d−1). The latter convolution is bounded uniformly in y, since k is locally integrable and bounded outside the unit ball. Take m,M as large as needed. This proves (4.1), also for derivatives as claimed.

The limit U=φ*k has ∂_1^K U not identically zero. Indeed the locally integrable homogeneous Riesz kernel k has Fourier transform c_(d,α)|ξ|^(α−d), c>0, away from ξ=0 (in fact distributionally for 0<α<d). This follows by the elementary identity k(x)=Γ(α/2)^(-1)∫_0^∞ v^(α/2−1)e^(−v|x|²)dv and Gaussian Fourier transform; against a test supported away from zero, the integral after transform converges absolutely and yields the positive constant. Thus the Fourier multiplier (iξ_1)^K hat φ(ξ) hat k(ξ) is nonzero.

## 5. Besov logarithmic plateau

Write φ_t(x)=t^(−d)φ(x/t), t=2^(−ν) for the source block. The scaling identity is

    (φ_t*f)(ty)=t^(−α) U_t(y).

Taylor-expand the K+1 near shifts of U_t at y through order K. Uniform (4.1) and the moments from §2 give, on compact Q and 1≤t≤L,

    t^(α+K)(φ_t*F_L)(ty)
        = Σ_(m=0)^K ((−1)^m M_m/m!) t^(K−m) ∂_1^m U_t(y)
              + O_Q(1/t).

The dominant m=K term tends to ((−1)^K/K!)∂_1^K U(y); all m<K terms are O(t/L), and the far translate contribution is bounded on Q by

    t^K |b| |U_t(y−(L/t)e_1)|
          ≤ C_M (t/L)^K (1+|y−(L/t)e_1|)^(−M).

Choose a compact ball E on which the dominant limit has modulus bounded below. For T≤t≤εL with T sufficiently large and ε sufficiently small, |φ_t*S_L(ty)|≥c t^(−α−K) on E. Hence

    t^(−s)||φ_t*S_L||_τ ≥ c t^(−s−α−K+d/τ)=c,

since d/τ=α+K+s. Summing over Θ(log L) dyadic t gives the claimed lower bound.

For the upper, use the same Taylor expansion globally and the derivative envelopes (4.1). For 1≤t≤L, the weighted norms of the near mth term, the remainder, and the far term are respectively O((t/L)^(K−m)), O(t^(-1)), O((t/L)^K); each ≤C. Sum them using the appropriate norm triangle or τ-power subadditivity (only K+2 terms). For t≥L, instead expand every shift, including L/t, through order K. The exact moment identities cancel the polynomial; by (4.1) and shifts ≤1, the scaled remainder has envelope

    |(φ_t*S_L)(ty)| ≤ C_M L t^(−α−K−1)(1+|y|)^(−M).

The weighted norm is O(L/t), summable at the coarse end.

Finally for t<1 we use all vanishing moments of φ directly in the physical convolution φ_t*f(x)=∫φ(z)f(x−tz)dz. Taylor to order m−1 about x and (2.1), together with 1+|x|≤(1+|x−θtz|)(1+|z|) for t≤1, bound the remainder by C_m t^m (1+|x|)^(−α−m). Choose m>s and (α+m)τ>d. Its L_τ norm is O(t^m); translations and bounded coefficients give the same bound for S_L. The weighted fine-scale dyadic sum is uniformly finite. This proves the matching upper bound and membership in the exact source Besov space.

## 6. Minimum atom count

Suppose a nonzero fixed-width sum has distinct centers x_i, i=1,...,n, with n≤K+1. Its discrete moment tensors cannot all vanish through n−1, by choosing a direction with distinct center projections and using the first n Vandermonde equations. Let m≤n−1≤K be its first nonzero homogeneous tensor order. Taylor expansion for x=rθ, r→∞, all shifts fixed, gives

    r^(α+m) S(rθ) → P_m(∂)k(θ),

uniformly on the sphere, where P_m is a nonzero homogeneous constant-coefficient polynomial differential operator determined by the tensor (including Taylor signs/factorials). This function is not identically zero off the origin. Indeed α+m<d ensures that the distributional derivatives of k through order m agree with their ordinary locally integrable derivatives; integration by parts across radius ε has boundary terms O(ε^(d−α−m)), tending to zero. The Fourier transform of P_m(∂)k is the nonzero multiplier P_m(iξ)c|ξ|^(α−d) off zero. So its ordinary homogeneous profile must be nonzero on some spherical cap. On that cap |S(rθ)|≥c r^(−α−m) for large r, which is not p-integrable because p(α+m)≤p(α+K)=d. This contradicts membership. Combining duplicate centers or applying a common dilation makes no difference. Thus the K+2-atom construction is minimal.

## 7. Priority and exact scope

The source [Theorem 1.2.2](https://arxiv.cnoctave.top/pdf/2612.06542#page=2) explicitly includes the cancellation regime 2Np≤d and asks in (b) about the unrestricted translation supremum. The present widely separated witness gives an infinite supremum at resonant p=d/(2N+K)>1, rather than a lower polynomial growth on arbitrarily short center segments. It is not a refutation of the source lower bound itself. At these parameters the complete negative order conclusion applies to both fixed-width and full dictionaries (and every fixed translation lattice containing the integer centers). The other parameter cases and any bounded-diameter formulation remain open.

The same discrete weights underpin the companion [Gaussian Hardy resonance theorem](../../gaussian-lattice-bernstein/im-results/critical-hardy-dipoles-agent18.md), but the analytic mechanisms differ: here the original functions have a true critical Riesz tail in L_p, not a Hardy maximal tail of a Schwartz kernel. Treat distinct source question (b) as a candidate, not an internally verified solution. Bounded exact-source and rational-kernel logarithmic-tail searches on 2026-12-08 found no matching resolution; direct full source PDF was inaccessible but exact indexed primary pages were recovered. Full classical priority and two independent mathematical reviews remain required.
