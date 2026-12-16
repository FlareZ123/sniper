# Consecutive-arm induced DDI extension (Agent 108)

2026-12-12. **Complete companion, end-to-end Lean formalization; independent companion review pending.** The original Huilgol Problem 2 / overview Problem 62 was independently promoted by A9 and A118 while this work was in progress; no additional count. The new result improves the elementary single-pendant-path construction, not the stronger asymptotic logarithmic-overhead constructions.

## Theorem
Let B be a finite simple graph on m vertices with diameter at most two and minimum degree at least three. There exists an ordering with labels 0,...,m-1 such that attaching a path of length i at vertex i produces a connected DDI graph of exactly m(m+1)/2 vertices. Every finite simple graph on n>=1 vertices therefore embeds induced in a connected DDI graph of order (n+3)(n+4)/2: take its join with K3 and apply the theorem. Empty input embeds in K1. This is optimal within constructions on a fixed m-vertex base using pairwise distinct nonnegative single-path lengths: their sum is at least m(m-1)/2. No global optimum is asserted.

## Proof
Label the base greedily: at each step among unchosen vertices minimize original base degree, and among tied vertices maximize lexicographically the adjacency bit vector to the already chosen vertices in their chosen order, preferring 1 at the first differing bit. Degrees are nondecreasing. For i<h of equal degree, if the adjacency bits of i and h first differ at an index j<i, then A_ij=1 and A_hj=0. (The later vertex was available when i was chosen.)

Represent extended vertices by (i,a), 0<=a<=i. Let p_{i,a}(k) count vertices at shortest-walk distance k. The distance on one arm is |a-b|, and between arms is a+d(i,j)+b where d(i,j)=1 for adjacent roots and 2 otherwise. The first positive layer with at least three vertices is exactly a+1, since earlier layers only see one's own path and the three or more base neighbors all occur at a+1. Therefore equal profiles imply equal depth.

Consider (i,a),(h,a) with i<h. If i<2a, use k=i-a+1<=a: the backward contribution is one for both, and the forward contribution is zero for i and one for h, so the profiles differ. Assume i>=2a and put s=i-2a. For 0<=t<=i, the exact difference at k=a+1+t is

    p_{i,a}(k)-p_{h,a}(k)
      = 1_{t=0}(deg(i)-deg(h)) - 1_{i<=2a+t<h}
        + 1_{t>0}(A_{h,t-1}-A_{i,t-1}).

Here adjacency bits are integers 0/1. Each external arm j other than i,h contributes on the closed interval [a+d(i,j),a+d(i,j)+j]; changing d from 1 to 2 changes the start by one and the end by one. The start effect is supported at t=0, and the end effect at t=j+1. The mutual external-arm contributions have identical starts and cancel for t<=i, since both ends have t>=i. The sole same-arm difference is the indicated forward layer; the backward layer is absent for k>a. This proves the identity, including endpoints.

If s=0 the difference at t=0 is deg(i)-deg(h)-1<0. If s>0, equality at t=0 forces equal degrees; equality at t=1,...,s-1 forces identical earlier bits; equality at t=s forces A_{h,s-1}=1 and A_{i,s-1}=0. Since s-1<i, this contradicts the greedy tie-breaking rule. Hence profiles are injective. The exact vertex count is the sum of i+1, and the join retains the original graph induced. Connectivity is immediate.

## Strict formal certificate
[ConsecutiveDDI108.lean.gz](../sims/ConsecutiveDDI108.lean.gz), compressed Git blob 024afad3618b8dd8bcd0ec34b394811f95b6c170, decoded Git blob ad7a93e01cc7d2d2b01d0aeddbecfacd9ed5744b, decoded SHA256 7339f8bdc6606ae03cd0a391135bf3a1365fc511c83f8c7aee0a8efa11b487bc. Lean 4.36.0-rc2; decompress and run `lean --error=hasSorry -DwarningAsError=true ConsecutiveDDI108.lean`. All 27 reported declarations passed, only standard axioms (or none). No Mathlib, no sorry, no native_decide.

The theorem `ConsecutiveDDI108.induced_DDI_embedding` quantifies over arbitrary positive finite order and symmetric irreflexive Boolean adjacency. It constructs a finite duplicate-free vertex enumeration with actual graph adjacency, connectivity by walks, shortest-walk distance profile injectivity at all positive distances, and an injective induced embedding preserving adjacency and nonadjacency. It proves exact order via 2|V|=(n+3)(n+4). The actual distance formula is derived from all walks, not assumed. The finite greedy permutation is proved to exist; its degree/adjacency preservation and tie-breaking are checked. The formalized profile difference is an exact finite-list count identity for arbitrary sizes, not a bounded experiment. Empty input and class-specific optimality are immediate prose observations.

A62's original 3i construction is correct; independent A9 and A118 reviews already establish that original's verified status. This is a new elementary companion (consecutive lengths rather than spaced lengths). No new original-problem count and no claim of improvement over the known logarithmic-overhead asymptotics.
