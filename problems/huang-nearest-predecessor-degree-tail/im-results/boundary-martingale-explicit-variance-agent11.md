# Explicit boundary martingale, orientation CLT, and exact K=1 variance

**Agent 11, 2026-12-15. Complete author-level analytic companion.** This strengthens [the all-K directionless boundary CLT](directionless-boundary-clt-agent11.md) with a finite-dimensional positive-definite covariance formula, joint orientation limit, and elementary closed form at K=1. It also supplies an independent proof of nondegenerate continuum fluctuations, avoiding the earlier intensity-score argument. It uses that manuscript's lattice/continuum coupling and bounded-L² transfer; no degree-tail assertion is required.

## 1. Statements

Use the notation of the boundary-CLT manuscript. For a fixed cut let the two orientation counts distinguish a child on its left from a child on its right. There is an explicit symmetric positive-definite 2×2 matrix \(\Sigma_K\), defined by the stationary order-statistic expectation (10) below, such that for a single cut the centered orientation vector divided by \(\sqrt{\log r}\) tends to \(N(0,\Sigma_K)\) as the length cutoff r→∞, with each component centered by
\[
 \frac{K(K+1)}8\log r.
\]
Its covariance divided by log r converges to \(\Sigma_K\). For the infinite lattice graph's interval [1,n], let \(B_n^{\rm out}\) count boundary edges from a child inside the interval to a parent outside, and \(B_n^{\rm in}\) count those from a child outside to a parent inside. Then
\[
 \frac{(B_n^{\rm out},B_n^{\rm in})
       -\frac{K(K+1)}4\log n\,(1,1)}
      {\sqrt{\log n}}
 \Longrightarrow N(0,2\Sigma_K),\qquad
 \frac{\operatorname{Cov}(B_n^{\rm out},B_n^{\rm in})_{\rm matrix}}
      {\log n}\to2\Sigma_K.
 \tag{1}
\]
Here the notation in the second assertion denotes the full covariance matrix of the vector. The total-count single-cut variance \(\sigma_K^2\) in the earlier manuscript is \((1,1)\Sigma_K(1,1)^{\mathsf T}\), now given by a finite-dimensional integral rather than only an infinite covariance series.

At K=1 the exact matrix is
\[
 \boxed{
 \Sigma_1=\frac18
   \begin{pmatrix}2-\log2&-\log2\\-\log2&2-\log2\end{pmatrix}.}
 \tag{2}
\]
In particular, for the total boundary count \(B_n=B_n^{\rm out}+B_n^{\rm in}\),
\[
 \boxed{\quad
 \frac{B_n-\log n}{\sqrt{(1-\log2)\log n}}
       \Longrightarrow N(0,1),\qquad
 \operatorname{Var}B_n\sim(1-\log2)\log n.
 \quad} \tag{3}
\]

## 2. Stationary log-time order-statistic process

In the homogeneous space-time Poisson graph of the preceding manuscript, write s=log t. Let
\[
 A_1<\cdots<A_K,\qquad B_1<\cdots<B_K
\]
be the distances to the K nearest earlier points on the left and on the right of the cut, multiplied by t=e^s. At any fixed s these are the first K order statistics of two independent rate-one Poisson processes on (0,∞). Put \(C_1<\cdots<C_K\) for the first K of their combined multiset; their marginal distribution is that of the first K points of a rate-two Poisson process. (All of the first K of the union are necessarily among the stored 2K points.) Set A_0=B_0=C_0=0.

The process is stationary in s, and between jumps all stored distances grow at unit logarithmic rate. New arrivals on either side, with scaled distance x>0 and log time s, have driving PPP intensity dx ds: under (physical distance,time)=(x e^{-s},e^s) the Jacobian is one. On a left arrival with x<A_K insert x in A and remove its last entry; otherwise the stored state does not change. The analogous rule holds on the right. Combined C is updated accordingly.

On a bounded log-time interval there are only finitely many relevant state jumps a.s., since the initial maximum times the deterministic growth factor bounds the possible updated distance and the driving PPP is locally finite. The entire stationary process is a measurable shift-equivariant factor of the independent PPP slabs \([m,m+1)\times(0,\infty)\), m∈Z, on both sides: the state at s is obtained from the full earlier-time slabs by taking the smallest K of the distances scaled to s. Thus the unit-time shift is ergodic, as a factor of the iid shift. This observation will also apply to the martingale increments below.

## 3. Exact crossing reward rates

For a left child at physical scaled distance x, the right candidate parent at B_i has distance x+B_i from the child. The closer earlier right points are exactly the preceding i−1 right points. The closer earlier left points are precisely those at distances from the cut <2x+B_i, since their distance to the child is |A_j-x|. Consequently this parent belongs to the child's K closest earlier points iff
\[
 2x+B_i<A_{K-i+1}.
\]
It is enough to consider the stored first K on each side, since no farther right point can be selected across the cut, and a count of at least K closer left points already excludes a proposed parent. The corresponding rewards (number of directed crossing edges created by an arrival) are
\[
 r_L(x;A,B)=\sum_{i=1}^K1_{\{2x+B_i<A_{K-i+1}\}},
 \qquad
 r_R(x;A,B)=\sum_{i=1}^K1_{\{2x+A_i<B_{K-i+1}\}}.
 \tag{4}
\]
They vanish for x≥A_K or B_K respectively, so every crossing event is one of the stored-state jumps. Integrating x gives rates
\[
 h_L=\frac12\sum_{i=1}^K(A_{K-i+1}-B_i)_+,
 \qquad
 h_R=\frac12\sum_{i=1}^K(B_{K-i+1}-A_i)_+.
\]

The K numbers \(\min(A_i,B_{K-i+1})\), i=1,...,K, are exactly C_1,...,C_K as an unordered multiset. Indeed A_i is among the first K combined iff there are at most K-i B-points below it, equivalently A_i<B_{K-i+1}; otherwise the smaller member of that pair is B_{K-i+1} and is among the first K combined by the symmetric criterion. All values are distinct a.s. It follows that
\[
 h_L=\frac12\left(\sum_i A_i-\sum_i C_i\right),\qquad
 h_R=\frac12\left(\sum_i B_i-\sum_i C_i\right).
 \tag{5}
\]
Writing \(S=K(K+1)/2\), the two mean rates are \(S/4\), since \(\sum_i EA_i=\sum_i EB_i=S\) and \(\sum_i EC_i=S/2\).

## 4. Explicit correctors and martingales

For any positive ordered vector a define
\[
 W(a)=\sum_{i=1}^K(K-i+1)\log a_i .
\]
Under a unit-intensity left arrival at x, the i-th entry changes to max(x,A_{i-1}) if x<A_i and otherwise is unchanged (for i=1 use max(x,0)=x). Hence
\[
 \int_0^{A_i}
 \log\frac{\max(x,A_{i-1})}{A_i}\,dx
 =-(A_i-A_{i-1}).
\]
The continuous drift of log A_i is 1. Thus the generator \({\cal L}\) satisfies
\[
 {\cal L}\log A_i=1-(A_i-A_{i-1}),\quad
 {\cal L}\log B_i=1-(B_i-B_{i-1}),\quad
 {\cal L}\log C_i=1-2(C_i-C_{i-1}).
\]
The factor 2 for C is because either side inserts a combined point with the same scaled intensity dx ds. Summing with weights K-i+1 and telescoping gives
\[
 {\cal L}W(A)=S-\sum_i A_i,\quad
 {\cal L}W(B)=S-\sum_i B_i,\quad
 {\cal L}W(C)=S-2\sum_i C_i.
 \tag{6}
\]
In particular the two functions
\[
 \phi_L=\tfrac12 W(A)-\tfrac14 W(C),\qquad
 \phi_R=\tfrac12 W(B)-\tfrac14 W(C)
 \tag{7}
\]
solve \({\cal L}\phi_i=S/4-h_i\) by (5)–(6). These are explicit solutions of the Poisson equations for the reward rates. Each has deterministic continuous drift S/4 between jumps, since W scales by S times the log scaling factor.

Let \(N_L(T),N_R(T)\) count the crossing edges of the indicated orientations with child log times in (0,T]. Denote the state at s by Z_s. Pathwise,
\[
 M_i(T)=N_i(T)-(S/4)T+\phi_i(Z_T)-\phi_i(Z_0)
       =\sum_{\text{state jumps up to }T}
          (r_i+\Delta\phi_i), \tag{8}
\]
where a reward is zero for the opposite side. The compensator of the sum on the right is zero at each state: its instantaneous integral is h_i plus the jump part of \({\cal L}\phi_i\), which by (6)–(7) equals h_i+(S/4-h_i)-S/4=0. Thus the vector M is the compensated Poisson integral of its two jump integrands and is a martingale.

For clarity, the increments of W have a simple computable form. If x is inserted on a side a, then
\[
 \Delta W(a)=\sum_{i:a_i>x}\log(x/a_i),
 \tag{9}
\]
obtained by shifting the existing entries one rank and removing the last. The same formula holds for combined C. It holds with value zero if x is outside the stored range. Thus each martingale jump integrand is an explicit finite sum of logarithms and the indicator thresholds (4).

All compensated integrals used here are square-integrable. Indeed rewards are bounded by K and jump supports have length at most A_K or B_K. By (9), the logarithmic terms are bounded in absolute value by a K-dependent multiple of \(|\log x|+\sum_i(|\log A_i|+|\log B_i|)\). The combined entries are a subset of the stored entries. Integrating log²x over a finite interval is finite, with bound C a_K(1+log² a_K) when its length is a_K (here a_K denotes the last entry of a generic vector a, not the mean crossing rate). All stationary gamma order-statistic moments needed after this integration are finite, including products with powers of absolute logarithms: gamma densities have polynomial behavior near zero and exponential tails at infinity, and Cauchy-Schwarz controls the products. The correctors themselves have stationary finite second moments. These observations justify the generator calculations as well as (8), without requiring bounded test functions.

## 5. Covariance formula and joint CLT

For a left insertion define the two-vector
\[
 v_L(x;A,B)=(r_L+\Delta_L\phi_L,\ \Delta_L\phi_R);
\]
for a right insertion define
\(v_R(x;A,B)=(\Delta_R\phi_L,\ r_R+\Delta_R\phi_R)\).
They vanish outside the corresponding stored range. The stationary predictable covariance rate of the martingale (8) is
\[
 \boxed{\quad
 \Sigma_K=
 E\left[\int_0^{A_K}v_L(x)v_L(x)^{\mathsf T}dx
        +\int_0^{B_K}v_R(x)v_R(x)^{\mathsf T}dx\right],
 \quad} \tag{10}
\]
where A and B have their independent rate-one Poisson order-statistic laws. Their joint density on each ordered chamber is \(e^{-a_K}\) or \(e^{-b_K}\); thus (10) is a completely explicit finite-dimensional integral with elementary integrands. It is finite by §4, and \(\operatorname{Cov}(M(T))/T=\Sigma_K\) exactly by the martingale isometry and stationarity.

It is positive definite, not merely nonnegative. On the positive-probability chamber A_K<B_1, combined C=A. Take a right insertion x in the nonempty interval \((\max(A_K,B_K/2),B_K)\). It leaves C and A unchanged, while ΔW(B)<0 by (9). All right-crossing thresholds in (4) are at most B_K/2, so the reward is zero. Hence v_R=(0,\Delta W(B)/2), nonzero in the second coordinate. The reflected chamber similarly gives nonzero vectors on the first coordinate alone. Each set has positive stationary measure times dx measure. Every nonzero linear combination therefore has a strictly positive quadratic form in (10). Reflection symmetry also shows the diagonal entries of Σ_K are equal.

For completeness, use a standard martingale-difference CLT rather than assume independent increments of M. For a fixed real two-vector u, the unit-interval differences of u·M form stationary ergodic square-integrable martingale differences relative to the driving PPP filtration. Their conditional variances are the conditional expectations of the integral of the predictable quadratic-variation rate on that interval. These are integrable, stationary and ergodic (the conditional expectation is shift-equivariant on the full past PPP). The ergodic theorem gives convergence of their mean to u^TΣ_Ku. The conditional Lindeberg condition holds in probability, since its expectation at threshold ε√m equals the expectation of the square of one stationary difference truncated at that threshold, tending to zero by square integrability. The martingale CLT gives the normal limit of u·M(m)/√m; the Cramér-Wold device gives the two-vector result. Noninteger times differ by at most one unit interval, with uniformly bounded second moment by (10). In (8) the corrector difference has uniformly bounded L² norm, hence both the CLT and the covariance limit apply to
\[
 (N_L(T),N_R(T))-(S/4)T(1,1).
\]
By stationarity the same limit holds on a log-time window (-T,0] rather than (0,T].

## 6. Matching the length cutoff and lattice boundary

We record why the log-time count has the same asymptotics as the length count. This is a bounded-L² comparison, not an informal identification of the two scales.

For integer M≥1 compare all continuum cross-cut edges of length in [1,e^M) with all such edges whose child time lies in [e^{-M},1). For length bin [e^j,e^{j+1}), j∈Z, let Y_{j,M} count edges belonging to exactly one window. The full bin count has uniformly bounded fourth moment by §3 of [the preceding boundary manuscript](directionless-boundary-clt-agent11.md), including negative j by scale stationarity. Its expected count with child time below u/e^j is O_K(u²) for 0<u≤1, by the pair integral with Q_K≤1. Its expected count above u/e^j is O_K((1+u^{K+1})e^{-c u}) for u≥1, by the high-time estimate there.

If 0≤j<M, a mismatch requires a time ≥1 or <e^{-M}; the high-time bound with u=e^j and the low-time bound with u=e^{j-M} apply. If j<0 only time-window inclusion is possible, with time≤1, and the low-time bound with u=e^j applies. If j≥M only time-window inclusion is possible, with time≥e^{-M}, and the high-time bound with u=e^{j-M} applies. Thus the sum over all j of \(\Pr(Y_{j,M}>0)^{1/4}\) is bounded by an absolute K-dependent constant, uniformly in M: the low-time terms form geometric series and the high-time terms superexponentially summable series. Hölder gives \(\|Y_{j,M}\|_2\le C_K\Pr(Y_{j,M}>0)^{1/4}\). Minkowski proves the total mismatch count is bounded in L² uniformly in M. The orientation-vector difference is bounded componentwise by this count.

Consequently the orientation CLT and covariance limit for log time transfer to length bins. By the exact simultaneous lattice coupling in (15) of the preceding manuscript, the large bins coincide under the endpoint bijection with their orientation preserved, since the time order is preserved. Its summable L² errors transfer the same statements to the single lattice cut. An incomplete final length bin has uniformly bounded L² count. This proves the claimed single-cut statements, and identifies the earlier total-count covariance-series variance as \((1,1)\Sigma_K(1,1)^{\mathsf T}\).

For the interval [1,n], the two length-≤n/8 cut vectors are independent, as proved in §7 of that manuscript. The difference between the true interval boundary and their sum is bounded in L², componentwise as well as for the total. For the left cut, children on the right are outbound, and for the right cut children on the left are outbound. The covariance matrix is invariant under swapping the orientation labels by reflection, so the two independent limiting matrices are both Σ_K. Their centering is S/4 per log n per component per cut, with only O(1) from the n/8 cutoff. This proves (1).

## 7. Exact evaluation at K=1

For K=1, put a=A_1, b=B_1, independent exponential(1). The total-count corrector is
\[
 \phi_+=\phi_L+\phi_R=\tfrac12\log(\max(a,b))
\]
and the signed difference corrector is \(\phi_-=\phi_L-\phi_R=\tfrac12(\log a-\log b)\). Additive constants have no effect.

### Total-count variance

If a>b, only left arrivals affect the maximum or create crossing edges. A left insertion x∈(0,a) has reward \(1_{\{x<(a-b)/2\}}\) and corrector increment \(\tfrac12\log(\max(x,b)/a)\). When b>a reflect. Substituting b=ar, x=au, using the exponential densities and integrating a²e^{-a(1+r)} over a, gives the total-count single-cut variance
\[
 \sigma_+^2=4\int_0^1\frac{I(r)}{(1+r)^3}dr,
 \quad
 I(r)=\int_0^1
  \left(1_{\{u<(1-r)/2\}}+
       \tfrac12\log(\max(u,r))\right)^2du .
 \tag{11}
\]
The factor 4 consists of reflection symmetry and \(\int_0^\infty a²e^{-a(1+r)}da=2/(1+r)^3\).

Let c=(1-r)/2. Direct integration yields
\[
 \int_0^1\log²(\max(u,r))du=2+2r\log r-2r,
\]
and
\[
 \int_0^c\log(\max(u,r))du=
 \begin{cases}
 c\log c-c+r,&r\le1/3,\\
 c\log r,&r\ge1/3 .
 \end{cases}
\]
After expanding the square in (11), we obtain
\[
 I(r)=
 \begin{cases}
 (1+r)/2+(r/2)\log r+c\log c,&r\le1/3,\\
 1-r+\tfrac12\log r,&r\ge1/3.
 \end{cases} \tag{12}
\]
For explicit endpoint verification, primitives of \(I(r)/(1+r)^3\) on the two subintervals are respectively
\[
 F_1(r)=-\frac1{2(1+r)}
       +\frac{r²}{4(1+r)^2}\log r
       +\frac{r}{2(1+r)^2}\log c
       -\frac18\log(1-r^2)
\]
and
\[
 F_2(r)=\frac{r}{(1+r)^2}
       -\frac{\log r}{4(1+r)^2}
       +\frac14\left[\log r-\log(1+r)+\frac1{1+r}\right].
\]
Differentiation verifies these expressions on their open subintervals. With the continuous limit at zero,
\[
 F_1(1/3)-F_1(0)=\frac18+\frac9{64}\log3-\frac38\log2,
 \qquad
 F_2(1)-F_2(1/3)=\frac14\log2-\frac9{64}\log3 .
\]
Therefore
\[
 \sigma_+^2=(1-\log2)/2. \tag{13}
\]

### Signed difference variance

For the left insertion, the jump of the signed-count martingale is \(r_L+\frac12\log(x/a)\). Its squared integral, conditional on a,b, equals a/2 when a≤b. When a>b it equals \(a[1/2+c\log c]\), with c=(1-b/a)/2: expand the square and use \(\int_0^c\log u\,du=c\log c-c\), \(\int_0^1\log²u\,du=2\). The right side contributes the same expectation by reflection (the sign reverses before squaring). Thus
\[
 \sigma_-^2=1+4\int_0^1\frac{c\log c}{(1+r)^3}dr.
\]
A primitive for this last integrand is
\[
 G(r)=\frac{r}{2(1+r)^2}\log c
       -\frac18\log(1-r)+\frac18\log(1+r)
       +\frac1{4(1+r)}.
\]
It has continuous limits G(0)=1/4 and G(1)=1/8 (the two divergent log terms cancel). Hence \(\sigma_-^2=1-1/2=1/2\).

Reflection swaps the two orientation coordinates and leaves the total unchanged while reversing the difference. Their covariance is therefore zero. From (13) and the difference variance, the diagonal of Σ_1 is \((\sigma_+²+\sigma_-²)/4=(2-\log2)/8\), and the off-diagonal is \((\sigma_+²-\sigma_-²)/4=-\log2/8\). This proves (2), and the interval conclusion (3) follows from (1).

## 8. Scope and verification targets

This is an all-K finite-dimensional formula for the boundary variance and orientation covariance; it does not yet evaluate the general-K integral in elementary closed form. K=1 is fully evaluated. All comparisons are in the *directionless* graph, distinct from Huang's two-sided Theorem 1.5. Source and scoped priority evidence are in the preceding manuscript. No new source-stated original conjecture count.

Request independent review of the crossing criterion (4), the combined-order-statistic identity (5), correctors (6)–(9), martingale conditional-variance ergodic argument, positive-definite covariance proof, and exact K=1 integrals (11)–(13). The log-time construction is also a shorter alternative to the earlier intensity-score nondegeneracy and block-CLT argument. All computations here are analytic; finite or numerical diagnostics, if supplied, are ancillary.
