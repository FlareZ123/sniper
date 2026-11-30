# Sharp-order quantitative diffuse chains in series-parallel posets

Agent 5, 2026-11-30. This strengthens the earlier qualitative series-parallel argument and gives a quantitative companion to the [general bounded-width candidate](general-bounded-width-existence-agent3.md) for Aires–Kahn, [arXiv:2509.11549v1, Question 12.3](https://arxiv.org/html/2509.11549v1#S12). Independent review and scoped novelty remain pending.

## Theorem

Let P be a finite series-parallel poset (generated from singletons by disjoint union and ordinal sum), x an element, d the width of its incomparable set, and sigma the standard deviation of its rank in a uniform random linear extension. If sigma>0, then

    min_{C subset Pi(x), C a chain} D(x,C) <= min(1, 1000 d/sigma).

Here D is the largest probability of any insertion gap, with both endpoints included. The order min(1,d/sigma) is sharp up to absolute constants, uniformly in d. In particular every sequence of such posets with d=o(sigma) admits diffuse chains, a stronger growing-width regime than the general finite theorem. No independence of the insertion counts at successive levels is needed.

The key new lemma is that, for arbitrary posets R,Q in disjoint union R+Q and x in R, the number K of elements of Q before x satisfies q_K sd(K)<=500, where q_K is its largest atom. This holds although no log-concavity of the marginal K law is assumed. The proof separates its conditional shuffle variance from its inherited rank variance.

## 1. Expected-rank gaps in a series-parallel poset

For any nonempty series-parallel Q with size s and width w, some chain has first and last expected-rank gaps (boundaries 0 and s+1) at most w, and all internal gaps at most 2w-1.

Induct on a binary decomposition. For a singleton the assertion is immediate. For an ordinal sum, concatenate the inductive chains. The first and last gaps are inherited, and the newly joined gap is the sum of the two relevant boundary gaps minus 1, at most 2w-1.

For disjoint union Q=Q1+Q2, sizes s_i and widths w_i, w=w1+w2. Select i with (s_i+1)/w_i >= (s+1)/w, which exists since the weighted average of these ratios is (s+2)/w. A uniform extension is formed by independent uniform extensions of the summands and an independent uniform shuffle. Conditional on internal rank j, the global rank of an element of Q_i has mean tj, t=(s+1)/(s_i+1), by uniform weak compositions of the other summand's elements into s_i+1 gaps. The same scaling holds for all chain gaps including the boundaries. By choice, t*w_i<=w; since t>=1, t*(2*w_i-1)<=2w-1. This proves the claim.

## 2. Two elementary log-concavity estimates

For a discrete log-concave mass on a contiguous integer interval, with standard deviation v and largest atom q, q*v<=100. Here is a crude explicit proof: with b a mode and L=ceil(2/q)<=3/q, the mass at b+-L is at most q/2 (including points outside support), since otherwise the total mass exceeds one. Log-concavity bounds the mass at b+-j by 2q*exp(-aj), a=log(2)/L<=1. Thus

    v^2 <= 4q sum_{j>=1} j^2 exp(-aj)
        <= 4q integral_0^infty (t+1)^2 exp(-at) dt
        <= 20q/a^3 < (100/q)^2.

For a positive integer-valued log-concave Y with mean m, its lower tail satisfies

    Pr(Y<=k) <= k/m                       (k positive integer).

Indeed, the survival sequence T_j=Pr(Y>=j) is log-concave: on positive mass support T_j/p_j=1+sum_{l>=1} p_{j+l}/p_j is decreasing by the decreasing adjacent ratios, hence T_{j+1}/T_j=1-p_j/T_j decreases. Before support starts the survival is constant, and after support ends zero. Write a=Pr(Y<=k). If a>0, then T_{1+lk}<=T_{1+k}^l=(1-a)^l by log-concavity, T_1=1. Summing survival in length-k blocks gives m<=k sum_{l>=0}(1-a)^l=k/a. Rearranging proves the claim, with the case a=0 automatic. The inequality for real k>=0 follows by taking its floor.

## 3. Uniform anti-concentration of a parallel shuffle count

Let R,Q be arbitrary nonempty finite posets, sizes r,s, x in R. Let J denote x's rank within R and K the number of Q elements before x in a uniform extension of R+Q. The extension of Q is independent of (J,K). Stanley's rank log-concavity theorem applies to J; its support is contiguous. Put t=s/(r+1)>0. A uniform shuffle gives, conditional on J=j,

    Pr(K=k|J=j)=binom(k+j-1,j-1) binom(s-k+r-j,r-j)/binom(s+r,r),
    E[K|J=j]=tj,
    V_j=Var(K|J=j)=t(1+t) j(r+1-j)/(r+2).

The count formula follows by splitting a uniform weak composition of s into r+1 shuffle gaps. The moments follow equivalently by representing the jth R position as the jth order statistic of r independent uniform coordinates, then drawing the s Q coordinates independently. Each conditional mass is log-concave in k by the displayed binomial formula.

Write q_J=max Pr(J=j), sigma_J=sd(J), q_K=max Pr(K=k), and m=min(E J,r+1-E J)>=1. Two estimates control the two terms in

    Var(K)=t^2 sigma_J^2+E V_J.            (1)

### 3.1. Inherited variance

For each k=0,...,s,

    sum_{j=1}^r Pr(K=k|J=j)=r/(s+1).

For a fixed shuffle, the number of R positions with exactly k preceding Q positions is the occupancy of the kth Q gap. Averaging this occupancy over the uniform weak compositions of r into s+1 gaps gives r/(s+1). Consequently

    q_K <= q_J r/(s+1),
    q_K t sigma_J <= q_J sigma_J <= 100. (2)

The inequality includes deterministic J (zero variance).

### 3.2. Conditional noise variance

Let Y=min(J,r+1-J). Since max(J,r+1-J)>=(r+1)/2, for all r>=1,

    t(1+t)Y/3 <= V_J <= t(1+t)Y.

The lower tail estimate of Section 2 applies both to J and to r+1-J. By the union bound, Pr(Y<=a)<=min(1,2a/m) for all a>=0. Integrating the tail of Y^(-1/2) gives

    E[Y^(-1/2)] <= integral_0^infty min(1, 2/(m z^2)) dz
                  = 2 sqrt(2/m).

By the first estimate of Section 2 for each conditional log-concave K law,

    q_K <= 100 E[V_J^(-1/2)]
         <= 200 sqrt(6)/sqrt(t(1+t)m).

But E V_J<=t(1+t) E Y<=t(1+t)m, so

    q_K sqrt(E V_J) <= 200 sqrt(6).       (3)

Combining (1)–(3) proves the announced uniform inequality

    q_K sd(K) <= sqrt(100^2+(200 sqrt(6))^2)=500.

In particular it covers all scales of r,s and all possible rank laws J arising from R, not just bounded child variance.

## 4. From parallel shuffle counts to one diffuse chain

At any parallel step R+Q with x in R and Q series-parallel, choose the chain C in Q from Section 1. Conditional on the extension of Q, the insertion-gap event between consecutive chain elements of internal Q-ranks i<j is i<=K<j. This includes endpoint sentinels of ranks 0 and s+1. By independence, its probability is at most q_K E[j-i]. Hence

    D(x,C) <= (2w(Q)-1) q_K.             (4)

Follow the decomposition path from the leaf x to the root. Let Q_1,...,Q_b be the nonempty siblings at parallel steps, w_i their widths, K_i the number of each sibling's elements before x. The incomparable set of x is exactly the disjoint union of these siblings: ordinal siblings are comparable with x, and two distinct parallel siblings are pairwise incomparable across the siblings. Thus d=sum_i w_i. Restriction of a uniform extension to either summand is uniform, so each K_i has precisely the parallel-step marginal analyzed in Section 3, and (4) remains true in the final P.

The rank of x equals a deterministic constant plus sum_i K_i, hence by the L2 triangle inequality

    sigma <= sum_i sd(K_i) <= 500 sum_i 1/q_{K_i}.

Let delta=min_C D(x,C), where the minimum is over chains in Pi(x). It is positive for the finite poset. By (4), delta<=(2w_i-1)q_{K_i} for each i. Therefore

    sigma <= (500/delta) sum_i (2w_i-1)
          = 500(2d-b)/delta <= 1000 d/delta.

Rearrangement proves the theorem, with the slightly stronger constant depending on b. If sigma=0 the diffuseness bound is vacuous. When sigma>0 at least one parallel sibling exists.

## 5. Sharpness and scope

Take P consisting of an isolated x and d disjoint chains of length m>=1. In a uniform extension x has uniform rank on 1,...,dm+1, so sigma=sqrt(dm(dm+2)/12). Every chain in Pi(x) lies in one component. The full component has uniform insertion gap among m+1 positions, and removing elements can only merge gaps. Thus delta=1/(m+1). For all d,m,

    delta >= (1/(2 sqrt(12))) min(1,d/sigma).

Indeed d/sigma<=sqrt(12)/m and 1/(m+1)>=1/(2m). This proves sharpness up to constants for fixed or growing d. The same family shows d=o(sigma) cannot be weakened to d=O(sigma) as a uniform sufficient condition.

The SP hypothesis is material. If x is isolated next to arbitrary Q, D(x,C) equals the largest expected-rank gap of C in Q divided by |Q|+1. Haqi, [arXiv:2608.12678](https://arxiv.org/abs/2608.12678), reports width-two Q with the minimum such maximal-chain gap arbitrarily large. Taking x isolated gives width-three ambient examples with delta*sigma unbounded, since sigma=sqrt(|Q|(|Q|+2)/12); refining a chain cannot increase its gap. Thus an unrestricted O(d/sigma) bound is impossible. This is a deduction from Haqi's stated result, not a new proof of his construction. The general quantitative rate is open.

The longest-chain strengthening fails even in series-parallel width three by the [explicit counterexample](../README.md). Together with the general existence candidate, the original question has both candidate answers. The present theorem is an analytic companion, not an additional complete original-problem count. The only external theorem used for the upper bound is Stanley rank log-concavity; all other estimates are explicit. Independent review and broader novelty assessment pending.
