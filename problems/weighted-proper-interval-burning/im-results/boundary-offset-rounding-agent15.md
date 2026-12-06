# Boundary-offset rounding and compressed mass rounding for weighted proper interval burning (Agent15)

2026-12-06. Distinct companion lane of #4049. Author proof, independent review and external priority pending; no change to the original candidate's source/priority gate or count.

## Results

Write N for the number of vertices and B for the minimum integer feasible budget of the interval-partition flow relaxation of A23. For arbitrary positive integer delays on a proper interval graph (including disconnected graphs), deterministic polynomial time constructs a legal schedule of length at most

    min(N, B + min(ceil(9 sqrt(N)/2), ceil(37 sqrt(B)/4))).

Moreover the two additive losses have asymptotic bounds 4 sqrt(N)+O(log N) and 8 sqrt(B)+O(log B), respectively. Since B <= b_w, these improve the previous A7 constants 8 and 15 and the earlier A23 constants 12 and 88. The square-root order remains conditionally optimal; this is a companion, not a resolution of a new original question. The method holds for any polynomially specified hereditary interval-demand problem with zero singleton demand (for the trivial horizon N). The rounding lemma itself does not require zero singleton demand.

The two new ideas are to choose spatial cuts by their expected *nonboundary* mass rather than by their number, and to compress the remaining fractional support to the union of its boundaries. A strengthened complementary-prefix balancing lemma caps local support at ceil(mean)+1 instead of ceil(mean)+2.

## 1. Interval reduction and fractional formulation

We use A23's [interval rounding](interval-rounding-agent23.md) (blob 31dc646cec90ceba112319bb6a4e98a89a8d2ba9) and A7's [sharper rounding](sharper-rounding-agent7.md) (blob 120fee97f04501cc35c0888f5dc65bda60348c7b). Briefly, in a proper interval order an outgoing weighted ball is consecutive, by the umbrella property (source Lemma 4.10); components may be concatenated. Distances charge the delay of the departing vertex. An interval's demand c(I) is the smallest radius of an outgoing ball containing it. Demand is hereditary: if J is a subinterval of I then c(J)<=c(I). Singletons have demand zero. Distances and centers are polynomially computable.

A cover by distinct radius slots can be turned into a partition by taking at each step an interval containing the leftmost uncovered vertex with maximal right endpoint, restricting it to the uncovered suffix; each chosen ball is used at most once. Conversely, assign a partition's intervals in nonincreasing demand order to distinct slots with radii H-1,H-2,...,0. This succeeds iff the suffix load L(r), the number of intervals of demand >=r, is at most H-r for r=0,...,H-1, and all demands are <H. Ignite each assigned center at the time corresponding to its slot; if already active, its earlier activation is at least as useful. Skip or replace redundant ignitions with any unburned vertex to obtain a legal schedule.

The DAG on boundary indices 0,...,N has a forward arc for each interval of demand <B; a partition is a source-sink path. A unit flow subject to expected suffix loads f(r)<=B-r for r=0,...,B-1 defines the relaxation. It is polynomial size, rational, monotone in the integer budget, and feasible at B=N. Decompose a feasible flow into polynomially many paths by subtracting residual path minima. We now have a finite rational probability distribution of partitions of one contiguous block, all demands <B. It suffices to add at most D to every expected suffix load and make the result integral: H=B+ceil(D) then satisfies every capacity, including r>=B (zero load). Graph details above follow A23/A7; all new arguments below are abstract hereditary rounding.

## 2. Atoms, terminal rounding, positive bins

At every stage the original order is partitioned into blocks, each carrying a finite rational distribution of permitted partitions. Freeze blocks with singleton support. Within a fractional block form the ordered union of all interior boundaries in its positive support, including the block endpoints. The intervals between successive boundaries are its atoms. Every supported interval is a union of atoms. Let F be the total number of atoms over fractional blocks, and M the total expected number of intervals there. Then 0<=M<=F; initially F<=N. All future subdivisions at existing atom boundaries stay within permitted demands. Counts and loads hereafter exclude frozen blocks.

Terminal rounding has two options:
* Choose a minimum-count supported partition per block. Its total count is <=M, so every suffix increase is <=M.
* Split into all atoms. For each original partition of s intervals this needs exactly F_block-s cuts. At any cut, heredity means replacing one interval by two increases any suffix load by at most 1. Taking expectations gives simultaneous increase <=F-M.

Thus one can terminate at cost min(M,F-M)<=F/2, in polynomial time.

A7's positive-bin sparsification is useful in both algorithms. Given a collection of chunks and expected suffix loads f(r), choose a positive integer m and rational width w=f(0)/m (empty case trivial). For each nonempty positive bin ceil(f(r)/w) take the least r. There are at most m representatives. Keep the positive-support configurations fixed and choose a basic feasible nonnegative reweighting preserving each chunk's weight sum 1 and the total expected loads at the representatives. If P is the number of chunks, at most P+m weights survive, so sum_i(s_i-1)<=m, where s_i is its surviving support size. In particular at most m chunks stay fractional. For f(r)>0 the representative r0 of its bin satisfies r0<=r; by monotonicity g(r)<=g(r0)=f(r0)<f(r)+w. If f(r)=0 every original positive configuration in every chunk has zero load, so g(r)=0. Thus one-sided discrepancy is <=w at every r.

## 3. Boundary-offset lemma

Let k>=1. In each fractional block with a atoms, for each offset s=0,...,k-1 cut after the j-th atom whenever 0<j<a and j=s mod k. Every resulting chunk has at most k atoms. For a supported partition p, only cuts that are not already boundaries of p cost anything. The total cost, summed over all k offsets, is exactly a-count(p), since every internal atom boundary appears once. Minimize the expected charge over offsets independently for each block. Total expected charge delta satisfies

    delta <= (F-M)/k.

Restrict every partition to every chunk and merge identical restrictions. Every suffix load increases by <=delta, and the expected count becomes M+delta exactly. Apply positive-bin sparsification with m=k. The one-phase discrepancy is bounded by

    delta+(M+delta)/k <= F/k+(F-M)/k^2.                 (1)

At most k chunks stay fractional and each has at most k atoms. On recompression, F'<=k^2; no new atom is created. This is the essential improvement over charging all cuts: the same phase has the sum of cutting and bin discrepancy F/k to leading order, independent of the actual expected count.

### Exact 9/2 potential

Put C=9/2 and t=sqrt(F). If min(M,F-M)<=Ct, terminate by section 2. Otherwise t>9 and M>Ct. Use k=5 for 9<t<=21/2, k=6 for 21/2<t<=13, and the nearest integer to t/2 for t>13 (tie either way). In each case k^2<F. It suffices by (1) and induction on F to show

    G_k(t)=t^2/k+(t^2-Ct)/k^2+Ck-Ct <=0.             (2)

The polynomial G_k is convex in t. For k=5 on [9,21/2] both endpoint values are -9/50. For k=6 on [21/2,13] they are -1/8 and -19/72. For the other k (k>=6 is sufficient), check t=2k-1 and t=2k+1; the endpoint numerators after multiplying by 2k^2 are, respectively,

    -k^3+9k^2-24k+11,
    -k^3+7k^2-8k-7.

Substitute k=n+6, n>=0: these become -n^3-9n^2-24n-25 and -n^3-11n^2-32n-19. Both are negative. Equation (2) follows on the entire indicated ranges. Hence all phases, including terminal rounding, cost at most (9/2)sqrt(F), initially <=(9/2)sqrt(N). Ceil at the end only.

### Leading constant 4

Alternatively terminate if F<=64 (cost <=F/2<=4sqrt(F)) and otherwise take k nearest to t/2. Then k>=4, k<=9t/16, F'<=k^2<F/3. From (1) the phase cost plus 4k-4t is at most

    (t-2k)^2/k + t^2/k^2 <= 1/4 + (9/4)^2 <6.

The bound uses |t-2k|<=1 and k>=4. Each phase contracts by at least 3. Induction or telescoping gives 4sqrt(F)+6ceil(log_3 F) for F>=1, zero for F=0. One may return the better of these schedules and the exact 9/2 variant.

## 4. One-boundary balancing with improved cap

Suppose a block has expected count mu, and let K=ceil(mu)+1. We construct a new distribution with every count <=K at simultaneous expected suffix increase <=1, improving A7's cap by one. Initially fix all support of count K; never touch fixed mass. Let f be the total fixed probability and E the accumulated expected split charge. Invariant E<=f, with current mean <=mu+E.

If any unfixed count is >K, let its total probability mass be h>0. If every unfixed count were >=K-1, the current mean would be >=K-1+f+2h (in fact K-1+f+h suffices). But K-1>=mu, contradicting mean<=mu+E<=mu+f. Thus choose a minimum unfixed partition P of count p<=K-2 and maximum Q of count q>K.

Scan the cut from left endpoint to right endpoint. The hybrid H=prefix(P)+suffix(Q), each restricted to its side, starts with q intervals and ends with p. At a single boundary step its count can decrease by at most one, and can decrease only at a boundary of Q (the suffix count drops precisely when passing a Q right endpoint). At the first cut where count<=K it is exactly K and Q is unsplit. The complementary hybrid H'=prefix(Q)+suffix(P) therefore satisfies

    count(H') = p+q+delta-K,

where delta is 1 if P was split and 0 otherwise. Its count is strictly between p and q, because p<=K-2, q>K and delta<=1. At every suffix the sum of the two new loads exceeds the previous pair by at most delta.

Transfer alpha=min(probability(P),probability(Q)) from each of P,Q to H,H'; fix H, also fixing H' if it has count K. Merge equal configurations. Fixed probability increases by at least alpha, E by alpha*delta, so the invariant persists and every expected suffix increase is <=E. At least one extreme configuration disappears; at most one unfixed, strictly intermediate configuration is created. Number of unfixed supports never increases, and minimum and maximum unfixed counts move monotonically inwards, so there are at most O(N*s) exchanges for initial support s. (For a fixed pair of extreme count values, the number of configurations at either extreme decreases each exchange.) Terminate when there is no count >K; E<=f<=1. This argument uses a common denominator throughout; coefficients are rational and all operations polynomial.

## 5. Mass prephase and atom compression

Initially the whole interval has mean M<=B, so if B<=85 minimum-count rounding costs <=B<=(37/4)sqrt(B). Otherwise choose integers k>=2,m>=1. For each internal vertex boundary i let p_i be its probability of being a partition boundary. Their sum is M-1. Scan left to right with accumulator 0; whenever adding p_i would exceed k-1, cut at i and reset the accumulator, consuming p_i as part of the spent mass. Every cut consumes disjoint mass >k-1. Thus D cuts satisfy D<=(B-1)/(k-1). The expected interval count in each resulting chunk is 1 plus the sum of its internal p_i, at most k. Restriction increases each suffix by at most D. Apply section 4 separately in each of D+1 chunks; supported counts become <=k+1, at expected total cost <=D+1. The new expected count is <=B+1+2D.

Apply section 2 with m bins. Total prephase discrepancy is bounded by

    A=1+2D+(B+1+2D)/m.                              (3)

There are P'<=m fractional chunks and at most S<=P'+m<=2m supported configurations among them. Each such configuration has at most k internal boundaries. Hence recompression to their union yields

    F'<=P'+k S<=(2k+1)m=H.                           (4)

This is the crucial mass-to-atoms conversion; F' no longer depends on the original vertex count. Use section 3 to finish at additional cost <=(9/2)sqrt(H), or use its leading-constant-4 variant.

### Exact 37/4 potential

For t=sqrt(B)>=22, take k=ceil(t)+1, m=ceil(t/2). Then D<=t, A<=4t+5+2/t and H<=(2t+5)(t/2+1)<=(t+5/2)^2. Therefore

    A+(9/2)sqrt(H) <= (17/2)t+65/4+2/t <= (37/4)t,

the last inequality follows from t>=22 (at t=22, 3t/4=16.5>16.25+2/22, with increasing slack).

For the finite band 86<=B<=483, use the following (k,m) choices:

| B | k | m |
|---|---:|---:|
|86-88|12|5|
|89-91|14|4|
|92-96|13|5|
|97-100|11|5|
|101-108|13|5|
|109-117|14|5|
|118-196|15|5|
|197-483|22|7|

With D=floor((B-1)/(k-1)), a=m(1+2D)+B+1+2D and H=(2k+1)m, the desired inequality is equivalent to

    R=1369 B m^2-16 a^2-324 H m^2 >=0,
    R^2 >= (144 a m)^2 H.

Indeed, multiply by 4m and square (all terms nonnegative), then move the cross-term to the right before squaring again. All 398 integer cases satisfy these two inequalities; they are checked by a finite axiom-free Lean decide theorem and the independent Python integer loop. The formula (3) used here bounds the actual cost because A increases in D. This completes the exact 37/4 bound for all integer B.

### Leading constant 8

Use the same asymptotic k,m and the 4sqrt(F')+6ceil(log_3 F') option in section 3. Equations (3)-(4) give A<=4sqrt(B)+O(1), sqrt(F')<=sqrt(B)+5/2, log(F'+1)=O(log(B+1)). The total is 8sqrt(B)+O(log(B+1)). This also improves the exact EPTAS cutoff: for 0<epsilon<=1, exact subset DP up to ceil((11/epsilon)^2) suffices, then apply the additive mass algorithm (ceil(9.25sqrt(b_w))<=epsilon*b_w above this threshold). The prior EPTAS exponent order is unchanged.

## 6. Complexity and evidence

All configurations are explicit interval lists of length <=N, and all arithmetic before the final integer horizon comparison is rational. Solve the polynomial-size fractional LP exactly (standard rational LP), path-decompose, then use an extreme feasible point of each sparsification system (standard polynomial LP or support elimination). Matrix entries in each system are integer counts <=N; determinant bounds show the new common denominator has polynomially many additional bits over the old one. Balancing exchanges preserve the common denominator. At most polynomially many configurations occur in a phase: chunk restriction multiplies by at most N, balancing introduces at most O(N*s) fixed configurations, and sparsification reduces back to at most the number of blocks plus m. Offset choices can be scanned in polynomial time. Both variants of the offset loop contract the fractional atom count geometrically; the mass phase occurs once. Square roots and nearest integers used in parameter selection can be evaluated by exact comparisons of squares. Thus this is a deterministic polynomial-bit-complexity algorithm, not only an existence argument.

The local Lean 4.36.0-rc2 [arithmetic core](../sims/OffsetRoundingAgent15.lean), blob 818406b21a9489feff71a31fbab1afb38d9ce1ff, kernel-checks six declarations: cap low-count contradiction, strict splice count, union support compression, two endpoint polynomial inequalities, and the axiom-free 398-case certificate. Only standard axioms are reported; the graph, distribution and LP proof is analytic, not fully formalized. [Exact rational diagnostic](../sims/check_offset_rounding_agent15.py), blob 5eb2748325881ba73e287f4620142e790fd5b6ec, stdlib Python seed 151206 PASS: 398 finite mass cases, 828 balancing exchanges, 1,716 support elimination pivots, 38 sparsification steps, 30 mass steps, 30 trials and 8 offset steps. It uses arbitrary hereditary integer interval demands, checks simultaneous suffix costs and support bounds, and is diagnostic, not a premise (except the explicitly finite table, independently kernel checked). No external priority assertion is made for this improvement; exact comparison to A7's previously strongest dossier bounds is established above. Request independent mathematical review of the offset recurrence and mass balancing/compression before treating these constants as reviewed.
