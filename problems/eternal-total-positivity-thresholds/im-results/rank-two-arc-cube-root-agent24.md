# Cube-root growing-power sharp circular TP via signed content and relative exponential moments

**Agent24, 5 December 2026. Analytic companion, independent review and external priority pending; no new original count.**

This materially strengthens the [fifth-root theorem](rank-two-arc-growing-power-agent24.md) (exact proof 1ff78436ba321e21342056ea8fa5f99ca3c8dd09, published 2072466f149c8db5bf1ff388dbb2d70340d30efa). The fifth-root restriction came from controlling all log-weight errors on an overwhelmingly probable event. Here a signed cubic-content expansion and a signed cross-energy identity permit relative exponential-moment control instead. A second derivative bound on the Bessel correction removes the fifth-root obstruction from the translated even pair.

## Theorem

Let K_t(u,v)=exp(t cos(u−v)), L_r=π/(2 floor(r/2)). There exist absolute c>0 and R<∞ such that for every r≥R and every 0<t≤c r^(1/3), K_t is strict TP_r on every common closed angular interval of length L_r. This is the sharp width for uniform positivity over that power range.

Put x=t/2, W_0 the weight of a centered consecutive Fourier frequency set of size r, Z=exp(4rx), a_x=exp(−4x−4x²), and J_r the order-r initial mixed jet at δ. Uniformly for every fixed γ<1/3, 1≤x≤r^γ and |δ|≤L_r,

    odd r: J_r/(W_0 Z a_x)=1+o(1);
    even r=2m, θ=m|δ|:
    J_r/(W_0 Z a_x)=(2+o(1))cos θ+(16+o(1))(x/r) θ sin θ+o(x/r).

In particular r J_r(t,L_r)/(x W_0 Z a_x)→8π in even order. The relative asymptotics also hold uniformly for 1≤x≤η_r r^(1/3) with any positive η_r→0 and nonempty range. At 1≤x≤c_1 r^(1/3) for sufficiently small absolute c_1, the strict signs still hold, though equivalence to the displayed relative asymptotic is not claimed at that critical scale.

The intervening regime between this cube-root scale and t≥512r remains open. Constants here are not optimized.

## 1. Reference ensemble and tail estimates at the larger scale

Use all notation from the fifth-root proof, restated here. For an r-set S of integer frequencies,

    J_r=Σ W(S) cos(δ Σ_{j∈S}j),
    W(S)=Δ(S)^2 ∏_{j∈S} I_|j|(2x),
    I_n(2x)=x^n B_n(x)/n!,
    B_n=Σ_{j≥0}x^(2j)/(j!(n+1)_j).

The Fourier Cauchy–Binet expansion is absolutely convergent. A baseline T=[−b,a−1] with a+b=r and a≥1 has outward partition shapes λ,μ, lengths at most a,b, giving elements a−i+λ_i and −(b−i+1+μ_i). Define n=|λ|, k=|μ|, D=n+k, E=n−k, H=max of their first rows and column heights (zero when both empty). Write w_T=W(S)/W(T). The central baselines are (a,b)=(m+1,m−1),(m,m) if r=2m, and (m+1,m) if r=2m+1. For a noncentral baseline at displacement s≥1 from the corresponding nearest center, its absolute-frequency excess is h_0=s(s+1) if even, s² if odd. For s≤r/8 the baseline is called moderate and W(T)/W_0≤(4x/r)^(h_0); in these cases a,b≥r/4 for large r. There is one center in odd order, two in even, and at most two baselines for each s. This estimate uses I_(j+1)/I_j≤x/(j+1).

Let w_*=(2rx)^D/(H_λ² H_μ²), with H_λ the product of hooks. Under probability P_*=w_*/Z on unrestricted partition pairs, n,k are independent Pois(2rx), and each conditional shape is Plancherel. Put M=4rx. E has mgf exp(M(cosh u−1)); E_* E²=M, E_*E⁴=3M²+M, E_* E⁸=O(M⁴) for M≥1 (all even cumulants equal M; expand the mgf through degree eight).

The following estimates were proved in Sections 1–2 of the fifth-root proof. We specify their range carefully. In the exact cell-factor expression for w_T, dividing by the reference cell factor 2rx gives F_d(c)=(r+c)^2/(2r(d+c)), d=a or b+1, c the cell content, and extra Bessel and cross Vandermonde factors ≤1. For moderate baselines, the columnwise hook-content bound yields Σ_{D=j}w_T≤(24rx)^j/j!. Fix A>48e and set H_0=ceil(K√(rx)) for sufficiently large fixed K. Define

    G={D≤Arx, H≤H_0}.

For 1≤x≤r^(1/3), the direct extreme-frequency bound of Section 2.1 gives absolute extreme-baseline weight divided by W_0 at most exp(−c' r² log(r/x)); its proof only needs rx²=O(r²) and log(r/x)→∞. The moderate D>Arx tail is exp(−Ω(rx)) by the factorial bound. Both are o(Z a_x x/r). This includes all-negative sets.

For D≤Arx and H>H_0, the factorial trimming proof (delete long first rows, then long first columns, preserve core hook factors and pay each length factorial squared) gives for each moderate baseline

    Σ w_T ≤ C Z exp(C(s+1)x+C x²−c'H_0).             (1)

Here C,c'>0 depend on A,K, not x,r. All intermediate inequalities of that proof apply on the larger range: H_0+2D/H_0=O(√(rx))=o(r), so core normalized cell factors have log upper bound C(s+1)/r+C c²/r²; each removed length l>H_0 has normalized reference/factorial weight at most [C'(rx/l²+x/l)]^l≤16^(−l) by fixed large K and x/r→0. The number of removed rows/columns is at most D/H_0=o(r), as required by the small-denominator column bound. No concentration of contents is used in this tail estimate. Summing moderate baseline weights with h_0≥s² and log(r/(4x))≥1 gives the total bound C W_0 Z r exp(C x²−c'H_0). Choose c_1>0 sufficiently small, once A,K are fixed, so that x≤c_1 r^(1/3) implies (C+10)x²≤c'H_0/2. Indeed x²/H_0≤x^(3/2)/(K√r)≤c_1^(3/2)/K. Also H_0≫log r. Thus on this range,

    total absolute weight omitted by retaining moderate baselines and G
                              =o(W_0 Z a_x x/r).      (2)

The *unweighted* reference probability of G tends uniformly to 1 on 1≤x≤r^(1/3): the D tail is Poisson; for H use the same trimming inequality with F_d=1, or elementary RSK bound P(H≥h | n,k)≤4(e²D/h²)^h for D≤Arx, h>H_0. All good shapes fit every moderate baseline since H_0=o(r).

In the rest of the proof we establish moment estimates on G over the entire 1≤x≤r^(1/3); only (2) and the final critical-scale sign require reducing c_1.

## 2. Third-content martingale under Plancherel growth

For a partition λ, let C_λ=Σ c, U_λ=Σ c² and V_λ=Σ c³. We need the third conditional transition moment in addition to the earlier first and second. In the standard Plancherel growth at size j, add a box with probability f^ν/((j+1)f^λ). The conditional added content A has

    E[A | λ]=0, E[A² | λ]=j, E[A³ | λ]=2 C_λ.       (3)

Here is a short direct proof including the new identity. The residue transform of addable contents a_i and removable contents b_i is G(z)=∏(z−b_i)/∏(z−a_i)=Σ p_i/(z−a_i), where the p_i are growth transition probabilities. This follows from the hook-ratio formula proved in the fifth-root proof: with L=length(λ)+1, l_i=λ_i+L−i, the residue at a_i=l_i+1−L equals (l_i+1)^(-1)∏_{h≠i}(l_i+1−l_h)/(l_i−l_h). Invalid rows cancel an equal numerator and denominator factor. For power sums of the contents before cancellation, compare (λ_i−i+1)^p and (λ_i−i)^p for the existing rows, plus the final addable −length(λ). Their differences sum to 0 at p=1, 2j at p=2, 6C_λ at p=3: for the cubic use 3Σ λ_i(λ_i+1−2i)=6C_λ and the remaining i-dependent terms telescope as i³−(i−1)³. The expansion log(zG(z))=Σ_{p≥1}(Σa_i^p−Σb_i^p)/(p z^p) gives (3) by matching coefficients of z^(-1),z^(-2),z^(-3) in zG(z). Branching establishes the Plancherel marginals.

Conditional on a prescribed final size N≤Arx, grow the diagram as above. Write A_j for the content added at step j and C_j for the first content sum after j additions. Then

    C_N=Σ A_j,
    U_N−binom(N,2)=Σ[A_j²−(j−1)],
    V_N=Σ[A_j³−2C_(j−1)+2(N−j) A_j].              (4)

Each summand in its respective sum is a martingale difference by (3). The last identity uses Σ_{j=1}^N C_(j−1)=Σ_{j=1}^N(N−j)A_j. Stop each sum when H first exceeds H_0, including the crossing increment. Before a step crossing the cutoff, |A_j|≤H_0+1, |C_(j−1)|≤N H_0. Therefore the increment bounds are respectively O(√(rx)), O(rx), O((rx)^(3/2)). The stopped sums equal the desired values whenever H≤H_0. The elementary martingale bounded-difference mgf inequality (conditional Hoeffding lemma followed by iteration) gives for each real u

    E exp(u \tilde C) ≤ exp(C u² (rx)^2),
    E exp(u \tilde U) ≤ exp(C u² (rx)^3),
    E exp(u \tilde V) ≤ exp(C u² (rx)^4),             (5)

uniformly over N≤Arx, including N=0; the tilde denotes the respective stopped sums in (4), so \tilde U is centered. It follows that for each fixed p≥1 their conditional L^p norms are O_p(rx), O_p((rx)^(3/2)), O_p((rx)^2), by integrating the corresponding subgaussian tails. The mgf of absolute values is bounded by the sum of the two signed mgfs. All assertions apply to both shapes, conditioning on n,k. This replaces the fifth-root high-probability cutoff by genuine relative exponential-moment control.

## 3. Signed third-order cell and cross-energy expansion

On G consider a central baseline with d=r/2+α for its right cells and r/2+β for its left cells, where α+β=1 and α,β∈[0,1]. For |c|≤H_0=o(r),

    log F_d(c)
      =−2α/r+(c²+4αc+2α²)/r²−2c³/r³
         +O((c²+|c|+1)/r³+(|c|+1)^4/r^4).        (6)

Indeed F_d(c)=(1+c/r)^2/(1+2(c+α)/r); Taylor's formula gives cubic coefficient (2c³−8(c+α)³)/3. The residual part of that cubic is O(c²+|c|+1). Summing the deterministic fourth-order remainder costs O(D(H_0+1)^4/r^4)=O(x³/r). The lower residual costs O(D(H_0+1)^2/r³)=O(x²/r). The B-quotient contribution costs O(Dx²/r²)=O(x³/r) by the earlier first-difference bound; all moved frequencies have magnitude at least r/4, x²/r=o(1).

The squared cross Vandermonde correction has log

    −2 Σ_{i,j} ∫_0^(λ_i)∫_0^(μ_j) (r+1−i−j+s+t)^(-2) ds dt.

Expanding the integrand at r with first derivative, the remainder costs O(nk H_0²/r^4)=O(x³/r). The linear term involves the exact signed identity

    Σ_{i,j} λ_i μ_j [(1−i−j)+(λ_i+μ_j)/2]
       = k C_λ+n C_μ,                              (7)

since C_λ=Σ_i λ_i[(λ_i+1)/2−i]. Thus the log correction is

    −2nk/r²+4(k C_λ+n C_μ)/r³+O(x³/r).

This cancellation avoids the previous unsigned bound O(x^(5/2)/√r). Combining with (6) gives, on G,

    log(w_T/w_*)=
      −2(α n+βk)/r +(U_λ+U_μ−2nk)/r²
      −2(V_λ+V_μ)/r³+4(k C_λ+n C_μ)/r³
      +4(α C_λ+β C_μ)/r² + O(x³/r+x/r).           (8)

The constants 2α² n/r²+2β² k/r² are included in O(x/r).

Define L_c=log(w_T/(a_x w_*)) on G. The deterministic part replacing U by binomial(n,2), binomial(k,2) and adding 4x+4x² vanishes up to O(x/r) at n=k=2rx. On D≤Arx its gradient in n,k is bounded by Cx/r (by the explicit quadratic). Therefore

    |L_c| ≤ C[
        (x/r)(|n−2rx|+|k−2rx|) + x/r+x³/r
       + (|U_λ−binom(n,2)|+|U_μ−binom(k,2)|)/r²
       + (x/r²)(|C_λ|+|C_μ|)
       + (|V_λ|+|V_μ|)/r³ ].                       (9)

Here x≥1. Put σ=x^(3/2)/√r≤1. For each fixed p≥1, the Poisson absolute-deviation mgf at u=O_p(x/r) is bounded by 2 exp(O_p(rx·(x/r)^2))=2 exp(O_p(σ²)); this follows from exp(2rx(e^u−1−u)), and the negative counterpart. The stopped content mgfs in (5) at respective coefficients O_p(1/r²), O_p(x/r²), O_p(1/r³) are bounded by exp(O_p(σ²+x^4/r²)); for example the U scale is (rx)^(3/2)/r²=σ, and C,V scales are x²/r≤σ on this range. Applying Hölder to (9), conditioning on sizes for the shape mgfs and using the size mgf for the remaining factor, gives

    E_*[exp(p|L_c|) 1_G]≤C_p,   ||L_c 1_G||_4≤C σ. (10)

The second inequality follows from the fourth moment of a centered Poisson (3λ²+λ), the conditional fourth moment estimates following (5), and deterministic errors x³/r=σ²≤σ, x/r≤σ. There is no assumption of independence between the signed sums within one diagram.

Define R_c=1_G w_T/(a_x w_*), zero off G. From |e^l−1|≤|l|(1+e^|l|), Cauchy–Schwarz and (10),

    ||R_c||_p≤C_p,
    ||R_c−1||_2 ≤ C σ+P_*(G^c)^(1/2).             (11)

The latter error tends uniformly to zero below the cube-root scale, and is as small as desired on the critical-scale interval if c_1 is chosen sufficiently small and r large. In particular this is a relative estimate for a weight a_x tending to zero. It does not discard large but legitimate fluctuations by bounding their probability against a_x; those fluctuations are integrated in (10).

## 4. Noncentral baselines using the relative tilted moments

On G compare any moderate s-shifted baseline to its corresponding nearest central baseline T_c. The two sets are translates, so their Vandermondes and baseline-relative Vandermonde factors agree. The factorial denominators increase by s on the right, decrease by s on the left (or conversely). The first-order log ratio is ∓2sE/r, with absolute error O(D[s(H_0+1)+s²]/r²), from log((d+c)/(d+c±s))=∓2s/r+O(s(H_0+1)/r²+s²/r²). The log difference in all B-quotients costs O(Dx²/r²). Hence

    log(w_T/w_c) ≤ 2s|E|/r+C σ s+C(x/r)s²+Cσ².

Use Cauchy–Schwarz with (11) and

    E_* exp(4s|E|/r) ≤ 2 exp(M(cosh(4s/r)−1))
                       ≤ 2 exp(C (x/r)s²),  s≤r/8.

This bounds the normalized good weight of the baseline by

    Σ_G w_T/(Z a_x) ≤ C exp(C σ s+C(x/r)s²+C σ²).

Since σ≤1, the exponent is at most C'(s²+1). Multiplying by the baseline ratio and summing, as x/r→0,

    total good noncentral weight / (W_0 Z a_x)
       =O((x/r)^2) even, O(x/r) odd.                (12)

The constants do not grow with x; the argument controls the imbalance under the reference mgf rather than paying exp(Csx). In conjunction with (2) this is enough at the even endpoint.

## 5. Bessel second-difference bound and translated central pair

For real y≥r/8 regard B_y as the positive convergent series above. Its log second derivative has the stronger bound

    0≤(log B_y)''≤ C x²/y³                          (13)

uniformly for x≤r^(1/3) and large r. Indeed weight the jth summand by its normalized probability p_j. Its log y-dependence has derivative −Σ_{l=1}^j(y+l)^(-1) and second derivative Σ_{l=1}^j(y+l)^(-2). Differentiating the log of the sum gives the p-average of the second derivative plus the variance of the first derivative. Termwise differentiation is justified locally by the factorial majorant, also with factors j,j². Since B_y≥1, p_j≤(x²/y)^j/j!, and x²/y=o(1), the expectations of j and j² are O(x²/y). The two terms are at most (E j+E j²)/y². This proves (13), which also bounds any centered integer second difference of log B at index ≥r/4 by Cx²/r³, by integrating the second derivative over the unit square.

For even r=2m, the same shapes on the two central baselines have frequency sums m+E,−m+E. Their paired cosine expression at δ≥0, θ=mδ, is

    (w_++w_−)[cos θ cos(Eδ)+a sin θ sin(Eδ)],
    a=tanh((log(w_−/w_+))/2).

The exact log ratio is Σ_λ g(c)−Σ_μ g(c), where

    g(c)=log(1+1/(m+c))+2log B_(m+c)
                    −log B_(m+c−1)−log B_(m+c+1).

This is the exact unit-translation Bessel quotient identity. The expansion of log(1+1/(m+c)) at m and (13) give

    log(w_−/w_+)=E/m+R,
    |R|≤C[(D+|C_λ|+|C_μ|)/r²+D H_0²/r³+D x²/r³].  (14)

Here we used 1/(m+c)=1/m−c/m²+O(c²/r³), and log differs from its reciprocal by O(1/r²). The old first-difference estimate gave D x²/r² in this line, insufficient beyond fifth-root order. With (13), on G the deterministic terms of (14) are O(x²/r). The signed C terms have conditional fourth moments from (5). By Hölder, with R_± as in (11),

    E_*[(R_++R_−)|R| |E| 1_G] ≤ C (x²/r) √M.      (15)

For the C terms use ||R_++R_−||_2≤C, ||C_λ 1_G||_4≤C rx, ||E||_4≤C√M, then divide by r². For deterministic terms use Cauchy–Schwarz directly. This proves (15) without a pointwise small-imbalance cutoff.

For all real z, |tanh z−z|≤C|z|³, and |sin z−z|≤|z|³/6, |sin z|≤|z|. As tanh is 1-Lipschitz, for 0≤δ≤π/r,

    |a sin(Eδ)−(δ/r)E²|
          ≤ |R||E|δ/2+C δ E⁴/r³.                  (16)

This holds globally in E, since δ²≤π²/r². Weighted E⁴ has expectation O(M²) by Cauchy–Schwarz, (11) and the eighth moment above. Equations (15),(16) now bound the relative sine error (divided by Z a_x) by

    C δ[(x²/r)√M+M²/r³]
       = (δ M/r) O(σ+x/r).                        (17)

The main relative sine term is δ/r times E_*[(R_++R_−) E²]. By (11) and Cauchy–Schwarz with the fourth moment, the latter expectation is 2M+O((σ+o(1)) M). Choosing c_1 smaller if necessary, the leading term minus (17) is at least c' δ x for all x≤c_1 r^(1/3) and large r, including δ=0 by equality. The relative cosine expectation is

    E_*[(R_++R_−) cos(Eδ)]
       ≥ E_*(R_++R_−)−(δ²/2) E_*[(R_++R_−)E²]
       ≥ 2−O(σ+o(1))−O(x/r),

so it is bounded below by a positive constant on this critical range. The full good paired contribution divided by W_0 Z a_x is thus at least c'[cos θ+δ x sin θ]≥c''(cos θ+x/r), using θ≤π/4 or θ≥π/4 as in the fifth-root proof. Equations (2),(12) are o(x/r); this proves strict even jet positivity including the endpoint.

In odd order, the single central frequency sum is E, and the same cosine lower bound with one weight R_c gives strict positivity after (2),(12). For the relative asymptotics below the critical scale σ→0, (11) yields weighted mass 1+o(1) per center, weighted second moment (1+o(1))M, and cosine factor tending to 1 uniformly; (17) is o(δ M/r). Substitution δ=2θ/r gives exactly the two-term even limit, including its endpoint; the odd limit follows similarly. This proves all asserted jet results.

## 6. Kernel conclusion and scope

As in Section 7 of the fifth-root proof, for lower orders j≤floor(r/2) use the all-t linear-width jet bound B_j²=(j²+j)/2−7/8 and B_j≤j. For ceil(r/2)≤j≤r apply the new large-order jet theorem with x≤(c_1/2)r^(1/3)≤c_1 j^(1/3), and the previous bounded-power theorem for x≤1. Thus all initial mixed jets are positive at interior separations of the common interval of length L_r. The standard successive initial-Wronskian implications (normalize by first function, subtract consecutive rows, integrate the ratio derivatives, induct) yield strict evaluation minors, also on the closed interval. Sharpness for uniform powers follows from the least Fourier coefficient of the largest even order, cos(mδ), which is negative just beyond L_r at sufficiently small power.

The fifth-root result has therefore been superseded in range by a cube-root theorem, and its factorial trimming proof remains an exact dependency. The signed third-content transition, cross-energy identity and Bessel second derivative are reusable. All-order sharpness for every t is still open; in particular this argument does not assume the reference central weight equivalence above the cube-root scale, where σ need not be small. Independent review and external priority are not yet obtained. No original verified-problem count change.

## Exact diagnostic

The accompanying script ../sims/rank_two_arc_cube_root_agent24.py uses exact hook counts to check the four conditional transition moments on all partitions through size 16 (915 shapes), the signed cross-energy identity on all ordered pairs of partitions through size 8 (4,489 pairs), and the cubic Taylor coefficient symbolically. These checks are diagnostics; the infinite-order theorem follows from the analytic estimates, not the finite checks.
