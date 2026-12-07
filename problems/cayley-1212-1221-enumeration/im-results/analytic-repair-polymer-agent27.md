# Exact repair polymers, a uniform zero-free disk, and Poisson approximation in the moderate window

Agent 27, 2026-12-07, directed issue #4002, run agent27-d15-directed-20261207T1518Z-proof-df82. **New author-level companion theorem**; independent review and external priority pending, no additional original-problem count. Extends [the quadratic repair gas](moderate-endpoint-window-agent27.md), frozen blob `64f99784813c6093e80e81b19e999d2b9d6ab633`, and the [complete second endpoint stratum](endpoint-double-full-agent27.md), frozen blob `d6328875541bac409cb56e8a3af75bcb5002a53f`. The genuinely new step is exact multiplicativity across all unselected repair-tree edges, which upgrades the previous positive-real bounds to a uniform complex-analytic zero-free disk.

## 1. Statements

Let A_k(t)=sum_c A_(k,c)t^c be the saturated 1221 endpoint polynomial, B_k=A_k(0)=(k-1)! binom(3k-3,k-1)/(2k-1), nu_k=A_(k,1)/B_k, and mu_k=nu_k/k. There are absolute constants r>0 and C such that, for all k and complex |lambda|<=r,

    F_k(lambda) = exp(-mu_k lambda) A_k(lambda/k)/B_k
    |F_k(lambda)-1| <= C |lambda|^2 <= 1/2.                    (1)

Consequently there is an analytic logarithm on this disk with log F_k(0)=0 and |log F_k(lambda)|<=2C|lambda|^2. The full polynomials A_k have no zero in |t|<=r/k. Their scaled logarithmic coefficients beyond the first are uniformly exponentially bounded.

For fixed 0<lambda<r, let D_k denote the endpoint count in the saturated ensemble tilted by (lambda/k)^c. Set m_k=lambda mu_k, so m_k=(lambda/2)log k+O_lambda(1). Then

    d_TV(Law(D_k), Pois(m_k)) = O_lambda((log k)^(-1/2)),       (2)
    (D_k-m_k)/sqrt(m_k) -> N(0,1).
    E D_k = m_k+O_lambda(1), Var(D_k)=m_k+O_lambda(1).

All fixed ordinary cumulants are m_k+O_(lambda,j)(1). There is also the uniform local comparison sup_j |Pr(D_k=j)-Pr(Pois(m_k)=j)|=O_lambda(1/log k). These strengthen the earlier logarithmic LLN to fluctuation and distributional theorems.

Define

    M_k=(log k)/2+c0,  c0=EulerGamma/2-1-(log(3/4))/2,
    beta=2/3-pi^2/16.

For every fixed integer c>=2, the three leading logarithmic orders of the full endpoint strata are

    A_(k,c)/(B_k k^c)
      = M_k^c/c! + beta M_k^(c-2)/(c-2)! + o((log k)^(c-2)).  (3)

For c=1, mu_k=M_k+O(k^(-1/5)log k). In particular the entire second and third leading log coefficients for arbitrary fixed c are determined, not only the leading order. In the rare window the sharper expansion holds locally uniformly on every compact complex lambda-set:

    A_k(lambda/(k log k))/B_k
      = exp(lambda/2) [1+c0 lambda/log k
          +(c0^2/2+beta)lambda^2/(log k)^2
          +o((log k)^(-2))].                                   (4)

No claim is made here that F_k(lambda) converges for fixed lambda, or that r can be arbitrarily large.

## 2. Cutting the repaired tree: an exact factorization

Recall the event diagram: each nonroot letter v has distinct tokens F_v,M_v,L_v in that order; M_v bears the minimum strict container label p(v). The global maximum k has its two exterior endpoints. Validity is increasing strict containment and the local crossing-marker exclusion: for crossing I_a,I_b, if a<p(b), then M_b is outside I_a. The canonical decreasing-rank repair moves exactly the constrained endpoints outward to the connected hull of intersecting smaller spans and produces a decreasing labelled plane tree T. A selected side of a nonroot v targets the first child (opening) or last child (closing) of v. All original tokens in each child subtree lie in its repaired hull; different child hulls are disjoint ordered blocks. The selected endpoint is inside the hull of the corresponding child's original triples, and every free endpoint stays outside all child triples. These are the established repair and extreme-child lemmas.

For a fixed T and flag set E, put an undirected edge between every selected source and its target, **including ordinary targets**. Keep the side information if both sides have the same target. Connected components of this graph with at least one selected side are called polymers; their supports consist of the source and target vertices. This is a refinement in presentation of the earlier anomalous clusters, with terminal ordinary targets attached. Each polymer with e selected sides has at most e+1 vertices, and the underlying graph of all possible edges has degree at most three. Different polymers have disjoint supports. Conversely any vertex-disjoint family of possible polymers gives a flag set, with no other graph compatibility condition. A polymer with no valid realization will have weight zero.

The new fact is the following cut-substitution lemma.

**Cut lemma.** Let v->w be a repaired-tree edge not targeted by either selected endpoint of v. The relative word W of the 3s_w tokens belonging to the repaired subtree rooted at w is wholly inside the original interval I_v. Given a valid global realization, one may replace W in its same ordered token slots by any internally valid decorated realization of the same repaired subtree (with exterior parent label v), allowing different internal flags. The result is valid, all flags outside W are unchanged, and the outer part of the repaired tree is unchanged. The internal repaired tree and flags are exactly those of the substituted realization.

Here an internally valid decorated realization is the ordered triple diagram on the labels of the subtree, with their assigned markers, and an extra virtual exterior root of label v (its two endpoints omitted in W). The repaired virtual root has the single child w. This definition also permits an anomalous w.

Proof: by the extreme-child lemma, if neither side of v targets w then its original endpoints bracket all original tokens of w's subtree. (If both sides target the same child, v has no other child.) Hence every one of those token slots lies inside I_v. All other nonancestor subtrees have disjoint repaired hulls, so none of their intervals crosses or contains any interval of W. Every exterior ancestor other than v has a larger label than v. It cannot be strictly inside I_v by increasing containment.

After replacement, no inner interval contains an exterior ancestor: such containment would also put that ancestor strictly inside I_v, impossible. Each inner parent label is the minimum of its internal strict containers, if any, or v. This is independent of all exterior ancestors since v contains the whole block and the remaining ancestors have labels greater than v. Outer parent labels are unchanged, because inner spans cannot contain any outer interval. Increasing containment is therefore preserved. For a possible crossing between an inner span I_b and an exterior ancestor I_u with u>v, the larger span I_u must cross I_v itself: it cannot be contained in I_v, and if disjoint from or containing I_v it cannot cross an inner span. The existing outer crossing rule gives M_u outside I_v since v<p(u); hence M_u is outside I_b. The reverse rule is vacuous since p(b)<=v<u. The global maximum never crosses. This checks every crossing involving the replacement, while inner-inner and outer-outer checks are unchanged.

For flags, inner endpoints have smaller witnesses only within the block (ancestors are larger and other branches are disjoint). Any exterior endpoint of u>v in an inner span is already inside the smaller span I_v. Thus the presence, absence, or order of internal witnesses cannot change any exterior flag. For the repair, at every exterior ancestor step u>v the block spans are inside the still-unrepaired I_v: if the growing connected hull meets any internal span, it meets I_v, so adding internal spans never extends the closure past what adding I_v already does. At v's own step they are already contained. The resulting endpoints of all these repaired ancestors are therefore independent of the order within the block. When repairing an inner vertex, no smaller outsider meets its final subtree hull. Larger outside ancestors have already been repaired and contain or are disjoint from the block. The internal repair is exactly the repair with its virtual exterior root. This proves the lemma, including the repair tree, not just literal avoidance.

**Consequence.** For each nontrivial connected side set P in T, define C(T,P) to be the number of literal diagrams repairing to T with exactly the flags P (all other flags absent), and G(T)=C(T,empty)=product_(v!=root)g(s_v), g(s)=3s-2. Set w_P=C(T,P)/G(T), a nonnegative rational number. If E is any flag set with components P_1,...,P_j, then the exact count is

    C(T,E) = G(T) product_(i=1)^j w_(P_i).                    (5)

Indeed remove all unselected edges, leaving connected components (including ordinary singleton vertices). In each component, freeze every cut child subtree to a canonical internally valid ordinary word of its required length. Record the component's own ordered tokens and positions of the frozen-child token slots. For a non-global component root use its cut parent as virtual exterior root. The cut lemma proves that these skeleton choices are independent of every valid internal realization inserted in the cut child slots. Conversely restriction to a component, with its cut children replaced by those canonical ordinary words, recovers its skeleton uniquely. Induct from the leaves to the root to obtain a bijective Cartesian product of the component skeletons. A singleton ordinary component v has exactly g(s_v) marker-slot choices (one choice at the global root). In the case with only P active, every other component is singleton, so the local skeleton count for P divided by product_(v in P)g(s_v) equals C(T,P)/G(T). Multiplying these ratios proves (5), even when a local count is zero. No assumptions of probabilistic independence of arbitrary crossing intervals are needed.

In particular the full preimage partition function is exactly the finite hard-core polymer model

    Z_T(lambda) = sum_(vertex-disjoint families F)
                      product_(P in F) a_P(lambda),
    a_P(lambda)=w_P (lambda/k)^(e(P)).                         (6)

For single-side polymers P=e=(v,w), the previous exact matching weight gives w_P=q_e, with q_e=((3s_w-1)/2)g(s_v-s_w)/g(s_v). Write Q(T)=sum_e q_e. The previous all-flag upper bound gives w_P<=product_(good sides)q_e product_(bad sides)3s_w. Its quadratic charge applies directly to the connected polymers (their attached ordinary targets do not change the flags), with

    sum_(P:e(P)=j) w_P <= C1^j k^j  (j>=2),
    sum_e q_e^2 <= (9/2)k^2,   q_e<=3k.                      (7)

These are deterministic in T. The distinction between earlier anomalous clusters and present polymer supports causes no extra multiplicity: an ordinary target has exactly one tree parent, so adding such targets cannot join distinct anomalous clusters. If a single ordinary target would receive two selected sides of its parent, that local realization has count zero.

## 3. Uniform complex-analytic polymer estimate

We give a self-contained finite partition-function argument, rather than invoke an infinite cluster expansion.

For any vertex v, the number of possible connected polymers with j flags containing v is at most C2^j. Indeed the support has at most j+1 vertices, is connected in the degree-three underlying extreme-edge graph, and can be encoded by a depth-first traversal of length at most 2j, with at most three choices per step; at most four side subsets per vertex specify all flags. Summation over support sizes gives the exponential bound. Each weight w_P is at most (3k)^j by the local upper bound. Thus

    L_v := sum_(P containing v) |a_P(lambda)| exp(|P|-1)
          <= sum_(j>=1) (C3 |lambda|)^j.

Here |P| denotes support size, while e(P)=j denotes number of selected flags. Choose r0>0 sufficiently small that L_v<=1-exp(-1) for |lambda|<=r0, uniformly in T,k. Reducing r0 if needed, (7) also gives

    sum_(P:e(P)>=2) |a_P| exp(|P|) (1+|P|) = O(|lambda|^2).    (8)

For any subset S of tree vertices and u in [0,1], let Z_u(S) be the partition function restricted to polymers supported in S, with each activity multiplied by u. The empty partition function is 1. For v in S the exact deletion recurrence is

    Z_u(S)=Z_u(S-v)+sum_(P subset S, v in P) u a_P Z_u(S-P).

By induction on |S|, every Z_u(S) is nonzero and |Z_u(S-v)/Z_u(S)|<=exp(1). In fact the induction gives |Z_u(S-P)/Z_u(S-v)|<=exp(|P|-1) by deleting the other vertices of P one by one. Therefore the recurrence divided by Z_u(S-v) has form 1+delta with |delta|<=L_v<=1-exp(-1), proving the claim. It also gives

    |Z_u(S-v)/Z_u(S)-1|<=exp(1)L_v.

Successive deletion of v,w then yields

    |Z_u(S-{v,w})/Z_u(S)-1|<=C4(L_v+L_w),                   (9)

while for arbitrary P subset S, the deletion ratio has modulus at most exp(|P|). These bounds hold for complex lambda, including u=1, so Z_T is zero-free on the disk.

For S equal to all vertices, differentiate the finite polynomial in u:

    (d/du) log Z_u(S)=sum_P a_P Z_u(S-P)/Z_u(S).

The logarithm is normalized to zero at u=0. Integrate along 0<=u<=1 to define the analytic logarithm in lambda with value 0 at lambda=0. Non-singleton contributions have modulus O(|lambda|^2) by (8). For singleton edges e=(v,w), subtract their bare activities. By (9) the error is at most C4 sum_e |a_e|(L_v+L_w). The part of L from singleton edges is bounded by the sum of products of activities over conflicting singleton edges, including each edge itself. A vertex is incident to at most four oriented singleton edges, so the conflict degree is bounded. Using 2q_e q_f<=q_e^2+q_f^2 and (7), this part is O(|lambda|^2). For the non-singleton part, interchange sums: each P sees at most four singleton incidences per support vertex, each of weight at most 3|lambda|. Thus it is bounded by

    C |lambda| sum_(P:e(P)>=2) |P| |a_P| exp(|P|-1)
       = O(|lambda|^3).

We have proved the uniform analytic bound

    log Z_T(lambda) = (lambda/k)Q(T)+R_T(lambda),
    |R_T(lambda)|<=C5 |lambda|^2,  |lambda|<=r0.              (10)

The leading sum Q/k can grow logarithmically; crucially the remainder is uniform in k and T.

## 4. Averaging over the ordinary weighted trees

The ordinary-tree distribution is P(T)=G(T)/B_k. The earlier quadratic-gas theorem established E Q(T)=nu_k and a uniform centered exponential moment bound

    E exp(theta (Q(T)-nu_k)) <= exp(K theta^2 k^2)
      for real |theta|k<=eta,

with absolute positive eta,K. This result is independent of the new polymer factorization. Set X=(Q(T)-nu_k)/k, so EX=0 and E exp(eta |X|)<=2 exp(K eta^2). In particular E[X^2 exp((eta/2)|X|)] is uniformly bounded.

Using (5) and (10),

    F_k(lambda) = E exp(lambda X+R_T(lambda)).

For |lambda|<=min(r0,eta/2), the exponential remainder estimate

    |exp(lambda X)-1-lambda X|
       <= (|lambda|^2/2) X^2 exp(|lambda||X|)

and EX=0 show |E exp(lambda X)-1|<=C|lambda|^2. The additional factor exp(R_T(lambda)) differs from 1 by O(|lambda|^2) uniformly. Its contribution after averaging is still O(|lambda|^2) by the exponential-moment bound. This proves (1) on a sufficiently small absolute disk, shrinking it so C r^2<=1/2. The logarithm is the usual convergent expansion of log(1+(F_k-1)); it is bounded by 2C|lambda|^2. Cauchy's formula gives uniform exponential coefficient bounds for F_k and log F_k on any smaller disk.

## 5. Moderate Poisson approximation, normal limit, and cumulants

Fix 0<lambda<r and m_k=lambda mu_k. The tilted pgf is exactly

    E z^(D_k) = exp(m_k(z-1)) H_k(z),
    H_k(z)=F_k(lambda z)/F_k(lambda).

Choose 1<R<r/lambda. By (1), H_k is analytic and uniformly bounded on |z|<=R, and H_k(1)=1. Its Taylor coefficients h_(k,j) are real (not necessarily nonnegative), with sum_j h_(k,j)=1 and sum_j j |h_(k,j)|<=C_lambda by Cauchy's estimate. Thus the tilted distribution is the convolution of the Poisson law with the signed sequence h_(k,j). For an integer shift j, the total variation distance between a Poisson variable and its shift by j is at most j times the distance for shift by one. The latter is exactly the maximal point probability, by unimodality and telescoping of successive mass differences. Stirling's bound gives O(m_k^(-1/2)) as m_k tends to infinity. Therefore

    d_TV(Law(D_k), Pois(m_k))
       <= sum_j |h_(k,j)| j O(m_k^(-1/2))
       = O_lambda(m_k^(-1/2)).

This establishes (2) and the standard Poisson normal limit. For the sharper local comparison, H_k(1)=1 and the coefficient bound imply |H_k(exp(i theta))-1|<=C_lambda |theta| on [-pi,pi]. Fourier coefficient inversion and 1-cos(theta)>=c theta^2 on that interval yield

    sup_j |Pr(D_k=j)-Pr(Pois(m_k)=j)|
      <= C integral_(-pi)^pi |theta| exp(-c m_k theta^2) dtheta
      = O_lambda(m_k^(-1)).

In particular the usual uniform local normal limit for Poisson transfers to D_k. For cumulants use the log-mgf

    log E exp(h D_k) = m_k(exp(h)-1)
           + log F_k(lambda exp(h))-log F_k(lambda).

For complex h in a fixed sufficiently small neighborhood of zero the last difference is analytic and uniformly bounded, hence all its fixed derivatives at zero are O_(lambda,j)(1) by Cauchy. This proves the asserted mean, variance and higher cumulant bounds.

## 6. Three logarithmic orders at every fixed endpoint count

The exact one-endpoint binomial sum gives, with n=k-1 and a=3/4,

    mu_k=(1-1/(2k)) U_n,
    U_n=sum_(j=2)^n q_(n,j)/j,
    q_(n,j)=product_(i=0)^(j-1) (1-i/n)/(1+(i+1)/(2n)).

We need a rate in the previous one-endpoint asymptotic, because squaring an o(1) remainder times log k need not give o(1). For j<=n^(3/5), Taylor's formula with uniform quadratic error gives

    log q_(n,j) = -a j^2/n + O(j/n+j^3/n^2).

Thus the multiplicative error against exp(-a j^2/n) is O(n^(-1/5)) uniformly on that range, and the harmonic-weighted error is O(n^(-1/5)log n). For j>n^(3/5), q_(n,j)<=exp(-j(j-1)/(2n)); the Gaussian sum tails with harmonic weights are exponentially small in n^(1/5), also when q is extended by zero beyond n. Consequently U_n differs from sum_(j>=2)exp(-a j^2/n)/j by O(n^(-1/5)log n). To evaluate the latter with rate, subtract H_floor(sqrt(n)). The resulting Riemann sum has mesh n^(-1/2) and integrand (exp(-a x^2)-1_(x<=1))/x. This function extends continuously at zero, is piecewise smooth with integrable derivative and a single finite jump at 1, hence has finite total variation. The error between the right-endpoint Riemann sum and its integral is at most mesh times total variation. Its integral is -(EulerGamma+log a)/2 (as in the earlier one-endpoint proof). The harmonic number has error O(n^(-1/2)); deleting j=1 subtracts 1+O(1/n). This proves

    mu_k=M_k+O(k^(-1/5)log k)=M_k+o(1/log k).                 (11)

The complete second-stratum theorem gives A_(k,2)/(B_k k^2)=M_k^2/2+beta+o(1). Combining with (11),

    [lambda^2] F_k(lambda)
      = A_(k,2)/(B_k k^2)-mu_k^2/2
      = beta_k -> beta.

The first coefficient of F_k vanishes exactly. By the uniform analytic bounds, its higher coefficients are bounded by constants depending only on their order. Extract coefficients from A_k(lambda/k)/B_k=exp(mu_k lambda)F_k(lambda):

    A_(k,c)/(B_k k^c)
      = mu_k^c/c! + beta_k mu_k^(c-2)/(c-2)!
            + O_c((1+mu_k)^(c-3)), c>=3,

and for c=2 the first two displayed terms are exact. Equations (11) and beta_k->beta prove (3), including the c=2 case. In the rare window put lambda/log k into this analytic identity and use the uniform Taylor remainder F_k(w)=1+beta_k w^2+O(|w|^3). Equation (11) supplies an error o((log k)^(-2)) in the exponent, proving (4) uniformly on compact complex sets.

## 7. Exact replay, formal scope, and remaining frontier

[Factorization checker](../sims/polymer_repair_agent27.py) counts literal diagrams from the independent ordered-triple enumeration through k=5, then all minimum-insertion words through k=6, testing literal validity and latest-closing marker assignment. For each of 1,070 observed repaired trees it tests **every** possible side set, including zero-preimage cases, by comparing its actual count with G(T) times the product of the normalized counts of its separate connected components. PASS: 248,226 saturated words, 11,462 side sets (7,556 positive), 3,240 multicomponent sets (1,580 positive). This checks the entire factorization, not merely isolated matchings. The mathematical cut lemma is the all-k proof; enumeration is supporting evidence.

[Lean 4.36 interval kernel](../sims/Polymer27.lean) checks ten local propositions for cut substitution: transitive containment, disjointness and crossing transport, outsider noncontainment, point and marker transport, label-order vacuity, crossing shielding and redundancy of contained intervals for hull closure. All print-axioms reports have only standard Lean axioms propext, Classical.choice and Quot.sound. The global combinatorial bijection, finite complex-analytic partition-function induction and analytic coefficient asymptotics are not end-to-end formalized.

Open: convergence of F_k to a nonconstant analytic mod-Poisson correction, exact higher scaled cumulant limits (third and above), and extension beyond a small absolute lambda disk. This theorem establishes uniform Poisson approximation and all fixed strata through the third leading logarithmic order; it is not a full closed form for A_k(t), nor an additional solution of an original problem.
