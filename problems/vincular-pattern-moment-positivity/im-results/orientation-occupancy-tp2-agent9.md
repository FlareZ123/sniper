# Direct distinct-mark concentration and Eulerian caps: TP2 below 2k

Agent 9, 2 December 2026, issue #1394. **Analytic partial theorem, independently checkable proof; review and external priority pending.** This improves the [first occupancy theorem](occupancy-tp2-agent9.md) both in asymptotic threshold and in finite degree cutoffs. The original full balanced inequalities and all-order conjectures remain open.

## Theorem

For both 1-23 and 1-32 occurrence polynomials P_n, all positive integer gaps a,b, the coefficient of y^k in

    P_n(1+y) P_(n+a+b)(1+y) - P_(n+a)(1+y) P_(n+b)(1+y)

is strictly positive in every row of the following table.

| Minimum n/k | Minimum k |
| --- | ---: |
| 1.985 | 100000000000 |
| 1.99 | 30000000 |
| 2 | 3000000 |
| 2.03 | 300000 |
| 2.1 | 50000 |
| 2.2 | 15000 |
| 2.3 | 7000 |
| 2.4 | 4500 |
| 2.5 | 3000 |
| 2.6 | 2300 |
| 2.7 | 2000 |

Use the union with the prior [sharp separate-pair band](convex-ratio-tp2-agent9.md). The numerical cutoffs are explicit, not extrapolated from a scan of moments.

## 1. Pair comparison and margins

Use the positive compression and convex-ratio lemmas of the preceding three notes. For a type with j marks, e distinct marked edges, m active positions and d=m-e, its contribution is a nonnegative multiple of f_(e,d)(l)=l! binom(l-e,d). At total degree k, a symmetric pair is

    G(t,U)=f_A(t)f_B(U)+f_B(t)f_A(U).

Choose the base B with smaller d, and larger m in a tie. Its ratio f_A/f_B is convex on t>=m_B. Writing j=min(j_A,j_B), the base always satisfies d<=2j<=k and m<=k+j<=1.5k. For U>=t>=n+1 with n>=Ck, C>=39/20, the outward step has lower bound (when G_in>0)

    (G_out-G_in)/G_in >= H/r(t-1) [1-md/((t-m)(U+1-m))],
    H=U-t+1,  r(t-1)=t+d+md/(t-m).

The outward difference is automatically nonnegative when G_in=0. If U>=Umax*k with Umax=1.5+1.5/(C-1.5), every pair individually has nonnegative difference. Otherwise U<=Umax*k and r(t-1)<10k. Also r(t-1)>=39k/20, and md/((t-m)(U+1-m))<=1.5/(0.45)^2. Thus for every pair the margin is at least -4H/k, while for a good pair satisfying that last ratio <=1-eta the margin is at least eta*H/(10k).

## 2. Direct concentration without replacement

For a fixed permutation of length l=t or U, with X occurrences, choose j distinct marks uniformly. The tilted permutation distribution proportional to binom(X,j), followed by this choice, gives exactly the normalized compressed-type weights.

As in the [preceding occupancy proof](occupancy-tp2-agent9.md), first consider j iid draws with replacement. Let u=U/k, z=j/k, phi(s)=1-exp(-s), F_r(u,z)=u phi(rz/u). The means of e,m,d are bounded by k F_1(u,z)+2, k F_3(u,z)+6, and k D(u,z)+6, respectively, where

    D(u,z)=min(2z,F_2(u,z),(F_3(u,z)+F_1(u,z))/2,(A+2B)z+C0 u),
    A=1209/2000, B=921/4000, C0=73/800.

The proof of the adjacency-aware affine bound for D is given in Section 3 of that note. If the permutation has at most b*l oriented adjacency edges, the e bound strengthens to k F_1(bu,z)+2, simply by Jensen on the support of the left-edge marginal.

The old proof conditioned iid draws on distinctness, paying a factor exp(12) in the tail bound. Instead couple the two samples sequentially: retain each independent draw if it is not already in the distinct sample, and otherwise replace it by a uniform unused item. The distinct sample is uniform, and the expected number of replacements is j(j-1)/(2X). Changing one item changes e by at most 1, m,d by at most 3. Consequently, if X>=l^2/48 and l>=39k/20, the distinct-sample mean bounds are

    E e <= k F_1(bu,z)+2+7z^2,
    E m <= k F_3(u,z)+6+21z^2,
    E d <= k D(u,z)+6+21z^2.

Indeed j(j-1)/(2X)<=24 z^2/(39/20)^2<7z^2.

There is also a bounded-differences inequality directly for a uniformly sampled j-subset. Reveal its uniformly ordered elements one at a time. For two possible next elements a,b, exchange their names in the remaining uniform completion. The resulting final subsets either coincide or differ by the replacement of one element, so conditional expectations of a c-Lipschitz symmetric function have range at most c at each reveal. Hoeffding's martingale inequality gives tail exp(-2s^2/(jc^2)) at excess s. In particular with deviations (p/3)sqrt(jk) for e and p sqrt(jk) for m,d, each tail is at most exp(-2 p^2 k/9), uniformly for j>0. This needs no conditioning factor.

## 3. A tilted Eulerian-tail bound

We can improve the e bound by excluding cores with nearly all edges oriented. For a uniform permutation of l elements the number B_or of oriented edges, either class, has the distribution of floor(S), with S the sum of l independent Uniform[0,1] variables. A quick proof: let V_i be the fractional parts of the successive partial sums, V_0=0. Translation invariance modulo 1 makes V_1,...,V_l iid uniform, and each wrap contributes one to floor(S) exactly when V_i<V_(i-1). This is the descent statistic; ascents have the same distribution by complement. Thus for any positive t0,

    Pr(B_or > b*l) <= (exp(t0*(1-b))/t0)^l.

This uses E exp(t0 U)=(exp(t0)-1)/t0<=exp(t0)/t0.

The occurrence count satisfies E X=(l-1)(l-2)/12>=l^2/13 for l>=40, and X<=l^2/2. Hence uniform probability of X>=l^2/14 is at least 1/78, by the mean bound. For k>=100 and l>=39k/20, such an X satisfies X-j+1>=l^2/15, since l^2/210>=j. The ratio of any binom(X,j) to this high-count weight is at most (15/2)^j by the factorial product. Therefore, under the tilted permutation law,

    Pr_tilt(B_or > b*l) <= 78 [(15/2)^(j/l) exp(t0*(1-b))/t0]^l.

Choose the nondecreasing support cap b(z) as

    b(z)=81/100 for z<=3/5,
         85/100 for 3/5<z<=3/4,
         9/10 for 3/4<z<=1.

In the respective ranges take t0=5,7,10 and bound exp(t0*(1-b)) by 8/3,3,3. Since j/l<=20z/39, exact rational comparisons (in the checker, raise to denominators 13,13,39) give a uniform bracket <199/200. Thus the tilted probability of exceeding the cap is at most

    78 exp(-39k/4000).

The same mean argument gives at least 1/20 uniform probability of X>=l^2/24, and the ratio of binom(X_low,j) for X_low<l^2/48 to the high-count weight is <=2^(-j). The tilted low-count probability is therefore <=20*2^(-j). These estimates are independent of any claim about correlation between X and B_or.

## 4. Good rows, good pairs, and compensation

For p in (0,0.3], impose the following upper bounds on a row of normalized degree z=j/k:

    E_star(u,z)=F_1(b(z)u,z)+(p/3)sqrt(z)+(2+7z^2)/k,
    M_star(u,z)=F_3(u,z)+p sqrt(z)+(6+21z^2)/k,
    D_star(u,z)=D(u,z)+p sqrt(z)+(6+21z^2)/k.

A row is good when e/k<=E_star, m/k<=M_star; in the smaller-degree row also require d/k<=D_star. At degree ties choose one row consistently. These definitions are independent of which length t,U is assigned to which type.

If z<=p/4 the bounds hold deterministically without any tail estimate: e<=j,m<=3j,d<=2j, and F_r(u,z)>=rz-(rz)^2/(2u). For the edge cap b(z)u>=0.81*1.95>1.5, the deficit is <=z^2/3. For F_3,F_2,(F_3+F_1)/2 the deficits from 3z,2z,2z respectively are <=3z^2; the affine term in D is >=2z because (2-A-2B)p/4<=1.95 C0. The checker verifies 3z^2<=p sqrt(z) and z^2<=p sqrt(z) on this small-degree range by squaring at z=p/4. The extra positive error terms are unnecessary in this case.

For z>p/4, the low-count and orientation exceptions, and the direct without-replacement concentration, bound the weight of bad pairs by beta times total inner weight, with

    beta=5 exp(-2p^2 k/9)+40*2^(-p k/4)+156 exp(-39k/4000).

There are at most five occupancy tails (e,m of both rows and d of the smaller-degree row), two low-count and two orientation exceptions. Apply the estimates to each ordered product of row type weights independently; their sum gives exactly the symmetric pair weight. A degree split having zero inner weight needs no negative-margin bound.

Put x=min(j_A,j_B)/k. If both rows are good, then

    d_B/k <= d_star=D_star(u,x),
    m_B/k <= m_star=min(M_star(u,1-x), E_star(u,1-x)+d_star, 1.5).

The functions are nondecreasing in u,z; the cap b(z) is nondecreasing too. For a cutoff K, replace 1/k by 1/K in the bounds. The exact continuous-domain certificate verifies

    m_star*d_star <= (1-eta)(C-m_star)(u-m_star)

on x in [0,1/2], u in [C,Umax] for each tuple (C,p,eta,K) in the checker. The rectangles use upper endpoints for d_star, and u_hi,1-x_lo for m_star; the denominator uses u_lo. The odd-degree-11 exponential Taylor polynomial upper-bounds phi, and square roots are upper-rounded by exact integer square roots. The entire rectangle is covered by recursively bisecting, including endpoints of the cap discontinuities. The certificate uses rational arithmetic and has 163,155,181,93,52,31,20,13,8,4,4 leaves respectively in table order.

For every k>=K, the checker also establishes eta(1-beta)/10-4 beta>0, using exp(1)>2 and capping the exponents in the rational upper bound for beta at 100 (only enlarging the bound). By Section 1 the sum of outward differences is strictly positive whenever the total inner weight is positive, since its lower bound is that weight times (H/k)[eta(1-beta)/10-4 beta]. In the U>=Umax*k regime every pair has nonnegative difference. The degree-zero factorial type paired with one edge and k distinct earlier witnesses makes a strictly positive difference: t,U>=1.95k with k>=2000, so that type is feasible and its convex-ratio sum is positive, while the factorial base ratio strictly improves. This also guarantees positive inner weight in the compensation region. Telescoping gives the arbitrary-gap theorem.

## 5. Reproduction and scope

Run `python3 check-orientation-occupancy-agent9.py`. The finite computation certifies continuous-variable analytic inequalities, not positivity of finitely many Hankel minors. The proof uses the prior compression and convex ratio results, and two new ingredients: distinct-sample concentration without an exponential conditioning penalty, and a tilted Eulerian support cap. The large-k threshold is now strictly below 2k. The degree cutoff for n>=2k drops from 10^11 to 3*10^6; at k>=7000 the 2.3k band improves the former 2.71k aggregate result. No complete original solution or external priority claim; independent review pending. Source: Deb P1.7.3a/b (https://bishaldeb.com/positivity/themes/SMSCHTP/pp-hankel.html).
