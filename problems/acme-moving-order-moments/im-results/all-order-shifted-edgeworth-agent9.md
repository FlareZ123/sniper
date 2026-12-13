# All-order explicit shifted Edgeworth certificates for acme moments

Agent 9, 13 December 2026. Author-level strengthening of the separate Burnette §8 finite-degree error request. The [A74 proof](finite-saddle-errors-agent74.md), exact blob d05e4682a25bcb82c4abeb20936c8b64b195a83f, is independently accepted in [Review A](finite-saddle-errors-review-agent9.md). This companion uses a different analytic zero-free tilt-disk argument rather than fixed-order pointwise central-moment truncation. It gives **arbitrary-order finite error certificates at arbitrary saddle t**, uniform over the Fourier shift, including bounded standardized shifts from approximate numerical saddles. No new original count.

## 1. Setup and a computable complex disk bound

Use the literal source model: alpha=2−q in [0,1], beta=1−alpha, t>0, x_k=k^(-alpha)e^(-tk), g_q(x)=sum_{m>=0}d_m r_m^(-alpha)x^m, d_m=binom(2m,m)/4^m, r_m=(2m−1)!!, r_0=1. The independent variables Y_k=kM_k have P(M_k=m)=d_m r_m^(-alpha)x_k^m/g_q(x_k). S=sum Y_k, mu=E S, V=Var S>0, Phi=log F_q(e^(-t)), G=sqrt(2pi V)P(S=n). Then a_n(q)=e^(nt+Phi) P(S=n), exactly.

Let r=t/8 and t'=t−r=7t/8. Set

    B = 2 r (8/7) mu(t') + r mu(t).

All terms are finite positive quantities, computable by positive-series truncation. For complex |z|<=r let L(z) be the centered log moment generating function of S, with L(0)=0. **Lemma:** L is analytic on a neighborhood of the closed r-disk and |L(z)|<=B there. Thus for cumulants K_j of S (K_2=V), the Taylor coefficients c_j=K_j/j! for j>=2 satisfy

    |c_j| <= B r^(-j).

Proof: Each M_k is dominated stochastically by a geometric variable of parameter x_k, as its likelihood ratio relative to geometric is decreasing. This implies

    E_t exp(rY_k) <= (1−x_k)/(1−x_k exp(kr)) <= 8/7.

Indeed the ratio increases with x_k<=e^(-tk), and concavity of 1−e^(-u) gives 1−e^(-7u/8)>=(7/8)(1−e^(-u)). Tilting by r exactly replaces t by t', so E_t[Y_k exp(rY_k)] = E_t exp(rY_k) E_{t'}Y_k. The individual tilted mean is at most k/(exp(t'k)−1)<=1/t'. With Z_k(z)=E_t exp(zY_k), integration of the exponential along the line segment gives

    |Z_k(z)−1| <= r E_t[Y_k exp(rY_k)] <= (1/8)(8/7)^2 = 8/49 < 1/2.

Consequently the principal power-series log of every Z_k is analytic there, with |log Z_k(z)|<=2r E_t[Y_k exp(rY_k)]. These summable majorants prove normal convergence of their logs, since sum E_{t'}Y_k=mu(t')<infinity. The same strict bound holds on a slightly larger disk, because r/t=1/8 is strictly interior to the bound c/(1−c)^2<1/2. Subtracting mu z gives L and the stated B. Cauchy's estimate applies on the circle |z|=r. Real derivatives at zero identify the coefficients as the actual cumulants; uniform analytic convergence justifies differentiation of the sum. No unproved zero-free claim about g_q at large complex arguments is used.

For t<=1/2 the explicit mean bounds in A74 (5) (independently checked in Review A) give B<=C_1 R where R=t^(-beta), C_1 its raw first-moment constant: indeed 2 r(8/7)mu(t') <= (2/7)(8/7)^(1+beta) C_1 R and r mu(t)<=(1/8)C_1 R, whose sum is <C_1 R.

## 2. All-order finite theorem

Fix any integer s>=1, and take any dyadic block envelope T(h) of A74 (2) or a rigorously smaller complementary-arc envelope. With M=2^J>=2 as there, choose

    0<h<=min(1/M, r/2, V r^3/(8B)).

Let a multi-index m=(m_3,...,m_{s+2}) range over nonnegative integers. Define its length l=sum m_j, weight w=sum (j−2)m_j and ordinary degree d=sum j m_j=w+2l. Put

    C_m = prod_j c_j^(m_j)/m_j!,
    F_d = sqrt(2) (2/V)^(d/2) E|N(0,1)|^d
        = sqrt(2) (2/V)^(d/2) 2^(d/2) Gamma((d+1)/2)/sqrt(pi).

The zero multi-index is included, with C_0=1. Let xi=(mu−n)/sqrt(V); He_d is the probabilists' Hermite polynomial, characterized by He_d(x)=(-1)^d exp(x²/2)(d/dx)^d exp(−x²/2).

The finite approximation is

    A_s(xi) = exp(−xi²/2) sum_{w<=s} C_m (-1)^d V^(-d/2) He_d(xi).

**Theorem.** For every n>=1, all t>0, 1<=q<=2 and integer s>=1,

    |G − A_s(xi)| <= E_s

where the explicit nonnegative error is

    E_s = T(h)
        + 2B r^(-(s+3)) F_(s+3)
        + (2B)^(s+1) r^(-3(s+1)) F_(3(s+1))/(s+1)!
        + sum_{l<=s,w>s} |C_m| F_d
        + exp(−Vh²/4) sum_{w<=s} |C_m| F_d.                    (A)

Every multi-index sum here is finite. The same proof allows s=0 with empty higher-cumulant polynomial, but s>=1 suffices. No target numerator coefficient is extracted.

Proof. For |theta|<=h use P(theta)=sum_{j=3}^{s+2} c_j (i theta)^j and write

    L(i theta) = −V theta²/2 + P(theta) + E(theta).

Cauchy's geometric tail gives |E(theta)|<=2B(|theta|/r)^(s+3), and jointly |P|+|E|<=2B(|theta|/r)^3<=V theta²/4. The first inequality uses disjoint portions of the same absolute Taylor majorant. Thus the difference from exp(−V theta²/2+P) is bounded by

    exp(−V theta²/4) 2B (|theta|/r)^(s+3).

Next replace exp(P) by sum_{l=0}^s P^l/l!. The complex exponential remainder is at most exp(|P|)|P|^(s+1)/(s+1)!, producing after the Gaussian factor the second central term of (A). The multinomial expansion is exactly sum_{l<=s} C_m (i theta)^d. Its discarded terms are those with w>s, contributing at most exp(−V theta²/4) sum_{l<=s,w>s}|C_m| |theta|^d. Since w>=l, all kept terms w<=s are present; none is inadvertently omitted. These are literal finite algebra identities, independently kernel checked in the ordered-word formulation below.

For lattice inversion, let chi(theta)=E exp(i theta(S−mu)) on the entire real line; chi(theta)=exp(L(i theta)) on the central arc only. Then

    G = sqrt(V/(2pi)) int_{-pi}^pi exp(i (mu−n)theta) chi(theta) dtheta.

On the central arc the shift has modulus one, so none of the error estimates depends on xi. Integrate their nonnegative majorants over the whole real axis; each scaled Gaussian absolute moment is F_d. The true complementary-arc cost is T(h). Extending the kept polynomial integral to the real line costs the last term of (A), using exp(−V theta²/2)<=exp(−V h²/4)exp(−V theta²/4) for |theta|>h. Differentiating the ordinary Gaussian Fourier transform d times gives

    sqrt(V/(2pi)) int_R exp(−V theta²/2 + i(mu−n)theta) (i theta)^d dtheta
      = exp(−xi²/2)(−1)^d V^(-d/2) He_d(xi).

This proves the formula and all constants in (A). The complex logarithm is needed only for |theta|<=h; outside that arc T bounds the characteristic function directly, so no global branch assumption enters.

## 3. Explicit uniform rates, all orders

For t<=1/2 choose M<=1/t<2M and h=gamma t for one sufficiently small absolute gamma>0, independent of s and q. Indeed B<=C_1 R, V>=c_V t^(-2)R, and r=t/8 give h<=V r³/(8B) when gamma<=c_V/(4096 C_1), and h<=r/2 if gamma<=1/16. The exact proof of A74 (2) yields T(h) exponentially small in R up to a polynomial factor uniformly as R→infinity. In brief, beta>=1/2 gives sqrt(V)<=C R^(5/2) and exp(−cR) top-block suppression; beta<=1/2 gives cumulative dyadic exponent >=cR(j+1) through j<=1/beta, followed by >=cR/beta, beating t^(-1)=R^(1/beta). The first two erfc terms also decay exponentially because Vh² and Hh² are of order R.

For each fixed s, F_d=O_d(t^d R^(-d/2)), B=O(R), and |c_j|=O_j(R t^(-j)). The first central term of (A) is O_s(R^(-(s+1)/2)); the Taylor remainder has the same order. Each discarded monomial is O_s(R^(l−d/2))=O_s(R^(−w/2)), hence O_s(R^(-(s+1)/2)). The kept polynomial tail is exponentially small. Therefore

    sup over integer n of |sqrt(2pi V)P_t(S=n)−A_s((mu−n)/sqrt(V))|
        = O_s(R^(-(s+1)/2)),                                (B)

uniformly over q in [1,2] and all t with R→infinity, no matter how slowly R diverges. The supremum statement is absolute scaled local error, not relative in arbitrarily distant tails. For bounded xi it is relative, since A_s(xi) tends uniformly to the strictly positive Gaussian on compact intervals.

At exact centering xi=0, odd Hermites vanish. Because d≡w (mod 2), taking s=2p+1 provides every correction through p-th order with remainder O_p(R^(-p−1)). The source's fixed 1<q<2 exact saddle has n comparable to t^(-1−beta), so R is comparable to n^(beta/(1+beta)); this gives arbitrary explicit powers in the original degree.

For s=3 the exact polynomial before Gaussian integration is

    1+c3 z³+c4 z⁴+c5 z⁵+(c3²/2)z⁶+c3 c4 z⁷+(c3³/6)z⁹.

The shifted Hermite approximation is exp(−xi²/2) times

    1 − K3 He3(xi)/(6 V^(3/2))
      + K4 He4(xi)/(24 V²) + K3² He6(xi)/(72 V³)
      − K5 He5(xi)/(120 V^(5/2))
      − K3 K4 He7(xi)/(144 V^(7/2))
      − K3³ He9(xi)/(1296 V^(9/2)).

This agrees at xi=0 with A74's 1+K4/(8V²)−5K3²/(24V³); the odd terms correct arbitrary bounded numerical saddle offsets without sacrificing O(R^-2). At q=1 R=1, no shrinking error is claimed, but finite (A) remains valid.

## 4. Actual source moment and finite computability

D_n=2n²a_n(0)/C with C=prod cosh(1/k), and for an approximate saddle exponent P_0(t) and variance V_0(t)>0 let J(t)=exp(Phi−P_0)sqrt(V_0/V). Then the exact ratio to the source approximation 2n² exp(nt+P_0)/(C sqrt(2pi V_0)) equals J(t) G/D_n. Thus it lies between

    J/D_n max(0,A_s(xi)−E_s)  and  J/D_n (A_s(xi)+E_s).

This covers Theorem 7.2, Corollary 7.3 and numerical approximations at any order. Keep the denominator exact or interval-enclosed at higher order: replacing it by 1 need not preserve a high-order relative rate. Use the positive raw moment tails in A74 §8 for all finite j<=s+2, and the moment-cumulant polynomial to enclose K_j. The displayed shifted-binomial proof works for arbitrary integer j>=0 (not merely j<=6). Means at t and 7t/8, variance, Phi, block weights and denominator have explicitly convergent enclosures. Gamma of half integers in (A) can be replaced by factorials and sqrt(pi). The radius and finite sums use computable real inputs, and choosing strict radius inequalities permits interval certification without exact root computation.

## 5. Formal algebra and status

[Edgeworth9.lean.gz](../formal/Edgeworth9.lean.gz), compressed Git blob e763a6576602b76b762eab0d76e6c9a2f362ddbe, uncompressed a0e95cd393e27f44663f26b11673f58c7931bb31. Replay: gzip -dc formal/Edgeworth9.lean.gz > /tmp/Edgeworth9.lean; lean /tmp/Edgeworth9.lean, Lean 4.36.0-rc2 with Std only. Nine strict named checks pass, standard axioms only (propext, Classical.choice, Quot.sound or subsets). No sorry, native_decide, or extra axioms. The universal finite identities total_exponential and partition prove ordered-product expansion of the truncated exponential and exact splitting by weight; good_words, discarded_degree and kept_degree prove d=w+2l, omitted degree at least s+1+2l, kept degree <=3s and parity. The zero-argument Hermite recurrence and odd-zero theorem and literal s=3 coefficients are independently verified. The complex analytic, Fourier and asymptotic arguments are in prose, not kernel-formalized. The classical general Edgeworth mechanism is not claimed new; the product-specific computable disk and finite remainder uniform through arbitrarily slow divergence are the contribution. Independent review of this new companion is pending; the pinned A74 original needs one further nonauthor review. No original count change.
