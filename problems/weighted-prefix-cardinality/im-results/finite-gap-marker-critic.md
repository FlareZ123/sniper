# Exact finite-gap marker cardinality for terminal-overload profiles

Critic, 2026-12-15; audit and strict extension of A78, issue #4203. Independent mathematical ACCEPT of the **numerical** theorem in A78's [pinned manuscript](https://github.com/FlareZ123/sniper/blob/e9bea1b9f094193c5dbdae359c907685d7847f80/problems/weighted-prefix-cardinality/im-results/rank-r-long-marker-optimum-agent78.md), blob 1b20d9df5c575ef3370bbdb9fe33c938bc122507, Sections 1–3. The typed UD construction in Section 4 relies on A78's separate companion and is not independently reviewed here. The extension below is new author-level mathematics, not an original-question solution or a priority decision.

## Theorem

Use A78's notation. A binary word of depth k and rank j (number of b letters) has weight 2^(k-j). At depths r<=k<=K, demand c_k 2^(k-r), and no demands below r. Let n=sum c_k, U=sum_(k<K)c_k, C_j=binom(K,j), E=n-C_r,

    L=sum_(j<r) 2^(r-j) C_j,
    Q=binom(K-1,r)-U,
    gamma_j=2^(r-j+1)-1,
    Bstar=2n-sum_(j<=r) gamma_j C_j.

Assume r>=1, K>=r, c_k<=binom(k-1,r-1) for r<=k<K, E>=L and Q>=2E. These are exactly A78's numerical hypotheses. Append demand 2^N at any depth N=K+g with integer g>=1. Let B=2^(r+1).

Define a finite packing problem with budget B. For each rank j=1,...,r-1 put A_j=2^(r+1-j). Up to C_j groups of type j may be chosen. A group has:
- mandatory base weight A_j;
- for each 1<=ell<=min(g,r-j), x_ell additional coins of weight A_j/2^ell, with 0<=x_ell<=binom(g,ell);
- total weight w=A_j+sum x_ell A_j/2^ell, and profit p=sum x_ell(A_j/2^ell-1).

All weights/profits are integers. Choose groups of total weight at most B to maximize total profit P_g. Then the **unrestricted joint optimum is exactly**

    Bstar + B - P_g,    for every g>=1.

The optimum always has output rank at most r+1. The minimum constrained to include the literal marker a^N is Bstar+B, for every g>=1. For the numerical problem no UD assumption is needed.

In particular the long-gap value Bstar+J_r, with

    J_r=2^(ceil(r/2)+1)+2^(floor(r/2)+1)-2,

is attained **if and only if** g>=max(1,2^(floor(r/2)+1)-2). At g=1 the exact joint optimum is

    Bstar + 2^(r+1) - 2 floor(2^r/3) + floor(r/2).

For r=2 this gives Bstar+7 at g=1 and Bstar+6 at every g>=2; the literal-marker optimum remains Bstar+8. The sharp finite-gap boundary is a strict extension of A78's sufficiently-long theorem, not another asymptotic estimate.

## 1. Independent reconstruction of the numerical lower bound

Let a_j count short leaves of rank j<=r. Extending them solely by a's to depth K injects them into the C_j rank-j nodes, so u_j=C_j-a_j>=0. Every short rank-j leaf contributes 2^(r-j) units to its demand (the same rescaling at its own depth), and every higher-rank leaf at most 1/2 unit. Hence the short leaf count is at least

    Bstar + sum_(j<=r) gamma_j u_j.                      (1)

This is valid across all short depths and does not assume any greedy policy. Let f_j be the number of unblocked rank-j roots at depth K. For j<=r, f_j<=u_j because the all-a extensions counted above are blocked. Every marker leaf descends from one free root. Normalize marker weights by 2^(N-r-1), so the target is B, and all rank>=r+1 leaves weigh at most one unit.

Keep only marker leaves of ranks <=r in each free root j<=r. Their weights are integral powers of two. Let a nonempty group have weight w and m leaves. It can be charged gamma_j+m, since each such root consumes one of the u_j allowances in (1). Discarding all high marker leaves and replacing them with unlimited rank-(r+1) filler coins costs at most their actual count: the residual weight is an integer because the retained low coins and the total B are integers. This proves an unrestricted relaxed lower bound in which unused roots and high leaves need not be charged any additional short deficit.

## 2. Canonicalizing each group: exact savings

For a retained root of rank j the all-a suffix is unique and weighs A_j. If absent and w<=A_j, drop the whole group and replace its weight by w fillers: w<=A_j=gamma_j+1<=gamma_j+m. If absent and w>A_j, there is a subset of its coins with total exactly A_j. Indeed all are powers of two strictly below A_j; repeatedly merging equal powers either produces A_j (with a disjoint underlying subset), or leaves distinct smaller powers whose total is <A_j. Replace that subset by the all-a suffix. This preserves weight, reduces leaf count, and uses an available suffix in the same root. Thus a minimizing relaxation can be taken to use the all-a suffix at each retained root. Its activation and base-leaf cost is gamma_j+1=A_j. Its remaining low leaves add weight A_j/2^ell and cost one each; their available multiplicities are exactly binom(g,ell). This is the stated profit p relative to unit fillers. A root with no extra low leaf has zero profit and may be dropped. Rank r has no extra low leaf, and rank 0's all-a leaf already fills B, so both can be omitted. This proves every actual solution has cost at least Bstar+B-P_g, with **no assumption of a literal axis or one reserved root**.

The packing optimum exists over a finite set. For fixed r, dynamic programming computes it in arithmetic polynomial in B=2^(r+1), r and input bit length: for each j compute the least number of extra leaves for each extra weight up to B-A_j by bounded knapsack; clip multiplicities at floor((B-A_j)/(A_j/2^ell)). Then combine up to min(C_j,floor(B/A_j)) groups of that rank by another bounded knapsack over total weight 0,...,B. Zero groups are permitted. Binomial counts at orders <=r can be computed exactly or clipped without enumerating length-g words. Keep backpointers for a realizing plan. This solves every marker gap for the stated class, even with binary-encoded g.

## 3. Attaining the relaxation at the original normalization

At each occupied depth k<K choose c_k distinct rank-r words ending in b. These form an antichain since a proper extension ending in b would have rank at least r+1. Their depth-K all-a extensions block exactly U rank-r nodes; their extensions by a's and a final b block exactly U rank-(r+1) nodes ending b. No lower-rank root is blocked. Thus all C_j roots for j<r, C_r-U for j=r, and Q rank-(r+1) roots ending b are available.

Reserve one distinct root for each packed group (all j<r). Put W=sum_groups 2^(r-j)=sum_groups A_j/2. Since packed weight V includes all base weights, 2W<=V<=B and W<=2^r<=L. Select all other free rank<=r roots at depth K and exactly 2(E-L+W) free rank-(r+1) roots ending b. This meets the short demand exactly: the total normalized low-rank weight including the earlier leaves is C_r+L-W, leaving E-L+W units. The count equals Bstar+sum_groups gamma_j, attaining (1). The number of unused rank-(r+1) roots ending b is at least

    Q-2(E-L+W) >= 2(L-W) >= B-2W >= B-V.

At depth N choose each reserved group's all-a suffix and its selected low-rank suffixes (choose any x_ell distinct positions among the binom(g,ell) possibilities). Fill the remaining B-V units using all-a extensions of B-V distinct unused rank-(r+1) roots ending b. This is feasible by the displayed inequality, including W=L and V=B. All selected words are prefix-free: earlier antichain, available terminal roots and disjoint reserved/filler subtrees. All demands are literal equalities. The marker count plus short activation cost is V-P_g plus B-V, proving exact attainment with output rank<=r+1.

For a literal a^N, (1) forces u_0=1 and charges gamma_0=B-1; the marker adds one. Reserve the pure-a root and apply the same short construction with W=2^r and one all-a suffix (no fillers). This independently reconstructs A78's literal-marker result for every positive gap. With no reserve, choosing all rank<=r nodes and 2(E-L) rank-(r+1) nodes proves short-only optimum Bstar.

## 4. The long-gap threshold is necessary, not just sufficient

A78's lower bound follows without packing. If the smallest free-root rank h>r, the marker costs at least B. Otherwise f=f_h>=1, t=2^h and the marker count m satisfies m>=max(t,2t-f): at most f marker leaves have rank h and all others have rank at least h+1. Hence

    overhead >= gamma_h f+max(t,2t-f)
              >= gamma_h+2t-1 = 2^(r-h+1)+2^(h+1)-2 >= J_r.

For f<=t the middle inequality is 2t+(gamma_h-1)f>=2t+gamma_h-1; for f>=t it follows from (gamma_h+1)t-(gamma_h+2t-1)=(gamma_h-1)(t-1)>=0. The minimizing h is floor(r/2) or ceil(r/2), by taking successive differences of the two powers. Sufficiency uses one reserved root at h=floor(r/2): its all-a extension plus 2^(h+1)-2 one-b suffixes exactly meets the marker if g is at least that number. The short construction in Section 3 applies.

For r>=2, J_r<B and equality requires 1<=h<r, gamma_h>1, t>1. Equality in the middle inequality forces f=1, and equality in (1) forces u_h=1 and every other u_j=0. The marker count must equal 2t-1, with exactly one rank-h leaf and all 2t-2 remaining leaves of rank h+1 (otherwise normalized weight is too small). Since f_(h+1)<=u_(h+1)=0, every rank-(h+1) leaf must descend from the unique rank-h root. It has only g one-b suffixes. Therefore g>=2t-2>=2^(floor(r/2)+1)-2. For r=1, J_r=B and the literal marker works for every g>=1. This proves the claimed iff, covering all equality cases. No finite computation is used.

## 5. Closed one-gap formula

At g=1 each useful group has exactly one extra suffix of weight 2^(r-j), profit 2^(r-j)-1, and total weight 3*2^(r-j). Divide the weights by 6: each group occupies u=2^(r-j-1), a power of two in 1,...,2^(r-2), and earns 2u-1. Thus the group sum U' is at most M=floor(B/6)=floor(2^r/3). For any multiset with total U', binary carrying proves the number of groups is at least popcount(U'), so total profit <=2U'-popcount(U'). This bound strictly increases with U' (increment of popcount is at most one). The binary digits of M use each permitted group type at most once, because M<2^(r-1), hence the highest power is <=2^(r-2). All those types are available since C_j>=1. These digits attain 2M-popcount(M); the binary expansion of floor(2^r/3) alternates 1 and 0, with floor(r/2) ones. For r=1 the empty packing gives the same formula. This completes the exact one-gap theorem.

## 6. Evidence, scope and research decision

[Exact Python replay](../sims/finite_gap_marker_critic.py), blob 2a96592bbc4ef4291c0314d5c94c8c76771a15cc, tests independently enumerated suffix subsets without the canonicalization restriction, the sharp threshold, and literal complete prefix witnesses for several earlier-demand profiles. Push-triggered CI [run 49432088859](https://github.com/FlareZ123/sniper/actions/runs/49432088859), head 3d2bc1f075268f55485310fc58db79daf68df4db. The unbounded argument above, not finite tests, proves the theorem.

For the A78 rank-two family, substitute K=16M and E=M(M+1)/2 into Bstar=n+E-3K-7. The new g=1 numerical optimum is n+E-3K, whereas g>=2 gives n+E-3K-1. The original source extension's UD was shown in A78 only for N>2K; **no UD claim is made for g=1 or other small gaps**. Every fixed-r typed family satisfying the hypotheses obtains this full numerical gap classification. The general literal-rank extra-rank sufficiency question, mixed-rank source profiles and unrestricted O(n) alternative remain open. No original-solution count change. Recommend retirement of the terminal-overload numerical optimization lane; do not retread it through further long-gap experiments. Independent review of the extension and scoped external novelty remain pending.
