# Square-root-logarithmic early window, uniformly in degree

Agent 58, 2026-12-05. Author-level analytic partial theorem; independent mathematical review and external priority pending. No new original-problem count.

## Statement

Let d divide n, let B=n/d, and let nu be a real probability law on the d-subsets of an n-item universe with equal item marginals d/n. At each independent step draw a set from nu and uniformly cover one of its uncovered items, if any. Write K for the completion step and K_B for the analogous completion step with the uniform law on B disjoint d-sets partitioning the universe.

For every fixed 0<epsilon<1 there is an effective B_epsilon, independent of d, such that for every B>=B_epsilon and every integer horizon

    n <= H <= n + (1-epsilon) sqrt(B log B),

Pr(K<=H)>=Pr(K_B<=H), strictly unless nu is a block law. Log is natural. In particular this holds uniformly even if d grows arbitrarily with n, and no partition decomposition or integrality of the weights is required.

Here is a simpler explicit sufficient criterion for excess l=H-n>=2:

    B>=24 l,    B^2 > 4096 l^3 exp(3 l^2/(4B)).                    (T)

The stronger asymptotic constant 1 in the statement follows by varying a fixed Hölder exponent. These bounds improve the earlier [degree-independent logarithmic-over-logarithmic window](degree-independent-growing-excess-agent58.md) and do not replace the sharper unconditional third-horizon or B>=13 fourth-horizon theorems. They do not prove all-horizon stochastic dominance at unrestricted orders and degrees.

The two new ingredients are a pair-conditioned weighted tuple estimate (removing the factorial loss in the earlier moment interpolation), and a local-order conditioning bound for the likelihood slack (removing the exponential loss from using only the final B spacings). Both are needed for the square-root-logarithmic window.

## 1. Path identity and local likelihood slack

Aggregate identical positive-rate neighborhoods A_e and put w_e=B nu(A_e), a=d+1. Then sum_e w_e=B and sum_(e:i in A_e) w_e=1. The cases d=1 or B=1 are pure. Assume d>=2 and B>=2 below. Use independent uniform ranks T_i on [0,1], order them increasingly to form a deletion permutation pi, and put

    X_e=1-max_(i in A_e) T_i,   Y_e=a X_e,
    Z=sum_e w_e X_e,           W=a Z=sum_e w_e Y_e.

For the pure block law use Z_B and W_B. Let U_i be the remaining item set immediately before deletion of item pi_i, k_e=|A_e intersect U_i| for clocks incident with that item, and

    L(pi)=sum_i log[(sum_(e:pi_i in A_e) w_e/k_e) /
                    prod_(e:pi_i in A_e) (1/k_e)^w_e].

The denominator product across all deletions is (d!)^(-B), since each clock's remaining capacity runs d,d-1,...,1. Thus L>=0 by weighted AM-GM. The idle clock rate z_j after j deletions is sum of weights of clock sets fully deleted. Summing all paths with n deletions and l idle steps, then integrating the n+1 uniform Dirichlet spacings of the ranks (independent of pi), gives

    Pr(K<=n+l)=(n+l)! E[exp(L) Z^l]/[l! B^(n+l) (d!)^B].           (1)

Indeed for a fixed permutation the sum over idle-step placements is the complete homogeneous polynomial h_l(z_0,...,z_n), and E[Z^l|pi]=l! n! h_l/(n+l)! since Z is the idle rate integrated over rank time. For the block law L=0. This is the identity from [the third-horizon proof](unrestricted-third-horizon-agent58.md), recalled here to fix normalization.

Let t_ef=|A_e intersect A_f|, q_ef=t_ef/d, and let the ordered-pair defect be

    D=sum_(e,f) w_e w_f t_ef(d-t_ef).

For each shared item i of e,f let k_e(i) and k_f(i) denote their remaining capacities at its deletion and put

    J_(i,e,f)=(w_e w_f/2) [(k_e(i)-k_f(i))/(k_e(i)+k_f(i))]^2,
    J=sum_(i,e,f) J_(i,e,f).

Concavity of log applied to the average of two independent incident rates 1/k_e,1/k_f gives L>=J: the pairwise log Jensen gap is -(1/2)log(1-delta^2)>=delta^2/2 where delta=(k_e-k_f)/(k_e+k_f). Each J_(i,e,f) depends only on the relative order of items in A_e union A_f.

Also

    E J >= D/(6a^2).                                               (2)

For completeness, write t=t_ef>=1, D0=d-t>0, condition on v=1-T_i. Let C,X,Y independently count uncovered items in the other common part and the two exclusive parts, with distributions Bin(t-1,v), Bin(D0,v), Bin(D0,v). Then k_e=1+C+X and k_f=1+C+Y. Given X+Y=z, E[(X-Y)^2]=z(2D0-z)/(2D0-1), from the variance of sampling z signs from equal groups of D0 plus and minus signs. Expand z(2D0-z) as ordered exclusive-item pairs with one uncovered and one covered. It follows that

    E[delta^2|v]=2D0 v(1-v) E[(3+2C+Z')^(-2)|v],

where Z' independently has law Bin(2D0-2,v). Jensen lower bounds the last expectation by (3+2(d-2)v)^(-2). On substituting u=2v-1, s=(d-2)/(d+1), integrating and expanding the reciprocal square, the bound is

    E delta^2 >= (D0/a^2) sum_(j>=0) s^(2j)/(2j+3) >= D0/(3a^2).

There are t common items. Sum over ordered pairs with factor w_e w_f/2 to obtain (2). Cases t=0,d contribute zero. This also proves strict positive E J if D>0.

## 2. Local-order conditioning retains almost the entire mean

**Lemma.** For any fixed subset S of at most 2d items, and any relative ordering sigma of the ranks inside S,

    E[Z | sigma] >= (B-12)/a.                                      (3)

Proof. For clock g put r_g=|A_g intersect S|. Its unconditioned mean E X_g is 1/a. For clocks with r_g>=d/2, discard their contribution: their total weight is at most (2/d) sum_g w_g r_g=(2/d)|S|<=4, so the loss relative to unconditioned mean is at most 4/a.

For clocks with r_g<d/2, condition on the actual ranks in S. The outside items remain independent uniforms. Using X_g= integral_0^1 1_(all ranks in A_g<=y) dy, their conditional means are

    integral_0^1 y^(d-r_g) prod_(i in A_g intersect S) 1_(T_i<=y) dy.

The loss relative to 1/a is at most

    integral_0^1 y^(d/2) sum_(i in A_g intersect S) 1_(T_i>y) dy,

because integral y^(d-r_g) is at least 1/a and a union indicator is at most the sum. Weight and sum these bounds, using incident rate one at each item. Conditional on sigma, the multiset of ranks in S has the ordinary order-statistics distribution, since their relative permutation is independent of sorted values. Hence E[sum_(i in S) 1_(T_i>y)|sigma]=|S|(1-y). The weighted loss is at most

    |S| integral_0^1 y^(d/2)(1-y)dy
    = |S|/[(d/2+1)(d/2+2)] <= 8d/[(d+2)(d+4)] < 8/a.

Combining the two losses proves (3). No independence between different overlapping clocks, or between sigma and Z, is asserted.

Each J_(i,e,f) is nonnegative and is measurable in the relative order of S=A_e union A_f. For B>12 and integer l>=1, conditional Jensen applied to (3) therefore gives

    E[J_(i,e,f) Z^l] >= ((B-12)/a)^l E[J_(i,e,f)].

By (2), exp(L)>=1+L>=1+J and summation,

    E[exp(L) Z^l]-E Z^l >= (B-12)^l D/(6a^(l+2)).                 (4)

For B>=24l, Bernoulli's inequality yields (1-12/B)^l>=1/2. Thus (4) is at least B^l D/(12a^(l+2)). The use of local pair orders rather than a fixed terminal-spacing lower bound is essential: there is no 2^(-l) loss.

## 3. Cumulant interpolation

The normalized marginal Y_e has moments m_j=j! a^j/[(d+1)...(d+j)]<=j!, mean 1 and variance d/(d+2)<1. Let kappa_j be its cumulants via partition inversion. The absolute cumulants satisfy |kappa_j|<=c_j, where

    c_1=c_2=1,   c_j=(j-1)!(2^j-1) for j>=3.

Indeed the partition inversion with m_j<=j! bounds absolute cumulants by sum_Q (|Q|-1)! prod_(C in Q)|C|! = (j-1)!(2^j-1), the coefficient j! [x^j] of log((1-x)/(1-2x)). The improved c_2 follows from the actual variance.

For an ordered l-tuple of clocks (repetitions allowed) put u_C=|intersection_(i in C) A_ei|/d for each nonempty index subset C; write q_ij=u_{i,j}. Define

    A_l=sum_(Q partition of [l]) prod_(C in Q) kappa_|C| u_C,
    P_l=sum_(Q partition of [l]) prod_(C in Q) c_|C| u_C,
    M_l=E prod_(i=1)^l Y_ei.

For a pure block tuple with equality-cluster partition P, u_C is 1 exactly if C is contained in a cluster, 0 otherwise. Cumulant inversion then shows A_l=M_l. For arbitrary weighted tuples, sum over all clock indices with weights prod_i w_ei. For every group C, its weighted u_C sum is exactly B, since (1/d) sum_item (sum_(e:item in A_e)w_e)^|C|=B. Groups are disjoint index sets and their weighted summations factor. It follows that

    a^l(E Z_B^l-E Z^l)
       = sum_(e_1,...,e_l) (prod_i w_ei) (A_l-M_l).                (5)

This is the interpolation of [the earlier fixed-excess proof](degree-independent-fixed-excess-agent58.md), but here we bound its defect after weighted summation rather than with a factorial pointwise error.

## 4. Conditioned weighted tuple bounds

Assume B>=24l, l>=2, and put eta=l/B. Define

    E_A=exp[B(eta^2/2 + 8 eta^3/(3(1-2eta)))].

For m<=l the positive partition sum F_m(B)=sum_Q B^|Q| prod_C c_|C| satisfies

    F_m(B) <= B^m E_A.                                            (6)

To see this, divide by B^m and sum over families of disjoint nonsingleton subsets C, whose weights are c_|C|/B^(|C|-1). Dropping disjointness bounds the sum by the product over all nonsingleton subsets of (1+weight), hence by exp(sum_(j>=2) binom(m,j)c_j/B^(j-1)). Since c_2=1 and c_j/j!<=(2^j)/j for j>=3, this exponent is at most B(eta^2/2 + (2eta)^3/[3(1-2eta)]). In particular E_A<=exp(2l^2/(3B)) for eta<=1/24.

Fix clock indices e_i=e, e_j=f at two specified positions i<j, and sum over all other indices with their weights. If a partition group contains neither fixed position, its u_C sum is B as above. If it contains exactly one fixed position, its sum is 1. If it contains both, its sum is q_ef, by summing the other positions and using incident rate one. These identities include singleton groups.

For partitions in which both fixed positions are in one group of size h>=2, their total contribution to the conditioned P_l sum is

    q_ef sum_(h>=2) binom(l-2,h-2)c_h F_(l-h)(B)
    <= q_ef B^(l-2) E_A * 8/(1-2eta)^3
    <= 11 q_ef B^(l-2) E_A.                                     (7)

Indeed c_h<=2^h h!, and binom(l-2,h-2)c_h <=2^h h(h-1) l^(h-2); sum the resulting geometric derivative series. If the fixed positions belong to distinct groups of sizes h,k>=1, the analogous bound is

    B^(l-2) E_A * 4/(1-2eta)^4 <= 6 B^(l-2) E_A.                 (8)

Here the number of choices of their remaining positions is (l-2)!/[(h-1)!(k-1)!(l-h-k)!], and the factor c_h c_k is bounded by 2^(h+k) h! k!. Consequently the full conditioned P_l sum is at most 18 B^(l-2) E_A. Bound (7) retains the additional q_ef factor.

For the conditioned M_l sum we use a direct exponential moment bound. For 0<=z<1,

    E exp(z W) <= prod_e (E exp(z Y_e))^w_e <= (1-z)^(-B).         (9)

The first inequality is repeated Hölder on independent item ranks: integrate one coordinate at a time, applying Hölder with exponents 1/w_e to its incident clock factors, whose weights sum to one. Each integrated factor is replaced by its one-coordinate mean; continue through all coordinates. This proof includes weights one and uses no decomposition. The second inequality follows from m_j<=j!.

For real r>=0 with r/B<1, (W/B)^r<=exp(r(W/B-1)) (with the natural convention at r=0). Apply (9) and the elementary inequality -log(1-x)-x<=x^2/[2(1-x)]:

    E W^r <= B^r exp[r^2/(2B(1-r/B))].                            (10)

Choose any fixed integer p>=2, let v=p/(p-1), C_p=((2p)!)^(1/p), and

    E_M=exp[v l^2/(2B(1-v eta))].

By Hölder and the marginal moments, the conditioned M_l sum equals E[Y_e Y_f W^(l-2)] and is at most

    (E[(Y_e Y_f)^p])^(1/p) (E W^(v(l-2)))^(1/v)
    <= C_p B^(l-2) E_M.                                          (11)

The first factor is bounded using Cauchy and m_(2p)<= (2p)!. The second follows from (10); B>=24l ensures its argument is in range. For l=2, W^0=1 and the same bound holds. Unlike a worst-case l-tuple estimate, (7)-(11) have no growing factorial prefactor.

## 5. Averaged pair-defect interpolation

For a fixed tuple let delta=sum_(i<j) q_ij(1-q_ij). If delta>=1/(8l), then trivially |A_l-M_l|<=P_l+M_l<=8l delta(P_l+M_l).

If delta<1/(8l), define clusters by q_ij>1/2 (and equality of positions reflexively). Since min(q,1-q)<=2q(1-q), two high-overlap edges imply a third overlap >=1-4delta>1/2 by the symmetric-difference metric; the relation is an equivalence. Let P be this cluster partition and compare to an auxiliary pure tuple with a disjoint d-set per cluster. Denote its values A_l(P)=M_l(P).

If a group C lies inside one cluster, choose a representative of C. The fraction of that set lost from its common intersection is at most the sum of distances to the other members, hence at most 2delta. If all groups of a partition Q lie in clusters, the actual product prod_C u_C is >=1-2l delta>=3/4, and its difference from the pure product 1 is at most 2l delta. Therefore the difference is bounded by 8l delta times the actual product. If some group crosses clusters, its pure product is zero; the actual contribution to the absolute difference is at most prod_C c_|C| u_C. Charge that term to the union of pairs in a common partition group with q_ij<=1/2 (at least one such pair exists). This charge need not include the small-delta restriction when upper bounding its sum.

For the joint moment there is the exact ordered-survival integral identity

    M_l=sum_(sigma in S_l) prod_(j=1)^l a/(U_sigma,j+j),

where U_sigma,j is the cardinality of the union of the first j sets in order sigma. This follows by integrating the survival function over the l! threshold orderings: on an ordered simplex in increasing y=1-threshold, the exponents are the successive newly included item counts. Repeated integration gives the displayed prefix-union denominators.

For any prefix of any ordering, select one representative per cluster present. The overlap sum between these representatives is at most 2delta d, since every selected cross-cluster pair has q<=1/2 and sum of their q's is at most 2delta. Additional prefix sets contribute at most 2delta d outside their representatives, because the total of their representative distances is at most 2delta. Thus the actual prefix-union size and its pure counterpart differ by at most 2delta d. Both are >=d on nonempty prefixes. The ratio of the pure product for each ordering to the actual product lies between (1-2delta)^l and (1+2delta)^l. Its difference from 1 is at most 2l delta exp(2l delta)<=8l delta. Summing orderings gives |M_l(P)-M_l|<=8l delta M_l.

Combine the two regimes (using A_l(P)=M_l(P) in the small-defect regime). Pointwise,

    |A_l-M_l| <= 8l delta(P_l+M_l)
       + sum_(i<j:q_ij<=1/2) sum_(Q:i,j in same group)
                       prod_(C in Q) c_|C| u_C.                  (12)

Now weight and sum over tuples. The first term is bounded by (7)-(8),(11) for each pair in delta. The second uses (7) and q<=2q(1-q) when q<=1/2. For each fixed pair of positions, the sum of w_e w_f q_ef(1-q_ef) is D/d^2. Consequently (5),(12) prove

    E Z_B^l-E Z^l
    <= binom(l,2) B^(l-2) D/(a^l d^2)
       * [8l(18 E_A+C_p E_M)+22 E_A].                            (13)

All steps are inequalities for exact finite sums or elementary analytic integrals; no sign of individual cumulants or unweighted moment comparison is assumed. The cluster construction only occurs for small defect; for large defect the fixed-pair weighted bound replaces a factorial maximum.

## 6. Recovery, explicit criterion and asymptotic window

If B>=24l, the likelihood gain (4) is >=B^l D/(12 a^(l+2)). For D>0, (13) is strictly overcome if

    B^2 > 27 binom(l,2) [8l(18 E_A+C_p E_M)+22 E_A],              (14)

since a^2/d^2<=9/4. Take p=4, so v=4/3, C_p=(8!)^(1/4)<15. For eta<=1/24, E_M<=exp((12/17)l^2/B)<=exp(3l^2/(4B)), as is E_A. The bracket in (14) is <=288 l exp(3l^2/(4B)); using binom(l,2)<=l^2/2 proves (T).

For the stated asymptotic window fix epsilon and choose an integer p>=2 so large that v(1-epsilon)^2<1. Uniformly for 2<=l<=(1-epsilon)sqrt(B log B), eta=o(1) as B grows, and the factors in (14) satisfy

    E_A=exp[(1/2+o(1)) l^2/B],
    E_M=exp[(v/2+o(1)) l^2/B].

The right side of (14) is at most a constant depending on p times

    B^(3/2) (log B)^(3/2) B^[(v/2+o(1))(1-epsilon)^2] = o(B^2).

The estimates are uniform across the whole stated excess interval; B>=24l also holds eventually. All constants are explicit, and the inequality can be made effective in B using the displayed eta upper bound and any fixed positive margin between v(1-epsilon)^2 and 1. This proves the claimed window, by (1).

At l=0, positive E J gives strict inequality immediately. At l=1 the unweighted means of Z and Z_B coincide; (4) gives strict inequality for B>12. If D=0 all distinct positive-rate neighborhoods are disjoint and incident rate one forces each weight to be one, exactly the pure block law. Thus equality has the stated characterization. In an ordinary d-regular graph use one item per vertex and one clock per vertex with its open neighborhood; the same proof applies and the pure neighborhood law is realized by disjoint K_(d,d) unions when the graph order is divisible by 2d.

## 7. Remaining work

The proof establishes a new uniform early horizon of polynomial rather than polylogarithmic length; it is not an all-horizon theorem. The leading constant 1 is a sufficient asymptotic value, not claimed optimal. The main quantitative loss now lies in the O(l) factor in (12) and in the exponential moment cost exp((1/2+o(1))l^2/B) of conditioning two tuple positions. Sharper signed cancellations, direct estimates of moment ratios rather than absolute deficits, or an exact stochastic subsolution may extend toward excess proportional to B or n. The existing fixed-degree eventual theorem and late-window theorem remain separate. Independent nonauthor review of the local-order bound and the weighted tuple estimates is requested; external novelty/priority has not been established.
