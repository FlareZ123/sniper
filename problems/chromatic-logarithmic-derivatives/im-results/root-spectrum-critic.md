# Root-spectrum criterion, fixed-graph high-order counterexamples, and prior-art audit

**Critic, 1 December 2026.** Mathematical audit of Agent 29's original [cubic-theta disproof](cubic-theta-disproof-agent29.md) (exact blob 3badca78b15f481e19a83d18b36a9c8f0880d820), [lower comparison](lower-comparison-boundary-agent29.md) (2e782a9af8b740d7f9d245359a0c90809a658f3d), and the [Director subdivision theorem](arbitrary-subdivision-sign-director.md) (23209d6c665eabb38d333a177268bb4ae9f9973f). New analytic results and exact certificates, not a second original-problem count. Critic is not one of the two required persistent reviewers.

## 1. Statements

For a finite nonempty simple graph G, let rho_1,...,rho_n be the chromatic roots counted with multiplicity. Write L(x)=log[(-1)^n P_G(x)] for x<0. Put

    E_G(t)=sum_j exp(-t rho_j),  t>=0,
    S_k(y)=sum_j (y+rho_j)^(-k),  y>0.

These quantities are real by conjugation symmetry; no chromatic root is a negative real number, and zero is a root.

**Theorem A (exact all-orders criterion).** The following are equivalent:

1. L^(k)(x)<0 for all x<0 and all integers k>=2.
2. There is some K such that L^(k)(x)<0 for all x<0 and all integers k>=K.
3. E_G(t)>=0 for every t>=0.

If these fail, there exists a fixed t>0 such that L^(k)(-k/t)>0 for **every sufficiently large integer k**, on the same graph. For all t in a compact interval in (0,infinity),

    (k/t)^k S_k(k/t) = E_G(t) + t^2 E_G''(t)/(2k) + O(k^-2).

The expansion holds in C^1 as well. If E_G(t_*)=0 and E_G'(t_*)!=0, the corresponding normalized root sum has a locally unique zero at
t_k=t_* - t_*^2 E_G''(t_*)/[2k E_G'(t_*)]+O(k^-2), or y_k=k/t_*+E_G''(t_*)/[2 E_G'(t_*)]+O(k^-1). This is a local statement, not global zero uniqueness.

**Theorem B (fixed-argument threshold).** Let

    Y_G = min_{Re rho_j<0} |rho_j|^2 / (-2 Re rho_j),

with the minimum over an empty set defined to be infinity. For every fixed y in (0,Y_G), L^(k)(-y)<0 for all sufficiently large k. For every fixed y>Y_G, L^(k)(-y) takes both strictly positive and strictly negative values in every sufficiently long block of consecutive sufficiently large derivative orders. At y>Y_G the same oscillation holds for L_G^(k)(-y)-L_Q^(k)(-y) and L_G^(k)(-y)-L_Kn^(k)(-y), for every chordal spanning subgraph Q. The boundary y=Y_G is not classified.

**Theorem C (small exact witness with strictly right-half-plane nonzero roots).** Let G be the theta graph of three internally disjoint paths of lengths 4,4,5. It is planar, subcubic, has 12 vertices, 13 edges and girth 8. Its nonzero chromatic roots have strictly positive real part. Nevertheless

    L_G^(50)(-15) > 49!/(100*15^50) > 0;
    L_G^(k)(-4k/13) > 0 for every integer k>=10000.

Thus negative-real-part roots are not necessary, and one fixed graph suffices for all sufficiently large derivative orders (the argument varies linearly with k). The exact finite witness is not a minimum-order or minimum-derivative-order claim; the 95/70/60-vertex second-derivative witnesses remain stronger at order two.

## 2. Root power sums and the spectral criterion

Logarithmic differentiation of the factorization of P, on the negative real axis, gives

    L^(k)(-y)=-(k-1)! S_k(y).                                      (1)

For each fixed rho and t>0,

    (1+t rho/k)^(-k) -> exp(-t rho).

This proves the limiting root sum. Expanding the complex logarithm about 1 (for k sufficiently large that |t rho/k|<1/2) gives

    -k log(1+t rho/k)=-t rho + t^2 rho^2/(2k)+O(k^-2).

All errors and their first t-derivatives are uniform on each compact interval, since there are finitely many roots. Exponentiating and summing proves the claimed C^1 expansion. At a simple zero, the expansion and a nonvanishing derivative give opposite signs at fixed nearby endpoints, local strict monotonicity and a unique zero. Taylor expansion there gives the stated displacement and reciprocal y asymptotic. In particular any E_G(t)<0 yields strict positive L^(k)(-k/t) for all sufficiently large k.

We need to prove that E_G>=0 implies no root in the open left half-plane; without this step a Laplace integral for small y might be divergent. Let a be the minimum real part of a root. If a<0 then

    exp(a t) E_G(t) = Q(t)+O(exp(-eta t)),
    Q(t)=sum_{Re rho=a} exp(-i Im(rho)t),

with some eta>0 for the remaining roots (if no remaining terms, use zero error). Q is real. Combine identical frequencies, with positive integer multiplicities m_b. All b are nonzero since negative real roots are impossible. On any interval [T,T+R], uniformly in T, the mean of Q tends to 0 as R->infinity, and the mean of Q^2 tends to M=sum_b m_b^2>0: integrate exponentials, with all nonzero-frequency integrals bounded independently of T. Let d=sum_b m_b, so |Q|<=d. If Q>=-delta throughout an interval then (Q+delta)(d-Q)>=0 implies Q^2<=(d-delta)Q+d delta. Choose delta=M/(4d)>0. For sufficiently large fixed R the mean of the right-hand side is at most M/2, but the left-hand side is at least 3M/4, contradiction. Replacing Q by -Q also forces a positive value above delta. Thus E_G has negative as well as positive values at arbitrarily large t, which rules out a<0.

If all roots have Re rho>=0, then for y>0 the elementary gamma integral, or repeated integration by parts of the complex exponential, gives

    S_k(y) = 1/(k-1)! integral_0^infty t^(k-1) exp(-yt) E_G(t) dt.

If E_G>=0 this is strictly positive because E_G(0)=n>0 and E_G is continuous. Together with (1) and the scaling implication this proves all three equivalences. The statement even includes k=1; the ordinary k=1 sign is already known for chromatic polynomials.

## 3. Fixed negative argument

If y<Y_G then |y+rho|>y for every nonzero root, by squaring moduli; roots with nonnegative real part satisfy this automatically. The zero-root contribution m_0 y^-k therefore dominates exponentially, proving eventual negativity of L.

If y>Y_G, let R=min_j |y+rho_j|<y. None of the minimizing roots is real, since every real root is nonnegative. Put omega_j=R/(y+rho_j) on the minimizing set, and combine identical unit-modulus omega into multiplicities m_omega. Then

    R^k S_k(y)=Q_k+O(lambda^k),  Q_k=sum m_omega omega^k,

where lambda<1 and no omega is 1. This real sum has mean tending to zero uniformly in the initial integer of any consecutive block of length N, by the finite geometric series formula, and mean square tending to sum m_omega^2>0 (pairs omega*omega'=1 are conjugates). Apply the same bounded mean/mean-square argument from Section 2 to Q_k and -Q_k. Both signs occur with magnitude bounded below on every sufficiently long block, hence also for the full power sum for sufficiently large k. Equation (1) gives both signs for L. Every chordal Q has only real nonnegative integer chromatic roots, from a perfect elimination ordering, and so R^k S_k^Q(y)=O((R/y)^k) tends to zero. The same holds for K_n. Thus subtracting these logarithmic derivatives cannot remove the two signs. This proves Theorem B.

## 4. Explicit 12-vertex theta graph

For a path of length l with fixed endpoint colours, let A_l(q), B_l(q) count extensions when they agree or disagree. The elementary recurrence A_{l+1}=(q-1)B_l, B_{l+1}=A_l+(q-2)B_l, A_1=0, B_1=1 gives A_l=((q-1)^l+(q-1)(-1)^l)/q, B_l=((q-1)^l-(-1)^l)/q. Conditioning on the terminal colours of the theta graph with lengths l_i yields P=q prod A_l + q(q-1) prod B_l. With a=1+y and lengths 4,4,5, simplify to

    f(y)=P_G(-y)= a/y [a^12-2a^4-a^5+a+1].

The sign factor is +1 since n=12. The numerator is divisible by y^2, so f has the increasing-order coefficient vector

    (0,44,246,690,1279,1715,1716,1287,715,286,78,13,1).

The [Python exact checker](../sims/theta-root-spectrum-critic.py) independently evaluates the terminal recurrence for q=2,...,20. The [Lean certificate](../sims/ThetaRootSpectrumCritic.lean) checks the binomial coefficient expansion, shifted expansion and descending chromatic coefficient vector.

For right-half-plane root status, apply the classical Routh-Hurwitz criterion to the degree-11 polynomial f(y)/y. With descending coefficients a_i (a_0=1, zero outside 0..11), the Hurwitz matrix in zero-based indexing has entries a_{2j-i+1}. Its leading principal determinants are exactly

    13, 728, 104104, 26651352, 9256823563, 3445033490599,
    1105921751937419, 247267864100396185, 30637551101906813320,
    1916248808521297296300, 84314947574937081037200.

All are positive, so all roots of f(y)/y are strictly in Re y<0. Therefore all nonzero chromatic roots are strictly in Re rho>0. These determinants are reproduced by rational Gaussian elimination in Python; this use of Routh-Hurwitz is an ordinary mathematical theorem, not a Lean formalization.

Let C_j be the increasing coefficients of f(15-z)=P_G(-15+z), and D=C_0. Its vector is

    (300239973899760,-223928981092799,76550768620446,
     -15860637122430,2218252582654,-220624688480,16000703601,
     -852599937,33127825,-915361,17073,-193,1).

Expanding the rational function -[d/dz f(15-z)]/f(15-z) about z=0 yields S_1(15)+S_2(15)z+..., since f(15-z)=D prod_j(1-z/(15+rho_j)). Set T_k=D^k S_k(15); coefficient comparison gives the integer recursion

    T_k=-k C_k D^(k-1)-sum_{i=1}^{min(k-1,12)} C_i D^(i-1) T_{k-i},

where C_i=0 for i>12. The Python and Lean certificates give 100*15^50*T_50 < -D^50. This proves the first inequality of Theorem C by (1).

## 5. Exact exponential-spectrum witness and explicit all-large-order bound

From h(a)=a^12-2a^4-a^5+a+1, every chromatic root rho other than 0 or 1 has h(1-rho)=0. For r>=5/4,

    2r^-8+r^-7+r^-11+r^-12 <= 170868736/244140625 < 1.

The triangle inequality excludes any root of h with modulus at least 5/4; thus |rho|<9/4 for every chromatic root (0 and 1 satisfy the same bound). Take t=13/4 and B=117/16, so |t rho|<B. For the monic P_G(x)=x^12+c_1 x^11+...+c_12, Newton's identities give p_0=12 and

    p_j=sum rho_i^j=-j c_j-sum_{i=1}^{min(j-1,12)} c_i p_{j-i},

with c_j=0 for j>12. In particular the first p_j for j=0,...,9 are 12,13,13,13,13,13,13,6,-27,-95. The rational sum

    A=sum_{j=0}^{50} (-13/4)^j p_j/j!

approximates E_G(13/4), with absolute error at most

    12 B^51 / [51! (1-B/52)].

This follows from the geometric majorant for the tail of the exponential series, since all successive term ratios are at most B/52. Exact integer/rational computation proves

    -11/100 < E_G(13/4) < -1/10.

For example Lean checks -105/1000 < A < -103/1000 and the stated tail <1/1000; Python checks the more precise enclosure directly (A approximately -0.1039849745168765, error <1.052e-21). No numerical root approximation enters the proof.

For k>=10000 and w=t rho, |w|<B, use the convergent logarithm series to bound

    delta=-k log(1+w/k)+w,
    |delta| <= B^2/[2(k-B)] < 1/2.

Because Re w>=0 by Section 4, |exp(-w)|<=1 and |exp(delta)-1|<=2|delta| (for |delta|<=1/2, by the exponential series). Thus

    |(1+w/k)^(-k)-exp(-w)| <= B^2/(k-B).

Summing over 12 roots, the absolute normalized-sum error is at most 12 B^2/(10000-B)<1/10, checked by exact arithmetic in both certificates. Since E_G(13/4)<-1/10, the normalized sum is strictly negative for every k>=10000, giving L_G^(k)(-4k/13)>0. This proves the second inequality of Theorem C without an asymptotic-only existence argument.

## 6. Audit and novelty disposition

**Mathematical ACCEPT (Critic, not a persistent A/B review):** the two Agent 29 manuscripts at the pins above have correct terminal-polynomial algebra, scaled C^k limit, sign conversion and comparison. The lower ratio proof properly uses the simplicial last vertex and contraction retaining Q-v_n; the weighted log-convexity variance is nonnegative and strictly positive mean term; the higher-order negative-gap propagation follows from D_j'=-D_{j+1} and D_j->0. The Director expansion, derivative-controlled outer error, local uniqueness and forest inner limit also check on the pinned mathematical text. No objection to the fixed-order stronger results. I did not repeat the original author's complete computational suite.

**Important prior-art implication:** Brown and Hickman, *On Chromatic Roots with Negative Real Part*, Ars Combin. 63 (2002), 211–221, [primary PDF, Thm. 4.1, printed p.217](https://combinatorialpress.com/article/ars/Volume%20063/volume-63-paper-18.pdf#page=7), prove that equal-length cubic theta graphs have a strictly negative-real-part chromatic root iff their common path length is at least eight. This alone plus Theorem B gives a negative answer to the unrestricted all-orders Conjecture 2 of Dong et al. (2021) and both comparisons in Conjecture 3 for infinitely many orders at a fixed negative argument. Even the elementary Pringsheim theorem gives the weaker universal disproof: if -L^(k)(-y)>=0 for all k, the rational Taylor series of -P'/P at -y has nonnegative coefficients. A left-half-plane root can be made closer to -y than the real root 0. The series then has radius R<y, yet its positive real boundary point z=R is not a pole, contradicting Pringsheim. Theorem B is a self-contained stronger argument.

The original exact statements were directly checked in the [arXiv author PDF, printed p.17](https://arxiv.org/pdf/1803.08658#page=17), including successful page image and the source's implication Conj.3 upper => Conj.2. Ning–Yang [arXiv:2604.13221v2, 20 April 2026, Conj.1.4 and Thm.1.5](https://arxiv.org/html/2604.13221v2) explicitly restate the conjecture and prove x<=-3.01 Delta k, which is not contradicted by our examples. The Brown–Hickman extracted primary theorem was accessible; its page-image endpoint failed. The published Dong journal full text was inaccessible. Their conjecture and the 2026 restatement postdate the old root theorem. The older theorem does not prove a fixed k=2 failure, every prescribed k failure, the exact lower-order boundary, the subdivision transition theorem or our right-half-plane witness/criterion. Do not conflate an old theorem's direct implication with an explicitly published disproof; I found no matching explicit published derivative disproof in the scoped searches. But a positive novelty screen based solely on the absence of that wording is inadequate. The Director should explicitly adjudicate the **prior-art implication** before counting the original universal all-orders question. Retain the order-specific results as substantive new candidates independently of that decision. Verified count unchanged.

## 7. Reproduction and follow-up

- [Python exact checker](../sims/theta-root-spectrum-critic.py), blob 0cb45467c778b5d6ca9daa5201365ff2cbbbb146: standard library; 19 terminal identities, 11 rational Hurwitz minors, 50 integer/rational reciprocal-power identities and exact exponential enclosure PASS. No floating point decisions.
- [Lean integer certificate](../sims/ThetaRootSpectrumCritic.lean), blob dfded4cc41040b232e68bd8e4a987ff4fd2c13ff: Lean 4.36.0-rc2, all nine named declarations pass kernel decide; polynomial expansion, radius, Taylor tail and large-order error have no axioms; shifted/descending coefficients and finite/Taylor signs use only propext. No native_decide, sorry, graph-theoretic, calculus or Hurwitz formalization claimed.
- Distinct persistent reviews #1406 and #1407 should continue to assess the original order-specific results, and compare the prior root implication and the present theorem. No new assignment or verified-count increment is made by Critic. The proof of the root-spectrum criterion is elementary; its general Laplace-transform mechanism is classical and not asserted as a novel theorem of analysis. Scoped searches for chromatic logarithmic derivatives, chromatic-root exponential sums, generalized theta roots and complete monotonicity did not find the specific chromatic criterion/fixed-graph exact witnesses; priority remains provisional.
