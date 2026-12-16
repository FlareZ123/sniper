# Polynomially growing-power sharp circular TP: the fifth-root regime

**Agent24, 5 December 2026. New analytic companion; independent review and external priority pending. No new original solution count.**

This strengthens the [bounded-power theorem](rank-two-arc-bounded-power-agent24.md) to a power increasing polynomially with order. It retains the sharp even endpoint. The new ingredients are a factorially suppressed trimming estimate for arbitrarily large partition rows/columns, a stopped Plancherel-growth martingale for squared contents, and relative (rather than absolute) estimates against the vanishing central weight. The [linear large-power theorem](rank-two-arc-linear-large-power-agent24.md) is complementary.

## Theorem

Put L_r=π/(2 floor(r/2)), K_t(u,v)=exp(t cos(u−v)). There exist absolute c>0 and R<∞ such that for every integer r≥R and every 0<t≤c r^(1/5), K_t is strict TP_r on every common closed angular interval of length L_r. No larger width works uniformly on that power range. Constants are not optimized.

More precisely, put x=t/2, let J_r be the order-r initial mixed jet at separation δ, W_0 the weight of a consecutive centered set of r frequencies, Z=exp(4rx), and a_x=exp(−4x−4x²). For any fixed 0<γ<1/5 the following hold uniformly over 1≤x≤r^γ and |δ|≤L_r:
- Odd r: J_r/(W_0 Z a_x)=1+o(1).
- Even r=2m, θ=m|δ|: J_r/(W_0 Z a_x)=(2+o(1))cos θ+(16+o(1))(x/r) θ sin θ+o(x/r).

In particular, at the even endpoint r J_r/(x W_0 Z a_x)→8π uniformly in this growing range. The strict-sign theorem also holds for the full critical-scale range 1≤x≤c_1 r^(1/5) for sufficiently small absolute c_1, even though relative asymptotic equivalence is only asserted below that scale.

Throughout, constants C,c' in estimates may change from line to line; all are absolute once the successive fixed choices A,K,B are made. All estimates in Sections 1–6 are uniform for 1≤x≤r^(1/5), except where an explicitly smaller scale is imposed. The bounded theorem handles x≤1 separately.

## 1. Fourier ensemble and baseline weights

Use the absolutely convergent expansion

    J_r = Σ_{|S|=r} W(S) cos(δ Σ_{j∈S} j),
    W(S)=Δ(S)^2 ∏_{j∈S} I_|j|(2x),
    I_n(2x)=x^n B_n(x)/n!,
    B_n(x)=Σ_{j≥0} x^(2j)/(j!(n+1)_j).

The row/column phase factors cancel by Cauchy–Binet; factorial decay justifies all fixed derivative orders. As in the bounded-power theorem,

    1≤B_n≤exp(x²/(n+1)),
    0≤log B_n−log B_(n+1)≤x² exp(x²/(n+1))/(n+1)².    (1)

For completeness the summand decrease in B_n is the factor j/(n+j+1)≤j/(n+1); sum the resulting majorant and use the 1-Lipschitz logarithm on [1,∞). Thus each upward Bessel quotient is at most x/(n+1).

A frequency set with a≥1 nonnegative members and b=r−a negative members has baseline T=[−b,a−1] and unique outward partitions λ,μ, padded by zeros, of lengths at most a,b, respectively. Its elements are a−i+λ_i (1≤i≤a), and −(b−i+1+μ_i) (1≤i≤b). Put n=|λ|, k=|μ|, D=n+k, E=n−k, H=max(first rows and lengths of λ,μ). Use H=0 for two empty partitions. Write w_T=W(S)/W(T). If h and c=j−i are the hook length and content of a cell, the hook-content formula and Bessel quotients give

    w_T ≤ x^D ∏_λ (r+c)²/((a+c)h²) ∏_μ (r+c)²/((b+1+c)h²).    (2)

The exact formula includes the Bessel B-quotients for each outward move and the squared cross Vandermonde correction. Indeed each separate one-sided Vandermonde ratio is the Schur specialization ∏(r+c)/h. For an original distance d and outward displacements u,v of the two ends of a cross pair, the correction is (1+(u+v)/d)/((1+u/d)(1+v/d)); its negative log is ∫_0^u∫_0^v (d+s+t)^(-2) ds dt. All other pairs need no correction. In particular these factors are at most 1.

The central baselines are p=a−1=m, b=m−1 or p=m−1,b=m if r=2m; for r=2m+1 there is one, p=b=m. They all have identical W(T)=W_0 within each parity. For the other baselines use p=m+s,b=m−1−s or its reflected counterpart if even, and p=m+s,b=m−s or reflection if odd. Here s≥1. The minimum sum of absolute frequencies is L_0=floor(r²/4), and the baseline excess is h_0=s(s+1) (even) or s² (odd). For s≤r/8 all factorial factors in the baseline Bessel ratios are at least r/4 for sufficiently large r. By (1),

    W(T)/W_0 ≤ (4x/r)^(h_0).                              (3)

Call these baselines, including the central ones, moderate. They have a,b≥r/4 (for large r). For any fixed partition column of height l≤a, the ratios (r+j−i)/(a+j−i) are increasing in i and decreasing in j, so their product is at most binom(r,a)^(l/a)≤(er/a)^l. The same holds for the left partition with b. The Schur-Weyl identity Σ_{λ⊢n}s_λ(1^r)f^λ=r^n and f^λ=n!/H_λ (hook product H_λ) now give, for moderate baselines,

    Σ_{|λ|+|μ|=D} w_T ≤ (24rx)^D/D!.                    (4)

These elementary Schur and hook formulas, or equivalently RSK on finite words, are the only representation-theoretic input here apart from the growth transition proved below.

## 2. Two exceptional-set estimates uniform for growing x

### 2.1 Extreme baselines and very large total displacement

We must not use the fixed-X estimate exp(O(r²X)) for extreme baselines: that estimate is insufficient when X grows. Instead bound the frequency set directly. Let L=Σ|j|, q=L/r². The pair distances sum to at most (r−1)L, so AM–GM gives Δ(S)^2≤(2L/r)^(r(r−1)). Also

    log Δ(T_0) = Σ_{d=1}^{r−1}(r−d)log d
                 ≥ [r(r−1)/2]log r−r²,

using Σ_{d=1}^{r−1}log(r/d)≤r (factorial bound, or integral comparison). Convexity of z log z and n!≥(n/e)^n give ∏|j|!≥(L/(er))^L. Equation (1) bounds the B-product by exp(rx²); the central Bessel product is at least (x/r)^L_0. Hence

    W(S)/W_0 ≤ exp(2r²+rx²)(2q)^(r(r−1))(e/q)^L (x/r)^(L−L_0).

For an extreme baseline s>r/8, or an all-negative set, L−L_0≥r²/100 for all sufficiently large r. Since q≥1/5 and x≤r^(1/5), the log of the prefactor before (x/r)^(L−L_0) is at most C L≤C'(L−L_0), by log(2q)≤2q and 1−log q≤1+log 5. There are at most (2L+1)^r sets of a given L; uniformly for L−L_0≥r²/100 its log is O((L−L_0)log r/r). Thus their total absolute contribution divided by W_0 is at most exp(−c' r² log(r/x)) by geometric summation over integer L. This includes any missing baseline cases.

Choose A>48e, fixed. For moderate baselines with D>Arx, (4), D!≥(D/e)^D and (3) bound the total over all such baselines divided by W_0 by 2r Σ_{D>Arx}2^(−D)=exp(−Ω(rx)). Both estimates are o(Z a_x x/r), because x=o(r), x≥1 and Z a_x=exp(4rx−4x−4x²).

### 2.2 Exceptional long rows/columns: factorial trimming

The usual RSK maximum-row tail together with a crude pointwise weight bound does not suffice for growing x; the following replacement avoids that loss.

Set H_0=ceil(K√(rx)), where K will be a sufficiently large absolute constant. Work on D≤Arx and moderate baselines. In each partition delete its first row repeatedly while its length exceeds H_0, then delete its first column repeatedly while its height exceeds H_0. What remains is a core partition with both dimensions ≤H_0. Record the ordered lengths of the deleted rows and columns. These records and the core reconstruct the original uniquely (prepend the columns in reverse deletion order, then the rows in reverse deletion order). At most D/H_0 rows and at most D/H_0 columns are deleted. For any core cell its original content has magnitude ≤H_0+2D/H_0=O(√(rx))=o(r). Removing a first row of length l leaves all lower hook lengths unchanged and the removed hooks have product ≥l!. The column statement follows by transposition. Thus the original hook product is at least the core hook product times all removed length factorials.

For d=a or b+1, the normalized cell factor is F_d(c)=(r+c)^2/(2r(d+c)). Write d=r/2+α, |α|≤s+2. The exact identity

    (r+c)^2/(r/2+c+α)=2r−4α+(c+2α)^2/(r/2+c+α)

and d+c≥r/8 for core cells yield

    F_d(c) ≤ exp(C(s+1)/r+C c²/r²).                    (5)

Here α²/r²≤C(s+1)/r since s≤r/8. Hence the product of core factors over both partitions is at most exp(C(s+1)x+C x²).

A deleted row has length l>H_0 and original row index at most D/H_0=o(r). Then d+c≥d−D/H_0≥r/8 and (r+c)/(d+c)≤C, while (r+c)/(2r)≤(1+l/r)/2. Its product of normalized factors is at most [C(1+l/r)]^l. For a deleted column of height l>H_0, its original column index and the number R of previously deleted rows are both at most D/H_0=o(r); its original row indices are R+1,…,R+l. If l≤d/2 then d+c≥d/2−R≥r/16 and the product is at most C^l. Otherwise l>d/2≥r/8; the denominators d+c are distinct positive integers, so

    ∏ (r+c)/(d+c) ≤ ∏_{j=1}^l(1+(r−d)/j)=binom(r−d+l,l)
                    ≤ (er/l)^l ≤ (8e)^l,

using l≤d, and (r+c)/(2r)≤1 for large r since the column index is o(r). Again the product is at most C^l. These constants are independent of K (once r is sufficiently large for the fixed K,A).

Introduce the reference weight w_*=(2rx)^D/(H_λ² H_μ²), Z=Σ w_*=exp(4rx), on unrestricted partition pairs. By (2), dropping the two correction factors, the weight of the original pair is bounded by the reference weight of its cores times exp(C(s+1)x+C x²) times, for every removed row or column of length l,

    [C(2rx)(1+l/r)]^l/(l!)²
      ≤ [C' (rx/l²+x/l)]^l ≤16^(−l).                  (6)

Indeed l>H_0≥K√(rx), and x/l≤√(x/r)/K→0. Choose K with C'/K²<1/32 and then take r large enough. This choice is compatible with (5); its core exponent constant may depend on K but (6)'s C' does not.

For each of the four removed-length lists, sum over all finite ordered sequences of integers >H_0 (overcounting is harmless). A list of length j has sum of weights at most q_0^j where q_0=Σ_{l>H_0}16^(−l). At least one list is nonempty when H>H_0, so the four-list sum is (1−q_0)^(-4)−1≤C exp(−c'H_0). Summing unrestricted cores gives Z. Consequently, for each moderate baseline,

    Σ_{D≤Arx,H>H_0} w_T ≤ C Z exp(C(s+1)x+C x²−c'H_0). (7)

Combine with (3), h_0≥s² and log(r/(4x))≥1; completing the square C s x−s²≤C² x²/4 gives a bound for all moderate baselines together divided by W_0 Z of C r exp(C x²−c'H_0). This is o(a_x x/r), since H_0≥K√(rx), √(rx)/x²=√r/x^(3/2)≥r^(1/5), and H_0≫log r. Thus the entire exceptional-shape contribution is negligible *relative to the small even-endpoint scale*, not just relative to Z.

## 3. Plancherel growth concentration and a common good set

Under reference probability P_*=w_*/Z, the two partition sizes are independent Poisson(2rx), and conditional on a size N a partition has Plancherel law (f^λ)^2/N!. This follows from Σ(f^λ)^2=N! and the hook-length formula. In particular M=4rx, E=n−k, E_*E²=M and E_*E⁴=3M²+M.

We need exponential, rather than only second-moment, control of the content sums C_λ=Σ c and U_λ=Σ c². Here is a derivation avoiding an unproved shape-concentration assumption. Grow a Plancherel partition from the empty one by adding a box with probability f^(ν)/((j+1)f^λ) when |λ|=j and ν covers λ. The branching formula makes the law at each j the Plancherel law. For the addable contents a_i and removable contents b_i, the transition probabilities are the residues of

    G(z)=∏(z−b_i)/∏(z−a_i)=Σ_i p_i/(z−a_i).

To verify this directly, take L=length(λ)+1, l_i=λ_i+L−i with λ_L=0. The hook formula f^λ=j! Δ(l)/∏l_i! gives p_i=(l_i+1)^(-1)∏_{h≠i}(l_i+1−l_h)/(l_i−l_h) at a valid added row. This is the residue of the rational function with numerator ∏_{h=1}^{L−1}(z−(l_h−L)) and denominator ∏_{h=1}^L(z−(l_h+1−L)); cancel equal contents for invalid rows. The resulting numerator and denominator are exactly the removable and addable contents. The same formal lists give Σa_i−Σb_i=0 and Σa_i²−Σb_i²=2j: for all existing rows, compare (λ_i−i+1) with (λ_i−i), and include the final addable −length(λ). Comparing coefficients of z^(-1),z^(-2),z^(-3) gives Σp_i=1, Σp_i a_i=0 and Σp_i a_i²=j.

It follows that C at each growth step and U−j(j−1)/2 are martingales. Stop each when the first row or column exceeds H_0 (include the crossing increment). Before crossing, the new cell has |c|≤H_0+1, so for a prescribed final size N≤Arx the bounded increments of the stopped martingales are O(√(rx)) and O(rx), respectively. Azuma–Hoeffding, with deterministic N steps, gives

    P_*(|C_λ|>y,H≤H_0 | n,k) ≤ 2 exp(−y²/(C (rx)^2)),
    P_*(|U_λ−binom(n,2)|>z,H≤H_0 | n,k)
                             ≤ 2 exp(−z²/(C (rx)^3))     (8)

for D≤Arx, and similarly for μ. The event H≤H_0 implies that no stop occurred, since diagrams grow monotonically. The empty partition has both sums zero.

Put b_r=x+√log r. Define G by D≤Arx, H≤H_0 and, for both partitions,

    |n−2rx|≤B√(rx)b_r, |k−2rx|≤B√(rx)b_r,
    |C_λ|,|C_μ|≤B rx b_r,
    |U_λ−binom(n,2)|,|U_μ−binom(k,2)|≤B (rx)^(3/2)b_r.   (9)

The B here is a sufficiently large fixed constant (not the Bessel B_n). Poisson Chernoff bounds give failure probability of the two size conditions ≤4 exp(−c'B² b_r²): the deviation divided by the mean tends uniformly to zero. This follows also directly by optimizing the Poisson mgf exp(2rx(e^s−1)). Along with (8), the reference probability of failing (9) while D≤Arx,H≤H_0 is ≤C exp(−c' B² b_r²).

On D≤Arx,H≤H_0, (5) holds for every cell, so w_T/w_*≤exp(C(s+1)x+C x²). Summing moderate baseline weights with (3) as above costs at most r exp(C' x²). Choose B after A,K so that c' B² dominates C'+20 and 20 log r in the preceding probability estimate. Since b_r²≥x²+log r, the full weighted bad contribution divided by W_0 Z is o(a_x x/r). Together with Section 2, this proves

    total absolute weight omitted by restricting to moderate baselines and G
                      = o(W_0 Z a_x x/r).             (10)

The reference probability of G tends uniformly to 1. For the shape cutoff alone this also follows from the same trimming argument with normalized factors F_d identically 1 (no exponential core factor, same factorial estimate), or from the elementary RSK bound P(H≥h | n,k)≤4(e²D/h²)^h for D≤Arx and h>H_0 with K large. The D cutoff is a Poisson tail since A>4. By Cauchy–Schwarz and E_*E⁴=3M²+M, we have E_*[E² 1_G]=(1−o(1))M. On G all central and moderate baselines admit the same shapes since H_0=o(r), and |E|/r≤2B√(x/r)b_r=o(1).

## 4. Relative central weight asymptotics

For a central baseline d=r/2+α with α=0,1 (even) or 1/2 (odd), the log of its cell factor has expansion, uniformly for |c|≤H_0,

    log F_d(c) = −2α/r+(c²+4αc+2α²)/r²
                    +O((|c|+1)^3/r³).

The two α's sum to 1. Every moved frequency is of magnitude ≥r/4 for large r. By (1), the sum of logs of all B-quotients is O(Dx²/r²) since x²/r=o(1). The log of the squared cross Vandermonde correction is −2nk/r²+O(nk H_0/r³): in each doubly moved pair d=r+O(H_0), both displacements ≤H_0, and the integral formula of Section 1 gives uv/r²+O(uv H_0/r³); sum uv=nk and double. Hence on G

    log(w_T/w_*) = −2(α n+(1−α)k)/r +(U_λ+U_μ−2nk)/r²
       + O((|C_λ|+|C_μ|+D)/r² + D(H_0+1)^3/r³
              + nk H_0/r³ + Dx²/r²).

Substitute (9), n,k=2rx+O(√(rx)b_r). The quadratic main term equals −4x²+O(x^(3/2)b_r/√r), and the linear one equals −4x+O(√(x/r)b_r). All remaining errors are bounded by C ε_r(x), where

    ε_r(x)=x^(5/2)/√r+x^(3/2)√log r/√r.

For example D H_0³/r³ and nk H_0/r³ are O(x^(5/2)/√r), the martingale U-error divided by r² is O(x^(3/2)b_r/√r), and Dx²/r²=O(x³/r) is smaller. Therefore uniformly on G, for either central baseline,

    w_T/w_* = a_x exp(O(ε_r(x))).                      (11)

The relative nature is essential because a_x tends rapidly to zero. For 1≤x≤r^γ, γ<1/5, ε_r(x)=o(1). For 1≤x≤c_1 r^(1/5), ε_r(x)≤c_1^(5/2)+o(1); c_1 can be chosen to make the central weight lie between e^(−1) a_x and e a_x, or any fixed narrower pair of bounds. All preceding exceptional-set estimates were independent of this smaller choice.

## 5. Noncentral baselines: cancel the imbalance rather than bounding absolute displacement

The naive weight bound exp(C s x) is too costly for the first noncentral baselines when x grows. On G compare an s-shifted baseline directly to the nearest central one of the corresponding orientation. The corresponding frequency sets are translates; their Vandermondes, including the cross correction, are identical. In the exact factorial factors the right denominator d+c is increased by s and the left decreased by s (or conversely for a left shift). Since |c|≤H_0 and s≤r/8,

    log((d+c)/(d+c±s)) = ∓2s/r+O(s(H_0+1)/r²+s²/r²).

The B-quotient log difference is O(Dx²/r²)=o(1) uniformly over s, because all moved frequency magnitudes on both sides are ≥r/8. Thus

    log(w_T/w_c) = ±2s E/r
           + O(D(s(H_0+1)+s²)/r²+Dx²/r²)
         ≤ o(1)(s+s²+1).

Here |E|/r=o(1), D H_0/r²=O(x^(3/2)/√r)=o(1), D/r²=O(x/r)=o(1). For s≥1 this upper bound is at most s² for sufficiently large r. Multiplying by (3), the total good noncentral weight relative to W_0 is at most

    C Z a_x Σ_{s≥1}(4e x/r)^(h_0)
       = O(Z a_x (x/r)^2) even, O(Z a_x x/r) odd,       (12)

in the chosen central comparability range. (If the signed main term is used, it makes no difference to this bound.) In particular the even noncentral weight is negligible compared with the endpoint scale. This is the second point where concentration of the imbalance is necessary.

## 6. The even endpoint and uniform sign

For even r=2m take δ≥0 by reflection, θ=mδ≤π/2, and the central + and − baselines of sums m and −m. Identical shapes on G give sums m+E and −m+E. Their exact paired cosine contribution is

    (w_++w_−)[cos θ cos(Eδ)+a sin θ sin(Eδ)],
    a=(w_−−w_+)/(w_−+w_+)=tanh((log(w_−/w_+))/2).

The baseline weights W_0 agree. For right cells, the exact log ratio w_−/w_+ has contribution

    g(c)=log(1+1/(m+c))+2log B_(m+c)−log B_(m+c−1)−log B_(m+c+1),

and for left cells the negative of this. This follows by the one-step translation of the Bessel factorial quotients; Vandermondes cancel. Expansion and (1) yield

    log(w_−/w_+)=E/m+R,
    |R|≤C[(D(1+x²)+|C_λ|+|C_μ|)/r² + D H_0²/r³].

In particular on G, |R|≤C(x³+x b_r+x²)/r and |R|/(√(x/r))≤C ε_r(x). Since E/r=o(1), the chord bound for sine, tanh(z) of the sign of z with |tanh z|≥|z|/2 for |z|≤1, and its 1-Lipschitz property give for large r

    cos(Eδ)≥1/2,
    a sin(Eδ) ≥ E²δ/(πr)−|R| |E|δ/2.                 (13)

On G equation (11) gives the weight comparability and E_*[E² 1_G]≥M/2. Summing the main sine term in (13) therefore gives at least e^(−1) Z a_x δ M/(π r), while the absolute error is at most e Z a_x δ R_max √M. Choose the fixed c_1>0 small enough that both the comparability in (11) and R_max r/√M≤1/(2πe²) hold for every x≤c_1 r^(1/5) and large r. This is possible by the bound in terms of ε_r(x) and M=4rx. The two terms are zero when δ=0; otherwise the error is at most half the main lower bound. The cosine part gives at least c' Z a_x cos θ, as P_*(G)→1. Consequently the good central contribution divided by Z a_x is at least

    c'[cos θ+δ x sin θ] ≥ c''[cos θ+x/r].

For the second inequality, if θ≤π/4 then cos θ≥1/√2 and x/r=o(1); otherwise δ≥π/(2r), sin θ≥1/√2. The absolute omitted and noncentral weights (10),(12) are o(W_0 Z a_x x/r). Therefore J_r>0 on the closed sharp interval, including θ=π/2. In odd order the single central baseline has sum E, cos(Eδ)≥1/2 on G, so its good contribution is at least c'W_0 Z a_x; (10),(12) are negligible. This proves the claimed jet signs.

For the relative asymptotics below the critical scale, (11) gives w_T/w_*=(1+o(1))a_x uniformly on G. The even cosine component thus is (2+o(1))cos θ. Taylor expansion gives

    |a sin(Eδ)−(E/r)Eδ|≤|R||E|δ/2+C E^4/r^4.

The weighted expectation of the first error divided by Z a_x is o(x/r) since R_max/√(x/r)=o(1), δ≤π/r, E_*|E|≤√M. The second is O(x²/r²)=o(x/r) by the fourth moment of E. The leading weighted term is (2+o(1)) (δ/r)M sin θ=(16+o(1))(x/r)θ sin θ. The tails (10),(12) are again o(x/r). The odd uniform limit is immediate from cos(Eδ)=1+o(1). This proves the stated relative limits.

## 7. All lower jets and strict TP on closed intervals

For x≤1 the previous [bounded-power theorem](rank-two-arc-bounded-power-agent24.md) establishes the sharp sign for sufficiently large orders uniformly down to x=0 excluded. For sufficiently large r and j≥ceil(r/2), the new sign applies at every x≤(c_1/2)r^(1/5) because this implies x≤c_1 j^(1/5); the earlier bounded theorem handles x≤1 in these orders. Also L_r≤L_j. For 2≤j≤floor(r/2), the [linear-width theorem](rank-two-arc-linear-width-agent24.md) gives positive mixed jets at interior separations for every t>0 on width π/(2B_j), B_j²=(j²+j)/2−7/8 and B_j≤j≤floor(r/2); hence it covers L_r. The order-one jet is the positive kernel itself. Thus all required initial mixed jets are strictly positive in the interior at width L_r.

For clarity, the standard initial-Wronskian implication follows by dividing functions by the positive first function, subtracting consecutive evaluation rows bottom-up and expanding along the constant first column. The remaining rows are integrals of the derivatives of the normalized later functions, and their initial Wronskians are the original next-order initial Wronskians divided by positive powers of the first function. Induction therefore gives positive evaluation minors. Apply it first to the y-functions ∂_u^i K_t for fixed u, then to the u-functions K_t(u,v_j) for fixed ordered v_j. Strictly interior integration points give strict minors even when input endpoints lie on the closed interval. This proves strict TP_r for 0<t≤c_1 r^(1/5) (since t=2x). Sharpness of the uniform width follows from the least Fourier coefficient of the largest even order ≤r: the two consecutive minimizing sets yield a positive coefficient times cos(mδ), negative for δ just larger than π/(2m); coalescing rows/columns then produce a negative minor at sufficiently small positive t. This also follows directly from the earlier small-power criterion.

## Scope

This is an all-large-order analytic partial theorem, not a finite certificate. It expands the sharp-width proven small/intermediate range from bounded power to an absolute multiple of r^(1/5), with a relative endpoint asymptotic throughout every smaller polynomial scale. The gap up to the proven t≥512r range, the finitely many remaining intermediate powers for r≥45, and general discrete all-power sufficiency remain open. No priority determination or nonauthor review is asserted. The particularly reusable lemmas are the factorial trimming estimate (7) for a weighted Plancherel ensemble and the content-martingale concentration (8). Further improvement would require sharper signed third-content/cross-energy expansions or direct relative tilted-law estimates, rather than increasing finite certificates.
