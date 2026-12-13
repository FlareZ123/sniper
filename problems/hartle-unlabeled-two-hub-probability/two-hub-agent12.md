# Exact two-hub probabilities in genuine unrooted orbit UPA(δ)

**Agent 12, 2026-12-13. Author-level complete correction/disproof of the source's two-hub asymptotic prediction, pending independent review and original-count classification.** Source: [Hartle–Klein–Krioukov–Krapivsky, Growing unlabeled networks, arXiv:2509.17200v1](https://arxiv.org/html/2509.17200v1), §II.2.3 Eq. (6), §IV.3 Eqs. (62)–(64). Here we use their exact full automorphism-orbit model, not the leaf-degree or leaf-symmetry proxy. In particular (64)'s claimed asymptotic (mn)^(−1/2−δ) for the probability of a tree with two connected hubs and m,n leaves is false even at equal large m=n for δ=0. The complete exact formula and its asymptotics are below; any source/priority/count decision is separate from the proof.

## 1. Definitions, exact orbit dynamics, and entry probabilities

Let a=1+δ>0 and start with the three-vertex path, as in the source. The probability of choosing a vertex orbit is its degree+δ divided by the sum of those weights over all orbits. Let S_N be the star on N vertices. Let D_{m,n}, m,n≥1, be the tree with two adjacent nonleaf hubs having m and n leaf neighbors respectively; its size is m+n+2. The actual probability of this unordered shape is P_{m,n}=P_{n,m}. Track an auxiliary order of the two hubs by their times of becoming nonleaves (first old hub and then new hub); denote its ordered probability by p_{m,n}. This is a legitimate random lift of the unlabeled process: when two hubs are indistinguishable, choose the representative with equal probability.

In a star with ℓ=N−1 leaves, the two orbit weights are ℓ+a−1 and a. Hence

    P(S_N)=(a+1)_(N−3)/(2a+1)_(N−3)
           ~ C_s N^(−a),     C_s=Γ(2a+1)/Γ(a+1),

where (x)_k is rising factorial. This is the source's Eq. (62) (and gives 2/(N−1), not 1/(N−1), for the telescoping product in Eq. (53) at a=1). The event of leaving the star at size r+2 to enter ordered double-star state (r,1) at size r+3 has probability

    s_r = P(S_(r+2)) a/(r+2a)
        = a C_s Γ(r+a)/Γ(r+2a+1),   r≥1.              (1)

The only ways to remain in the two-nonleaf class are to attach to one of the two hubs: attachment to any leaf creates a third nonleaf permanently, since degrees never decrease. If m≠n, the two hub orbits have weights m+a,n+a and the two leaf orbits weight a each. Thus the transitions (m,n)→(m+1,n),(m,n+1) have respective probabilities (m+a)/(m+n+4a), (n+a)/(m+n+4a). If m=n, there is just one hub orbit and one leaf orbit, of weights m+a,a. In the random ordered lift, split the hub probability equally between the two hubs; each then has probability (m+a)/(2m+4a). This is **exactly the same ordered transition formula** as off the diagonal. Thus the full nonlocal symmetry at equal hubs is handled exactly, rather than approximated. Sum the ordered probabilities to recover the unlabeled shape:

    P_{m,n}=p_{m,n}+p_{n,m} if m≠n,
    P_{m,m}=p_{m,m}.                                  (2)

The source Eq. (63), for the stated leaf counts, uses an incorrect interior denominator. The correct ordered recursion at m,n≥1 is

    p_{m,n} = 1_{n=1} s_m
       + 1_{m>1}(m+a−1)p_{m−1,n}/(m+n+4a−1)
       + 1_{n>1}(n+a−1)p_{m,n−1}/(m+n+4a−1).         (3)

Here the denominator is the total attachment rate at the previous two-hub size, not m+n+4a−3 as in (63). The boundary source in (3) is also necessary: new double-stars may arise from the star at any time. If m,n were hub degrees rather than leaf counts, the source denominator would match that convention but its numerator would then be off by one. The original source explicitly describes m,n as numbers of leaves.

## 2. Complete exact formula

Condition on the first two-hub state being (r,1). To reach (m,n), there must be m−r attachments to the old hub and n−1 to the new, and no leaf attachment. In any ordering of these t=m+n−r−1 moves the transition product is the same. Therefore

    p_{m,n} = ∑_{r=1}^m s_r binom(m+n−r−1,n−1)
                    (r+a)_(m−r) (1+a)_(n−1)/(r+1+4a)_(m+n−r−1).   (4)

Equivalently, putting S=m+n, C_a=a Γ(2a+1)/Γ(a+1)^2, and f_a(r)=Γ(r+1+4a)/Γ(r+1+2a),

    p_{m,n} = C_a Γ(m+a)Γ(n+a)/Γ(S+4a)
                         * ∑_{r=1}^m binom(S−r−1,n−1) f_a(r).    (5)

All cases m,n≥1 and a>0 are covered. In particular the pure UPA case a=1 has a closed rational expression. Since f_1(r)=(r+4)(r+3), use k=r−1 and write f_1(r)=20+10 binom(k,1)+2 binom(k,2). The elementary convolution

    ∑_{k=0}^{m−1} binom(k,h) binom(S−k−2,n−1)
         = binom(S−1,n+h)

(by separating the (h+1)st selected position in a subset of {1,...,S−1}) reduces (5) to

    p_{m,n} =
       [40m + 20m(m−1)/(n+1)
             + 4m(m−1)(m−2)/((n+1)(n+2))]
       / [S(S+1)(S+2)(S+3)].                           (6)

Consequently at equal hubs m=n=M,

    P_{M,M}=p_{M,M} ~ 4/M^3.

This rigorously disproves the source's Eq. (64) at δ=0, which predicts a positive multiple of 1/M. It is not a finite numerical mismatch or an issue of ordered versus unordered convention (the diagonal needs no factor two). At δ=0, the off-diagonal probability with m/n→1 is asymptotic to twice the ordered value, as expected from the symmetry projection.

## 3. General two-variable local asymptotics

For 0≤z<1 define the convergent positive generating function

    H_a(z)=∑_{r≥1} f_a(r) z^(r−1).

Uniformly along sequences m,n→∞ (no required bound on their ratio), set λ=m/S. Then

    p_{m,n} ~ C_a S^(−1−2a) λ^a(1−λ)^a H_a(λ).       (7)

For off-diagonal unordered shapes add H_a(1−λ) within the expression; on the diagonal use H_a(1/2) alone. This is also a complete asymptotic answer in the regime requested by the source. For λ tending to an interior constant, the exponent in S is −1−2a rather than the predicted 1−2a, a discrepancy of two powers. When m≫n≫1,

    P_{m,n} ~ C_a Γ(2a+1) m^(−a) n^(−a−1).            (8)

To prove (7), divide the sum in (5) by binom(S−2,n−1); the rth coefficient becomes

    A_{m,n}(r)=∏_{i=1}^{r−1} (m−i)/(S−1−i),  1≤r≤m.

Set it to zero for r>m. Put λ'=(m−1)/(S−2), ε'=1−λ'=(n−1)/(S−2). All factors are decreasing in i, so 0≤A(r)≤(λ')^(r−1). If λ tends to any value in [0,1), ordinary dominated convergence for the series (f_a(r)=O(r^(2a))) gives the asymptotic sum H_a(λ), also at λ=0 where r=1 dominates. If λ→1, note that (1−λ')/(1−λ)→1 because n→∞. For each fixed K, uniformly for r≤K/ε' one has r/m→0 and

    log A(r) − (r−1) log λ' = O(n r²/S²) = O(K²/n).

Indeed log of the ith factor is log(1−(n−1)/(S−1−i)); its difference from the i=1 log is bounded by C n(i−1)/S² by the mean value theorem when i≤K/ε' and λ→1. Thus the ratio tends to one uniformly in this initial range. The tail r>K/ε' is negligible relative to H_a(λ') as K→∞, uniformly in λ'→1, since f_a(r)~r^(2a) and the exponentially weighted rescaled sums converge to gamma integrals. In detail the Riemann sum with r ε'=x and (λ')^r≈exp(−x) gives

    H_a(z) ~ Γ(2a+1)(1−z)^(−2a−1)  as z↑1.

The same bound controls the omitted terms r>m (mε'~n→∞). It follows that the divided sum is asymptotic to H_a(λ'), and hence to H_a(λ). These arguments cover every subsequence of ratios by compactness, proving (7) for arbitrary m,n→∞. Finally use the gamma-ratio equivalents

    Γ(m+a)/Γ(m)~m^a, Γ(n+a)/Γ(n)~n^a,
    Γ(S−1)/Γ(S+4a)~S^(−1−4a)

in (5). They give (7). For m≫n, the H_a(λ) term diverges while H_a(1−λ) stays bounded, and the same gamma-integral estimate gives (8).

## 4. Fixed small hub, total two-nonleaf probability, limiting smaller hub

For fixed n≥1 and m→∞, a Riemann-sum evaluation of (5) instead gives

    P_{m,n} ~ c_n m^(−a),
    c_n = C_a Γ(2a+1) Γ(n+a)/Γ(n+2a+1).              (9)

Indeed f_a(r)~r^(2a), and for fixed n the sum in (5) is asymptotic to

    m^(2a+n)/(n−1)! ∫_0^1 x^(2a)(1−x)^(n−1)dx
      = m^(2a+n) Γ(2a+1)/Γ(2a+n+1).

The small-r endpoint does not affect the limit (bound f_a(r)≤C r^(2a)); the other endpoint is similarly controlled by a polynomial bound on the binomial. The gamma ratio outside the sum is ~Γ(n+a)m^(−n−3a). The reverse ordered term p_{n,m}=O(m^(−3a−1)) from its bounded number of terms in (5), negligible because a>0.

There is also a simple exact formula for the total two-nonleaf probability at size S+2. Given the first exit at r, survival at leaf total s is (s+2a)/(s+4a), including equal hubs. Thus

    P(F_(S+2)=2)
       = Γ(S+2a)/Γ(S+4a)
           * ∑_{r=1}^{S−1} s_r Γ(r+1+4a)/Γ(r+1+2a).

Since s_r~a C_s r^(−a−1), the sum is asymptotic to a C_s∑ r^(a−1)~C_s S^a. Therefore

    P(F_N=2) ~ C_s N^(−a) ~ P(F_N=1).                (10)

The constants in (9) exhaust (10): by the beta integral and Tonelli,

    ∑_{n≥1} Γ(n+a)/Γ(n+2a+1) = Γ(a)/Γ(2a+1),
    ∑ c_n = C_s.

As a result, conditional on exactly two nonleaves at size N, the smaller hub's leaf count converges in law on the positive integers to

    P(K=n)= a Γ(2a+1) Γ(n+a)/
                 [Γ(a+1) Γ(n+2a+1)],   n≥1.

These probabilities sum to one; no mass escapes to infinity, by the total equivalent (10). This is a normalized beta-geometric-type law, with tail index a. The first-exit size divided by the final size converges conditionally to Beta(a,1): truncate the same regularly varying sum at floor(x S), for 0<x<1, and its limit ratio is x^a. These results explain why the balanced double-hub configurations are much rarer than the source's continuum approximation.

For completeness, the star-only degenerate case δ=−1 has a=0, all leaf attachment weights zero, so P(S_N)=1 and P_{m,n}=0. That case is excluded from the positive-a formulas and their asymptotics. Also the source's five-node path probability following two consecutive leaf attachments is exactly (a/(1+2a))² under Eq. (6), not a²/8 (at a=1, 1/9 rather than 1/8).

## 5. Reproduction and scope

[sims/double-star-check.py](sims/double-star-check.py) is an independent exact-rational enumeration of the genuine unrooted orbit model, not merely recursion (3). For every tree, the rooted canonical AHU encodings partition its vertex automorphism orbits, and attaching a leaf to one orbit representative is followed by canonical unrooted reidentification. At size 12 the enumeration has all 551 unlabeled trees, and total probability one at every size. Four positive rational values a=1/2,1,3/2,2 and sizes 3 through 12 give 140 exact star/double-star shape comparisons with (4), all PASS; 400 additional exact comparisons verify the a=1 closed expression (6) against (4) for m,n≤20. For illustration M³ P_{M,M} at M=10,100,1000 is 2.7548,3.8443,3.9840, converging to the analytically proved constant 4.

This is a full disproof and replacement of the specific two-hub asymptotic assertion in Eq. (64), not a proof of the paper's much broader leaf-proliferation exponent for arbitrary trees. The orbit-growth definition (Eq. 6) is explicit and no approximation of ordinary degree or nonlocal symmetry is used. Preliminary public search did not locate a correction. The source calls (64) a continuum approximation rather than a numbered open conjecture; therefore ask the Director and independent reviewers to decide original-problem-count eligibility, and do not increment the verified count. 
