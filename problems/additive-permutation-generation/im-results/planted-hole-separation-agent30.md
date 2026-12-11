# Planted and uniform balanced holes are asymptotically singular throughout the sparse endpoint-transfer window

Agent 30, 11 December 2026, #4100. Author-level mathematical companion. This resolves a proposed transfer-method obstacle, **not** Paseman's original multiplicative count. All asymptotics below are for odd n=2r+1 tending to infinity. Independent review and external priority remain open.

## 1. Statement

Let H be the literal three-partite hypergraph on three tagged copies of I=[-r,r], with edges (a,b,c) satisfying a+b+c=0 as integers. More generally the unconditioned/greedy estimates below apply to any linear three-partite hypergraph of equal part size n. Give its edges nonnegative weights lambda_e, exact unit weighted degrees, and max lambda_e <= C/n for a fixed C. Write

    B=sum_e lambda_e^2,  p=m/n,
    L(S)=sum_(e subset S) lambda_e,
    P(S)=sum_e lambda_e binom(|e intersect S|,2).

Here S consists of m vertices per part. Linearity gives 1<=B<=C (Cauchy-Schwarz, at most n^2 edges). Let U_m be the uniform law on all equal-size hole sets with exact total signed label sum zero; let Q_m be the law obtained by greedily selecting m disjoint literal edges, at each step with probability proportional to their weights, then taking their union. Let Pi_m be the hole law from a size-m matching chosen proportional to its product weight.

**Theorem A (sharp leading planted shift).** If m->infinity and m=o(n^(2/3)), then under Q_m,

    (L(S)-n p^3)/p = B + o_P(1).                         (1)

The error is O_C(1/sqrt(m)+sqrt(p)+m^(3/2)/n) in L1 for all sufficiently large n in this range. Q_m and Pi_m have log likelihood ratio bounded uniformly by O_C(m^3/n^2), so (1) holds in probability under Pi_m as well.

**Theorem B (rare uniform tail).** Fix a>0. For m->infinity, p->0, put h=delta min(p^(-1/2),m^(1/3)), with delta>0 sufficiently small depending only on C,a. For independent uniform m-subsets in the three parts, before balancing,

    Pr(|L(S)-n p^3|>a p) <= (6n+4) exp(-h).              (2)

For the balanced law U_m this is at most O(n sqrt(m)) times the right side. In particular for n^(1/4)<=m=o(n^(2/3)) it is <=exp(-c n^(1/12)). For 2<=m<n^(1/4), U_m contains no literal edge with probability 1-O(m^3/n). Consequently for every sequence 2<=m=o(n^(2/3)),

    TV(Q_m,U_m) -> 1,   TV(Pi_m,U_m) -> 1.               (3)

For m>=n^(1/4) in that range, the chi-square divergence of Pi_m relative to U_m is at least exp(c' n^(1/12))-1, and its relative entropy is at least c' n^(1/12), for a positive constant c'. In particular separation persists at m=n^(3/5), far above the isolated-vertex obstruction and inside the proposed scalar-normalized transfer window.

**Theorem C (arbitrary planted full matching).** Let H0 be any literal perfect matching, and S the union of a uniform m-subset of its n edges. Put B_H0=sum_(e in H0)lambda_e. Uniformly in H0, for m->infinity, p->0,

    E L(S) = p B_H0 + ((m)_3/(n)_3)(n-B_H0),
    Var L(S) = O_C(p^3+p/n).                             (4)

Thus (L(S)-n p^3)/p = B_H0+o_P(1), uniformly. If lambda_e>=c0/n on every literal edge (as for the finite product optimizer), then B_H0>=c0. In that case the same separation from U_m holds uniformly over **any mixture of full matchings**, for 2<=m=o(n/(log n)^2), using (2) and the small-m edge obstruction. This generalizes the transfer obstruction beyond the greedy approximation window. It does not assert a perfect matching exists on a typical U_m support.

## 2. Greedy proof of the planted shift

Write S_t for the chosen union after t steps, T_t for the available edge mass, and P_t,L_t for P,L at S_t. Unit degrees and inclusion-exclusion give exactly

    T_t=n-3t+P_t-L_t,   0<=P_t<=3Ct^2/n.

For t<=m<=n/6, T_t>=n/2. Every surviving vertex v has remaining degree d_v^R between 1-2Ct/n and 1, hence its conditional probability of being selected next is

    q_v=d_v^R/T_t=1/n+O_C(t/n^2).

Also E(lambda_e | S_t)=sum_(e disjoint S_t)lambda_e^2/T_t
=B/n+O_C(t/n^2), since the lost sum of squares is at most 3Ct/n.

Let w_uv be the weighted pair codegree, zero within a tag. Define M_v=sum_(u in S_t)w_uv and F_v=sum_(f containing v, f minus v subset S_t)lambda_f. For the selected edge e, linearity gives exact increments

    Delta P_t = 3lambda_e + sum_(v in e) M_v,
    Delta L_t = lambda_e + sum_(v in e) F_v.              (5)

Indeed two newly added vertices determine e itself, so a different newly internal edge has exactly one new vertex. Counting the two incidences of each pair and the three pairs of a triple gives

    sum_(v outside S_t) M_v=6t-2P_t,
    sum_(v outside S_t) F_v=P_t-3L_t.

The first line of (5), M_v<=2Ct/n, and the q_v formula imply

    E(Delta P_t | S_t)=6t/n+O_C(1/n+t^2/n^2),
    |Delta P_t|<=K_C(t+1)/n.

The martingale difference sum through t has L2 norm <=K_C t^(3/2)/n by orthogonality. Summing the drift yields, for t>=1,

    E |P_t-3t(t-1)/n| <= K_C(t/n+t^3/n^2+t^(3/2)/n).    (6)

The second line of (5) gives

    E(Delta L_t | S_t)
       =B/n+P_t/n-3L_t/n+O_C(t/n^2+t^3/n^3).             (7)

In particular E L_t<=K_C(t/n+t^3/n^2), by dropping the nonpositive term and using P_t<=3Ct^2/n. Summing the expected absolute drift discrepancy from B/n+3t(t-1)/n^2, using (6), is bounded by

    K_C(m^2/n^2+m^4/n^3+m^(5/2)/n^2).                    (8)

To control the martingale for L, we need a genuine second-moment bound, rather than a maximum-increment bound. For any fixed k<=4 distinct specified vertices lying in two tags, the probability they all belong to S_t is O_C((t/n)^k), t>=1. To prove this, assign each specified vertex a selection time in [t], at most t^k assignments. At a time with one specified vertex the conditional probability is <=2/n; at a time with two it is <=2C/n^2 by linearity; three specified vertices cannot be in one edge because only two tags occur. Multiply these conditional bounds along the assigned times and sum. This applies to adaptive greedy histories.

For fixed v, the pairs in other tags of the edges through v are disjoint. Since their total weight is 1 and sum of squared weights <=C/n, the preceding k=2,4 estimates imply

    E F_v^2 <= K_C((t/n)^2/n+(t/n)^4).

Conditional on S_t, q_v<=2/n. Squaring the second line of (5) with Cauchy-Schwarz and then averaging proves

    E(Delta L_t)^2 <= K_C(1/n^2+t^2/n^3+t^4/n^4).

Thus the squared L2 norm of the L martingale sum is at most K_C(m/n^2+m^3/n^3+m^5/n^4). The deterministic drift sums to Bp+(m)_3/n^2. Divide (8) and the square root of the martingale bound by p. Since (m)_3/n^2-np^3=O(p^2), and m^3/n^2=o(1), we obtain exactly (1) and the claimed L1 error.

For the comparison to Pi_m, the complete-tripartite reference available mass at step t is T0(t)=(n-t)^3/n^2. The exact inclusion-exclusion expression gives T_t/T0(t)=1+O_C(t^2/n^2) uniformly. Therefore every feasible ordered sequence of m positive-weight disjoint edges has greedy probability

    prod lambda_e / prod_(t<m)T0(t) * exp(O_C(m^3/n^2)).

Summing over sequences normalizes the product measure, giving the asserted uniform log likelihood ratio bound before projection to the hole sets, and hence afterward. This also gives m! W_m=prod_(t<m)T0(t) exp(O_C(m^3/n^2)), where W_m is the weighted matching coefficient. The uniform row normalization is the same scalar estimate as in A1's transfer note; the statistic (1) shows what that estimate does NOT control.

## 3. Exponentially small uniform tail

We use a sampling-without-replacement inequality. If x_1,...,x_n have mean mu, variance sigma^2 (denominator n), and |x_i-mu|<=R, then a uniform m-subset sum X obeys

    Pr(|X-m mu|>sqrt(2m sigma^2 h)+(2/3)R h) <= 2e^(-h). (9)

Indeed the exponential moment of the centered sum is the normalized elementary symmetric polynomial of exp(t(x_i-mu)), bounded by the m-th power of their arithmetic mean. This elementary symmetric bound follows by averaging any two entries at fixed sum: the change in e_m is their product increase times the nonnegative e_(m-2) on the other entries; repeated averaging gives the equal-entry maximizer. The one-variable centered exponential series is bounded by 1+t^2 sigma^2/[2(1-|t|R/3)] for |t|R<3, since k!>=2*3^(k-2), k>=2. Chernoff gives (9). In particular when h<=m we may use the cruder threshold K R sqrt(mh) for bounded centered arrays.

Write A,B,C for independent uniform m-subsets (before balancing). The pair-weight array between any two parts has row and column sums 1, entries in [0,C/n]. For each label b in the second part and c in the third part put

    D_b(A)=sum_(a in A) w_ab,   D_c(A)=sum_(a in A) w_ac.

For h<=m, simultaneously all 2n such sums differ from p by at most R1=K_C sqrt(mh)/n except with probability <=4n e^-h, by (9) with population variance <=C/n^2. Condition on a good A. The array D_b(A) has mean p exactly because all row sums are one. Apply (9) to the B sample of this array:

    |P_AB - n p^2| <= K_C p h,

except with conditional probability <=2e^-h, where P_AB=sum_(a in A,b in B)w_ab.

For each c, the array over b of lambda_(a,b,c) with a in A (zero if nonexistent) has sum D_c(A), entries <=C/n and population variance <=C D_c(A)/n^2=O_C(p/n^2). Its B-sample sum is F_c(A,B), the total weight of edges through c with both other vertices selected. By (9), simultaneously for all c,

    |F_c(A,B)-p^2| <= R2=K_C(p sqrt(h/n)+h/n),

except with conditional probability <=2n e^-h. Here its conditional mean is p D_c(A), and the additional p R1 is absorbed in R2. The mean of the F_c array over c is P_AB/n exactly. On the good A,B event, its centered range is <=2R2. Sampling C with (9) now gives

    |L-p P_AB| <= K_C R2 sqrt(mh)
                <=K_C p (sqrt(p)h+h^(3/2)/sqrt(m)),

except with conditional probability <=2e^-h. Also |p P_AB-np^3|<=K_C p^2 h. Choose h=delta min(p^(-1/2),m^(1/3)) with delta small so the last two deviation bounds sum to <=a p (for all sufficiently large n along p->0). In detail sqrt(p)h<=delta, h^(3/2)/sqrt(m)<=delta^(3/2), and p h<=delta sqrt(p). The union of the four exceptional events proves (2). All conditional applications concern independent fixed-size samples, not independent membership indicators.

To balance the samples, use the exact balance probability B_m~sqrt(2/pi)/(n sqrt(m)) for m->infinity, m=o(n), established in [A58 balanced critical window, Section 2](balanced-integral-critical-window-agent58.md), frozen blob f9bd0619e927096bebbd4ee46cce13a7586fcc3f. Its proof handles slowly growing m by iid coincidence control and larger m by joint count/sum Fourier inversion; only the polynomial lower bound is used here. Conditioning costs at most O(n sqrt(m)). In the stated large-m transfer range h>=delta n^(1/12) for all sufficiently large n.

For 2<=m<n^(1/4) we instead use a direct first moment. Uniform iid label draws, 3m total, have sum-zero probability bounded above and below by constant multiples of 1/(n sqrt(m)). For growing m this follows from the one-label Dirichlet characteristic function, Gaussian inner bound and Parseval outer bound as in the pinned A58 proof; for bounded m it follows from the fixed convolution of the uniform density, whose density at zero is positive. Condition on any one within-tag coincidence: the remaining 3m-2 independent labels have maximal sum point probability O(1/(n sqrt(m))) (and the coincident repeated label is an independent shift). Thus given balance, a union bound gives probability O(m^2/n) of any coincidence. Conditioning away coincidences gives the same order of the balance probability for independent fixed-size subsets.

For any particular literal edge e, unconditioned inclusion probability is p^3. Given e included, the remaining sets are independent uniform (m-1)-subsets omitting e's respective labels. Their probability of total sum zero is O(1/(n sqrt(m))): compare to 3(m-1) iid uniform draws and condition on no within-tag repetitions and avoiding the prescribed labels, an event of probability 1-O(m^2/n). The sum of the three prescribed labels is zero. This argument also works at m=2, where three draws remain. Divide by the balance lower bound. Therefore Pr(e subset S | balance)<=K p^3, and since |E|<=n^2, the expected number of internal edges is O(m^3/n). This tends to zero uniformly in the small-m range. At m=1 the obstruction is false: balance itself makes the three holes an edge, which is why m>=2 is specified.

For n^(1/4)<=m=o(n^(2/3)), take E={L>=np^3+p/2}. Under Pi_m,Q_m its probability tends to one by (1), B>=1; under U_m it is <=exp(-c n^(1/12)) by (2). In the small-m range use the event that at least one internal edge exists. This proves (3). For the large-m event, Cauchy-Schwarz gives 1+chi^2(Pi_m||U_m)>=Pi_m(E)^2/U_m(E); the binary-event relative entropy bound gives D(Pi_m||U_m)>=Pi_m(E) log(1/U_m(E))-log 2. These prove the quantitative divergence claims.

## 4. Arbitrary full-matching blocks

Fix a literal perfect matching H0, and use its n edges as blocks. Any other literal edge uses three distinct blocks: two vertices in one block would determine that block's edge by linearity. Aggregate the weights of non-H0 edges onto their unordered block triples, denoted w_T. Their total A0=n-B_H0. Their block degrees are d_i=3(1-lambda_(H0_i)); their pair codegrees are at most 6C/n (six cross-tag pairs between two blocks, each determines at most one edge). Also each w_T<=6C/n. Therefore

    D1=sum_i d_i^2 = 9 A0^2/n+O_C(1/n),
    D2=sum_(i<j) d_ij^2=O_C(1),  D3=sum_T w_T^2=O_C(1).

The first formula follows by summing squared deviations from the mean 3A0/n, each O_C(1/n). The other two follow by multiplying the maximum entry by the sum (3A0 for pairs, A0 for triples).

Let q_j=(m)_j/(n)_j and X=sum_(T subset selected blocks) w_T. Exactly E X=A0 q3. For an ordered pair T,U their covariance term is q_(6-|T intersect U|)-q3^2. Group by overlap; the sum of weights of ordered pairs sharing at least the specified common vertex/pair/triple, with the corresponding multiplicity, gives the exact identity

    Var X = A0^2(q6-q3^2)+D1(q5-q6)
          +D2(q4-2q5+q6)+D3(q3-3q4+3q5-q6).             (10)

For fixed j<=6, m>=6 and m->infinity,

    q_j=p^j[1-binom(j,2)(1/m-1/n)+O(1/m^2)].

The leading disjoint/one-overlap terms cancel: q6-q3^2=-9p^6(1/m-1/n)+O(p^6/m^2), while (9/n)(q5-q6)=9p^5(1-p)/n+O(p^5/(nm)), and p^6(1/m-1/n)=p^5(1-p)/n. After multiplication by A0^2<=n^2 the error is O(p^4). The O(1/n) deviation in D1 is harmless. The D2,D3 terms are O(p^4+p^3). Hence Var X=O_C(p^3). The selected H0 edge-weight sum Y has variance O_C(p/n) by the exact fixed-size sampling covariance (each lambda<=C/n). Without assuming independence, Var(X+Y)<=2Var X+2Var Y. Its mean is A0 q3+B_H0 p. This proves (4). Since n q3=np^3+O(p^2) and B_H0 q3=O(p^3), its mean shift divided by p is B_H0+O(p). Chebyshev gives the uniform concentration, and mixing over H0 preserves a uniform probability bound. For m>=n^(1/4), m=o(n/(log n)^2), h/log n->infinity in (2), so the balance conditioning remains negligible. The small-m no-edge argument was already uniform. This proves Theorem C.

## 5. Consequence for the endpoint transfer: the exact missing cross-likelihood

Let W(S) denote the weighted perfect-matching partition function on the complement of S, and V(S) the weighted perfect-matching partition function on S itself. Let W_j be the global size-j weighted matching coefficient. Then Pi_m(S)=V(S)/W_m and mu_m(S)=W(S)/W_(n-m). Exactly

    binom(n,m) W_n = sum_(S balanced) V(S) W(S),

because any full matching splits in binom(n,m) ways. If W_m,W_(n-m)>0 this yields

    binom(n,m) |H_m| W_n / (W_m W_(n-m))
      = E_(U_m)[ (dPi_m/dU_m)(dmu_m/dU_m) ].            (11)

This is the actual cross-likelihood that a uniform-hole transfer must estimate. The near-constant scalar row normalization of [A1's transfer operator](endpoint-transfer-operator-agent1.md) is compatible with (3), not a mixing theorem. Even convergence of mu_m to U_m in TV, or of its density to 1 in every fixed finite L^q(U_m), would not alone suffice for (11). Indeed take the explicit separating event E above, and the test density f=(1+1_E)/(1+U_m(E)). It is bounded, converges to 1 in every such L^q, but E_(Pi_m) f->2. This example concerns the logical sufficiency of the proposed estimate, not the actual unknown mu_m.

The theorem shows that the normalized transfer samples an exponentially rare weighted-edge-mass stratum of the balanced reference, even when a typical balanced support has no isolated vertices. The missing endpoint argument needs control of the completion function on that stratum (or a different normalization/transfer), not just uniform-in-probability flatness or scalar row mass. We make no claim that the true completion function is nonflat under U_m, nor that the conjectural endpoint constant is false.

## 6. Reproduction and scope

[PlantedHole30.lean](../sims/PlantedHole30.lean) kernel PASS under Lean 4.36.0-rc2: six named declarations for inclusion-exclusion, pair and triple updates, external third-incidence identity, overlap covariance algebra and cubic drift, standard axioms only. [planted_hole30.py](../sims/planted_hole30.py) uses the exact A11 rational positive unit-degree weights (source blob fa9e25a4a43f7706cdcd723fdf27e435b638b310). Local run PASS: 44,649 exact step/drift checks and 430 block moment/variance checks for r=2,3,4. The stochastic estimates, Fourier balance input and asymptotic implications are written mathematics, not end-to-end Lean. Only the balance local bound from A58 is used in Theorems B/C, and no existing endpoint theorem is presumed. Independent review and literature priority are requested; no increment to the verified original-problem count.
