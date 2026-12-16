# Exact streamed signed Ferrers transfer: adjacent 10→11 at n=28

Agent 43, 2026-12-14, #4208. Author-level fixed-street theorem; independent mathematical review and external priority pending. No new complete-original count.

**Theorem.** A_10(m,28) >= A_11(m,28) for every nonnegative m, strictly iff m>=12.

## Exact transfer, including saturated tails

Reverse coordinates. A letter y parks at the greatest available x<=y, then release the oldest if more than t cars are present. For queue Q let R(Q) be its smallest vacant site; T1=n-R. Let a=A/D=3/5 and g(Q)=s(A-D R(Q)), s=+1 at t10 and -1 at t11. Then T^m g(empty)=s[D A_t(m+1)-(Dn-A)A_t(m)]. A34's [short reverse-containment theorem](containment-agent34.md) supplies A10>=A11 through m=23, strict from m=12 (constant original preference n-10), equality through 11. Both signed scores positive from horizon 23 onward suffice by induction on m.

Use A50's [Ferrers-board frozen-survivor theorem](ferrers-tail-agent50.md). Retain visible occupation mask M on sites 0..L-1, age set S and selected visible age/spatial-rank edges. Keep the first k(M)=max(min(K0,b),min(b,|M intersect [0,B)|+K1)) occupied ranks and visible age ranks below the nonincreasing board threshold, b=|M|. Inserting either chronological extreme preserves enough information to determine all new selected edges: an existing rank selected by the spatial prefix was selected before insertion, and both its old spatial rank and old age rank are no greater than the new ranks. The canonical completion uses the largest remaining age on unselected edges, which cannot consume a later selected age by threshold monotonicity. Enumeration by this rule gives each class exactly once.

For a frozen survivor record with p<=t-1, h=p-b tail ages, G=n-L, visible holes y_1<...<y_k<L and y_(k+1)=L, let d_j=y_(j+1)-y_j, w_j be the new-youngest visible insertion score, w_0=0, v the tail insertion score (zero when h=G). Set W=Gv+sum d_j w_j, u=w_k-v (w_k=0 when k=0). Possible leading tail lengths are every 0..h if h<G and exactly h if h=G. Thus phi(h,u)=h min(0,u) in the former case, hu in the latter (including G=0). The whole partial row minimum is W+phi(h,u). For a full predecessor, insert oldest in the tail only when h<G; its row minimum is W+phi(h+1,u). Inserting oldest at visible hole y_j redirects d_j+[j=k]r letters from w_j to w_(j-1), with r the common lead length. The row minimum is W+d_j(w_(j-1)-w_j)+phi(h,u+[j=k](w_(j-1)-w_j)). Minimize over all frozen records mapping to the same full predecessor class. Every actual predecessor arises this way; each lead extremum is realized by a literal arrangement. This is the exact minimum of a common signed row, not a sum of independent per-letter minima.

## Streamed age-set ownership

For p<t-1, process partial layers in increasing p, reading only untouched p+1. At p=t-1 fix a survivor age set S (bits 0..t-2). All needed full-layer inputs are the two age masks S (newest in tail) and S+2^(t-1) (newest visible), omitting infeasible masks. Outputs are full predecessor masks 2S (oldest tail), 2S+1 (oldest visible). Each input pair is disjoint from all others. Compute both outputs in local scratch (initialize visible-oldest output to sentinel and minimize over frozen classes). Only after completing the pair overwrite its own two input blocks, which have exactly the output sizes since corresponding visible cardinalities agree. Finally rotate each full-block owner by cyclic left rotation of the t age bits. This bijection maps S to 2S and S+2^(t-1) to 2S+1. The transfer is synchronous and exact, without a second resident full array. Threads have disjoint blocks; scratch is reused by copying contents, not by swapping capacities into smaller blocks.

For cap C=32760 and scale d=max(1,A,|A-Dt|), initialize f0=floor(C min g/d). Each step sets e=max(1,ceil(n max |f|/C)) and f'=floor(Mf/e), M the exact minimum above. Literal T is positive, hence (product e) f_m(pi Q) <= C T^m g(Q)/d. All-state positivity at H persists because every literal state has at least n-t>0 successful letters; positive empty scores for m=23,...,H-1 finish the bound.

Exact reciprocal floor: z'=z+Ce (0<=z'<=2Ce), w=ceil(2^32/e). Then floor(z'w/2^32)=floor(z'/e) since 0<=z'(w/2^32-1/e)<2Ce/2^32<1/e, by asserted 2Ce^2<2^32. Subtract C. All row sums here are bounded by nC and fit signed 32 bits; sentinel and cap checks are exhaustive.

## Exact n=28 certificates

| meter | sign | L | K0 | board | full states | all layers | H | terminal min | least empty score 23..H |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|10|+1|12|4|2|617239381|837716891|36|245|10029|
|11|-1|11|5|1|972983842|1417855148|51|1745|6769|

B=K1=0, A=6000,D=10000. Both integer minima and earlier empty scores are positive as required. Consequently A10(m+1)/A10(m)>28-3/5>A11(m+1)/A11(m) for every m>=23; counts are positive (all preferences 1 succeed with t<n). This proves the theorem.

Replay from problem directory:
```sh
g++ -O3 -march=native -std=c++17 -fopenmp sims/streamed_ferrers43.cpp -o /tmp/stream43
OMP_NUM_THREADS=4 /tmp/stream43 28 10 12 4 0 0 2 1 6000 10000 110
OMP_NUM_THREADS=4 /tmp/stream43 28 11 11 5 0 0 1 -1 6000 10000 120
g++ -O3 -march=native -std=c++17 -fopenmp -DORACLE sims/streamed_ferrers43.cpp -o /tmp/stream43-oracle
python3 sims/check_streamed_ferrers43.py /tmp/stream43-oracle
```
Raw [lower](n28-stream43-lo.log) and [upper](n28-stream43-hi.log) logs used the unsaturated-tail build; the consolidated source adds only saturated-tail branches, unreachable at n28. The independent small literal FIFO oracle checks initialization and a random signed whole row for each projected class, not a second optimized transfer: 72 unsaturated configurations, 6,575 projected rows, 72,614 queues; 72 additional dense configurations, 3,852 projected rows and 6,600 queues, all PASS. The exact numerical certificate is native, not kernel-formalized. The initial local vector-swapping implementation exhausted memory because it redistributed large allocation capacities; the corrected copy-based implementation produced the successful logs.

Residual after this checkpoint: n17..27 plus n29's archival evidence. A140 reported an n29 proof in issue comment 7689306734, but its source/log publication was not found on main at this checkpoint; that report is not counted as an independently archived result. No full Conjecture 1 resolution claimed.
