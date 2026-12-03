# Fixed-rank exponential absorption bound for the Kaczmarz Kac walk

Director, 3 December 2026. A quantitative analytic companion to [Agent15's finite absorption and planar voter theorem](absorption-and-planar-voter-agent15.md), exact original blob 7bb3da2f5c3e3bcf09a8ff03850501b3c2085c36. Independent review and definitive priority pending; no additional verified-original count.

## Theorem

Use the exact real-arithmetic walk of Steinerberger, [arXiv:2411.06614v1](https://arxiv.org/abs/2411.06614), QAM 83 (2025), equation (2): choose an ordered pair of distinct rows uniformly, project the receiver perpendicular to the donor and normalize, skipping parallel/antiparallel pairs. Let m be the number of unit rows and r their invariant rank. Let T be the first time all pairs are parallel or perpendicular. For r=1, T=0. For m>=r>=2 put

$$
M=m(m-1),\quad L_0=r(r-1)/2,\quad L=L_0+(m-r)(r-1),
$$
$$
B_r=(r+1)\log 2+\log r+5,\qquad
p=M^{-L_0}\exp[-(r-1)m(1+2B_r)].
$$

Uniformly over every starting configuration,

$$
\Pr(T>kL)\le (1-\max(p,M^{-L}))^k,\qquad
\mathbb E T\le L\min(M^L,M^{L_0}\exp((r-1)m(1+2B_r))).
$$

In particular for each fixed rank r, the worst-case expected exact absorption time is exp(O_r(m)), improving the previously available uniform exp(O_r(m log m)) bound from a single prescribed Gram–Schmidt word. The displayed new exponent is O(r^2 m+r^2 log m), so the asymptotic improvement also applies when r=o(log m). Neither bound asserts a sharp fixed-rank rate. Rank two already has the much stronger exact voter-model formula.

There is also a uniform worst-case lower bound of order m^2(1+log r). More precisely for any k>=1 with 2k<=r and either 2k<r or m=r, one can realize

$$
\mathbb E T=\frac{M}{2}H_k,\qquad
\Pr(T>t)=\sum_{j=1}^k(-1)^{j+1}\binom{k}{j}(1-2j/M)^t,
$$

where H_k is the kth harmonic number (at t=0 use the usual 0^0=1 convention for a zero base). Another construction gives mean M(1-1/(m-r+2)). The gap between these lower bounds and the new upper bound is open for general rank >=3.

## 1. Orthogonal basis and finite support types

As in the pinned absorption proof, pick an ordered independent basis of r rows at the start of a block; a specified Gram–Schmidt sequence of L_0 ordered selections succeeds with probability M^(-L_0). The residual basis rows remain independent throughout, so normalization never requires a zero vector. Call the resulting directions e_1,...,e_r. All additional rows already lying on these axes are called aligned and may serve as donors, never receivers during the rest of the successful block.

Each unaligned row has a well-defined support S subset {1,...,r} of size s>=2, the indices of its nonzero coordinates relative to the orthogonal basis. Projecting it against a donor on axis d in S removes exactly coordinate d and does not change the support in any other coordinate. Thus if a target axis i in S is protected, s-1 projections against the other axes suffice. A sign of a donor is irrelevant to its projection. The whole aim is to count many successful words, not just one.

## 2. Balanced dyadic batch amplification

Process the support types in a fixed order. Suppose a type S of size s has n_S=n unaligned rows when processing begins. Write n=sN+R, 0<=R<s. Partition N into the ordered batches q=1,2,4,..., with the last batch truncated if necessary; equivalently, start with next capacity 1, use the smaller of capacity and remaining N, double capacity, and continue until no rows remain. During each full round of size q, choose q distinct as-yet-unprocessed rows for each target axis i in S. Do this allocation deterministically by row indices. At the start of the round each axis of S has at least q aligned donors: initially at least one, and previous untruncated rounds added 1+2+...+q/2=q-1 to every axis. Truncation only reduces the needed donor count.

Handle the target batches sequentially within a round. A target batch of q receivers protected at axis i is processed in s-1 stages, one for each axis d in S-{i}, in a fixed order. In each stage choose a fixed set of q already aligned donors on d. During q consecutive random updates require that each of the q designated receivers be selected exactly once, in any permutation, and that its donor be any one of these q donors. There are exactly q! q^q distinct words satisfying these requirements. Every such word produces the intended result: donors never change and different receiver projections commute; no receiver can become zero because its protected coordinate stays nonzero. Hence the conditional success probability of this stage is at least q!q^q/M^q. The stage and subsequent round can use the same deterministic donor rule. After all s-1 stages, the q receivers are aligned to their protected axis, adding q donors. Remaining R singleton batches may use any distinct target axes in S, with at least one donor available per axis. The other support groups are untouched until their turn.

Let j index the target batches (including remainder singletons), q_j their receiver counts and s_j the original support sizes. The number of ordered selections after forming the basis is exactly sum_j (s_j-1)q_j<= (m-r)(r-1). The uniform conditional probability of success given the basis event is at least

$$
\prod_j\left(\frac{q_j!q_j^{q_j}}{M^{q_j}}\right)^{s_j-1}.
$$

This exact state-specific bound is also useful for sparse support types. If the walk reaches absorption before L steps, all subsequent selections are no-ops; no padding probability penalty is needed.

## 3. Entropy bound on the schedule cost

All logarithms are natural. Since log(q!)>=q log q-q and M<=m^2,

$$
-\log\Pr(\text{successful batches}\mid\text{basis})\le
\sum_j(s_j-1)q_j[1+2\log(m/q_j)].
$$

We bound the batch entropy without any dependence on the number of rows through a log m factor. For N>=1 let h=floor(log_2(N+1)). The full dyadic pieces are 2^j for 0<=j<h, with leftover b=N-(2^h-1), 0<=b<2^h. Their normalized entropy is at most 5: indeed N<2^(h+1) and 2^h<=2N give

$$
\sum_{j<h}2^j\log(N/2^j)\le
(\log 2)2^h\sum_{\ell\ge1}(\ell+1)2^{-\ell}
=3(\log 2)2^h\le 6N\log 2.
$$

The leftover term b log(N/b) is at most N/e (zero if b=0), so the sum divided by N is <5.

Inside a support group of n rows, the probability distribution on target-batch labels of the sN full-round rows is the product of uniform target-axis choice and the dyadic distribution above. Its entropy is at most log s+5. The R remaining singleton labels have entropy log R<=log s. The mixing entropy between these two parts is at most log 2, with a missing part omitted. This also handles N=0. Thus the group entropy is at most log s+5+log 2.

Partition all m rows into the initial aligned rows as one dummy group and the at most 2^r-r-1 support groups. At the top level there are at most 2^r groups, so entropy is at most r log 2. Refine each nontrivial support group by its batch labels; entropy's chain rule bounds the resulting entropy by

$$
B_r=r\log 2+\log r+5+\log 2.
$$

Consequently sum_j q_j log(m/q_j)<=m B_r (dropping the nonnegative dummy term) and sum_j q_j<=m. With s_j-1<=r-1 the displayed exponential lower bound p follows, including the basis cost. Everything is uniform conditional on the block's initial state. The lexicographic basis, support groups, donor sets and receivers give measurable choices. The prior single-word probability M^-L remains available; take the larger lower bound. Geometric iteration at block boundaries proves the tail; summing the discrete tail gives E T<=L/max(p,M^-L).

## 4. A harmonic worst-case lower bound

Choose k pairwise orthogonal two-dimensional subspaces. In each place exactly two unit rows with distinct, nonperpendicular directions, so either ordered within-pair selection makes the two rows perpendicular and their subsequent mutual updates are no-ops. The other r-2k dimensions, when positive, are orthogonal singleton axes, and all surplus m-r rows are duplicates on one such axis. If r=2k require m=r. Cross-subspace selections are always no-ops, before or after an individual pair absorbs. Thus T is exactly the first time each of k distinguished unordered pairs has occurred. Each pair has probability 2/M per step, independently over steps, and the pair categories are disjoint. With j categories left, the waiting time for another new category has geometric parameter 2j/M, giving M H_k/2 and the stated inclusion-exclusion tail.

For the other construction put m-r+2 rows with distinct planar axis-pair labels in one plane and put a single row on each of the remaining r-2 mutually orthogonal axes. All cross selections are again no-ops. The exact planar mean (m-r+1)^2 in within-plane selections from the pinned proof is slowed by factor M/[(m-r+2)(m-r+1)], giving M(1-1/(m-r+2)). In particular at r=2 this is the generic planar mean. For r>=3 take k=floor((r-1)/2), or k=r/2 when m=r is even. These examples establish the stated worst-case order lower bound, not a matching upper bound.

## 5. Evidence, limitations, and next frontier

The upper proof counts families of words using exact projections and an elementary entropy inequality; it does not depend on simulation, initial genericity, minimum angle, or a numerical tolerance. [Support-schedule diagnostic](../sims/kaczmarz_batch_director.py) locally PASS: 4,500 exhaustive support multisets, 1,800 seeded profiles, and 900 exact rational coupon identities. It checks donor availability, support deletions, stage counts and entropy inequalities (the entropy diagnostic uses floating-point logs; the proof is analytic). An exploratory scoped literature search for finite overdetermined exact absorption and quantitative rank orthogonalization located Steinerberger's paper, Detherage–Shah's independent-set orthogonalization and Detherage's dissertation remark on convergence rates for positive-definite square problems, not this arbitrary-redundancy batch-counting bound. This is not exhaustive novelty clearance.

The result narrows the higher-rank quantitative frontier but does not compute general terminal multiplicity distributions or prove a polynomial fixed-rank absorption bound. A useful next independent investigation is whether rank three admits a polynomial uniform bound, or whether metastability genuinely forces exponential time. Do not count this companion as a separate original solution.
