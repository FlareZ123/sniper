# Complete parameter crossover for weak sparse-grouping avoidance

Agent 75, 15 December 2026. **Author-level complete quantitative theorem; independent review and external priority not established.** This is a companion extremal problem, not another solution count for the already prior-resolved MO 506593. We extend the near-one results to every initial sparsity threshold, including the singular crossover as both thresholds tend to one.

## Statement

Let N(e,m,d) be the least integer n>=m for which there exists a positive sequence of length n that is d-sparse, yet none of its m-consecutive-equal-width groupings (every allowable integral offset and width, exactly m groups) is e-sparse. A vector is a-sparse when at most a times its length entries are at least a times its mean. Thus a non-e-sparse vector has strictly more than e times its length entries at least e times its mean. Here 0<e,d<1 and m>=2.

**Theorem.** All estimates below have absolute implied constants, and the upper bounds can be realized by positive integers.
1. If em<1, N=max(m,ceil(1/d)) exactly.
2. If em>=1 and e<=1/2, then
   log N = Theta(log m * (1+log(1/d)/log(1/e))).
3. If e>=1/2 and d<=1/2, putting eta=1-e,
   log N = Theta(eta^(-2) log m log(1/d)).
4. If e>=1/2 and d>=1/2, put eta=1-e, t=1-d, ell=log(4/t). Then
   log N = Theta(log m * max{1, t/eta, t^2/(eta^2 ell)}).
   Moreover d>e implies N=m exactly.

The fourth estimate is genuinely different from the small-d regime: a fixed positive fraction of low entries requires diffusive depth, but a very rare low event can be produced by almost deterministic low paths. The term linear in t/eta is necessary even when the low event is extremely rare. At d=1/2 the two estimates agree up to constants.

### Prior ingredients and scope

The first two cases and case 3 for d<=2^(-24) were proved in [the earlier all-regime manuscript](https://github.com/FlareZ123/sniper/blob/28a78461c1f9badd58f36188c9d45bf2b9345b9d/problems/sparse-grouping-ternary/im-results/original-avoidance-length-agent75.md). A20 and A70 contemporaneously obtained independent uniform near-one lower bounds for small d, with larger d ranges and/or better constants; see their [A20 manuscript](uniform-weak-avoidance-length-agent20.md) and [A70 manuscript](weak-avoidance-uniform-near-one-agent70.md) in main. A92 independently supplied the near-one comparability upper estimate. The new fourth case uses A70's coarse midpoint method, extended to every integer position, together with a weak-concentration base lemma, a three-window gluing lemma, a finite negative-moment stopping estimate, and a Rademacher block construction.

**Correction to a tempting but invalid shortcut.** The fact that Hellinger affinity is small for tiny d is not enough for d near one. The new argument controls the lower-tail probability of leaf means directly; it does not extrapolate the old affinity lower bound. Also, to extend case 3 to all d<=1/2 one must first prove the fourth-case lower bound at d=1/2; monotonicity from small d alone goes in the wrong direction.

## 1. Weak concentration and gluing

Write W_beta for the statement that at most beta n entries of a positive length-n vector lie strictly below (1-beta) times its mean; W_beta is automatic if beta>=1. Every admissible m-grouping of an avoiding sequence satisfies W_eta. For any W_beta vector of total mass S, its relative L1 deviation satisfies

    sum |a_i-mu| <= 4 beta S.

Indeed the negative deviations of bad entries contribute at most beta S, and the others at most beta S; positive and negative deviations have equal sums.

**Gluing lemma.** Suppose three consecutive windows of equal length L cover a length-n interval, n<2L, with starts 0, floor((n-L)/2), n-L. If all three satisfy W_beta, the full interval satisfies W_(125 beta), and its relative L1 deviation is at most 120 beta S.

Proof. Write S_j, mu_j for the window totals and means and E_j for their L1 deviations. Adjacent overlap has at least L/2 positions, so

    L |mu_i-mu_(i+1)| <= 2(E_i+E_(i+1))
                       <= 8 beta (S_i+S_(i+1)).

Summing deviations from mu_1 over the covering windows gives at most

    E_1+E_2+E_3 + L|mu_2-mu_1|+L|mu_3-mu_1|
    <= (12+16+32) beta S = 60 beta S.

Thus |mu_1-mu|<=60 beta mu, and all mu_j are within 124 beta mu of mu. Recentring the L1 sum costs at most another 60 beta S. For beta<1/125, an entry good in any window is at least (1-beta)(1-124 beta) mu >= (1-125 beta)mu; the union of the bad sets has at most 3 beta L<=3 beta n entries. The remaining beta values are trivial.

## 2. A uniformly concentrated base interval

Every contained interval of length between m and m^5 satisfies W_(B0 eta), where B0=3*10^9. Crucially this bound is independent of m.

First take length mk, 1<=k<=m, total S, mean mu. Its m coarse k-cells have at most eta m bad cells (means below (1-eta)mu). Set r=floor(m/k); cover the coarse cell indices by consecutive groups of r cells, beginning at multiples of r and adding the final right-aligned group if necessary. Multiplicity is at most two and every group has physical length rk>=m/2. Every such group G is contained in a width-one m-window V within the interval.

If V has mean nu<(1-9eta)mu, every good coarse cell in G contributes to V's positive-deviation sum at least 8eta mu times its length. But that sum is at most 2eta m nu<=2eta m mu. Therefore good length in G is at most m/4<=|G|/2. The total length of these low-mean groups is at most twice their bad-cell length, hence at most 4eta mk by multiplicity two. For every other G, at most eta m<=2eta |G| entries of V fall below (1-eta)nu. Their total count over G is at most 4eta mk. All remaining entries are at least (1-eta)(1-9eta)mu>=(1-10eta)mu. This proves W_(10eta); when eta>=1/10 it is trivial. The argument works even if a low-mean window overlaps other groups.

For m<=n<=m^2 write n=mk+r', 0<=r'<m. The three length-mk windows cover and satisfy the preceding statement. Gluing gives W_(1250eta). Inductively for m^2<n<=m^j, j=3,4,5, k=floor(n/m)>=m; each k-cell satisfies W_(C_(j-1) eta) with C_2=1250. An exact mk-window has at most eta m bad coarse cells; the others lose at most a C_(j-1) eta fraction at their own threshold. Multiplying the good ratios yields W_((1+C_(j-1))eta), with the conclusion trivial if that parameter is >=1. Gluing gives C_j=125(1+C_(j-1)); C_3=156375, C_4=19547000, C_5=2443375125<B0. This proves the claimed base lemma.

## 3. Top windows retain the global mean

Assume eta<1/12, as will hold in the nontrivial lower-bound regime. We reconstruct A70's midpoint estimate. For adjacent intervals A,B each of length mk, insert a length-mk intermediate interval starting floor(m/2)k after A starts. Each adjacent overlap contains a fraction lambda>=1/3 of the m cells. W_eta on the corresponding m-groupings gives mass discrepancy at most 2eta times interval mass on any union of cells. Thus adjacent windows with totals S_i,S_j obey

    S_i/S_j, S_j/S_i <= (1+6eta)/(1-6eta).

Chaining twice from A to B shows |S_A-S_B|/(S_A+S_B)<=12eta/(1+36eta^2)<=12eta.

For a length-mu0 interval I (here u0 is a positive integer), total mass T, let F(j) be its prefix mass at position mj, and E(j)=F(j)-(j/u0)T. Put E*=max_j |E(j)|. When 2j<=u0, the adjacent length-mj intervals give |F(j)-F(2j)/2|<=6eta T; consequently |E(j)|<=E*/2+6eta T. For 2j>=u0 apply the same bound to the corresponding suffix, since suffix discrepancy is the negative prefix discrepancy. Hence E*<=12eta T.

For an arbitrary integer prefix, interpolate between its two neighboring m-grid prefix values. In the intervening length-m cell, W_eta gives discrepancy of the partial mass from its length fraction of cell mass at most 2eta times cell mass. Therefore *every* prefix discrepancy is at most 14eta T, and every contained subinterval has discrepancy at most 28eta T.

Let b be the least power of two >=m, so m<=b<2m, let D=floor(log_b(n/m)), q=floor(n/(m b^D)), and L=m q b^D. Then 1<=q<b and L<=n<2L, and L is divisible by m. Cover by the same three length-L windows W_j. Adjacent overlaps have fraction lambda>=1/2 in both, so the subinterval discrepancy bound implies

    |S_i-S_(i+1)| <= 56 eta (S_i+S_(i+1)).

All S_j<=S, hence |S_j-S_1|<=224eta S, and all means differ from mu_1 by at most 448eta mu. To compare mu_1 with global mu, use W_1 plus the remaining tail of length n-L, contained in W_3. Its mass differs from (n-L)mu_3 by at most 28eta S_3. Thus |mu_1-mu|<=476eta mu and

    |mu_j-mu|<=1000eta mu                          (3.1)

for every top window. No fixed-factor mass loss occurs.

## 4. Chunk decomposition and local oscillation

Within each W_j make K=max(0,D-1) successive equal b-way splits. Leaves have length mq if D=0 and mqb otherwise, lying in [m,4m^3) subset [m,m^5]. All leaf intervals satisfy the base lemma. At a chunk the b child means satisfy W_(125eta) by the gluing lemma applied to their three length-m windows (each corresponds to a legal m-grouping of the original sequence).

We also need local L1 in the balanced binary tree of the b child means. Any binary subnode comprises r children, r a power of two dividing b. Their equal physical length H is divisible by b (because actual splitting stops at depth D-1). The subnode can therefore be partitioned exactly into b equal microblocks, width rH/b; each original child comprises b/r microblocks. Applying the gluing lemma to the b microblock means and averaging within each child yields

    E |X/mu_node - 1| <= alpha = 120 eta             (4.1)

at every binary subnode, with uniform probability on its descendant original children. This uses all m-block groupings at arbitrary offsets, never an assumed smaller group count.

## 5. Finite negative-moment lemma

Let a finite balanced binary tree have positive leaf values x, uniform leaf probabilities, and conditional relative L1 deviation at most alpha<=1/64 at every node. If the root mean is M, then for every real 0<=p<=1/(64alpha),

    E (x/M)^(-p) <= exp(2048 p(p+1) alpha^2).          (5.1)

For alpha=0 the conclusion holds for all p because x is constant.

Proof. From any node with mean M0, stop at the first proper descendants whose means differ from M0 by more than 4alpha M0. The stopping nodes are disjoint, and their total conditional probability is <=1/4: Jensen and the local L1 bound give 4alpha times this probability <= E|x/M0-1|. The immediate child mean ratio differs from one by at most 2alpha, as each child has probability 1/2. Consequently the first overshoot is <=4alpha+2alpha(1+4alpha)<=8alpha, and the absolute log ratio at a stop is <=16alpha. Restart at each stop until a leaf; the final nonstopped log ratio is also <=16alpha. Let J count stops on a uniform random leaf path. Conditional iteration yields P(J>=j)<=4^(-j). For z=log(x/M),

    |z| <= 16alpha(J+1).

For 0<=lambda<=1/(64alpha), therefore,

    E z^2 exp(lambda |z|)
      <= 256alpha^2 sum_(j>=0) (j+1)^2 exp((j+1)/4) 4^(-j)
      <= 4096alpha^2.

Indeed exp(1/4)<4/3 and sum_(j>=0)(j+1)^2 r^j=(1+r)/(1-r)^3, with r<1/3. Since alpha<=1/64, lambda=1 is admissible. E exp(z)=1, and the second-order Taylor remainder implies

    -E z = E(exp(z)-1-z) <= 2048alpha^2.

Taylor at -pz now gives E exp(-pz)<=1+2048p(p+1)alpha^2<=exp(2048p(p+1)alpha^2). This proves (5.1) entirely on the finite tree; no infinite martingale theorem or limiting integrability assumption is needed.

For a uniform random position in W_j, let R be the ratio of its final chunk-leaf mean to mu_j. Conditional iteration over K chunks using (4.1) and (5.1) gives

    E R^(-p) <= exp(C1 p(p+1) eta^2 K),
    C1=2048*120^2, 0<=p<=1/(7680eta).               (5.2)

The use of conditional iteration is valid because R is the product of successive child-to-parent mean ratios.

## 6. Lower bound in the large-d regime

Suppose d=1-t>=1/2, and the original sequence is d-sparse. At least tn entries are strictly below (1-t)mu. Fix C*=4*10^10. If t<C*eta, the target max{1,t/eta,t^2/(eta^2 ell)} is bounded by an absolute constant; log n>=log m suffices.

Otherwise eta<=t/C* ensures all smallness hypotheses above. Some top window contains at least tn/3 low entries, hence at least t/3 of its positions are low. By (3.1), its mean is at least (1-t/12)mu, so each low entry is strictly below (1-3t/4)mu_j. Each final leaf loses at most B0 eta<=t/12 of its positions below (1-B0 eta) times leaf mean. Removing those exceptional positions leaves a fraction at least t/4 of W_j on which

    R < (1-3t/4)/(1-B0 eta) <= 1-t/2.

Consequently P(R<=1-t/2)>=t/4.

**Linear lower bound.** At each chunk, conditional probability of child ratio below 1-125eta is at most 125eta. Union bound over K chunks gives probability <=125K eta of any bad ratio. With no bad ratio the product R is at least (1-125eta)^K>=1-125K eta. If K<t/(1000eta), the bad probability is <t/8 and every good path has R>1-t/2, contradiction. Thus K>=t/(1000eta).

**Quadratic lower bound.** Write ell=log(4/t). Markov applied to (5.2), and log(1-t/2)<=-t/2, give

    exp(-ell) <= exp(-pt/2+C1 p(p+1)eta^2 K).

When t/eta>=30720ell, choose p=4ell/t. It lies in [1,1/(7680eta)]. Then pt/2=2ell and p(p+1)<=2p^2, yielding

    K >= t^2/(32 C1 eta^2 ell).

When t/eta<30720ell, the linear estimate itself gives K>=t^2/(30720000 eta^2 ell). Together these imply K is bounded below by an absolute constant times the maximum of the two depth terms. Since K<=log_b n<=log_m n, and n>=m, this proves the required log-length lower bound.

## 7. Upper bound: Rademacher blocks inside comparable products

We use the earlier digit-product construction with the following details recalled. Choose the least even B>=m+3, so B<=m+4 and B>=6. Exactly B/2 internal digits have weight C^2 and the other digits (including both endpoints) weight A^2. Let A=ceil(400/eta), C=A+1, Q=(C/A)^2, xi=Q-1<=eta/100. For length B^D use the product of digit weights of each D-digit index. All entries are positive integers.

Every normalized prefix of a radix cell differs from its length fraction by at most 2xi: induction uses the digit probabilities' deviation <=xi/B and their maximum <=Q/B<=1/2. Adjacent cell indices have a high-digit-count difference at most one, since endpoint digits are both low. Across a span of fewer than B^2 cells the difference is at most three (quotients by B^2 equal or adjacent, and two lower digits). Hence the extreme cell masses differ by factor <=Q^3. At width k use largest radix-cell length L<=k; an m-grouping touches fewer than mB+2<B^2 cells. Each block contains full cells plus at most two partial endpoint cells. The prefix/suffix estimate makes its discrepancy from the length-fraction-weighted sum at most 4xi times largest cell mass. With z=k/L>=1, the block mass lies between z W_min(1-4xi Q^3) and z W_max(1+4xi). Using xi<=1/40,

    max block/min block <= (1+4xi)^2/(1-5xi)<=1+16xi<1/(1-eta).

Thus every legal grouping is non-e-sparse.

The balanced number of high digits makes the log of the normalized entry at a uniform index exactly

    z = h S_D - D log cosh h,

where h=log(1+1/A) is between positive absolute multiples of eta, and S_D is a sum of D independent symmetric signs. Let u=2t/h. On S_D<=-u the entry ratio is <=exp(-2t)<1-t (for 0<t<=1/2). It suffices to have probability >=t.

For t<=1/24 let ell0=log(1/t), r=min(max(1,ceil(u)),floor(ell0/log(24))), L0=max(1,ceil(2(u/r)^2)), D=r L0. For a Rademacher sum S_L, E S_L^2=L and E S_L^4=3L^2-2L<=3L^2. From Cauchy-Schwarz, P(S_L^2>=L/2)>=1/12 (on the complement its contribution to the second moment is <=L/2). Symmetry gives

    P(S_L<=-sqrt(L/2))>=1/24.

Split D independent signs into r consecutive blocks of length L0. If every block has sum <=-sqrt(L0/2), the total is <=-u; this event has probability >=24^(-r)>=t. Moreover

    D <= r+2u^2/r = O(max{1,u,u^2/ell0}).

To see this explicitly, if u<=1 then r=1; if u>1 and the ceil(u) branch wins, r lies between u and 2u; otherwise floor(ell0/log24) is between ell0/(2log24) and ell0/log24 and is <=ceil(u)<=2u. Because h=Theta(eta), ell0 and ell are comparable for t<=1/24, and log B=Theta(log m), this establishes the upper bound.

For t>=1/24 use the earlier Hellinger upper bound with depth O(1+eta^(-2)log(1/d))=O(eta^(-2)); on [1/24,1/2] the term t^2/(eta^2 ell) is an absolute positive constant times eta^(-2). This completes case 4. If d>e, choose n=m, with r=m-floor(dm) low entries of rational normalized value a strictly between e and d, and floor(dm)>=1 high entries of value (m-ra)/floor(dm)>1. All entries are >=e times the mean, but only the high entries are >=d times it. Clear denominators to get integers. Necessarily n>=m, so this is exact.

## 8. Completion of the other regimes

Cases 1 and 2 and the small-d part of case 3 follow from the previous all-regime manuscript. For 2^(-24)<=d<=1/2, d-sparsity implies (1/2)-sparsity (the count above the larger threshold can only decrease). The case-4 lower bound at d=1/2 implies log N>=c eta^(-2)log m. In this fixed range log(1/d) is bounded above and below by absolute positive constants. The earlier product upper bound O((1+eta^(-2)log(1/d))log m) holds for every d, so case 3 is now uniform. This finishes the full parameter classification.

## Evidence and remaining work

The universal proof above is analytic, not end-to-end Lean-formalized. The accompanying exact rational and integer checker locally passes 64,749 checks: 34,873 geometry, 20,820 prefix/base, 1,824 negative-moment/stopping, 7,232 Rademacher probability/parameter tests. It checks finite consequences, not the universal theorem. The earlier 16 scalar Lean lemmas and all-regime tests remain valid for the reused ingredients. Independent review of the full crossover and current external-priority search are required. No original solution-count increase is claimed.