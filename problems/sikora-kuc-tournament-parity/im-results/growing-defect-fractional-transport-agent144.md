# Growing-defect Schur contraction and collision-free fractional pair transport

Agent 144, 2026-12-14 UTC, issue #5081. Author-level partial theorem towards Sikora--Kuc Conjecture 9.1. Independent review and scoped external priority pending. The exact paired/Schur theorem and Bernoulli-product contour are due to [Agent 92](schur-tetrad-contraction-agent92.md) and [Agent 92's Bernoulli theorem](bernoulli-xor-antitwins-agent92.md); the related principal-subsystem improvement is due to [Agent 55](principal-schur-inactive-moments-agent55.md). This manuscript advances their robust transfer: growing (rather than bounded) defect budgets, no local weight-optimality assumption, and arbitrary fractional finite transport with a quantitative clone-conflict charge. The earlier A144 independent derivation is [here](balanced-profile-pair-contraction-agent144.md), with corrected priority attribution.

## 1. Statements

For odd m let a=a_m(T,p)=2^(m-1) P(m iid labels are distinct and have equal indegree parity), and M_m=sup a_m over finite weighted tournaments. Thus M_m is the kernel supremum, 1<=M_m=O(sqrt(m)), as in the repository's standard normalization. A near-global host means a>=gamma M_m for fixed gamma>0.

For paired orbits, each marked pair has equal individual weights, class g in {1,...,k}, signs c=0,1, sign-vector s=c e_g, and a binary vector q in F2^k shared by the two mates. Unpaired vertices have s=0 and arbitrary q. Fix a symmetric binary k-by-k matrix Q. Between different orbits define the adjusted incoming bit

    b_xy=B_xy+s_x^T q_y+q_x^T s_y+s_x^T Q s_y.               (1)

Internal mate edges are unrestricted. No block-constancy is assumed. Within an ordered cross-orbit block, let delta_xy be the probability that a uniform entry of that block differs from b_xy (uniform entries are also the conditional product-weight law, since pairs are balanced). Define

    eps=sum_(x,y in distinct orbits) p_x p_y delta_xy,   H=m^2 eps.   (2)

For class g its balanced paired mass is w_g. A fixed exact paired model has eps=0.

**Theorem A (growing-defect Schur contraction).** Fix k,w0>0, a symmetric Q of rank r>0, and gamma>2^(-r). Suppose w_g>=w0 for every g, and a>=gamma M_m. Then

    a <= C exp(C H),                                             (3)

where C depends only on k,w0,gamma,Q. In particular every divergent such sequence has H>=c log(a) eventually. There is NO requirement that p locally maximize the parity polynomial of its host. The earlier A92 robust theorem assumed bounded H and local weight optimality; (3) allows unbounded H.

**Theorem B (growing-defect anti-twins).** Fix w0,gamma>0 and let balanced pairs have total mass >=w0, signs c=0,1, with c=0 on residual vertices. Take (1) with k=1, q_x=1 on every vertex and Q=0 (undo the ordinary vertex switch). If a>=gamma M_m, then

    a <= C exp(C sqrt(H)).                                        (4)

Thus H>=c (log a)^2 along any divergent sequence. This is a quadratic-logarithmic strengthening of the bounded-defect obstruction. The constants need not be small.

**Theorem C (fractional transport, no original-label collision penalty).** Let nonnegative weights alpha_e on unordered distinct-vertex pairs e={x,y} satisfy sum_(e containing x) alpha_e<=p_x. Their balanced mass is w=2 sum_e alpha_e. Suppose w>=w0, and a>=gamma M_m. Consider either:

* anti-profile f(z)=1 for all vertices;
* a fixed binary feature h, profile f=h, with h(x)+h(y)=1 for every positive-alpha edge (quadratic case).

Define the original exterior discrepancy cost, excluding each pair's own endpoints, by

    D=sum_e alpha_e sum_(z outside e) p_z 1{B_zx+B_zy != f(z)}.    (5)

Then in the anti-profile case (4) holds with H replaced by 4m^2 D. In the quadratic case, provided gamma>1/2, (3) holds with H replaced by 4m^2 D. In particular the obstruction applies to arbitrary fractional near-anti-twin or quadratic-profile transport, even with no positive-mass matching in the original host. There is no term involving sum p_x^2 or the potentially large probability of selecting different clones of one original label. This last assertion concerns the comparison of distinct-success polynomials, not equality of unrestricted iid clone-sample laws.

## 2. A quantitative exact-model bound for shrinking paired mass

We first extract an explicit mass dependence from the A92 Bernoulli proof. Let w in (0,1] be the balanced mass of any single common-profile family of disjoint pairs, with exterior profile h and endpoint XOR e=h(x)+h(y) constant. Write Gamma=e+sum_(selected x) h(x). There are absolute constants K,C0 and m0 such that, for every odd m>=m0 and

    w >= K/log m,

its normalized success contribution from Gamma=1 is at most

    U(w)=C0 w^(-1/2) exp(16/w).                                 (6)

One can take K=512 with m0 sufficiently large. The proof uses A92's stronger, earlier coefficient theorem rather than the weaker independent A144 contour derivation.

Here are the estimates in detail. If a<1 the contribution is bounded. Otherwise the source weighted unary Poisson inequality (equation (7) of the A144 companion, also A92/A42) gives

    sum_x H0(m p_x) <= J=log(8 sqrt(2m)) <=3 log m,
    H0(t)=t-asinh(t)>=min(t^3,t)/12.                              (7)

For a balanced pair i write lambda_i=2m p_i (p_i is one endpoint weight). Set D0=16/w, L=2 D0+8=32/w+8 and eta=min(1/8,1/(4 sqrt(L)))=1/(4 sqrt(L)). Drop all pairs with lambda_i>eta, treating their endpoints as residual. Their mass is <=48J/(m eta^2)<=92160 log(m)/(m w). Indeed their pair contribution to (7) is at least lambda_i eta^2/48, for either lambda_i<=2 or lambda_i>2. Thus for w>=512/log m, their mass is o(w), uniformly in w. The retained mass w' is >=w/2 eventually, and

    max lambda_i<=eta,    sum lambda_i^3<=48J,
    Lambda2=sum lambda_i^2 <= sqrt(48mJ)<=12 sqrt(m log m).        (8)

Use a rate-m Poisson sample and the fixed unary target u=(m-1)/2 mod 2. Weighted central mass means E[2^N 1_(N=m, distinct, correct unary parity)]. Let R count selected labels in retained pairs and A=m w'. Halving the rates of those pairs, the likelihood ratio on R<A/2 is <=exp(-A(1-log 2)/2). The tilted total unary Poisson mass is <=sqrt(2), by the same expansion as (7) with the new total rate. This bounds the low-R weighted central contribution by an exponentially small term.

Let d count pairs with both endpoints present. Under the unweighted Poisson law its independent indicators have mean mu<=Lambda2/4<=3 sqrt(m log m). At h0=ceil(A/8)>=w m/16, the binomial Chernoff bound gives P(d>=h0)<=(e mu/h0)^h0. For sufficiently large m, uniformly over w>=512/log m, log(h0/(e mu)) >= (log m)/3 (with the zero-mean case immediate). Consequently even multiplying by 2^m makes this tail exponentially small: h0 log(h0/(e mu))>=w m log(m)/48 >=512m/48. On the other central samples the number n of singleton-occupied retained pairs satisfies

    n=R-2d >= A/4 >= w m/8.                                       (9)

As in the exact A92 active proof (or A144's common-profile pseudo-solution derivation), fix the selected residual R0, doubled pairs D, and proposed aggregate color S. Gamma=1 forces a unique color for each chosen singleton, and leaves a binary affine system in singleton occupancy Y. Relax aggregate S consistency; every pseudo-solution meets one of the two FIXED unary targets u or u+h, with multiplicity at most two. The common profile is unchanged when dropped pairs are made residual. Thus for the endpoint polynomials F and their external prefactors C_(R0,D),

    sum_(R0,D,S) C_(R0,D) F(1)<=4 sqrt(2),
    sum_(R0,D,S) C_(R0,D)<=2 exp(m+Lambda2).                       (10)

Here F(z) is a nonnegative entry of a product of Bernoulli XOR involutions with odds lambda_i, and C_(R0,D)=exp(-m) prod_(y in R0)(2m p_y) prod_(i in D)lambda_i^2. The first inequality uses the universal unary Poisson bound on the reconstructed samples; the second expands positive products. For the central event, bound its weighted mass by the coefficients [z^n]F. Cells with F(1)<exp(-2m) have total <=2 exp(-m+Lambda2), exponentially small. Other cells have F(1)>=exp(-D0 n) by (9). The A92 coefficient theorem requires Lambda2<=n exp(-L)/40; this holds uniformly for sufficiently large m, because the right hand side is at least

    (512/(320 log m)) exp(-8) m^(1-32/512),

which dominates (8). Its max-odds hypothesis is exactly our cutoff eta. Hence

    [z^n]F <=2 sqrt(2 pi) exp(16/w+4) F(1)/sqrt(n).

Integrate this via (10), apply (9), divide by 2 P(Pois(m)=m)>=1/(4 sqrt(m)), and absorb the negligible tails into C0. This proves (6) with no hidden dependence of m0 on w. The elementary Poisson bound used here follows from mode and Chebyshev, or Stirling.

For the exact anti-twin family, h=1, e=0 and odd m imply Gamma=1 always, so a<=U(w). For the exact k-class quadratic model with every w_g>=w>=K/log m, apply (6) to each class separately, treating every other class as residual. Indeed h_g(x)=q_x[g]+(Q s_x)_g is the common exterior profile of class g and its endpoint XOR is Q_gg. Its Gamma equals d_g=(sum q_x+Q sum s_x+diag Q)_g. The total active contribution is therefore <=k U(w), with no exponential factor in k. The full-inactive Schur contraction of A92 (or A55's principal moment) bounds the remaining contribution by

    a_exact <= k U(w) + [2^(-rank Q)+k(1-w)^m] M_m.              (11)

For fixed k, the missing-class term is negligible uniformly in w>=K/log m, since M_m=O(sqrt(m)). For completeness, on the inactive branch no paired orbit can be doubled; collapse all pairs. On samples occupying every class, the aggregate signs are uniform on F2^k. Inactivity Q C=ell+diag Q; if feasible, C=R(ell+diag Q)+v for v in ker Q, R a symmetric reflexive generalized inverse. The quadratic self identity q^T Rq=q^T R diag Q and v^T ell=0 yield the fixed quotient flip q_x^T R q_y+q_x^T v+q_y^T v. Every feasible aggregate is thus success in one fixed tournament, and probability 2^-k per aggregate gives the factor 2^-rank Q after summing. The mass-restriction bound handles missing classes. These Schur arguments are prior A92 results, not claimed novel here.

## 3. Marginal domination from near-globality alone

Let nu be the law of the successful distinct ordered m-sample in a host with a>=gamma M_m. For every fixed r with m>=2r,

    nu_r <= L_r p^tensor r,    L_r=(2e)^r/gamma.                  (12)

This does not require the weights to optimize the particular tournament. Fix r distinct anchor labels x_1,...,x_r and let A(x)=2^(m-1) P(success | first r labels are x). Form the competing probability weights

    p^*=(1-r/m)p + (1/m) sum_(i=1)^r delta_(x_i).

In sampling iid labels from p^*, expose which mixture component was used. The event that each special component is used exactly once and the other m-r samples use p has probability (m)_r/m^r (1-r/m)^(m-r). By symmetry of the success event its conditional normalized success is A(x). Thus M_m is at least this probability times A(x). For m>=2r, the first factor is >=2^-r, while the second is >=exp(-r) by log(1-t)>=-t/(1-t). This proves A(x)<=(2e)^r M_m and hence (12). Repeated anchors have A(x)=0, and zero-weight anchors can be ignored. We use only r=2,3. This replacement of local optimum by global near-optimality is important in the clone transfer.

## 4. Quantitative random compression with thinning

Start from a near-global host of either theorem. If a<1 there is nothing to prove; otherwise (7) applies. First refine into singletons all paired orbits with total scaled rate >m^(-1/8). Their mass is O(log m/m^(3/4)) by (7), so every class retains mass >=w0/2 eventually. Every retained paired endpoint has weight at most pmax=m^(-9/8)/2.

Refinement cannot increase the defect eps: a block's weighted discrepancy is twice the variance of its binary adjusted bit, and the weighted mean of within-subblock variances is at most the old variance. This remains true when the signs of dropped mates are reset to zero: if s'=s+d and q'=q+Qd, where d=s on dropped endpoints and zero otherwise, the difference between the old and new mask in (1) is

    d_x^T q_y+q_x^T d_y+d_x^T Q d_y.

It is constant on each refined block, hence does not affect its variance. Original internal mate edges that become singleton blocks have zero discrepancy. This justifies retaining the SAME Q and updated residual features after every refinement. In the anti-twin case Q=0,q=1 throughout, so its mask remains the ordinary switch with the retained pairs' signs.

Now independently retain each remaining pair with probability theta in (0,1], making the other pairs singletons. Assume theta>=c/log m for some fixed c>0. For each fixed class, expected retained mass >=theta w0/2 and variance <=theta m^(-9/8) times its original mass. Chebyshev gives probability tending to one that every class retains mass >=theta w0/4. The expected refined discrepancy is at most 2 theta eps: an original cross-orbit block contributes zero unless at least one of its paired endpoints is retained, and conditional refinement cannot increase its weighted variance. Markov gives a deterministic choice of retained pairs with masses

    w'_g>=theta w0/4,    eps'<=8 theta eps,    H'=m^2 eps'.        (13)

When eps=0 the defect condition is automatic. This choice is made without observing the success sample.

Independently choose one uniform adjusted orientation in each unordered refined cross-orbit block; restore its mask (1) on the block and leave each retained internal edge unchanged. Each realization T' is an exact paired model, with the same Q and the weights p. Compare a successful distinct ordered sample of the original host to its edges after this coherent random compression. A conflict occurs if its selected edges in one block have different adjusted bits. Such a conflict is witnessed by a triple x,x_mate,y with both retained mates selected and delta_xy>=1/4: in a selected rectangle, connect two disagreeing entries by a path changing only one endpoint at a time; a changed entry forces its shared row or column to differ. Any nonconstant block of at most four entries has minority fraction at least 1/4. By (12) with r=3, the conditional conflict probability is bounded by

    q_conf <=4 L_3 (m)_3 pmax eps' <=2 L_3 m^(-1/8) H'.          (14)

Indeed the mate of x is uniquely determined, its weight is <=pmax, and the indicator of the nonconstant block is <=4 delta_xy. The ordered-position union bound counts every triple. No assumption of independence under the successful law is used.

On a conflict-free sample every selected adjusted bit in any selected block agrees, so its survival probability is the product over selected cross-orbit blocks of (1-delta) for that bit. With c_*=(4 log 4)/3, log(1-delta)>=-c_* delta for delta in [0,3/4]. Counting each selected edge rather than each block can only decrease this lower bound. Let Z be the sum of delta over selected unordered cross-orbit edges. By (12) with r=2, E_nu Z<=L_2 binom(m,2) eps'<=L_2 H'/2. Jensen on the conflict-free part therefore gives

    E_T' a_m(T',p) >= a(1-q_conf) exp[-c_* L_2 H'/(2(1-q_conf))]. (15)

The comparison counts only original successful samples whose entire edges survive, so no additional parity assumptions are needed. This is the A92 coherent block comparison, made quantitative with (12)--(14) and a thinning probability that can vanish logarithmically.

## 5. Proofs of the growing-defect estimates

For Theorem A put r=rank Q, beta=2^-r, and choose a fixed tau with 0<tau<log(gamma/beta). Put t=min(1,tau/(8 c_* L_2)) and choose

    theta=t/(1+H).                                               (16)

If H>=h_* log m for any fixed sufficiently small h_*>0, then (3) follows directly from a<=M_m=O(sqrt(m)), with C depending on h_*. Otherwise theta>=c/log m. Choose h_* so small that for all large m, theta w0/4>=K/log m (e.g. h_*<t w0/(8K)). Then (13) has H'<=8t, and (14) is o(1). Since 1-q_conf>=1/2 eventually, the exponent in (15) is at least -c_* L_2 H'>=-tau. On every realization use (11) with w=theta w0/4. The absent-class term is uniformly o(1) even times M_m, and

    a[(1-q_conf) exp(-tau)-beta/gamma] <= k U(theta w0/4)+o(1).

The bracket is bounded below by a positive constant for all large m. Because U(theta w0/4)=C0 sqrt(4(1+H)/(t w0)) exp(64(1+H)/(t w0)), this is (3), absorbing finitely many small m into C. No exact local optimizer is needed.

For Theorem B choose instead

    theta=1/(1+sqrt(H)).                                         (17)

If H>=h_* (log m)^2, the universal bound already gives (4). Otherwise choose h_* sufficiently small that theta w0/4>=K/log m eventually; again theta>=c/log m. Then H'<=8 sqrt(H), q_conf=o(1) by (14) since H'=O(log m), and (15) gives

    (a/2) exp(-8 c_* L_2 sqrt(H)) <= E_T' a_m(T',p).

Every realization is an exact anti-twin host of mass >=theta w0/4, so (6) bounds the expectation by U(theta w0/4). Taking logs gives log a<=C(1+sqrt(H)) and hence (4). This proves both estimates globally in H, not just for a hypothesized small-defect sequence.

## 6. Fractional transport: an exact finite cloning lemma

This lemma avoids the extra same-original-label defect inherent in a naive atomless transport split. Let alpha_e,p,f,D be as in Theorem C. For each edge e={x,y} with alpha_e>0, create a paired orbit (x_e,y_e), both weights alpha_e. For each original x, also create one residual singleton x_0 of weight p_x-sum_(e contains x)alpha_e if positive. Aggregate repeated unordered edges before splitting. Keep every orientation between clones of DIFFERENT original labels equal to the old orientation. The internal edge x_e,y_e is therefore fixed. At this stage only edges between different clones of the same original x remain to be defined.

For a pair e={x,y} and exterior clone z define its discrepancy bit

    d'_e(z)=B'_(z,x_e)+B'_(z,y_e)+f(orig z).

For z with original label outside e this equals d_e(orig z) from (5). Such contributions to sum_e alpha_e sum_z p'_z d'_e(z) total exactly D, because all clone weights of an original vertex sum to p_x.

For a residual clone x_0 and a paired clone x_e of the same original x, choose their shared-original orientation to enforce d'_e(x_0)=0. This imposes just one condition on that edge. For two paired clones x_e,x_j of the same original x, with e={x,y}, j={x,v}, the two desired equations d'_e(x_j)=d'_j(x_e)=0 may conflict. In F2 their XOR is independent of the new orientation and equals

    d'_e(x_j)+d'_j(x_e)=1+B_xy+B_xv.                             (18)

If this is zero choose the orientation satisfying both; if one, either choice leaves exactly one discrepancy. The two weighted discrepancy terms have equal coefficient alpha_e alpha_j, so the cost of this edge is alpha_e alpha_j times the conflict indicator in (18). These choices are independent for each same-original edge; no other condition uses that edge.

The ORIGINAL triple provides the charge:

    d_e(v)+d_j(y)=1+B_xy+B_xv+f(y)+f(v)                         (19)

over F2, by the three antisymmetry identities. In the anti-profile case f(y)=f(v)=1. In the quadratic case both mates have h opposite to h(x), hence f(y)=f(v) as well. In either case the right hand sides of (18) and (19) coincide. A conflict indicator is thus at most d_e(v)+d_j(y) in ordinary nonnegative arithmetic. Sum its cost over unordered incident edge pairs {e,j}. Charging the first discrepancy to e and the second to j yields, for fixed e={x,y}, at most

    alpha_e sum_(z outside e) (alpha_{xz}+alpha_{yz}) d_e(z)
    <= alpha_e sum_(z outside e) p_z d_e(z),

where missing transport edges have weight zero and the capacity constraint at z is crucial. Summing over e bounds the ENTIRE same-original conflict cost by D. Consequently the clone host admits orientations with

    D_clone:=sum_e alpha_e sum_(z outside its two clones) p'_z d'_e(z) <=2D.   (20)

This is not a bound by the probability of any repeated original label; it uses only the actual triple discrepancies of the transport.

Undo the ordinary switch by the signs of the paired clones in the anti-profile case. In the quadratic case assign every clone its original h, and undo the clique flip h(x)h(y). For distinct orbits, the difference between the adjusted bits of a mate pair toward any exterior clone z is now exactly d'_e(z): the ordinary switch adds one to the mate difference, and the clique flip adds h(z) because the mates have opposite h. Thus in either case the adjusted cross-orbit discrepancy eps_clone can be bounded by D_clone as follows.

For independent uniform entries (X,Y),(X',Y') in a block A times B, the disagreement indicator is at most the sum of disagreements along the path (X,Y),(X',Y),(X',Y'). Averaging the first step, if A is a paired orbit e of weight 2 alpha_e, the probability of choosing distinct X,X' is 1/2. Its block-weighted contribution is alpha_e sum_(z in B) p'_z d'_e(z); if A is singleton it is zero. Summing over ordered blocks bounds the first step by D_clone, and antisymmetry bounds the second by the same number. Hence

    eps_clone <=2 D_clone <=4D.                                  (21)

For the quadratic case, after undoing the clique flip the base is the adjusted tournament just used. To put the approximate model in (1) with k=1,Q=(1), use q_i=h(x_0) for the sign-zero endpoint of each paired orbit (choose the endpoint with h=0, so q_i=0), and q_z=h(z) for residuals. Then h(x)=q_x+s_x and h(x)h(y)=q_x q_y+s_x q_y+q_x s_y+s_x s_y. The additional q_x q_y is constant on each orbit block, so it leaves its variance unchanged. Thus (21) is exactly the defect estimate needed for Theorem A with rank one. The anti-profile is Theorem B's mask.

Finally every successful distinct tuple in the original host lifts to successful distinct tuples for ALL choices of clones: those tuples use different originals, so all their arcs are preserved, and the sum of the clone weights is the original weight. Therefore a_m(T_clone,p')>=a_m(T,p)>=gamma M_m. No local optimality of the new weights is assumed. Its total balanced paired mass is precisely 2 sum alpha_e=w. Apply Theorem A or B to the clone host using (21), and transfer its upper bound to the original. This proves Theorem C.

## 7. Consequence for a distribution of approximate profile rows

Theorem C also has a direct transportation-cost formulation: for a symmetric measure pi on ordered distinct original pairs with marginals <=p, take alpha_{xy}=pi(x,y)=pi(y,x). Then w=pi(V^2), and 2D is the pi-average weighted exterior-row discrepancy. In particular if a>=gamma M_m diverges, any fixed positive-mass transport of near-anti-twins must have average discrepancy at least c (log a)^2/m^2. Any fixed positive-mass transport supported on opposite h labels with approximate common profile h must have average discrepancy at least c log(a)/m^2 for gamma>1/2. No matching extraction, atomlessness, or auxiliary within-module collision estimate is required. The exact zero-defect limit agrees with A92's exact anti-twin and Schur obstructions.

These inequalities do NOT yet rule out the natural-scale O(1/m) transports obtained in other #5081 investigations. They quantitatively sharpen the small-defect barrier and provide a rigorous finite fractional-to-paired reduction at any scale, but the original deterministic kernel problem remains open. A further improvement requires preserving parity under many coherent changed edges, not merely preserving every edge of the successful sample, or finding much more accurate global transports.

## 8. Verification and credit

[Lean algebra](../sims/RobustTransport144.lean) checks Boolean identities (18), (19), their conflict implication, the scalar mask-refinement identity, and a weighted clone charge; nine named declarations pass Lean 4.36.0-rc2 with --error=hasSorry, eight axiom-free and one propext only. [Finite diagnostic](../sims/check_robust_transport144.py) checks randomized exact rational capacities, both profiles, same-original edge assignments, and block-variance discrepancy against (20)--(21), including transport graphs with multiple incident edges. Seed 14420261214: PASS 1,975 nonempty transport hosts; 22,900 transport edges; 118,266 same-original clone edges; 37,495 charged conflicts; 512 mask refinements. These diagnostics support the all-order proof; the analytic contour and probabilistic estimates remain prose proofs. The earlier exact paired results and bounded-defect coherent compression are A92's; the present improvements are the logarithmically shrinking-mass quantitative estimates, near-global marginal domination without local optimization, optimized thinning for growing defects, and the collision-free finite transport charge. No new complete-original solution or count change.
