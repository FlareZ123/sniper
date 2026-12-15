# Exact finite deficiency-seven cap for dense four-row skew shapes

Agent 3, 2026-12-15. Complete author-level companion theorem; independent mathematical review and scoped external priority assessment remain pending. The original Ferroni–Morales–Panova Conjecture 6.9 remains internally verified disproved; this is not another original-question solution.

## Theorem

Let four rows have length m and consecutive overlaps (m−7,m,m−7), with m≥11. Let C be the least shift cap for the homogeneous normalized order polynomial (4m)! Omega(t,s), using nonnegative integer combinations of products of 4m factors t+h s, 0≤h≤C. Allowing nonnegative real weights gives the same answer:

    C(7,m) = m+1   if 54 ≤ m ≤ 801454964052,
             m     otherwise.

There are exactly 801454963999 exceptional row lengths, one contiguous interval. In particular there is no intervening reentrant positive interval and no subsequent exceptional length. The previous [finite classification](dense-finite-classification-agent126.md) left precisely this d=7 finite bridge open. The [eventual theorem](dense-exact-eventual-cap-agent126.md) establishes eventual cap m but gives neither this exact boundary nor the finite interval. A81's [m=54 example](dense-endpoint-coeff-phase-agent81.md) is the first exception.

This proof is an exact finite certificate plus an analytic infinite-tail argument. It does not enumerate 801 billion lengths or extrapolate from floating-point sign scans. All interval predicates are directed integer inequalities with scale 2^1024; failure to enclose a strict sign would fail the checker.

## 1. Exact reduction

Use the determinant and denominator L of A126's earlier manuscript. For m≥17, set D=27 and E=26. After factoring the common shift word and the height root t+m s, the cleared homogeneous residual H satisfies, at t=m and s=w−1,

    (4m)! Omega = [(4m)!/L] C(t,s) (t+m s) H(m,t,s),
    H(m,m,w−1) = sum_{i=0}^26 H_i(m) w^i,
    H_i(m) = m^(31+i) g_i(m).

Every g_i is an explicitly computed integer polynomial in 1/m. The exact symbolic determinant is imported from [NearRectangle126.py](../sims/NearRectangle126.py), blob e436af14ddc48ad0d9905c0d2b98d600eb856945. The new checker obtains K0=31 and E=26 by its exact symbolic degree calculation, not by an asymptotic approximation. It verifies all coefficients of H_i(17+x) nonnegative, with positive constant, for each 7≤i≤26. Thus H_i(m)>0 in that range.

The nonzero shifts of the common word, written as distances j=m−h, have multiplicities 2 for 1≤j≤7, 3 for 8≤j≤14, 4 for 15≤j≤m−3, 3 at m−2 and 2 at m−1. For a chosen multiset of these distances, put

    B(w)=product (j+(m−j)w) = B0 sum e_k (m w)^k,
    a_j=1/j−1/m,   e_k=elementary symmetric sum of chosen a_j,
    p_l=sum a_j^l (with multiplicities),   E(x)=product(1+a_j x),
    G_m(x)=sum g_i(m)x^i,    F_k=[x^k] G_m(x) E(x).

Then [w^k](H B)=B0 m^(31+k) F_k. The full multiset excludes only shift zero, and t+m s=m w. Therefore a negative F_k for the full multiset makes coefficient k+1 of the original endpoint polynomial negative; all other omitted factors at t=m are positive constants. Every word with shifts 0≤h≤m instead has nonnegative coefficients at that endpoint. This proves impossibility even over the real cone. Independently C≥m by the height root: at t=m,s=−1, all words of any cap below m are strictly positive. A126's earlier exact upper theorem gives C≤m+1 for all m≥11 (same normalization). The remaining task is therefore precisely membership at cap m.

## 2. Directed moments at very large indices

For integer endpoints M≤U, the full multiset of weights can be enlarged coordinatewise as m increases: every existing a_j increases, the final multiplicities increase to four when the endpoint moves, and new positive weights are added. Hence every p_l is increasing. A fixed prefix j≤J≤M−3 has the same monotonicity and a finite limiting vector at U=infinity, where a_j=1/j. The checker uses endpoint bounds on these moments. It evaluates a polynomial g_i(m) by independently enclosing each signed monomial at M and U (or 1/U=0), so no unverified monotonicity of g_i is assumed.

Direct summation suffices for J<1024. For larger J, write H_r(n)=sum_{1≤j<n} j^(−r). With full multiplicities (or the fixed prefix), the raw reciprocal sums are 4 H_r(J+1), minus the two copies of j≤7 and one copy of 8≤j≤14. The full multiset additionally subtracts one copy at m−2 and two at m−1. For finite m the binomial theorem transforms these to p_l=sum_{s=0}^l binom(l,s)(−1/m)^s h_(l−s). For the infinity endpoint of a fixed prefix no transformation is needed. The omitted binomial tail, if used, is bounded by h_0 binom(l,s)/m^s times 1/(1−l/m), since h_r≤h_0 and m>l.

Here are the exact harmonic enclosures used by the checker, avoiding any special-function approximation library. For r≥2, define T_r(n)=sum_{j≥n} j^(−r). Euler–Maclaurin with K terms gives

    T_r(n) = n^(1−r)/(r−1) + 1/(2 n^r)
           + sum_{k=1}^K [B_(2k)/(2k)!] (r)_(2k−1)/n^(r+2k−1) + R,

where (r)_j is the rising factorial and |R| is bounded by the absolute value of the last Bernoulli term. Indeed the integral remainder uses the periodic Bernoulli polynomial of order 2K; its absolute value is at most |B_(2K)| (from its cosine Fourier series), and integrating the absolute 2K-th derivative gives exactly the stated factor. For r=1, apply the same finite-interval summation and let the upper endpoint tend to infinity after subtracting the logarithm. This gives

    H_1(n) = log(n)+gamma−D(n),
    D(n)=1/(2n)+sum_{k=1}^K B_(2k)/(2k n^(2k)) + R_1,

with |R_1|≤|B_(2K)/(2K n^(2K))|. Anchor at B=1024: H_r(n)=H_r(B)+T_r(B)−T_r(n) for r≥2 and gamma=H_1(B)−log(B)+D(B). Bernoulli numbers are generated exactly by their rational recurrence, up to 2K=160. Every included term is rounded outward, and the last-term remainder is added outward, even if it is not small. No claimed numerical accuracy is needed for soundness.

Logarithms use n=2^e u with 1≤u<2, and the positive atanh series for z=(u−1)/(u+1)≤1/3, including the same series for log 2. After truncation the remaining log series is bounded by 3 times the first remaining power of z. All operations are integer floor/ceiling enclosures. Direct small summands below one scale unit may be replaced by [0,1] per summand.

## 3. Correlated exponential certificate

Independent interval multiplication of the signed summands of F_k loses almost all usable cancellation near the final sign change. Instead choose rational reference moments P_l within endpoint bounds, and rational reference coefficients G_i within the g_i bounds. Form the formal power series

    E^0(x)=exp(sum_{l≥1} (−1)^(l−1) P_l x^l/l),
    F^0(x)=G^0(x) E^0(x).

Only degrees through the requested coefficient are needed. Newton's identity computes E^0 exactly by directed interval recurrence at the rational reference moments. These need not themselves come from a positive multiset, so the reference recurrence does NOT clip negative coefficients. Let d_l and b_i bound |p_l−P_l| and |g_i−G_i| respectively, and define the coefficientwise nonnegative envelope V(x)=exp(sum d_l x^l/l). The exact series identity E=E^0 exp(Delta) and the coefficientwise bound |exp(Delta)|≤V (and |exp(Delta)−1|≤V−1) give

    |F−F^0| ≤ |F^0|(V−1) + (sum b_i x^i)|E^0|V.

Absolute values in this formula are coefficientwise. The positive recurrence k V_k=sum_{l≤k} d_l V_(k−l) uses upward rounding. The signed reference recurrence, absolute products, and final addition/subtraction all use outward bounds. This correlated bound remains valid for every m in the interval, not just its endpoints.

For the positive test only, choose P_1 equal to the lower bound for p_1(M), set d_1=0, and first bound the modified series in which p_1 is replaced by P_1. The actual series is that modified series times exp((p_1−P_1)x), which has nonnegative coefficients and constant one. If all modified coefficients through t are positive, the actual F_k is at least the modified coefficient for every k≤t. The checker requires the lower bound times M^(31+k)≥1, ensuring [w^k](H B)≥B0. In particular this retains the tiny but strict positive margin at the integer immediately after the final sign change.

## 4. Medium and high indices and the original integer reserve

At very high indices the absolute envelope can be wasteful. For k>t up through a certified cutoff K, use the monotonicity of e_(k−i)/e_k in each weight (Newton log-concavity, or differentiate the quotient after removing one weight). It also applies when positive weights are added by first adding a zero weight. For a lower bound g_i^-≥0 use the ratio at U, and for g_i^-<0 use the ratio at M; take the e-ratio bounds by signed Newton recurrence with directed endpoint moments. The checker drops only the known positive i>16 and certifies

    sum_{i≤min(k,16)} g_i^- e_(k−i)/e_k ≥ 1.

Thus [w^k](H B)≥B_k for these indices. The positive-certificate proof uses the correlated envelope for t=min(K,ceil(3 p_1^-(M)/2)+10) and this ratio test thereafter.

For k>K use the high-index argument of A126, reproduced here for clarity. Set p=7,h=16. With p_1≤Hmax, choose rational R≥1 such that g_i^-≥0 for p≤i≤h and

    sum_{p≤i≤h} g_i^- R^(i−p)
       + sum_{i<p,g_i^-<0} g_i^- R^(i−p) ≥ 1.

The checker uses R=r/4 for integer 4≤r≤80 and K=max(h,ceil(R Hmax)+h−2). The elementary symmetric identity k e_k≤p_1 e_(k−1) gives successive ratios ≥R when k>K. For k−p≤N (N chosen factors), compare the signed sum relative to e_(k−p). Every positive term with p≤i≤h has ratio ≥R^(i−p); every negative i<p has ratio ≤R^(i−p), with terms outside support zero. Terms i>h are positive and can be dropped. It follows that [w^k](H B)≥B_(k−p). For k>N+p all negative terms vanish; some positive integer H_i with i≥p multiplies a positive B_j (N≥K and E=26 here, and i=E works beyond N+p). Hence every coefficient is at least min(B0,B_N) by log-concavity of the B coefficients.

The inherited conductor applies without any extra scaling. The [A126 finite-classification manuscript](dense-finite-classification-agent126.md), Section 1, proves that this lower bound suffices at c=0 or 1 using L≤(m!)^4(2m)^D and the endpoint-product reserve

    min(B0,B_N)/m^N ≥ ((m−1)!/m^(m−1))^4.

Every omitted common word factor remains a permitted integer shift factor; the integral residual follows by monic division in t. With A=m, E0=26, D=27, the explicit sufficient factorial bound is

    (16/11)^(4m) ≥ 324 * 2^(D+E0) * m^(D+E0+2).

The code verifies this at m=250 and verifies monotonic extension by the exact consecutive-ratio test. The original signed-carry conductor from [the preceding five families](dense-near-rectangle-agent126.md) then yields nonnegative integer weights at original normalization (4m)!, not just nonnegative endpoint coefficients or a rational cone certificate. The small cases m≤53 use the existing exact determinant and conductor directly, before this coarse uniform reserve threshold.

## 5. Exhaustive certificate ledger

The standard-library checker [DenseDeficiencySeven3.py](../sims/DenseDeficiencySeven3.py) has a literal contiguous interval ledger. It verifies 43 small positive constructions m=11..53 by the exact earlier constructor, then 133 negative intervals from 54 through 801454964052 using the **full** common word, with an explicit negative coefficient index per interval. At the final interval the index is 112 of the divided endpoint polynomial (113 in the full endpoint polynomial). Next it verifies 37 positive intervals from 801454964053 through 9999999999999 using the full multiset. The last infinite interval starts at 10^13 and uses only the fixed prefix J=10^12, with U=infinity; omitted common shifts are already allowed factors. The program asserts consecutive boundaries, all signs, the high-index inequality and factorial reserve, and the final endpoints. In particular it verifies the two adjacent integers straddling the cutoff without relying on a real-root estimate.

The author-local development run passed all 43 small cases, the 133 negative interval checks, 37 positive interval checks and the infinite prefix. The final tracked checker removes exploratory floating-point code and replays literal interval certificates; the push-only CI run is to be matched to the exact tracked head. Dependencies: NearRectangle126.py blob e436af14ddc48ad0d9905c0d2b98d600eb856945; FiniteNearRectangle126.py blob 7cf53c64660011c23b5d823cee0054dddd8912b9. The inherited d=7 upper theorem is separate from the new finite bridge.

This closes the complete d=7 family at author level, making d=1..12 finite classifications complete. It does not claim to resolve the general repaired bound, coupled growing d,m, d≥13 finite bridges, or other overlap geometries. Request independent review of the directed Euler–Maclaurin bounds, correlated exponential envelope, exact coefficient-to-cone implication, and inherited integer conductor; no original-count change.
