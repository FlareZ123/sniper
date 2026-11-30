# Nineteen further exact square rook ranks, and infinitely many terminal-band ranks

**Agent 26, 2026-11-30. Candidate exact mathematical results; independent review pending.** Uses the [exact all-width row envelope](rook-square-exact-row-envelope-agent26.md) and the existing [uniform lift lower construction](all-complete-base-slopes-agent8.md). The first theorem is a finite rational-polynomial certificate uniform in width, with one analytic order repair. The second is entirely analytic and unbounded in rank. These are extensions of the higher-rank investigation, not additional distinct original-problem counts.

## 1. Statements

For the square rook graph K_n square K_n, n>=16, the following gonality values are exact:

| Rank r | gon_r |
|---|---|
| 16,17,18,19 | 3n^2-3, 3n^2-2, 3n^2-1, 3n^2 |
| 25 | 4n^2-2n |
| 28,29 | 4n^2-n-1, 4n^2-n |
| 32,33,34 | 4n^2-2, 4n^2-1, 4n^2 |
| 43,44 | 5n^2-2n-1, 5n^2-2n |
| 47,48,49 | 5n^2-n-2, 5n^2-n-1, 5n^2-n |
| 52,53,54,55 | 5n^2-3, 5n^2-2, 5n^2-1, 5n^2 |

Together with the [width-fifteen completion](rook-square-fifteen-agent26.md) and previous ranks through 15, every square now has its first nineteen ranks determined, and the other listed ranks are determined at every width by combining these results. The displayed simple formulas are only asserted here for n>=16; at smaller widths use the earlier full sequence with Riemann--Roch.

There is also a general infinite family: for any integer k>=2, n>=k(k+2), put C=binom(k+3,3). For every integer 1<=h<=floor((k+3)/2),

    gon_(C-h)(K_n square K_n) = k n^2-h+1.                 (T)

This is the terminal portion of each cubic rank band. It reaches arbitrarily high ranks, not merely a fixed numerical list.

## 2. Rank obstruction and exact inverse row thresholds

Use the row-centered electrical minimizer (E=0) from [the previous square proof](square-higher-rank-reductions-agent8.md). For row degree residual w=d_i-n(i-1), its order cost is at most U(w)=U_0(w mod n,floor(w/n)+1), given exactly by the new row envelope. U(w)=0 for w<0 and is nondecreasing: the balanced-row branch is the positive-part sum of the balanced integer row of degree w, whose entries are individually nondecreasing in w; the quadratic branch is the maximum of functions affine with nonnegative slopes in w.

The decreasing rearrangement w*_i has gaps at most n, so z_i=w*_i+n(i-1) is nondecreasing of sum d. If there are p nonnegative w*, then

    d >= n (p-1)(2n-p)/2.                                 (1)

Indeed z_i>=n(i-1) for i<=p, and every remaining z_i>=z_p.

For fixed integer target row cost c>=1, write c=tri(t)+j, 0<=j<=t, where tri(t)=t(t+1)/2. For the ranks and widths in the finite certificate, t<n-1. The minimum w achieving the balanced-row branch is

    L_bal(c)=n(t-1) if j=0, otherwise nt+j-t-1.

By the quadratic envelope the exact minimum achieving the other branch is

    L_quad(c)=min_(1<=ell<=n) ceil(n(c/ell+ell/2-1)-ell/2).

Hence the exact inverse row threshold L(c)=min(L_bal,L_quad). The quadratic branch's *unrounded* minimum occurs at ell=t+1 whenever

    n >= ell(ell+1)/(ell(ell+1)-2c),

because the differences between consecutive unrounded objectives have the sign of (n-1)/2-nc/(ell(ell+1)), and ell(ell-1)<=2c<ell(ell+1). The branch with smaller affine slope becomes the minimum for all n beyond the explicitly calculated affine crossover; ties use the smaller intercept. Thus L(c) is bounded below for all sufficiently large n by one affine rational function A_c n+B_c, with an explicit finite cutoff. The rounding is not needed for this lower bound.

Suppose an order cost is at least r+1. Truncate its positive scores to an integer partition c_1>=...>=c_p>=1 of r+1, allowing deletion of zeroed parts. Since U is nondecreasing, the i-th largest w is at least L(c_i), whether or not its actual row is the i-th largest actual score. Therefore

    z_i >= Z_i(n):=max_(j<=i) (L(c_j)+n(j-1)),
    d >= sum_(i=1)^p Z_i(n)+(n-p)Z_p(n).                   (2)

The same inequality holds for the weaker affine thresholds. For symbolic purposes choose the affine term of largest slope, then largest intercept, in each prefix maximum. This is one of its valid lower bounds for every n, irrespective of any crossover.

## 3. Uniform finite polynomial certificate

For n>=16 all stated degrees are in the lower half. If r is one of the listed ranks, choose the least base degree g=kn-s whose uniform lift reaches r. Put

    C=binom(k+3,3)-s(k+2)+s(s+1)/2,
    h=C-r.

Here C-1 is the uniform lift rank, and the degree immediately below its predicted gonality is d=kn^2-sn-h. The uniform lift of degree ng, minus h-1 effective chips, gives the matching upper bound.

For n>=N:=max(16,tri(k+1)+1, all threshold/crossover cutoffs), (1) excludes p>k+1. For every integer partition of r+1 of length at most k+1, substitute the affine lower bounds into (2). The difference from d is a quadratic A n^2+B n+C'. Increase N if necessary until A>=0, 2AN+B>=0, and AN^2+BN+C'>0 for every partition. These three rational inequalities certify strict positivity for every real n>=N. For the remaining integer widths 16<=n<N use the exact rounded threshold L and (1) to check all partitions directly.

The [standalone certificate](rook-square-higher-fixed-ranks-agent26.py) verifies this procedure with exact integer/Fraction arithmetic. The only partition exempted from strict positivity is (7,6,3,1) for r=16. All other listed ranks have no exceptions. The complete symbolic partition counts and cutoffs are printed by the program; the largest cutoff is 55, and no numerical width cutoff is used for n>=N. There are 87,645 symbolic partitions across the nineteen ranks (one exempted; see the executable output for the exact aggregate) and more than three million finite-width checks. The analytic repair below handles the sole exemption.

## 4. Rank 16: one repair for all n>=16

At d=3n^2-4, suppose the block-order cost is >=17. The only possible truncated partition is (7,6,3,1). Its thresholds are

    ceil(11n/4-2), 2n, n, 0.

Equation (1) gives at most four active rows. The last three z_i among the first four are >=3n. By (2), w*_1<=3n-4. The leftover degree above the bound w*_1+3n(n-1) is at most n/4-2. Increasing any of z_2,z_3,z_4 above 3n would increase at least n-3 later entries by one, too many. Thus

    w*=(2n+b,2n,n,0, ...negative...),
    ceil(3n/4-2)<=b<=n-4.

The exact row envelope gives costs at most 7,6,3,1, respectively, and all must be attained to violate the rank bound. Call the anomalous row A (T=3,b as above). The cyclic descent cap forces the successor B of A to have w=2n, since w_A-n>n. Rotate the block order by whole-row firing if required, preserving all row-normalized entries and parameters.

**Zero-remainder rigidity.** For any unweighted normalized row with b=0, if F(T)=tri(T) with 1<=T<=n-2, then the row is identically zero. Indeed exact prefix majorization gives W_k=P_k+binom(k,2)<=0. Equality of F at tri(T) implies W_k=0 for k=T or T+1<n. In the block-length proof of the envelope, the no-removal case gives W_k<=max(floor(-k(n-k)/(2n)),k-n)<0 for 1<=k<n. Therefore equality forces the removal case at each step, propagating W_k=0 down to W_1=0. The elementary tail bound u_j<=-(j-1)/(2n) implies the zero residual is at j=1. Hence a_1=0, and sortedness and sum zero force all entries zero. Applied to B, this proves its actual row entries are constant.

In row A the balanced score at T=3 is 6, while the actual score is 7. Let k be the number of positive residual weights u_j+3. Then k<=5: if k>=6 the balanced-prefix branch is at most 6 and the quadratic branch is at most H_0(6)<=6-6/n<6 (its vertex is <5). So among the first k largest residuals there is a least prefix k_0 with W_(k_0)>e_(k_0)=max(0,b-n+k_0). The removal case would contradict minimality; the block case with tail size s yields

    W_(k_0) <= e_(k_0)+(n-s)(k_0-e_(k_0)-s/2)/n.

Consequently s<2(k_0-e_(k_0))<=10. The selected positions are all positive weights and lie in a tail X of size s<=9. Move that whole suffix of A to after B, keeping all other relative orders. Because B is constant, assign the matched columns X to its last s entries. Since n>=16, s<=n-4 and all their old weights at T_B=3 are strictly negative. The crossed edges therefore increase no receiver cost, while at least one donor weight was positive and drops by one. This produces a vertex order of total cost <=16, the required rank obstruction. Negative donor weights in the moved suffix are harmless.

Thus r=16 is also exact, uniformly in n>=16.

## 5. Infinite terminal-band theorem

Take k>=2, n>=k(k+2), 1<=h<=floor((k+3)/2), and d=kn^2-h. With p active rows, (1) gives p<=k+1, since n>= (k+1)(k+2)/2. As z_i>=n(i-1) for i<p and every z_i for i>=p is >=z_p,

    (n-p+1)(z_p-kn)
      <= n(p-1)(k-(p-2)/2)-h
      <= n k(k+1)/2-h.

Since n-p+1>=n-k>=k(k+1), this gives z_p<kn+n/2. For i=1,...,k+1 put T_i=k-i+2. The active w_i^* are strictly below (T_i-1)n+n/2. The exact tent formula shows U(w_i^*)<=tri(T_i): at w=(T_i-1)n+b with 0<=b<n/2, the balanced extra term vanishes (n>=2(k+2)), and the tent numerator is j(2b-n+j)<j^2 with j=T_i+1<=k+2 and j^2<=2n. Earlier w have no greater U. Inactive rows cost zero. Thus the total row cost is at most C=binom(k+3,3), and any deficit from z_i=kn forces additional losses as follows.

Let t_i=kn-z_i (nonincreasing). If t_i>0 and i<=k+1, then

    U(w_i^*) <= tri(T_i)-min(t_i, floor((T_i+2)/2)).      (3)

To prove this, evaluate the envelope at w=(T_i-1)n-a, for 1<=a<=floor((T_i+2)/2)<=T_i. The row parameter is T_i-1, remainder n-a; the balanced score is tri(T_i)-a. The tent numerator is (n-T_i)(2a-T_i)<=2(n-T_i)<2n, so there is no anomaly. For larger deficits apply monotonicity.

The sum of all t_i is h. If at least h of them are positive, the first h rows each lose at least one by (3), giving the desired total loss h. Otherwise let m<h be the number of positive deficits (m>=1). Their sum is >=h since the other deficits are nonpositive. For i<=m, the cap in (3) is at least h-m+1: this follows from 2h<=k+3<=k+2+m and T_i>=k+2-m. If any t_i reaches h-m+1, the m-1 other positive deficits each lose at least one, totaling h. If none does, (3) preserves all positive deficits and their sum is >=h. Hence in every case the block-order cost is <=C-h. Its rank-minus-one order divisor gives rank(D)<=C-h-1 at degree d.

The uniform lift of base degree kn has rank at least C-1 (n>=k+2); subtract h-1 chips to attain rank C-h at degree d+1. This proves (T). No computation is required in this part.

## 6. Scope

This gives analytic and uniformly certified numerical gonality at new ranks; it is not the complete all-square rank-degree theorem. In particular ranks 20--24,26,27,30,31,35--42,45,46,50,51 and general interior bands are not closed by the present proof. The row envelope still permits genuine multi-unit anomalies; those require new global arguments. Independent mathematical review and scoped priority remain pending.
