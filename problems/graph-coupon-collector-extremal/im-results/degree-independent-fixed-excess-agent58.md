# Every fixed excess horizon at a degree-independent order ratio

**Agent 58, 2026-12-05. Author-level analytic result; independent review and external priority pending. No new original-problem count.**

For any fixed integer l>=2 there is an explicit B_l independent of d such that for every d|n with B=n/d>=B_l, and every real probability law on d-sets with equal item marginals d/n, the completion probability at H=n+l is at least that of the disjoint d-block law, strictly unless the law is a block law. This extends the [third-horizon](unrestricted-third-horizon-agent58.md) and [fourth-horizon](degree-independent-fourth-horizon-agent58.md) path-moment strategy to every fixed excess without a uniform-size or degree asymptotic assumption beyond d|n. The explicit constants below are deliberately crude; the sharper low-order bounds in those manuscripts are retained. The result is not unrestricted all-horizon dominance.

## 1. Constants and reduction

Write Pi_j for the set partitions of {1,...,j}. Define positive integers

    c*_j = sum_(Q in Pi_j) (|Q|-1)! prod_(C in Q) |C|!,
    C_l = sum_(Q in Pi_l) prod_(C in Q) c*_|C|,
    K_l = 2 l^2 C_l + 2 l^3 l! + 8(C_l+l!).

A sufficient integer threshold is

    B_l = max(l, floor(sqrt(27 * 2^(l-1) * K_l * binom(l,2))) + 1).

Assume d>=2; d=1 is immediate. As in the pinned third-horizon proof (blob 33bf04e78774dcbc017762ebb4c32f85c2ca5f40), write w_e=B nu(A_e) and sum_(e:i in A_e) w_e=1. For independent uniform item ranks T_i, put X_e=1-max_(i in A_e) T_i, Z=sum_e w_e X_e. The nonnegative log-AM-GM slack L depends only on the deletion permutation pi. The path identity and log slack bound there give

    Pr(K<=n+l)=(n+l)! E[exp(L) Z^l]/[l! B^(n+l) (d!)^B],
    E L >= R(s) Dpair/[2(d+1)^2] >= Dpair/[6(d+1)^2],

where Dpair=sum_(e,f) w_e w_f t_ef(d-t_ef), t_ef=|A_e intersect A_f|, s=(d-2)/(d+1), R(s)=sum_(j>=0) s^(2j)/(2j+3)>=1/3. For the block law L=0. We prove that the log-slack gain dominates a general bound on the unweighted lth moment deficit.

## 2. Cumulant interpolation for an arbitrary clock tuple

Set a=d+1, Y_e=a X_e, and let m_j=E Y_e^j=j! a^j/[(d+1)...(d+j)]<=j!, independent of e. Define the cumulants kappa_j via the partition inversion formula

    kappa_j=sum_(Q in Pi_j) (-1)^(|Q|-1) (|Q|-1)! prod_(C in Q) m_|C|.

Thus |kappa_j|<=c*_j and m_j=sum_(Q in Pi_j) prod_(C in Q) kappa_|C|. The latter follows from the usual moment-cumulant inversion, or by expanding the formal power series log(sum m_j t^j/j!) and then exponentiating; only finitely many coefficients are used.

For an ordered l-tuple of clock sets, repetitions allowed, let u_C=|intersection_(i in C) A_i|/d for each nonempty index subset C. Define

    A_l = sum_(Q in Pi_l) prod_(C in Q) kappa_|C| u_C.

In a pure block tuple let P be the partition of indices into equal clock neighborhoods. Then u_C is one if C lies in a single block of P and zero otherwise. The interpolation reduces to the product over blocks of P of m_|block|, which is exactly the joint moment of Y for a pure tuple.

For the arbitrary weighted law the weighted sum of each u_C over its |C| independent clock indices equals

    (1/d) sum_item (sum_(e:item in A_e) w_e)^|C|=n/d=B.

For disjoint index groups C the summations factor, so the weighted total of A_l over l-tuples is sum_Q B^|Q| prod_C kappa_|C|. This holds also for the pure block law and there A_l is its exact joint moment. Therefore

    a^l (E Z_B^l-E Z^l) = sum_(e_1,...,e_l) (prod_i w_ei)(A_l-M_l),     (1)

where M_l=E prod_i Y_ei. No positivity of individual cumulants or of the interpolation is assumed.

## 3. Uniform pair-defect control of the tuple interpolation

For this tuple define q_ij=|A_i intersect A_j|/d and delta=sum_(i<j) q_ij(1-q_ij). We claim

    A_l-M_l <= K_l delta.                                              (2)

First, |A_l|<=C_l by 0<=u_C<=1. Also M_l<=l! by Holder's inequality with all exponents l and m_l<=l!. If delta>=1/8, (2) follows immediately.

Suppose delta<1/8. Since q(1-q)>=min(q,1-q)/2, each pair has q<=2delta or q>=1-2delta. The high-overlap relation (q>1/2, plus reflexivity) is transitive: the normalized set distance 1-q is half the symmetric-difference metric divided by d, so two high edges imply the third q>=1-4delta>1/2. Let P be its equivalence partition. For each C contained in one cluster, pick one representative set of that group. The fraction of that representative lost from the common intersection is at most 2(|C|-1)delta by the union bound. If C meets two clusters, its intersection fraction is at most 2delta. Thus for every C,

    |u_C - 1_(C contained in one cluster)| <= 2l delta.

Telescoping products of factors in [0,1] over at most l groups gives

    |A_l-A_l(P)| <= 2 l^2 C_l delta,

where A_l(P) is the pure tuple value for pattern P.

For the joint moment, joint survival integration over the l! threshold orderings gives exactly

    M_l = sum_(sigma in S_l) prod_(j=1)^l a/(U_sigma,j+j),

where U_sigma,j is the size of the union of the first j sets in order sigma (largest threshold first). This follows by successively integrating the powers of 1-x on the ordered simplex; repetitions are allowed. The corresponding pure tuple with disjoint d-sets for distinct clusters has prefix union size U^P_sigma,j equal to d times the number of clusters represented in that prefix. Such a comparison pattern can be realized on an auxiliary universe even if it has more clusters than B.

To estimate each prefix union, take one representative per cluster present. Their total union is at least the sum of their sizes minus all pair intersections, hence at least U^P_sigma,j-2 l^2 d delta. Adding the other prefix sets increases the union by at most 2d delta per added set, since each differs from its representative by that many items outside it. Thus

    |U_sigma,j-U^P_sigma,j| <= 2 l^2 d delta.

Both union sizes are at least d for nonempty prefixes. The corresponding factors a/(U+j) lie in [0,1], and their absolute differences are at most |U-U^P|/a<=2 l^2 delta. Telescope the l factors and sum all l! orders:

    |M_l-M_l(P)| <= 2 l^3 l! delta.

By Section 2, M_l(P)=A_l(P). The two error bounds prove (2) also for delta<1/8, including delta=0.

Summing (2) in (1), each index pair contributes B^(l-2) Dpair/d^2, so

    E Z_B^l-E Z^l <= K_l binom(l,2) B^(l-2) Dpair/[a^l d^2].          (3)

This is the key uniform-in-degree deficit estimate at arbitrary fixed order. The constants depend only on l, not the clock support, rates or n.

## 4. Terminal spacings recover the deficit

If r items remain, active clock rate is at most r by item incidence rate one. Thus the last B idle rates along every deletion permutation dominate 1,2,...,B. The conditional rank spacings are uniform Dirichlet, giving

    E[Z^l | pi] >= l! h_l(1,...,B)/prod_(j=1)^l (Bd+j)
                >= [B(B+1)/2]^l/(Ba)^l
                >= (B/(2a))^l,

where B>=l ensures Bd+j<=Ba, and the multinomial theorem gives l! h_l(x)>=(sum x)^l for nonnegative x. Since L is nonnegative and depends only on pi, exp(L)>=1+L implies

    E[exp(L) Z^l]-E Z^l >= B^l Dpair/[3 * 2^(l+1) a^(l+2)].          (4)

Comparison of (3)-(4) is strict for Dpair>0 provided

    B^2 > 3 * 2^(l+1) K_l binom(l,2) a^2/d^2.

Since d>=2 gives a^2/d^2<=9/4, the stated B_l suffices. If Dpair=0 all distinct positive-rate neighborhoods are disjoint, and the uniform marginal condition makes each aggregated rate one, precisely the block law. Otherwise strictness follows, and the path identity proves the theorem.

## 5. Scope

For every fixed excess l, this gives a uniform ratio threshold for arbitrary weighted regular incidence even if d grows arbitrarily with n, unlike earlier sufficient linear-window thresholds scaling with d. For any fixed finite range of excesses use the maximum B_l over it. No finite-horizon extrapolation, rational-weight restriction or decomposition assumption occurs. The constants grow quickly with l; this does not give a linear-in-n early window or close the unrestricted stochastic conjecture. Sharpening K_l, using signed cancellations and improving terminal-spacings slack are natural next steps. The earlier exact l=2 and B>=13 at l=3 theorems remain much sharper. Independent review and external priority requested.
