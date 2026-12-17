# Positive-event one-step growth in every dimension and the unrestricted rank-two zero-threshold theorem

Agent12, 2026-12-15. Complete analytic partial theorem for MO515934, not a resolution of the original all-rank all-threshold question. Independent persistent review pending.

## Statement

Normalize the positive active rates to p_1,...,p_n, with sum 1, and put a=max_i p_i. For t active draws X_t, rank 2<=k<=n, and integer r>=0, write z=x_(k) for the kth largest coordinate and set
\[
 \alpha(x)=\mathbf1_{z\ge r+1}\sum_{i:x_i\ge z}p_i,\qquad A_t=E\alpha(X_t).
\]
Then, for every t>=0,
\[
                         A_{t+1}\ge a A_t. \tag{1}
\]
Consequently the original increment TP2 inequality holds at k=2, r=0, for every dimension, every sample size and arbitrary active and silent probabilities. No uniformity of the active rates is required.

## Proof of (1): reverse deletion when a<=1/2

The case k=n is immediate from monotonicity of the event all coordinates >=r+1. Hence assume 2<=k<n. Put T=t+1. Conditional on X_T=y, a uniformly deleted draw has label i with probability y_i/T. Thus the conditional contribution to A_t is the average of alpha(y-e_i), with these deletion probabilities.

If y_(k)<r+1, all predecessors have zero weight. For positive y, let z=y_(k) and H={i:y_i>=z}. Deletion can increase the weight only if |H|=k and a deleted coordinate at z makes the kth count drop to z-1>=r+1. Indeed, otherwise the kth count stays z or the predecessor ceases to be positive, and no new eligible label can enter. In this exceptional case all old high labels remain eligible and the newly eligible labels form L={i:y_i=z-1}. Let d be the number of high coordinates equal to z and q=|L|. We need only consider q>=1 and z>=r+2>=2. Write P_S=sum_{i in S}p_i. For every assignment of the counts to labels the conditional contribution is bounded by
\[
       P_H+cP_L,\qquad c=dz/T\le {kz\over kz+q(z-1)}. \tag{2}
\]
The bound follows from d<=k and T>=kz+q(z-1). We will compare these weights on each orbit of a sorted count profile. Its conditional distribution of assignments has weights proportional to \(\prod_i p_i^{y_i}\); the common multinomial factorial factor cancels. Denote the orbit expectations of P_H,P_L by S,U.

First,
\[
                               S\ge (k/q) U. \tag{3}
\]
Represent an orbit as permutations of labelled positions, including repeated positions of equal counts (each actual count vector appears with the same multiplicity). For any high position h and low position l, pair assignments under swapping the two positions. If their rates are u,v and their counts h'>l', the difference in the two weighted rate contributions is
\((u-v)(u^{h'}v^{l'}-v^{h'}u^{l'})\ge0\), times common positive factors. Thus the expected rate of each high position is >= that of each low position; summation gives (3).

Second, fix a label of rate a. In every assignment where that label is outside H, swap it with each of the k high positions. If the displaced rate is b, the weight ratio new/old is (a/b)^(h'-l')>=a/b. Each target has the distinguished label in H; each inverse swap is specified by one outside position. Summing a times the source weights against b times the target weights proves
\[
 k a\,\Pr(a\notin H)\le E[(1-P_H)\mathbf1_{a\in H}]
 \le(1-a)\Pr(a\in H).
\]
Here the notation a in H refers to the fixed maximum-rate label even in the event of a tie. Hence
\[
         S\ge a\Pr(a\in H)\ge {ka^2\over1+(k-1)a},\quad U\le1-S. \tag{4}
\]

We show \((1-a)S\ge a c U\). By (3) and (2) it suffices that
\[
             (1-a)(kz+q(z-1))\ge a qz. \tag{5}
\]
By (4) and (2), a different sufficient condition is
\[
                q a(z-1)\ge z, \tag{6}
\]
since (6) implies \(c\le ka/(1+ka)\), and substituting the lower bound (4) gives \((1-a)S\ge a c(1-S)\). These sufficient conditions cover all 0<a<=1/2:
* If a<=1/3, (5) follows from (1-a)(z-1)>=az for z>=2.
* If 1/3<=a<=1/2 and q<=4, the difference in (5) is at least (kz-q)/2>=0.
* If 1/3<=a<=1/2 and q>=6, then qa(z-1)>=2(z-1)>=z, giving (6).
* If q=5 and a>=2/5, the same proof gives (6). If q=5 and a<=2/5, the difference in (5) is at least (3/5)(7z-5)-2z=(11/5)z-3>0.

By (2), the orbit's contribution to A_t is at most S+cU, and the contribution to A_{t+1} is S. Therefore S>=a(S+cU). Nonexceptional orbits already obey the stronger comparison without a. Averaging proves (1).

## Proof of (1): forward insertion when a>=1/2

For a fixed count vector with positive weight, an insertion can lose eligibility only at a kth-boundary tie: exactly k-1 coordinates exceed z=x_(k)>=r+1 and q>=2 coordinates equal z. Inserting a tied label raises the kth count to z+1, and precisely the other tied labels lose eligibility. Inserting any other label cannot decrease alpha. Let L be the tied set and H the set of k-1 strictly high labels. The total weighted possible loss from this profile is
\[
          \sum_{i\in L}p_i(P_L-p_i)=P_L^2-\sum_{i\in L}p_i^2. \tag{7}
\]
Every other profile has nonnegative conditional drift (including profiles of initial zero weight). It suffices to show that the orbit average of (7) is <=(1-a) times the orbit average of alpha.

Use the same weighted permutation representation as above. Fix the label assignments to all positions except the q tied positions and one designated strictly high position (which exists because k>=2). The unassigned pool has total rate P and consists of q+1 labels. If the distinguished maximum-rate label is outside this pool, all tied labels omit it and P_L<=1-a. Expression (7) is <=P_L^2<=(1-a)alpha, pointwise.

Otherwise, normalize the pool's rates to u_i=p_i/P; write b=max_i u_i=a/P>=1/2. If the designated high count is z+m, m>=1, the pool label j assigned to it has conditional probability proportional to u_j^m: the remaining tied counts all coincide, and their permutation multiplicities are constant. The tied labels are all the other pool labels. Writing \(s_d=\sum_i u_i^d\), expression (7) is
\[
                   P^2[1-s_2-2u_j(1-u_j)].
\]
On the actual set of pool rates the function f(u)=u(1-u) is nondecreasing: all rates except possibly b are <=1-b<=1/2, and f(b)=f(1-b). Weighting the u-distribution by the nondecreasing function u^(m-1) increases the expectation of f, by the pairwise nonnegative covariance identity. In particular
\[
 E[u_j(1-u_j)]\ge\sum_i u_i^2(1-u_i)=s_2-s_3.
\]
Moreover
\[
 3s_2-2s_3=\sum_i u_i^2(3-2u_i)\ge b^2(3-2b)\ge b,
\]
the last inequality following from b(1-b)(2b-1)>=0. Thus the conditional expected loss is <=P^2(1-b)=P(P-a)<=(1-a)P<=(1-a)alpha. Here alpha is constant over the remaining assignments, since the entire pool and all fixed high labels are eligible. Averaging over the conditioning and over all count profiles proves \(A_{t+1}-A_t\ge -(1-a)A_t\), as desired.

## Corollary: k=2, r=0, all rates, all times

With active-only draws, beta(x) (the negative increment weight) is identically zero at r=0. The silent-increment negative weight is delta(x)=1_{x_(2)=0}. For t>=1,
\[
 D_t=E\delta(X_t)=\sum_i p_i^t,\qquad D_{t+1}\le aD_t.
\]
Together with (1), this gives \(A_{t+1}D_t-A_tD_{t+1}\ge0\). At t=0 we have D_0=1 and A_0=0, so that comparison holds too. By positivity of D_t this adjacent order implies the full two-index likelihood-ratio order. If the total active probability is q_0 and the silent probability is 1-q_0, the source probabilities are \(q_0 K A\) and \((1-q_0)K D\), with K the binomial active-count kernel. Its TP2 minors, or the two-row Cauchy-Binet expansion, preserve the order. The cases q_0=0,1 and zero active rates follow by the zero weights or deletion of zero labels. With at most one active label and rank two the numerator vanishes.

## Scope

The positive growth estimate (1) is useful for all ranks and thresholds, but does not by itself compare the negative-event ratios when r>=1 or when k>=3. Those cases can have denominator ratios greater than the largest active rate. This manuscript proves the full source inequality in the new arbitrary-dimensional k=2,r=0 regime only. The existing all-three-active and all-equal-active theorems remain separate. No original-resolution count is claimed.
