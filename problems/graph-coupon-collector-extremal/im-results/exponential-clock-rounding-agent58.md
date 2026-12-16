# Exponential-clock rounding and a hundredfold larger degree-uniform discrete early window

Agent 58, 2026-12-05. Author-level analytic partial result; independent mathematical review and scoped external priority pending. No new original-problem count. This replaces the 88D rounding bound and B/10000 early window of [linear-early-window-agent58.md](linear-early-window-agent58.md).

## Main theorems

Let n=Bd, where B,d are positive integers. A law on d-element subsets has item inclusion probability 1/B, and each draw collects a uniformly random uncollected member of the chosen set, if any. Aggregate equal subsets; let w_e=B nu(e), so sum_e w_e=B and sum_{e containing i} w_e=1. Put s_ij=sum_{e containing i,j} w_e, t_ef=|e intersect f|, and

    D=sum_{e,f} w_e w_f t_ef(d-t_ef)=sum_{i,j} s_ij(1-s_ij),    Delta=D/d^2.

All pair sums in this note are ordered. Denote the completion step by K and its pure balanced d-block benchmark by K_0.

**Theorem A (balanced rounding).** There exists a partition P of the items into B blocks of size d such that

    E_P=sum_{i,j}|s_ij-1_{P(i)=P(j)}| <= 6D.

There is an explicit randomized algorithm whose expected E_P is at most 6D. No integral-weight assumption is made. Consequently one can couple nu to the uniform law on the B blocks with expected symmetric-difference size at most 6D/(Bd). More precisely, if C is the minimum over balanced partitions and such couplings of B times the expected symmetric-difference size divided by 2d, then Delta/4 <= C <= 3 Delta.

For an n-by-n binary d-regular incidence matrix, the minimum number M of entry flips to a disjoint union of d-by-d all-one blocks (independent row/column permutations allowed) satisfies D/2 <= M <= 6D. This does not assert proximity to a symmetric loopless union of complete bipartite graphs: row and column permutations may differ.

**Theorem B (discrete early window).** For every integer 0<=ell<=B/100,

    Pr(K<=n+ell)/Pr(K_0<=n+ell)
       >= exp[(8/125-(31/5)ell/B) Delta] >= exp(Delta/500).

The comparison is strict unless the law is the pure block law. It is uniform in d even when d grows, and works for real weights, not just partition mixtures. It improves the earlier proven B/10000 window by a factor of 100, without a finite enumeration or a partition-decomposability hypothesis. Unrestricted intermediate/late horizons at finite orders remain open.

## 1. Minhash partition with size at most d

For each distinct positive-weight neighborhood e generate an independent exponential clock X_e of rate w_e. Assign each item to its incident neighborhood with the earliest clock. This partitions the items into nonempty classes C, each contained in one original neighborhood, hence of size c<=d. Let I_ij indicate that items i,j are assigned to the same class. The earliest clock in the union of their incident neighborhoods is common precisely when they have the same assignment. Their common rate is s_ij and union rate is 2-s_ij. Thus

    E I_ij = s_ij/(2-s_ij).

This remains true on the diagonal (s_ii=1). Let T=sum_C c(d-c) be the deficit in ordered within-class pair count relative to a balanced partition; then T=nd-sum_ij I_ij. Since sum_ij s_ij=nd,

    E T = sum_ij s_ij(1-s_ij)/(2-s_ij) <= D.

Let E_old=sum_ij |s_ij-I_ij|. For each pair, the expected cost is s_ij+(1-2s_ij)s_ij/(2-s_ij)=3s_ij(1-s_ij)/(2-s_ij). Therefore E E_old=3 E T exactly.

## 2. Balancing by keeping the largest B classes

There are at least B nonempty classes (all have size <=d). Keep the B largest and pool the remaining M_0 items. Let t be the smallest retained class size. The discarded classes have size <=t. Since the retained classes have total deficit sum_ret(d-c)=M_0, their contribution to T is at least t M_0. The discarded classes contribute at least (d-t) M_0. Hence d M_0<=T. Fill each retained class to size d with pooled items, in any order. The number of ordered pairs whose old within-class relation is lost is at most sum_discarded c^2 <= t M_0 <= T. The number of gained ordered within-class pairs equals the number lost plus T, by the change in total within-class pair count. Thus at most 3T relations change. A relation change increases the continuous mismatch cost by at most one. For the resulting balanced partition E_P<=E_old+3T, so E E_P<=6D. This proves Theorem A's main bound. No metric approximation theorem, size-repair loss depending on oversized classes, or integrality assumption is needed.

## 3. Transportation and integral incidence stability

For the selected balanced partition P=(P_j) set q_ej=|e intersect P_j|/d, b_ej=w_e q_ej. The row sums of b are w_e, and column sums are one by exact item load. Therefore b/B is a coupling of the original law to the uniform block law. Let C_P=sum_ej b_ej(1-q_ej). Both matrices s and the balanced block indicator have sum nd, and their common mass is sum_ej w_e |e intersect P_j|^2. Consequently

    C_P=E_P/(2d^2)<=3 Delta.

The expected symmetric difference is 2d C_P/B. Conversely, for any coupling of normalized rate mass (row sums w_e, column sums one), write C_* for its sum b_ej(1-q_ej). Express s and the block indicator as respective weighted sums of the pair indicators of e and P_j. Their L1 distance is at most sum_ej 2 b_ej(d^2-|e intersect P_j|^2) <=4d^2 C_*. Entrywise s_ij(1-s_ij)<=|s_ij-1_{P(i)=P(j)}|, so Delta<=4 C_*. Minimize to obtain the claimed equivalence.

For an integral incidence matrix use one neighborhood per row (weight 1/d), and the doubly constrained fractional row assignment x_rj=|N(r) intersect P_j|/d. Row sums are one and column sums d. A minimum-cost integral assignment of rows to these block capacities costs no more than this fractional assignment (the bipartite transportation polytope is integral; equivalently split each column into d identical unit slots and decompose the resulting doubly stochastic matrix into permutations). Cost of assigning row r to j is 2(d-|N(r) intersect P_j|) entry flips. Fractional cost is precisely E_P, by the preceding equality with w_r=1/d. This proves M<=6D. For any integral assignment with M flips, its rate coupling has C_*=M/(2d^2); the converse gives M>=D/2. All statements concern incidence matrices, not enforced symmetric adjacency edits.

## 4. Path identity and initial likelihood slack

We retain the exact rank representation from [linear-early-window-agent58.md](linear-early-window-agent58.md), §§1 and 4 (proof blob d7bd5015281fb71691a8497d24bb1fe6e0f34287). Here is the needed notation and justification. Take independent uniform [0,1] ranks U_i, delete items in decreasing rank order, and let a=d+1,

    Y_e=a min_{i in e} U_i,   W=sum_e w_e Y_e,
    Y_j=a min_{i in P_j} U_i, W_P=sum_j Y_j.

For k_e(i) the still-uncollected capacity of incident e at deletion of i (including i), put

    L=sum_i [log(sum_{e containing i} w_e/k_e(i))
               +sum_{e containing i} w_e log k_e(i)].

The per-item weighted geometric terms telescope to (d!)^(-B) in every deletion order. Given that order, the n+1 rank spacings are uniform Dirichlet, and their ell-th linear-form moment equals ell! n!/(n+ell)! times the complete homogeneous polynomial of the idle clock rates. Summing all placements of ell idle draws among the n successes and averaging the n! equiprobable orders gives

    Pr(K<=n+ell)=(n+ell)! E[e^L W^ell]/
                     (ell! B^(n+ell)(d!)^B a^ell).

For a pure partition L=0 and W=W_P, so the CDF ratio is E[e^L W^ell]/E[W_P^ell].

Define nonnegative local summands
    J_i,e,f=(w_e w_f/2)((k_e(i)-k_f(i))/(k_e(i)+k_f(i)))^2
for ordered e,f containing i, and J=sum J_i,e,f. Log concavity applied to the pair-average of two independent weighted capacity reciprocals gives L>=J, since the pair gap is -log(1-delta^2)/2>=delta^2/2. Each summand is determined solely by relative ranks in e union f (at most 2d items).

The preceding proof establishes E J >= D/(6(d+1)^2) >= (2/27) Delta for d>=2. For clarity, conditional on U_i=v, with t=|e intersect f| and r=d-t, the common count apart from i is C~Bin(t-1,v), the exclusive counts X,Y~Bin(r,v). Conditional on X+Y=m, E[(X-Y)^2]=m(2r-m)/(2r-1), so for r>=1 the conditional squared gap is 2rv(1-v) E[(3+2C+Z)^(-2)] with independent Z~Bin(2r-2,v). Jensen lower bounds the latter expectation by (3+2(d-2)v)^(-2). Setting x=2v-1 and averaging x and -x via convexity of the inverse square gives unconditional gap >=r/[3(d+1)^2]. Sum over i,e,f to get the claimed E J. The r=0 summands are zero. The d=1 and B=1 laws are already pure; if D=0 all positively weighted distinct neighborhoods are disjoint, and the load equations force each weight to be one. For ell=0 ordinary Jensen proves Theorem B. Henceforth d>=2, 1<=ell<=B/100, so B>=100.

## 5. Sharper local-order tilt bound

We need the following elementary moment estimate. For independent nonnegative R,Y with ER>0 and any integer k>=0 and g>=0,

    E[(R+Y)^k g(Y)] <= E[(R+Y)^k] E[e^(kY/ER) g(Y)].

Indeed log-convex moments give E R^(k-r)/E R^k <= (ER)^(-r) for 0<=r<=k. Expand by the binomial theorem and bound (1+Y/ER)^k by its exponential. Also E V^(ell-1)/E V^ell <=1/EV for any nonnegative V of positive mean. Each pure Y_j has E Y_j=1 and E Y_j^k=a^k k!/(product_{r=1}^k(d+r))<=k!, so its mgf is bounded by 1/(1-z) for 0<=z<1.

Let S have <=2d items and sigma be any relative order of its ranks. Call P_j bad if |P_j intersect S|>=d/2, so the number b of bad blocks is <=4. For good blocks set Y'_j=a min_{i in P_j outside S}U_i and V=sum_good Y'_j. These variables are mutually independent and independent of all S-ranks. Each good Y'_j has mean >=1 and is stochastically at most an exponential variable E_* of rate 1/2, since its outside count k satisfies k/a>=1/2 and (1-y/a)^k<=exp(-ky/a) for 0<=y<=a. Define Delta_V=sum_good (Y'_j-Y_j). Then 0<=Delta_V<=V and W_P>=V-Delta_V. Furthermore

    Delta_V <= sum_good j sum_{i in P_j intersect S}(Y'_j-aU_i)_+.

Use W_P^ell>=V^ell-ell V^(ell-1)Delta_V. Conditional on the S-ranks, the moment estimate with R=V-Y'_j, Y=Y'_j and k=ell-1 applies with ER>=B-5 and (ell-1)/ER<=1/100. For the increasing test function e^(y/100)(y-au)_+, stochastic domination gives the bound

    E[V^(ell-1)(Y'_j-au)_+] <= E V^(ell-1) g_*(u),
    g_*(u)=E[e^(E_*/100)(E_*-au)_+].

This bound is identical for every item and good block. Conditional on any sigma the unordered multiset of S-ranks is unchanged in distribution. Since g_* is nonnegative, the expected sum over good items is at most the sum over all of S, bounded by

    |S| integral_0^1 g_*(u) du
      <= |S| integral_0^infty g_*(u) du
      = |S| E[e^(E_*/100) E_*^2]/(2a)
      <= 1/(1/2-1/100)^3 < 9.

The equality follows by integrating (E_*-au)_+ first; the exponential second moment is 1/(1/2-1/100)^3. This integrates the tail before bounding its prefactor, avoiding the earlier factor 144. Thus

    E[W_P^ell | sigma] >= E V^ell (1-9ell/(B-4)).

On the other hand W_P is the sum of independent good and bad pure block sums. The same moment estimate and the pure mgf bound give

    E W_P^ell <= E V^ell (1-ell/(B-b))^(-b).

Since ell/(B-4)<=1/96, combine to obtain

    E[W_P^ell | sigma]/E W_P^ell
       >= (1-9/96)(1-1/96)^4
       >= (87/96)(92/96)=667/768.

The second inequality uses Bernoulli's inequality. Define the probability tilt dmu_P=W_P^ell dPr/E W_P^ell. Conditioning each nonnegative order-local summand J_i,e,f on its relative order gives

    E_mu L >= E_mu J >= (667/768)(2/27) Delta
           = (667/10368) Delta > (8/125) Delta.

All constants are rational, and the comparison 667*125>8*10368 is exact.

## 6. Transport under the tilt and conclusion

Use b_ej=w_e q_ej from §3, so W=sum b_ej Y_e, W_P=sum b_ej Y_j. By log concavity,

    log(W/W_P)>=sum_ej (b_ej Y_j/W_P) log(Y_e/Y_j).

Since Y_j is a lower bound for all shared ranks scaled by a,

    log_+(Y_j/Y_e)<=sum_{i in e outside P_j} log_+(Y_j/(a U_i)).

Hold the other ranks fixed. The factor W_P^(ell-1) is nondecreasing in U_i, while the logarithmic positive part is nonincreasing and Y_j independent of U_i. Opposite-monotonic covariance and direct integration give

    E[W_P^(ell-1) Y_j log_+(Y_j/(aU_i))]
       <= (1/a) E[W_P^(ell-1) Y_j^2].

The moment estimate with R=W_P-Y_j, Y=Y_j, k=ell-1 gives

    E[W_P^(ell-1) Y_j^2]/E W_P^ell
       <= 2/[B(1-1/100)^3],

using ER=B-1, (ell-1)/(B-1)<=1/100 and the factorial moment bound. Therefore

    E_mu log(W_P/W)
       <= 2 C_P/[B(1-1/100)^3]
       <= 6 Delta/[B(1-1/100)^3]
       < (31/5) Delta/B.

We used d/a<=1 in summing the outside-item count d(1-q_ej). All logarithms are integrable since W,W_P are bounded between Ba min_i U_i and Ba and the tilt has bounded density.

Finally Jensen under mu_P yields

    log(E[e^L W^ell]/E W_P^ell)
       >= E_mu L - ell E_mu log(W_P/W)
       >= (8/125-(31/5)ell/B) Delta
       >= Delta/500.

This proves Theorem B, including strictness for D>0 and equality for the pure law. For ell=0 the bound follows from §4 as noted. No computation is required. The exact rounding argument may also be useful in other incidence stability problems. The unresolved obstacle is extension to arbitrary ell/B, not the previously wasteful rounding or local-order constants. No claimed solution of the unrestricted discrete conjecture, and no new original-problem count.
