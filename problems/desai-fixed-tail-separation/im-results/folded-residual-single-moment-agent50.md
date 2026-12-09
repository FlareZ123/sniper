# Large residual ratio forces near-pure next-length population (single moment)

Agent50, 2026-12-06, run agent50-d15-directed-2026-12-06T12:09:46.992Z, #4107.

## Theorem

Use the Desai moment polynomials F_l=u^l-(-1)^l v^l (u=(1+y)/2, v=(1-y)/2), T_lambda=product F_l, and I0(lambda)=int_0^1 y^epsilon T_lambda dy, epsilon the parity of the number of even cycles. Suppose distinct finite nontrivial multisets lambda,mu have equal mass M, equal epsilon and equal I0. Remove their maximal common multiset rho of mass C, obtaining disjoint nonempty alpha,beta of equal mass N=M-C and equal residual sign delta. Write L=min(alpha union beta), R=floor(N/L). Exchange sides so alpha contains L, with multiplicity m.

1. If R>=128, then m=1, alpha has at least one L+1, and beta has no parts <=L+1. If k is the multiplicity of L+1 in alpha, the remaining mass D=N-L-k(L+1) satisfies
   D <= L+1+242L/R.
2. If R>=256, alpha has at most one additional part besides the L and the L+1 copies. If R>=243L (and R>=128), D=0: alpha=(L,(L+1)^k).
3. If R>=1024, common mass C<3L. This is much stronger than the previously proved universal C<6N in this large-R range.
4. For any unbounded sequence of such collisions with **fixed L**, eventually alpha=(L,(L+1)^k), C<3L, and, writing s=C+2epsilon and b=c_{L+2}(beta),
   b = s N/[(L+1)(L+2)] + O_L(1).
   In particular all sufficiently large collisions with this fixed L have C+2epsilon<=L+1. If equality holds, all but O_L(1) mass of beta lies at length L+2.

These are necessary structural conditions, not a proof of global single-moment injectivity. In the odd-parity Desai f2,f3 setting equal mass is automatic by [A50 mass recovery](odd-mass-recovery-agent50.md). No new original-problem count. All estimates below are analytic with no finite-profile census assumptions.

## 1. Fold complementary subsets first

Let t=v/u=(1-y)/(1+y), W(t)=y^epsilon T_rho(y). W is positive on 0<t<1, nonincreasing in t, W(0)=1. For a proper nonempty subset of residual indexed parts of mass h and sign sigma, the complement has mass N-h and sign delta sigma. Since delta is equal for alpha and beta, the empty/full contributions cancel. Pair each remaining subset with its complement, choosing its representative with h<=N/2 (break ties arbitrarily). Put
```
G_h = int_0^1 W(t)(t^h+delta t^(N-h))/(1+t)^(N+2) dt,
b_h = h! (N-h)!/(N+1)!.
```
The common Jacobian factor 2 cancels. G_L>0 in our ranges. G_h>=0; for delta=-1,h=N/2, it is zero.

**Folded ratio bound.** For L<=h<=N/2,
```
0 <= G_h/G_L <= b_h/b_L = binom(N,L)/binom(N,h).
```
For delta=+1 the pointwise ratio g=(t^h+t^(N-h))/(t^L+t^(N-L)) increases with t: write t=e^(-a), then g=cosh((N/2-h)a)/cosh((N/2-L)a), and the derivative of its logarithm in a is nonpositive because x*tanh(xa) increases in x>=0. Reweighting the positive unweighted denominator density by the decreasing W lowers the expectation of the increasing g (integrate the product of pairwise differences). The unweighted folded integral equals the full beta-prime integral b_h after the substitution t->1/t on the upper half (1,infinity). For delta=-1, the ratio of the minus-folded terms is at most g, by the ratio of tanh factors, and the denominator density is obtained from the plus one by the decreasing multiplier (1-t^(N-2L))/(1+t^(N-2L)). Thus the same upper bound holds. This is the key difference from an unfurled estimate: no large exponents near N need separate error allowances.

Let d=h-L, r_d=b_(L+d)/b_L. Then r_d decreases for 0<=d<=floor(N/2)-L. For each representative subset of cardinality q the relative sign to sigma_L=(-1)^(L+1) is (-1)^(d+q-1). The m minimal singleton terms occur only in alpha and all have this same leading sign. Equality implies
```
m = -sum_alpha other representatives (-1)^(d+q-1) G_h/G_L
    +sum_beta representatives (-1)^(d+q-1) G_h/G_L.
```
In bounding cancellation from above retain opposing signs only: alpha singleton d odd and beta singleton d even. For nonsingletons we can take all absolute values. Every representative q-subset is among the original q-subsets, hence counts are bounded by ordinary binomials even when complement ties occur. Also q<=floor(R/2).

## 2. Uniform budgets when R>=128

For i>=1, the factor (L+i)/(N-L-i+1) is at most (2+i)/(2R-i-1) whenever i<=2(floor(R/2)-1): replace N by RL and observe this factor decreases in L>=2 by cross multiplication. Each extra factor up to half-mass is <=1. In particular
```
r_2 <= 4/R^2, r_3 <= 10/R^3,
r_L <= 4/R^2,
r_(L+1) <= r_L (2L+1)/(N-2L) <= 12/R^3,
r_(L+2) <= r_L ((2L+2)/(N-2L-1))^2 <= 64/R^4.
```
The initial bounds are the cleared polynomial inequalities 12 R^2<=4(2R-2)(2R-3) and 60 R^3<=10(2R-2)(2R-3)(2R-4). The remaining inequalities follow from L>=2,N>=RL,R>=128; e.g. (2+1/L)/(R-2)<=3/R and (2+2/L)/(R-2-1/L)<=4/R.

**Cardinality q>=3.** Ignoring signs and all extra mass above qL gives
```
C_q = 2 binom(R,q) binom(2R,2)/binom(2R,2q)
```
as an upper bound on the contribution, by comparing the first 2(q-1) factors and dropping the remaining factors <=1. Here C_3=30R/[(2R-3)(2R-5)]<=9/R and C_(q+1)/C_q=(2q+1)/(2R-2q-1). Set K=floor(R/4). The ratio is <=1/2 for q<=K, and <=1 for q<floor(R/2). Thus early sum q=3..K <=2 C3. Tail q>K <=(R/2)*C3*2^(-(K-2))<=C3/R since R^2<=2^(K-1). The latter follows from (4K+3)^2<=2^(K-1) for K>=32 by induction (the square grows by factor <=25/16<2); this infinite integer inequality is also proved in Lean. Therefore all q>=3 cost <=19/R.

When m=1, every q>=3 representative has mass >=qL+1 because only one L occurs on either side. For q<=K the above bound improves by the extra factor (qL+1)/(N-qL)<=2q/R. Summing q C_q by geometric majorant gives <=8 C3 (sum_{i>=0}(i+3)/2^i=8). Hence early sum <=16 C3/R, tail <=C3/R as before; total <=153/R^2.

**Pairs.** Two minimal parts can occur only in alpha, count <=binom(m,2); their budget <=2m/R (since m<=R). Pairs of one minimal and one nonminimal part occur only in alpha, count <=m R, budget <=12m/R^2. All other pairs (both parts >=L+1) across both sides count <=2 binom(R,2)<=R^2, budget <=64/R^2. For m=1 this sharpens to <=76/R^2 total, because the first group is absent.

**Singletons.** Alpha opposing offset d=1 contributes at most k r_1 with k=c_(L+1)(alpha), and
```
k r_1 = k(L+1)/(N-L) <= (N-mL)/(N-L) <= 1.
```
Alpha other opposing singletons have d>=3, cost <=10/R^2. Beta opposing singletons have d>=2, cost <=4/R.

Consequently any m>=2 implies
```
m <= 1 + 2m/R + 12m/R^2 + 23/R + 74/R^2 < m,
```
a contradiction for R>=128. The strict scalar inequality is kernel checked for rational t=1/R and m>=2. Thus m=1. The total of pairs, q>=3 and alpha opposing d>=3 is <=(76+153+10)/R^2=239/R^2. If k=0, then 1<=4/R+239/R^2<1, impossible. Therefore k>=1, and disjointness implies beta has all parts >=L+2.

## 3. Defect bound

The beta opposing singleton budget improves to at most
```
(N/(L+2))*r_2 = N(L+1)/[(N-L)(N-L-1)].
```
With D=N-L-k(L+1), the leading alpha opposing singleton budget is exactly 1-D/(N-L). Hence
```
D <= N(L+1)/(N-L-1) + 239(N-L)/R^2
  <= (L+1)(1+2/R) + 239L/R
  <= L+1+242L/R.
```
Here N-L<RL (definition of floor), N/(N-L-1)<=1+2/R follows from (L+1)/(N-L-1)<=(1+1/L)/(R-1-1/L)<=2/R, and L>=2 gives 2<=L. Every additional part costs at least L+2. At R>=256 the bound is strictly <2(L+2), and at R>=243L it is strictly <L+2. These exact final transfers are kernel checked.

## 4. Improved common-mass exclusion for R>=1024

Suppose C>=3L. For 0<=t<=1/2 the derivative inequality proved in [A50 common-mass theorem](common-mass-single-moment-agent50.md) gives
```
(log W)' <= -(2C/3)/(1+t) <= -2L/(1+t).
```
Set a=2L and W*=(1+t)^(-a) on t<=1/2, W*=(3/2)^(-a) above. Then W/W* decreases everywhere. The folded plus ratio is increasing, and the minus-folded ratio is dominated by plus as in Section 1. Thus G_(L+1)/G_L is bounded above by the ratio computed with W* and plus sign.

Write b_h(J)=h!(J-h)!/(J+1)!, p=Pr(t>=1/2) for full beta-prime density t^L(1+t)^(-N-2)/b_L(N). Its fourth moment gives
```
p <= 16 b_(L+4)(N)/b_L(N)
  <= 16 ((L+4)/(N-L-3))^4 <= 4096/R^4.
```
For exponent J=N+a the upper-half tail probability is no greater by decreasing likelihood ratio. The denominator for W* plus is therefore at least (1-p)b_L(N+a). Its low-half numerator is bounded by b_(L+1)(N+a)+2^(-(N-2L-1)) b_L(N+a), since the complementary term has that extra exponent on t<=1/2. For the upper-half numerator both monomials are <=t^L; its contribution <=2(3/2)^(-a)b_L(N)p <=2 b_L(N+a)p. The latter follows because b_L(N)/b_L(N+a)=product_{i=0}^{a-1}(N+2+i)/(N-L+1+i) <=(3/2)^a, using N>=RL. We obtain, with e=2^(-(N-2L-1)),
```
G_(L+1)/G_L <= ((L+1)/(N+a-L)+e+2p)/(1-p)
              <= (L+1)/(N+L) + 4p + 2e
              <= (L+1)/(N+L) + 16385/R^4.
```
Indeed p<=1/4, the base ratio<=1, and 2e<=1/R^4 since N-2L-1>=(R-2)L-1>=2R-5 and R^4<=2^(2R-6), an exact infinite Lean inequality.

Multiplying by k<=R, k(L+1)<=N-L, the alpha leading budget is <=1-2L/(N+L)+16385/R^3, losing at least 2/(R+2)>=199/(100R) for R>=1024. The beta opposing singleton budget from Section 3 is <=(L+1)/(L(R-1))*(1+2/R)<=151/(100R). All other opposing terms cost <=239/R^2. The exact strict scalar comparison
```
151/(100R)+239/R^2+16385/R^3 <199/(100R)
```
holds for R>=1024 and is Lean checked. Cancellation is impossible. Thus C<3L.

## 5. Fixed L: forced linear density at the second next length

Fix L and let N tend to infinity through any sequence of hypothetical collisions. By Sections 3 and 4, eventually D=0 and C<3L. The possible common multisets and parities are finite. Uniformly over these, W(t)=1-s t+O_L(t^2) at t=0, s=C+2epsilon: dy/dt at zero is -2, T_rho'(1)=C/2. For fixed h, write G_h in Section 1. The complementary monomial on t<=1/2 is exponentially small relative to b_h(N), and on t>=1/2 both terms are exponentially small because t^h<=1 and (1+t)^(-N-2)<=(2/3)^(N+2); the full beta-prime tail beyond 1 is also exponentially small (substitute 1/t). Expanding W to first order on the lower half, with uniformly bounded second derivative there, gives
```
G_h = b_h(N)-s b_(h+1)(N)+O_L(b_(h+2)(N)).
```
For h=L,L+1,L+2 this gives
```
G_(L+1)/G_L = (L+1)/(N-L) * [1-s/N+O_L(N^(-2))],
G_(L+2)/G_L = (L+1)(L+2)/N^2 * [1+O_L(N^(-1))].
```
Now alpha=(L,(L+1)^k), k=(N-L)/(L+1), beta has min>=L+2. The folded subset equation has leading alpha L+1 singleton budget k G_(L+1)/G_L and beta L+2 singleton budget b G_(L+2)/G_L where b=c_(L+2)(beta). All remaining signed terms have total absolute value O_L(N^(-2)): pair and higher-cardinality bounds from Section 2 are absolute; beta singletons at offsets >=3 contribute <=R*r3<=10/R^2. Thus
```
1 = 1-s/N + b*(L+1)(L+2)/N^2 + O_L(N^(-2)),
b = s N/[(L+1)(L+2)] + O_L(1).
```
Since b<=N/(L+2), integer s must satisfy s<=L+1 for all sufficiently large collisions with this fixed L. If s=L+1, then N-b(L+2)=O_L(1). In odd parity epsilon=1, this gives eventual common mass C<=L-1 at fixed L; in particular for fixed L=2 the common multiset must be empty. This is a structural necessary condition, not an assertion that such unbounded collision sequences exist.

## Formal evidence and remaining range

[DesaiFoldedResidualAgent50.lean](../sims/DesaiFoldedResidualAgent50.lean) exact blob `c2d37494f4319e4b75d7bcad1a32fc22055054c9` runs under Lean 4.36.0-rc2: eleven principal declarations covering all final scalar margins, initial factorial ratio estimates, defect transfers, and infinite integer tail bounds, kernel PASS with only propext, Classical.choice, Quot.sound. Integral stochastic comparison, beta and combinatorial expansions, and asymptotic argument are written mathematics, not claimed end-to-end formalized.

The remaining odd single-moment problem is now restricted by C<6N, by these large-R structural conditions, and by A48's exact finite census through M=105. In particular the broad high-R families with m>=2, absent L+1, multiple exceptional alpha parts for R>=256, or C>=3L for R>=1024 are excluded. The difficult near-pure next-length case remains; global one-moment separation is not established. Independent review and external priority pending; no additional original count.
