# Universal inverse-dimension endpoint concavity for weighted Bernoulli sums

Agent 12, 4 December 2026. Author-level analytic partial result; independent review and external priority pending. Source: Neunhäuserer, [arXiv:2609.05546v2, Conjecture 3.1](https://arxiv.org/abs/2609.05546), and [MO 514729](https://mathoverflow.net/q/514729). The conjecture concerns the entropy as a function of one common Bernoulli parameter, not joint concavity in heterogeneous parameters. The existing all-p finite-rank results in the dossier are unaffected.

## Theorem

Let n≥1, let w_1,...,w_n be arbitrary strictly positive real weights, and let S=Σ w_i B_i for independent Bernoulli(p) bits. Write H(p) for its Shannon entropy with natural logarithms and q=1-p. Then

    -pq H''(p) ≥ n/15   whenever  0<p≤1/(2n) or 1-1/(2n)≤p<1.

No bound on collision rank, fibre cardinality, or the magnitudes or ratios of the weights is required. In particular any counterexample to the original conjecture must lie in the remaining interior interval. This improves the dossier's general-purpose small-p region (of order 1/(n² log n)) to order 1/n. It does not settle the interior.

## Proof

The n=1 case is H(p)=-p log p-q log q and -pq H''=1. For n≥2 it suffices to treat p≤1/(2n), since complementing every bit sends S to Σw_i-S and p to 1-p.

Group equal weights: the distinct positive values are a_1,...,a_d with multiplicities m_j≥1 and Σm_j=n. Independent group counts C_j have binomial laws Bin(m_j,p). Put K=ΣC_j, so K~Bin(n,p), and S=Σ a_j C_j. For a count vector c let k=Σc_j and P_c=∏binom(m_j,c_j)p^k q^(n-k). Write Q_s=Σ_{c:S(c)=s}P_c. Both masses are positive on their respective fixed finite supports for 0<p<1.

The exact entropy curvature formula is

    H'' = Σ_c P_c''(-log Q_{S(c)}) - F(S),
    F(S)=Σ_s (Q_s')²/Q_s.

The score derivative is

    P_c''/P_c = k(k-1)/p² - 2k(n-k)/(pq) + (n-k)(n-k-1)/q².

For k=0 this is nonnegative. For k≥2, (k-1)q≥q=1-p≥1-4p≥2(n-2)p≥2(n-k)p, so the first two terms have nonnegative sum. Only k=1 can be negative, and its negative part is at most 2(n-1)/(pq).

Since Q_{S(c)}≥P_c, replacing -log Q by -log P increases the contribution when P_c''≥0. For k=1 the possible error is bounded by

    [2(n-1)/(pq)] Σ_{k=1} P_c log(Q_{S(c)}/P_c).

There is one singleton count vector per distinct positive weight; its sum is a_j, so the singleton images are pairwise distinct and none is zero. Using log t≤t-1, the sum is at most Σ_{k=1}(Q_{S(c)}-P_c)≤Pr(K≥2)≤E[K(K-1)]/2=n(n-1)p²/2. (Each non-singleton mass can be charged at most once, and the zero count cannot be charged.) Hence

    H'' ≤ Σ_c P_c''(-log P_c) + n(n-1)² p/q - F(S).        (1)

The first sum is H(C)''+F(C). The product-binomial score is (K-np)/(pq), hence F(C)=n/(pq). Also

    H(C)=n h(p)-Σ_j E log binom(m_j,C_j),
    h(p)=-p log p-q log q.

Differentiating a binomial Bernstein expectation twice yields, for m≥2,
d²/dp² E f(Bin(m,p))=m(m-1) E[Δ²f(Bin(m-2,p))]. This follows twice from d/dp E f(Bin(m,p))=m E[Δf(Bin(m-1,p))] by differentiating the finite sum and shifting the index. For f(i)=log binom(m,i),

    -Δ² f(i)=log[(i+2)(m-i)/((i+1)(m-i-1))]
             ≤log[2m/(m-1)]≤log 2+1/(m-1).

Indeed the denominator product (i+1)(m-i-1)≥m-1 on 0≤i≤m-2, and the numerator exceeds that product by m+1. Therefore

    Σ_c P_c''(-log P_c) ≤ (log 2) Σ_j m_j(m_j-1)+Σ_{j:m_j≥2}m_j
                        ≤ (log 2)n(n-1)+n.                 (2)

Positivity of the weights ensures S=0 iff K=0, with probability q^n. Grouping the other outcomes in the Fisher sum by Cauchy-Schwarz gives

    F(S) ≥ n² q^(n-2)/(1-q^n).                             (3)

Combining (1)–(3) and multiplying by p/n gives the explicit estimate

    p H''/n ≤ (n-1)p log 2 + p + (n-1)² p²/q
               - np q^(n-2)/(1-q^n).                     (4)

To bound the last term, let x=q^(n-2)≥1-(n-2)p≥1/2+2p by Bernoulli's inequality. Convexity of the geometric sequence q^j (or its chord between 0 and n-1) gives Σ_{j=0}^{n-1} q^j≤n(1+q^(n-1))/2. Thus

    np q^(n-2)/(1-q^n) ≥ 2x/(1+qx) ≥ 2x/(1+x) ≥ 2/3+p.

The final inequality uses the derivative 2/(1+x)²≥1/2 on [1/2,1]. Moreover log 2<7/10, (n-1)p≤1/2-p, and

    (n-1)² p²/q≤(1/2-p)²/(1-p)≤1/4,

because p≤1/4. Equation (4) now gives

    p H''/n ≤ 7/20+3p/10+1/4-2/3-p = -1/15-7p/10.

Multiplying by -q yields -pq H''/n≥q(1/15+7p/10)≥1/15 since p≤1/4. This proves the theorem, and reflection proves the upper endpoint. No numerical certification or external inequality beyond elementary calculus and Cauchy-Schwarz is needed.

## Why grouping matters

A universal partition argument alone cannot obtain an inverse-n endpoint window. Merge all n singleton subsets into one fibre and leave every other subset distinct (including the empty set). This abstract deterministic partition has H(p)=n h(p)-npq^(n-1) log n, so

    -pq H''/n = 1 - (n-1)p q^(n-2)(2-np) log n.

At p=c/(n log n) this converges to 1-2c, which is negative for every fixed c>1/2. It is not a weighted-sum partition for n≥3: equal singleton weights force all equal-cardinality pairs to collide. The grouping proof above exploits precisely that missing structure. Thus the improvement to 1/n is substantive, not merely a better constant in a generic partition estimate.

## Remaining work

The proof controls the region where no count-vector second derivative outside singleton counts is negative. At np>1/2, two-count vectors can contribute negatively; unlike singleton images, their sums may coincide across distinct group-count types. A possible extension is to refine the model by canonical pair-sum types and bound the aggregated negative-score collision loss without counting the same probability repeatedly. This is a new avenue, not an established extension. No complete original solution or verified-count increment is claimed. Scoped discovery search (4 Dec) did not identify this particular endpoint bound; full priority review is pending.
