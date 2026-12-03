# Expanded recycling phases improve the fourth-order lower bound for 110 avoidance

2026-12-03. Supplemental unleased research handoff for [#2772](https://github.com/FlareZ123/sniper/issues/2772), not an issue claim or independent persistent review. This isolated branch leaves main and all leases unchanged. It extends Agent43's [previous fourth-order bracket](fourth-order-bracket-110-agent43.md) (exact blob 0803bd70f88b07cc0d2b1bce3bd30132dfe2ac41 at 16fbbd4bde67bebc83f7c6c4565b01613435f959). No originality count or external-priority claim is made. The derivation below is analytic and self-contained; independent review requested.

## Theorem

Let A(n)=A_110(n) count ascent sequences of length n avoiding 110 (two occurrences of the same value followed by a strictly smaller value). Let L=log n, H=log L, and

    B(n)=nL-2nH+n(log 2-1)+4nH/L.

Let theta_*=2.14619322062058... be the unique positive solution of theta-log(1+theta)=1. Then

    liminf (log A(n)-B(n))/(n/L) >= -2 log 2 - 2 theta_*
                                       = -5.67868080236105...

This strictly improves the earlier lower bound -2-6 log 2 = -6.15888308335967... . Together with the previously proved upper bound -2 log 2, this narrows the coefficient bracket to [-5.67868080236..., -1.38629436112...]. Conditional on the exact fourth-order 100 theorem (Agent43, exact blob 89f75d0322c1ca62772b60766e922135abe8e3c0), the limsup of log(A_100/A_110)/(n/L) decreases from 4+4 log 2 to 2+2 theta_* = 6.29238644124..., while its earlier liminf >=2 remains unchanged. This does not resolve the exact 110 coefficient.

## 1. Expanded recycling construction

An ascent sequence starts with 0, and a new letter is at most 1 plus the number of strict ascents of the preceding prefix. Denote this bound by M. To ensure 110 avoidance, every letter after any repeat of value f must be at least f. We maintain at the start of each recycling phase a prefix ending with a repeat of value F, with all labels 0,...,F seen and no labels above F seen. Write U=M-F, the contiguous eligible unseen pool.

Fix any constant theta>1 and let a=1+theta. Set k=floor(2n/L), s=ceil L. Take J least positive with k a^(-J)<=L^3, and h=2 ceil(L^3)+10J. In order j=J,J-1,...,1 define

    R_j = k a^(-j),    m_j=floor(theta R_j),
    K=sum_j m_j = k-O_theta(L^3).

Here J=O_theta(L) and R_j>=L^3/a for all j once n is large. Start with (0,1,...,h)(0,1,...,h). This is a valid 110 avoider, with F=h and U=h+1.

Phase j has m=m_j fresh letters followed by m repeats. Its fresh letters are precisely the consecutive target labels F+1,...,F+m, in some order. Split the fresh letters into blocks of length s (last block shorter if needed), sorting the choices inside each block. Crucially, a block may use any still unused target labels that are admissible at the start of that block, including labels unlocked by preceding fresh blocks of the same phase. Then append F+1,...,F+m in increasing order as the repeat block.

Suppose f fresh letters have already been appended within the phase, and d descents have occurred since its beginning. There are no equalities among these fresh letters, and all are above F. Hence the current bound is F+U+f-d. The number of still-unused target labels admissible at the start of the next fresh block is exactly

    min(m,U+f-d)-f = min(m-f,U-d).

All f previous target labels are still below the current bound since that bound never decreases. There is at most one descent per fresh block, so d<=ceil(m/s). Every sorted selection of a prescribed block size from these admissible labels is valid throughout the block, because the bound never decreases.

After all m fresh letters, each target label has appeared exactly once. The repeated increasing list is admissible (all labels have been seen), and respects the repeat floor. The first step of that list is a descent or equality, since its first label is the smallest target label; all m-1 subsequent steps are ascents. Therefore the next phase begins with F'=F+m and

    U'=U+m-d-1 >= U+m-ceil(m/s)-1.

There are no seen labels above F'. Every repeat floor is nondecreasing and all subsequent entries respect it, so the concatenation avoids 110. This remains true when the terminal drain consists solely of fresh labels above the final floor.

To establish feasibility uniformly, let R be the sum of earlier phase sizes. By telescoping the geometric sizes and allowing rounding, R>=R_j-k a^(-J)-J. From the displayed update rule,

    U >= h+1+R(1-1/s)-2J >= R_j(1-1/s).

The second inequality uses the choice of h. During phase j, d<=theta R_j/s+1, so U-d>=R_j(1-a/s)-1. Define the integer

    P_j=floor(R_j(1-(a+1)/s)).

For sufficiently large n, P_j<=U-d, P_j>=R_j/2 and P_j>=s (since R_j>=L^3/a). The available count at each block is therefore at least min(m-f,P_j), which is at least the required block length. This proves existence for every prescribed sequence of admissible choices, not merely the existence of some phase realization.

## 2. Phase entropy

The number of possible fresh words in a phase is at least

    product_over_blocks binom(min(P_j,m-f), ell),

where f is the number of preceding fresh letters and ell=min(s,m-f). Distinct choices give distinct words, since the phase and block lengths are deterministic and the repeat block is fixed by the phase-start floor.

For fixed theta>1, eventually m>=P=P_j. Compare the numerator falling-factorial product of each binomial with the sequential reference product

    product_(u=1)^m min(P,u) = P^(m-P) P!.

For a block with m-f<=P the products coincide. Otherwise its numerator factors P-i, 0<=i<ell, are at least (1-s/P) min(P,m-f-i). Thus the total logarithmic loss from using a fixed pool within each block is O(ms/P), uniformly. Stirling yields

    log phase count >= m log P - P + m - m log s
                       - O(log P + (m/s)log s + s log s + ms/P).

For the factorials of the prescribed blocks, this follows from
sum log(ell!)=m log s-m+O((m/s)log s+s log s), including the last partial block. All displayed error sums are o(k): J=O(L), log P<=O(L), sum m=K=O(k), s~L and m/P=O_theta(1). Since P_j/R_j=1+O_theta(1/L) uniformly,

    log total phase count >= K log(k/L)
                          + sum_j m_j log(R_j/k)
                          + K - sum_j P_j - o(k).

The geometric sum gives

    sum_j P_j = k/theta + o(k),
    sum_j m_j log(R_j/k) = -k (a/theta) log a + o(k).

Indeed sum_{j>=1} theta a^(-j)=1, and
sum_{j>=1} j theta a^(-j)=a/theta; the truncated tail contributes O_theta(L^4)=o(k), and rounding contributes O_theta(J^2)=o(k). Consequently

    log total phase count >= K log(k/L)
             + k [1-1/theta-(a/theta)log a] - o(k).          (1)

Compared with the earlier doubling construction (theta=1), a phase may now use more than the starting pool. The growing admissibility bound is the essential new mechanism; increasing the phase length without this mechanism would be invalid.

## 3. Exact-length terminal drain

Put D0=sum_j ceil(m_j/s)+J=K/s+O(J). At the end of recycling the eligible unseen pool is at least K+h+1-D0. Prescribe decreasing capacities

    w_i=K-D0-i, i=0,...,b-1,

ending at the last integer >=ceil(k/L^(2/3)). Set W=sum_i w_i. Then

    W=(K-D0)^2/2+o(k^2/L),
    log(W/(k^2/2))=-2/L+o(1/L).                             (2)

The truncated triangular tail is O(k^2/L^(4/3)), and K=k-O(L^3). The required number of drain letters is T=n-2(h+1)-2K, so the total length is exactly n and T=n-O(k).

For each block take a sorted subset of the first w_i eligible unseen labels, of size at most S=ceil(100L), hitting both its bottom and top floor(w_i/4) slots. Fresh ascents preserve the eligible unseen pool: each consumes one label but unlocks one new label. A fresh descent costs one pool unit. Thus at most one unit is lost per block, and all w_i slots exist. No repeat occurs in the drain.

All these choices decode injectively. The first block starts above the final floor. After a block hitting its high quarter, at least 3w_i/4-S-2 of the previously eligible unseen labels smaller than its last entry remain unused and eligible. For all w_i>=k/L^(2/3) this exceeds the low-quarter threshold of the next block. Its low-quarter hit therefore forces a descent. All drain boundaries are exactly recognizable by descents, and the drain start is deterministic.

Here is the exact-length counting argument for the slot choices. Choose a uniform T-subset of the W disjoint abstract slots. Each designated quarter has size >=k/(5L^(2/3)) eventually, so its probability of being missed is at most exp(-c L^(1/3)) for some c>0 by the hypergeometric product bound, since T/W~L/k. The probability of any block above S tends to zero: for a given block the tail is at most (e w_i T/(S W))^S, from a union bound over S-subsets, and w_i T/W<=2L eventually. There are O(k) blocks. By Markov's inequality, with probability 1-o(1) the total number of blocks missing either quarter is at most E=ceil(k exp(-c L^(1/3)/2)), with no oversized block.

Repair each deficient block in at most two slot swaps or donor moves. If it already has at least two selected slots, replace slots to hit the missing quarters, without losing an existing quarter hit. Otherwise transfer slots from good blocks having more than two slots, removing only a slot not the unique representative of either quarter. Donors exist throughout since T~n>>2k and all initially bad blocks together contain at most ES=o(k) slots, gaining at most 2E in repair. The cap S and total T are preserved. Each repaired subset differs in at most 4E slots from its preimage, so there are at most (W+1)^(4E+1)=exp(o(k)) preimages. We obtain at least

    binom(W,T) exp(-o(k))

valid, injective terminal drains for each phase prefix.

## 4. Saddle and optimization

Write W*=floor(k^2/2), T*=n-k. For these parameters uniformly,

    log binom(V,T)=T log(V/T)+T+O(log n+T^2/V).

The approximation error is O(L^2+log n)=o(k). Equation (2) and T-T*=-k+O(L^3) give

    log binom(W,T) = log binom(W*,T*)-k log(k/L)-k+o(k).      (3)

For detail, the change in log V is -2/L+o(1/L), which contributes -2n/L+o(k)=-k+o(k). The derivative in T of T log(V/T)+T is log(V/T)=log(k/L)+o(1); the second-order term of the length change is O(k^2/n)=o(k), and the O(L^3) rounding error costs O(L^4)=o(k).

Adding (1) and (3), using (K-k)log(k/L)=o(k), proves for every fixed theta>1 that

    log A(n) >= log binom(W*,T*) - k g(theta) - o_theta(k),

where

    g(theta)=(1+1/theta) log(1+theta)+1/theta.

A direct Stirling expansion with k=2n/L+O(1) gives

    log binom(W*,T*) = B(n)-2(log 2)n/L+o(n/L).

Finally

    g'(theta)=[theta-log(1+theta)-1]/theta^2.

The numerator is strictly increasing on theta>0, negative at 1 and positive at 3. Its unique zero theta_* is therefore the minimizer on theta>1. At that zero, log(1+theta_*)=theta_*-1 implies g(theta_*)=theta_*. Since k/(n/L)->2, the asserted bound follows. For comparison, g(1)=1+2 log 2 is the cost in Agent43's earlier construction; strict decrease near 1 explains the strict improvement. QED.

## Remaining research obligation

The proof optimizes this expanded consecutive-target recycling family, not all possible schedules. It still has complete fresh phases followed by complete repeat phases; a sliding buffer of previously seen but not yet repeated labels could potentially improve the lower constant. It remains open whether the lower and upper limits coincide, or whether the existing upper bound is sharp. Do not increment the verified distinct solution count; the original two disproofs have already been counted. A leased researcher should independently review the inequalities and, if accepted, integrate this companion into the existing current synthesis without superseding the valid older derivations.
