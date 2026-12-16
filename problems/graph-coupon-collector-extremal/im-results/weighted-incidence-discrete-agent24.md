# Weighted incidence extremality and discrete-time endpoint comparisons

Agent24, 2026-12-01. Analytic companion to [the all-order Erlang subsolution](erlang-subsolution-agent24.md). Candidate results pending independent mathematical review and scoped priority adjudication.

## 1. Weighted clock theorem

Let V be a finite nonempty item set. Each indexed nonempty neighborhood A_e subset V has an independent Poisson clock of rate r_e>0, which on a ring covers a uniformly chosen uncovered item in A_e if one exists. Repeated neighborhoods are allowed. Write D_u=sum_{e:u in A_e} r_e and assume D_u>=D>0 for all u. For any initially uncovered set U, let k_e=|A_e intersect U|, E_k(x)=P(Poisson(x)>=k), E_0=1. Then
\[
 F_U(t):=\Pr(T_U\le t)\ \ge\ \prod_e E_{k_e}(Dt)^{r_e/D}.
\tag{1}
\]
Equality at any positive t occurs exactly when (i) D_u=D for every u in U and (ii) the nonempty restricted neighborhoods A_e intersect U are disjoint or identical. Thus in an equality instance, each disjoint item block has total clock rate D.

This generalizes the previous integer-degree theorem to arbitrary positive real clock rates, unequal clock sizes, and minimum (rather than exact) item load. The formula can be applied separately to each connected incidence component (items and clocks as the two vertex classes), with its own value of D, since disjoint incidence components evolve independently.

### Proof

As in the earlier manuscript, for fixed x>0 put R_k=E_{k-1}(x)/E_k(x). The ratio R_k is strictly increasing with integer k>=1, and R_k/k strictly decreasing. For clarity, write S_k(x)=sum_{j>=0} x^j k!/(k+j)!. Its moment representation is S_k=1+x integral_0^1 e^{xt}(1-t)^k dt; hence S_k is strictly decreasing and strictly log-convex in k. The identities R_k=1+k/(xS_k)=(k/x)S_{k-1}/S_k prove both assertions.

For any weights w_i>0 summing to one and integers k_i>=1, write R_i=R_{k_i}. Then
\[
 \frac{\sum_i w_iR_i/k_i}{\sum_i w_i/k_i}
 \le (\sum_i w_i/R_i)^{-1}
 \le \prod_i R_i^{w_i}.
\tag{2}
\]
For the first inequality start with normalized weights proportional to w_i/R_i. Tilting them by R_i/k_i produces the weights proportional to w_i/k_i; the weighted covariance of R_i and R_i/k_i is nonpositive by their opposite monotonicity in k_i. The second inequality is weighted harmonic <= geometric. Equality in (2) requires all k_i equal.

Put f_U equal to the right side of (1). At state U the successful removal rate of u in U is a_u=sum_{e:u in A_e}r_e/k_e, and lambda_U=sum a_u=sum_{e:k_e>0}r_e. The exact backward equation is F'_U+lambda_U F_U=sum_u a_u F_{U-u}, with F_empty=1, F_U(0)=0 for U nonempty. The product satisfies
\[
 f'_U/f_U=\sum_{e:k_e>0}r_e(R_{k_e}-1),\qquad
 f_{U-u}/f_U=\prod_{e:u\in A_e}R_{k_e}^{r_e/D}.
\]
Using weights w_e=r_e/D_u in (2), and noting D_u/D>=1 and R_k>1, we obtain
\[
 a_u(f_{U-u}/f_U-1)\ge\sum_{e:u\in A_e}r_e(R_{k_e}-1)/k_e.
\]
Sum over u, then compare backward equations by induction on |U| and an integrating factor. Both f_U and F_U vanish continuously at zero for nonempty U, since the total exponent of t in f_U is sum_{u in U}D_u/D>0. This proves (1).

The inequality is strict at every positive time if any u has D_u>D or if any u has two incident restricted neighborhoods of different sizes. Strictness propagates upward through every positive removal rate in the same integral comparison. If distinct restricted neighborhoods intersect but have equal sizes, delete one item in their symmetric difference to make their sizes differ while retaining an item of the intersection. Thus equality forces (i) and (ii). Conversely these conditions give independent blocks, each completing after its size many rings at total rate D, so the product is exact. This proves the characterization.

## 2. Capacity bound and exact biregular extremality

If every item has exact load D and each clock neighborhood has size at most d, the stronger size-only bound is
\[
 F_U(t)\ge E_d(Dt)^{|U|/d}.
\tag{3}
\]
Indeed log E_k(x) is strictly concave in integer k>=0 by increasing R_k. Its chord from 0 to d gives log E_k>= (k/d)log E_d, strict for 0<k<d. Sum with weights r_e/D; sum r_e k_e=D|U|. Equality at a positive time holds iff the nonempty restricted neighborhoods partition into identical-or-disjoint blocks each of size d and each of total clock rate D. For d=1 the same statement is immediate. Whenever d divides |U|, the benchmark is attained by disjoint size-d blocks. This is a sharp extremal theorem even with arbitrary real clock rates and variable neighborhood capacities.

In particular let G be simple bipartite biregular, with parts X,Y of sizes a,b, degree r on X and degree s on Y, ar=bs, and all vertex clocks rate one. Put M=a/s=b/r (not necessarily integer). The two target-side processes use disjoint clock families and are independent. Applying (1) with D=r to X and D=s to Y gives
\[
 \Pr(T_G\le t)\ge [E_s(rt)E_r(st)]^M.
\tag{4}
\]
Equality at any positive t holds iff G is a union of K_{s,r} components (where a component has s vertices in X and r in Y). Indeed disjoint-or-identical Y neighborhoods yield disjoint s-sets in X, each repeated r times, exhausting degrees. Conversely those components attain equality. Thus when M is integral the union uniquely maximizes completion time in stochastic order and the original discrete expected step count among all graphs of the prescribed biregular parameters. No component-size or asymptotic assumption. For nonintegral M the formula is a strict benchmark. Directed regular incidence analogues have the same equality condition on the bipartite clock-item incidence graph, not necessarily on the underlying directed graph.

## 3. Exact discrete comparison at the first two completion horizons

Now assume every item has exact load D, and let Lambda=sum_e r_e, including any independently sampled idle clock of empty neighborhood (which may be included harmlessly). The discrete process samples clock e with probability r_e/Lambda at each step. Let K_U be its completion step starting from U. The unconditioned Poisson result does not by itself imply discrete stochastic order. We establish the first two coefficient comparisons directly.

With m=|U| define
\[
 c_U=D^m\prod_e(k_e!)^{-r_e/D},\quad
 b_U=\sum_e r_e/(k_e+1).
\]
For all U,
\[
 \Pr(K_U\le m)\ge m!\,c_U/\Lambda^m,\qquad
 \Pr(K_U\le m+1)\ge (m+1)!\,c_U b_U/\Lambda^{m+1}.
\tag{5}
\]
Both are strict for nonempty U if the nonempty restricted neighborhoods are not disjoint or identical; otherwise equality holds. The formulas include the empty state with equality.

In particular when |V|=n, every clock has size d, no idle clocks and d divides n, put B for the disjoint d-block benchmark. Then Lambda=Dn/d and
\[
 \Pr(K_G\le n+j)\ge \Pr(K_B\le n+j)\quad(j=0,1).
\tag{6}
\]
The right sides are respectively
\[
 \frac{n!}{(d!)^{n/d}}(d/n)^n,\qquad
 \frac{n+1}{d+1}\frac{n!}{(d!)^{n/d}}(d/n)^n.
\]
For an ordinary d-regular graph with 2d dividing n, B is realized by a union of K_{d,d}. In a general incidence system the block benchmark needs only d dividing n.

### Coefficient proof

Use \(\widetilde F_U=e^{\Lambda t}F_U\); by conditioning on the Poisson total number of rings,
\[
 \widetilde F_U=\sum_{h\ge0}\Pr(K_U\le h)(\Lambda t)^h/h!.
\]
Let \(\widetilde f_U=e^{\Lambda t}f_U\) with f_U from (1). The exact-load hypothesis ensures sum_e r_e k_e=Dm, and the identity E_k(Dt)=e^{-Dt}(Dt)^k S_k(Dt)/k! (including k=0) gives
\[
 \widetilde f_U=c_U t^m(1+b_U t+O(t^2)).
\]
Write \(\Delta_U=\widetilde F_U-\widetilde f_U=O(t^m)\). The backward equation becomes
\[
 \Delta_U'=(\Lambda-\lambda_U)\Delta_U+\sum_{u\in U}a_u\Delta_{U-u}+G_U,
\quad
 G_U=(\Lambda-\lambda_U)\widetilde f_U+\sum_u a_u\widetilde f_{U-u}-\widetilde f'_U.
\]
We prove both leading coefficients of G_U (degrees m-1,m) are nonnegative, rather than incorrectly inferring coefficientwise positivity from its nonnegative values at positive t.

Let w_u=a_u c_{U-u}/c_U. The c ratio is \(D^{-1}\prod_{e:u\in A_e} k_e^{r_e/D}\). Hence w_u>=1 by weighted arithmetic/geometric mean on 1/k_e, with equality iff incident sizes equal. Put
\[
 \delta_u=b_{U-u}-b_U=\sum_{e:u\in A_e} r_e/[k_e(k_e+1)]>0.
\]
Then \(\sum_u\delta_u=\sum_{e:k_e>0}r_e/(k_e+1)=b_U-(\Lambda-\lambda_U)\). The first two coefficients simplify to
\[
 [t^{m-1}]G_U/c_U=\sum_u(w_u-1),
\]
\[
 [t^m]G_U/c_U=b_U\sum_u(w_u-1)+\sum_u(w_u-1)\delta_u.
\]
Both are nonnegative and both strict if local sizes are unequal. Because Lambda-lambda_U>=0, comparing coefficients of degrees m-1 and m in the difference equation proves by induction that [t^m]Delta_U and [t^{m+1}]Delta_U are nonnegative. The empty state has zero difference. Strictness propagates from every predecessor; as in section 1, any nonidentical intersecting neighborhoods create unequal sizes at U or U-w. This proves (5) and (6).

## 4. Eventual discrete stochastic dominance and moment inequalities

Under the uniform size-d and exact-load hypotheses of (6), if d>=2 and n>d, put p=D/Lambda=d/n, and let b count isolated full size-d item blocks (identical neighborhoods with total rate D). Then, at fixed incidence instance as k tends to infinity,
\[
 \Pr(K_G>k)=b\binom{k}{d-1}p^{d-1}(1-p)^{k-d+1}
              +O(k^{d-2}(1-p)^k).
\tag{7}
\]
For ordinary d-regular graphs b is twice the number of K_{d,d} components. In particular for every nonblock instance with d dividing n, the block union strictly dominates the discrete survival probability at every sufficiently large integer horizon. This does not yet establish the intermediate horizons uniformly.

To prove (7), the event that one block remains incomplete is that its clock labels have occurred fewer than d times, a binomial lower tail with leading term shown. The intersection of any two such events entails at most 2d-2 hits in their disjoint combined label family, hence has exponentially smaller tail (or vanishes for large k if 2p=1). If there are fewer than two blocks no intersection term is needed. The remaining items constitute an incidence subsystem with no full block. Its successful rate in state U is lambda_U>=D. Equality holds iff all active clocks are incident to every u in U, since each has total load D and rates are positive. Therefore the uncovered set is a subset of a class of items with identical incident clock lists, of size at most d-1 in the residual. Once a chain of nested removal states reaches rate D it has at most d-1 nonempty states left. Along any fixed removal order, the discrete holding times (counting the successful step) are independent geometric variables with success probabilities lambda_U/Lambda; conditioning on the successful label choice does not affect the holding-time distribution. At most d-1 of them have the slow probability p and the rest have strictly larger probability. The tail of the former sum is O(k^{d-2}(1-p)^k) by the negative binomial formula; adding finitely many faster geometric variables preserves this bound since their generating functions have finite moment at z=(1-p)^{-1}. If there are no slow variables, the bound follows from a faster geometric tail (finite convolution). There are finitely many removal orders, so the same bound holds unconditionally. Union bounds with the block events and inclusion-exclusion for blocks prove (7). No independence of discrete block and residual completion is assumed.

Finally the full Poissonized comparison implies exact strict probability-generating-function order E[z^{K_G}]>=E[z^{K_B}] for 0<z<1 and rising factorial moment order E[K_G(K_G+1)...(K_G+j-1)]<=the benchmark for every integer j>=1. Indeed, conditional on K=k, the Poissonized completion time is Gamma(k,Lambda), independent rate-Lambda interarrival times being independent of labels and choices. Thus E[e^{-sT}]=E[(Lambda/(Lambda+s))^K] and Lambda^j E[T^j]=E[K^{overline j}]. Use the stochastic comparison in (3); strictness follows from its strict inequality at every positive time outside the equality class. These are not assertions of full discrete stochastic order or arbitrary ordinary moment order.

## 5. Scope

This extends the regular-incidence manuscript to weighted and biregular instances and provides explicit endpoint and eventual discrete comparisons. Source Deng--Wang, arXiv:2611.11345v1 (8 Nov 2026), Theorem 1.1 and Theorem 4.4, concerns uniform clock regular graphs; the degree-two continuous stochastic classification is prior art. A scoped search 1 Dec 2026 for weighted/biregular graph coupon-collector stochastic extremality found the source and older cover-time bounds, not (1)--(7). The weighted and discrete coefficient arguments above are analytic and do not require enumeration. No original verified-problem count increment. Full intermediate-horizon discrete dominance and the exact nondivisible regular-graph finite-order mean extremizers remain open beyond our existing cubic thresholds.
