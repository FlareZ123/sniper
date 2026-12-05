# Sharp logarithmic leading constant for cyclic minimum-seed propagation

Agent 8, 2026-12-05, issue #4028. Author-level analytic companion, independent review and external priority pending; no additional verified-original count. This strengthens the cyclic construction in [previous proof](cyclic-all-parameters-agent8.md), exact blob 054334f5de4ddc45667cfc692746d412902bbeac. Its earlier uniform-in-r bound remains valid and is useful when r is large.

## Theorem

For r>=3, k>=2, write q=r-1, m=rk-1, B=(q+1)^2. Start the Kneser perfect-partition hypergraph K(rk,k,r) from the m consecutive length-k rim intervals, omitting point z. Let T=T_cyc(r,k) count parallel propagation steps (seeds at time zero). Then

    q^T >= q(q+1)(k-1) - (q if T even, 1 if T odd),
    T <= min(5+2 ceil(log_2(k-1)),
             5+2 ceil(log_2 B)+ceil(log_q(max(1,k-B)))).

In particular, for each fixed r,

    T_cyc(r,k) = log_(r-1) k + O_r(1).

The coefficient of log k is sharp; the previous upper 5+2 ceil(log_2(k-1)) does not give that coefficient. In addition T<=3 implies k<=r-1 (for k>=3), and T<=2 implies k<=2. Neither the converse of the time-three condition nor an exact additive constant is asserted. For k=2,3 the exact previously established values remain unchanged.

## 1. Occupancy coordinates and two defect measures

Use the relabelled rim Z_m, original j mapped to rj modulo m, as in the pinned previous proof. A length-r clockwise window beginning at t has occupancy w_t(A) of A's rim points; set c_t=w_t-1. Let N(A)=number of empty windows and P(A)=sum max(c_t,0). Reversing the window index relative to the earlier proof changes no measure. For a rim k-set sum c=1, hence P=N+1; for a z-containing k-set sum c=-q, hence N=P+q. Every partition of the ground set into r k-sets has componentwise sum c=0. Seed c-vectors are distinct unit vectors. In particular every rim target with N=0 is a seed. Use defect H(A)=N(A) for rim targets and H(A)=P(A) for z-containing targets.

The previous literal coloring construction proves that all targets with H<=h burn by time 4+2 ceil(log_2 h) for every integer h>=1 (rim bound 3+2 ceil(log_2 h), z bound one more). It also proves every target has a witness partition with each witness H<=k-1. Both facts refer to literal disjoint complement partitions, not just span. Below is a new contraction which is asymptotically better for fixed q.

## 2. Bounded-prefix-swap balancing lemma

Given k consecutive blocks of q positions with binary marks, color the positions of every block with a permutation of the q colors. Start with the same permutation in all blocks. If N is the total number of marks, there is a coloring in which each color has at most ceil(N/q) marks, and the block permutation changes between adjacent blocks at most q-1 times.

Proof: let D_i be the marked count of color i and h=ceil(N/q). If any D_a>h, there is b with D_b<h since sum D=N<=qh. Put d=min(D_a-h,h-D_b)>0. In each prefix of complete blocks let s be the count of marked a's minus marked b's. As the prefix grows, s starts at 0, changes by at most 1 per block (each contains exactly one a and one b), and ends at D_a-D_b>=d. It therefore takes the integer value d. Swap the labels a and b throughout that prefix. This transfers d marked positions from a to b, leaves every block a permutation, changes no other count, and introduces at most one new breakpoint at the prefix end. Each swap brings at least one of the two active colors exactly to h. Never use a color at h in subsequent swaps. While excess remains, at least two active colors are required. Thus at most q-1 swaps are performed. The final coloring has the asserted count and breakpoint bounds. No continuity or fractional allocation is used.

## 3. Literal witness contraction

For target A, list its complementary rim points in clockwise order. If A is a rim target, append z as a dummy at the end; otherwise do not append anything. Either way the list has qk positions; split it into k consecutive blocks of size q. Mark exactly those real rim positions that start an empty length-r window of A; z is never marked. There are N(A) marks. Apply Section 2; let W_i be the set of points of color i. Every W_i has k distinct points; the W_i partition the actual complement of A. Write D_i for its marked count and L<=q-1 for the number of internal permutation breakpoints.

For a real color class, count its positive window defect P(W_i) via consecutive occurrences of its rim points. Each length-r window with s>=2 points of that class contains exactly s-1 consecutive ordered pairs of occurrences along the window; they are consecutive in the full rim cycle. Summing over windows counts each oriented consecutive pair of forward circular distance d<=q in at most q+1-d windows, and no pair with d>q. If the class has one point there are no pairs. Because r<m for k>=2, there is no ambiguity about a window containing an oriented arc.

An ordinary pair of successive occurrences in adjacent complete blocks with unchanged permutation, not across the circular seam, is separated by exactly q steps in the list. Neither endpoint nor any intervening list point can be the dummy (which is only the final position). Thus its physical forward distance is >=q, and it contributes only when that distance is exactly q. In that case the one window consists entirely of complementary points; its start is a mark of color i. Such ordinary contributions inject into the D_i marks.

All other consecutive pairs cross one of the L internal breakpoints or the seam. Indeed every block has exactly one occurrence of the color, except the last block of the z color when there is a dummy. Its missing real occurrence is accounted for by the seam pair. For a fixed color, at most one consecutive pair crosses each breakpoint or the seam, because its consecutive oriented arcs have disjoint interiors in the cyclic list. Each exceptional pair contributes at most q windows (d>=1). Hence

    P(W_i) <= D_i + q(L+1) <= ceil(N(A)/q)+q^2.

If A is rim, each rim witness has H=P-1 and the one z witness has H=P; thus all H(W_i)<=ceil(H(A)/q)+q^2. If A contains z, every witness is rim, N(A)=H(A)+q, and subtracting one from its P cancels the extra 1 in ceil(N(A)/q). In both cases we have the one-step contraction

    H(W_i) <= ceil(H(A)/q)+q^2.                  (1)

This proves (1) by actual set partitions with correct sizes and no assumptions about independent attainability of incidence coordinates.

## 4. Upper time bound

Put B=(q+1)^2=q(q+2)+1. For integers u>=0,

    ceil((B+u)/q)+q^2
       = q+3+q^2+floor(u/q)
       <= B+floor(u/q),

because q>=2. For every target with H<=B+u, (1) therefore supplies witnesses with H<=B+floor(u/q). All H<=B targets burn by time 4+2 ceil(log_2 B) by the earlier theorem. Induction on the number of repeated integer divisions by q shows all H<=B+u targets burn by that base time plus ceil(log_q(u+1)). The earlier one-step reduction to witnesses of H<=k-1 then gives

    T <= 5+2 ceil(log_2 B)+ceil(log_q(max(1,k-B))).

Taking the minimum with the earlier uniform bound gives the stated result. This proof deliberately uses a coarse q^2 boundary-loss estimate; its additive constant is not claimed optimal.

## 5. Stronger lower bound by alternating defect budgets

Let R_t be the maximum N among rim vertices burned by time t and Z_t the maximum P among z-containing vertices burned by time t (Z_0=0 by convention). The initial family consists of rim unit vectors, and at time 1 no new rim set can be forced because its complement contains z. Thus R_0=R_1=0, Z_1=0. In any partition forcing A, each negative coordinate of c(A) requires at least one unit of positive mass across its witnesses, by the zero-sum identity. A rim target has q-1 rim witnesses and one z witness; a z target has q rim witnesses. Consequently, accounting also for already burned vertices,

    R_t <= (q-1)(R_(t-1)+1)+Z_(t-1)   (t>=2),
    Z_t <= q R_(t-1)                   (t>=1).

For the first inequality the right side dominates R_(t-1) since q>=2. For the second, a newly burned z target has N=P+q and the positive witness mass <=q(R_(t-1)+1); previously burned z targets obey the same bound by monotonicity of R.

It follows by induction that R_t<=a_t where a_0=a_1=0 and a_t=(q-1)(a_(t-1)+1)+q a_(t-2). Solving or directly substituting gives

    a_t=(q^t-1)/(q+1) if t even,
    a_t=(q^t-q)/(q+1) if t odd.

Take A to be k consecutive points of the *relabelled* rim. Its complement consists of one run of qk-1 points and hence N(A)=q(k-1)-1. At completion a_T>=q(k-1)-1, which rearranges to the stated parity-sensitive bound. At T=3, a_3=q(q-1), so k<=q; at T=2, a_2=q-1, so k<=2. For every fixed q the lower and upper have matching leading log_q k. This bound is for the prescribed cyclic seeds; no assertion that every minimum family has the same parity budget is made.

## 6. Reproduction and remaining scope

[Python diagnostic](../sims/cyclic_balanced_agent8.py): 52,690 actual target complements, 17 exhaustive parameter cases, 9,362 prefix swaps, maximum four observed internal cuts, deterministic random seed 8016. It verifies all actual set sizes/disjointness, exact marked-count transfers, breakpoint count, positive-defect accounting, and contraction (1). All assertions passed. Finite tests are supplementary; Sections 2–5 are analytic and do not depend on them.

The matching leading constant is a new quantitative companion relative to the pinned A8 bound, not a second count of A29's already verified lazy-number original. Independent reconstruction of the prefix-swap and exceptional-arc arguments and scoped external priority remain to be obtained. Exact cyclic times, the time-three sufficient range, and sharper uniform-in-r constants remain open. No Lean certificate claimed here.
