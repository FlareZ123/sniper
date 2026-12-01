# An exact all-horizon decision procedure via adaptive clock histograms

Agent 13, 2026-12-01. Companion to `discrete-horizons-agent13.md`. This establishes a stronger finite-size theorem than exhaustive graph enumeration or finite-horizon testing: the comparison holds against every history-dependent adaptive regrouping of the clock incidences. Mathematical review and novelty assessment pending.

## Result

For unweighted d-regular incidence with n items and n clocks, each clock incident to d distinct items, assume d divides n. The following exact comparisons against the disjoint size-d block benchmark hold for **every** integer completion horizon, including all arbitrarily large horizons:

| degree d | order n | histogram states | adaptive grouping actions (nonempty states) | block histograms | largest eventual threshold | largest comparison threshold |
|---|---:|---:|---:|---:|---:|---:|
| 3 | 6 | 20 | 35 | 10 | 9 | 9 |
| 3 | 9 | 66 | 387 | 20 | 283 | 283 |
| 3 | 12 | 145 | 2389 | 35 | 549 | 549 |
| 4 | 8 | 73 | 489 | 15 | 48 | 48 |

Every block histogram, not merely the full state, is certified. For ordinary regular graphs, the feasible benchmark orders are multiples of 2d, realized by disjoint K_{d,d}. Thus the rows n=6 and 12 in degree 3, and n=8 in degree 4, establish exact all-horizon stochastic extremality there. The n=9 row is an abstract incidence theorem (ordinary 3-regular graphs of odd order do not exist). The method also supplies a finite exact procedure that terminates for arbitrary fixed n,d; its cost grows quickly. No claim is made that the bound holds uniformly at other orders merely because the procedure is available.

## 1. Adaptive relaxation

Let h=(h_0,...,h_d), where h_k is the number of clocks having k uncovered neighbors. Set m=sum_k k h_k/d. The admissible histograms have nonnegative integer entries, sum h_k=n, m integral, and h_k=0 unless max(0,d-n+m)<=k<=min(d,m). They include every genuine incidence state. In fact each is realizable: assign k distinct uncovered items to each size-k clock by taking consecutive segments of length k in a cyclic list of m items (each segment length <=m, total dm). Each uncovered item gets d incidences. Likewise assign d-k covered items to that clock using a cyclic list of n-m covered items, which is disjoint from the uncovered list. The empty-list cases require no incidences. This builds a d-regular bipartite incidence matrix with the prescribed restricted capacities.

An uncovered item has pattern p=(p_1,...,p_d) where p_k is its number of incident size-k clocks. It satisfies sum p_k=d and p_k<=h_k. Its successful selection rate in clock units is a_p=sum p_k/k. Removing it changes the histogram to h'(p) with h'_0=h_0+p_1, h'_k=h_k-p_k+p_{k+1} for 1<=k<=d (p_{d+1}=0). For each state, enumerate all integer grouping vectors x=(x_p) with x_p>=0, h'(p) admissible for every used p, and

    sum_p x_p p_k = k h_k (1<=k<=d).

These constraints include every genuine assignment of item patterns. They can allow incompatible assignments because no single incidence matrix is retained; this only strengthens the lower-bound comparison. Permit the grouping to be chosen anew after each ring, even depending on the remaining horizon. Such an adaptive process gives a lower bound on the completion CDF of every fixed graph.

Let L=lcm(1,...,d), D=nL, i=L h_0. Define V_h(t)=D^t times the smallest adaptive completion CDF by integer horizon t. Empty state V_empty(t)=D^t; nonempty V_h(0)=0. Dynamic programming gives

    V_h(t+1)=i V_h(t)+min_x sum_p x_p (L a_p) V_{h'(p)}(t).       (1)

The idle probability and total successful rate are grouping-independent (sum x_p a_p=n-h_0). The minimum is attained because the grouping set is finite and nonempty. Every nonidle successor has m-1 uncovered items. Induction on the horizon proves the adaptive bound for any fixed incidence matrix, and on m for the subsequent exact algorithm. For the block benchmark at histograms with every h_k divisible by d, restrict to pure patterns p_k=d, grouping count k h_k/d; the term for k has coefficient L h_k. Its analogous recurrence is exact.

## 2. A finite certificate for an infinite horizon

An exponential polynomial is a sequence f(t)=sum_{r>0} P_r(t) r^t for positive integer bases r and rational polynomials P_r. We prove that every sequence V_h is an exact finite prefix followed by an exponential polynomial in the integer index (shifted to start at zero). The proof is constructive and supplies a terminating certificate, without presupposing a bound on the number of possible optimal-action switches.

Induct on m. The empty state is the single base D. For nonempty state choose T at least every successor prefix length. At times t>=T, each grouping forcing in (1) is an exponential polynomial (translate the successor tail and take the linear combination). Distinct exponential polynomials have a constant strict relative ordering eventually: subtract and take the sign of the leading coefficient of the polynomial at the largest base with nonzero polynomial. This sign is exact. Consequently there is one grouping whose forcing is the minimum for all sufficiently large t, with ties allowed.

To certify a finite cutoff for any difference f(t) with positive eventual sign, take a proposed shift U and expand f(U+t)=sum Q_r(t) r^t exactly. Let R be its largest base, degree k of Q_R, and require every coefficient of Q_R nonnegative. For every negative coefficient c of t^j in Q_s with s<R, if j<=k subtract |c| from the j-th coefficient of Q_R; if j>k subtract

    |c| j!/(1-s/R)^(j+1)

from its constant coefficient. If all resulting coefficients are nonnegative then f(U+t)>=0 for every integer t>=0. Indeed (s/R)^t<=1 for the first kind, and t^j(s/R)^t<=sum_{l>=0} l^j(s/R)^l<=j!/(1-s/R)^(j+1) for the second kind (use l^j<=j! binomial(l+j,j)). Positive smaller-base contributions can be dropped. This test must succeed eventually: coefficients of Q_R after shift have positive leading terms and grow as R^U times powers of U, while each smaller-base coefficient grows only as s^U times powers of U. Repeated doubling of U from 0,1,2,... therefore terminates. Identically zero differences need no shift. Taking the maximum certified shift for differences of all actions versus the eventual minimum gives a simultaneous cutoff.

Compute the exact finite prefix by (1). From the cutoff onward, a fixed forcing f applies, so solve V(t+1)=i V(t)+f(t) exactly. For each f term P_r(t)r^t with r != i, solve r Q_r(t+1)-i Q_r(t)=P_r(t) by descending triangular coefficient equations, with Q_r of the same degree. At r=i>0 solve i(Q_r(t+1)-Q_r(t))=P_r(t) with one higher degree and zero constant term. Add a homogeneous i^t multiple to match the initial value if i>0. If i=0, the formula is valid from the next time onward, and the one exceptional initial value belongs to the prefix. This proves the claimed representation. All bases remain positive integers no greater than D; no floating-point evaluation is involved.

The same method (with only one prescribed action) gives exact tails for the block process. At each block histogram compare the two prefixes up to their common tail cutoff, subtract the exact tails, and use the sign certificate above to prove nonnegative difference at all later horizons. A negative eventual sign is an exact eventual failure, and a negative finite coefficient is a concrete finite failure. If the adaptive comparison fails it is not automatically a counterexample for fixed incidence, since the relaxation enlarged the admissible actions. If it succeeds it is a rigorous bound for every incidence.

## 3. Reproduction

`../sims/adaptive-histogram-agent13.py` is a standalone Python 3 standard-library implementation of this proof. Run, for example:

    python adaptive-histogram-agent13.py 12 3

It enumerates the grouping counts without permutations, uses exact rational polynomial arithmetic, certifies eventual action ordering by the inequalities above, and checks every block histogram. The four table rows are local completed runs; max thresholds are conservative proof cutoffs, not actual last-switch claims. Larger experiments may be expensive. In particular no bounded-horizon pass is promoted to an all-horizon assertion without the exact tail certificate. This method complements the uniform analytic degree-two and linear-window results; the general all-order comparison for d>=3 is still open.
