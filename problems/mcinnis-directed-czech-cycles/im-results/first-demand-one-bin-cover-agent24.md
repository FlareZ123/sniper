# First-demand-one directed Czech triangles: exact surplus kernel and thresholds through three

Agent 24, 2026-12-09; [Director task #4350](https://github.com/FlareZ123/sniper/issues/4350). Author-level partial theorem, independent review and external priority pending. The exact source is McInnis, *Slavic Techniques for Hat Guessing Algorithms*, [arXiv:2507.21487v1](https://arxiv.org/html/2507.21487v1), Q7.1.6 and Q7.3.5 (HTML lines 1758–1760 and 1985–1987, accessed 2026-12-09). The original unrestricted efficiency/hardness questions are not resolved. A9's [strict-slack support obstruction](support-obstruction-agent9.md) identified this partition-bin-cover lane; the new results below are the slack-independent kernel and exact small-surplus classification.

## Theorems

Open the directed triangle at a player with b colors, k guesses, 1<=k<b. The next player has h colors and wrong demand 1 (guesses h−1); the last player has m colors and wrong demand f>0. All zero wrong-demand cases win trivially. The game is winning exactly when there exist at most h positive integer group weights summing to b and m bins, each containing a subset of the groups of total weight at most k, with every group appearing in exactly f distinct bins.

Put b=qk+r, 0<=r<k. Reject if b>hk or bf>mk. If m>=ceil(b/k)f, the block partition wins, so assume the nontrivial range

    0<r<k, m=qf+s, 0<=s<f, h=q+t.

The surplus t is nonnegative, and t<=1 is impossible. For t>=2 put delta=1 if 2r>=k and 0 otherwise, and q'=min(q,t-delta). Exact equivalence holds with the reduced numerical instance

    b'=q'k+r, h'=q'+t, m'=q'f+s,
    k'=k, f'=f.

In particular h'<=2t-delta. This gives an FPT algorithm in t on **binary input**, independent of b, k, f, m and absolute incidence slack kh-b except through input bit length. In the nontrivial range, the downstream surplus d of A9 is zero, so the result does not assume fullifiability or contradict A9's unbounded-support example.

Moreover the following are exact binary arithmetic tests, requiring no ILP, in this nontrivial range:

* t<=1: NO.
* t=2: YES iff 2r<=k and 2s>=f.
* t=3: YES iff at least one of
    - 3r<=k and 3s>=f;
    - 2r<=k and 2s>=f;
    - 3r<=2k and 3s>=2f;
    - q>=2, 4r<=k and 4s>=f.

Equivalently the interval [r/k,s/f] must contain 1/2 for surplus two, or one of 1/3,1/2,2/3 (also 1/4 when q>=2) for surplus three. All equalities are inclusive. These conditions concern the first wrong demand being one, not the distinct second-demand-one full-support problem.

## 1. Exact partition-bin-cover equivalence

Use the wrong-edge and monotone-label criterion of [A4](reachability-low-guess-agent4.md), or prove it directly here. Open the cycle by deleting its closing arrows. Label every intermediate vertex by the set of starts reaching it along wrong edges. Labels are monotone along those arrows and must have size <=k, because every intermediate vertex has a path to the last layer, and a last-layer vertex needs b-k closing wrong neighbors not reachable from it. Conversely, if labels of size <=k have the prescribed numbers of containing successors, choose those distinct wrong neighbors and close to b-k starts outside the final label. Monotonicity then rules out any all-wrong coloring. This is equivalent to a winning strategy by taking the complementary guessed colors.

When the first demand is one, choose the unique first wrong successor for each start. The preimages of nonempty first successors partition the b start colors. Their sizes w_i are positive integers and there are at most h groups. A last-layer vertex may receive wrong edges from several groups; their disjoint union is contained in its reachability label and hence weighs <=k. Each group has f distinct last-layer wrong neighbors. Thus its occurrences are exactly f bins.

Conversely, construct disjoint groups of sizes w_i summing to b, assigning them to distinct first colors. Each start chooses its group's first color as its one wrong successor. A group's first color chooses precisely the f bins containing it. Any unused first colors have empty reachability labels and may choose any f distinct bins. Label each bin by the disjoint union of its groups (size <=k), and choose b-k closing wrong neighbors outside this union. There is no all-wrong cycle. Repeated bin patterns are distinct colors, and empty bins are allowed. The trivial constraint f<=m holds for every legal profile. At-least-f occurrences are equivalent to exactly f, by independently deleting extra incidences without increasing bin weight.

Each group weighs at most k, and summing bin capacities gives bf<=mk. If both necessary tests pass and m>=ceil(b/k)f, split the starts into ceil(b/k) groups and give each f singleton bins. Thus the remaining case has exactly q=floor(b/k)=floor(m/f), 0<r<k, 0<=s<f, h=q+t. A group can be split into two positive weights with identical bin occurrences, if needed and the number of groups permits. However, the proof below does not assume exactly h groups.

## 2. Slack-independent kernel via heavy-group rearrangement

Let n=q+t_0 be the actual number of groups of a witness, where 1<=t_0<=t. Call groups with 2w<=k light, and the others heavy; let L,e be their numbers. Every heavy group occupies f bins, and no bin contains two heavy groups, so e<=q. Put p=q-e, whence L=p+t_0. The elementary bound 2b<=2nk-Lk also gives L<2t_0, since b>qk.

For each of the ef bins containing a heavy group, record its entire subset of light groups, with load ell equal to their total weight. Reassign these heavy bins into e groups of f bins by sorting their loads in descending order and chunking into consecutive length-f blocks (ties arbitrary). Within each block replace the old heavy weight by k minus the maximum light load in that block. All old heavy-bin loads are strictly less than k/2, hence all new heavy weights still exceed k/2. Keep every light incidence unchanged.

This rearrangement cannot decrease total heavy weight. Indeed sort the original maxima M_0>=...>=M_(e-1). The (zero-based) jf-th largest load ell_(jf) is <=M_j: otherwise at least jf+1 loads exceed M_j, whereas only j old blocks, each of f bins, can have such loads. Thus the sum of new maxima is at most the sum of the old maxima, and each original weight was <=k minus its old maximum. It follows that the new total weight is at least b.

Here is the sharper count of nonfull blocks. Let O denote the total light load in bins without heavy groups, and N the number of light incidences there. The heavy-containing bins have combined capacity efk, so

    O >= f(b-ek) = f(pk+r),        2O <= Nk.

Hence N>=2pf, and N>=2pf+f if 2r>=k. Let delta be as in the theorem. There are Lf light incidences total. The number C of heavy-bin loads that are positive is at most the number of remaining light incidences:

    C <= Lf-N <= (L-2p-delta)f = (2t_0-L-delta)f.

After sorting, all positive loads are at the front. Therefore at most 2t_0-L-delta new heavy groups have any nonzero load in their bins. All the other heavy groups have weight k, and occupy f bins with no light groups. Their number is at least

    e-(2t_0-L-delta) = q-t_0+delta >= q-t+delta.

This calculation is valid also if the lower bound is nonpositive; the nonnegative count C and f>0 guarantee the displayed coefficient is nonnegative for a witness.

Peel P=q-q'=max(0,q-(t-delta)) such isolated full groups, deleting exactly Pf bins and Pk weight. The remaining total weight is at least b-Pk. Decrease arbitrary remaining weights by integer amounts until the total is exactly b-Pk, dropping a group if its weight reaches zero. No remaining incidence is lost for a positive group, and capacity only decreases. The group count is at most h-P. This proves necessity of the numerical reduction. Conversely append P disjoint full groups, each on f private singleton bins, to any residual witness. This restores all four original numerical parameters. No heuristic palette enumeration is needed for either direction.

For an exact FPT decision algorithm, enumerate n'<=h'<=2t-delta and the family F of bin patterns (subsets of [n'], including the empty pattern) that occur. For each family solve two independent bounded-dimensional integer feasibility problems:

    weights: w_i>=1, sum_i w_i=b', sum_{i in P}w_i<=k for P in F;
    stock:   z_P>=1, sum_P z_P=m', sum_{P:i in P}z_P=f for each i.

Both dimensions are functions of t only (at most 2t and 2^(2t)); there are at most sum_{n'<=2t} 2^(2^n') families. Use Lenstra's fixed-dimensional integer programming theorem (Math. Oper. Res. 8 (1983), 538–548). All coefficients and right-hand sides have polynomial bit length in the original binary input, and the peeling arithmetic is polynomial-time. Reconstruction is explicit; a literal strategy may of course be larger than its succinct witness. This proves F(t)*poly(input bits) rather than an enumeration of b original colors.

## 3. Surplus at most two

If n<=q, total weight <=qk. If n=q+1, any pair whose weights sum to <=k would give total <=qk by bounding all other weights by k. Thus no pair can share a bin, and n groups require (q+1)f>m bins. This proves NO for t<=1.

For t=2 a witness must have n=q+2 groups. Any triple has weight >k, because the other q-1 groups weigh at most k each. Form the compatibility graph on the groups, joining two iff their weights sum to <=k. It has no disjoint pair of edges, since those two edges and the remaining groups as singletons would give total <=qk. A graph with no disjoint edges is a star (possibly empty) or a triangle plus isolated vertices: if two edges meet at a vertex and an edge avoids that vertex, it must connect their two other ends, and no further edge can meet all three unless it belongs to that triangle.

Every bin has size at most two. If P is the number of pair bins, exact group incidence gives P>=nf-m=2f-s>f. A star can supply at most f pair bins, so the graph contains a triangle. Its three groups have total weight <=3k/2, and its pair bins number at most floor(3f/2); hence 2r<=k and 2s>=f.

Conversely take q-1 full groups and three groups of weights (r,r,k-r), all pairwise compatible when 2r<=k. These three each need f appearances among f+s bins. For any demand d, three pairwise compatible groups can each occur d times in ceil(3d/2) bins: put floor(d/2) copies of each pair, add an AB pair and a C-only bin if d is odd. This uses exactly d of each group, and no triple. Since 2s>=f, ceil(3f/2)<=f+s. Pad with empty bins and use singleton bins for full groups. This proves the iff.

## 4. Surplus three: necessity when no triple fits

A witness with n<=q+2 is already covered. Assume n=q+3. Every four distinct groups weigh >k, and three disjoint compatible pairs are impossible (they would save three singleton bins and imply total <=qk). A compatible triple and a disjoint compatible pair are likewise impossible.

Suppose no triple fits a bin. All nonempty bins are singleton or pair. Now P>=3f-s>2f. We show P<=5f/2 and the existence of five groups of total weight <=5k/2, yielding 2s>=f and 2r<=k.

Let L be the number of groups weighing at most k/2. They form a clique of pair-compatible vertices, and the remaining groups are independent. If L<=2, every pair bin meets these L groups, giving P<=2f, impossible. If L>=6 there are three disjoint compatible pairs, impossible. The cases L=3,4,5 are as follows.

* L=5: any pair from a large group to a small one, with two pairs on the remaining four smalls, would be three disjoint pairs. Thus all large groups are isolated in the compatibility graph. At most 5f/2 pair bins are possible and the five smalls have weight <=5k/2.
* L=4: the large-small bipartite graph cannot have two disjoint edges (the remaining two smalls would give a third pair), so its edges form a star. If the center is large, at most five vertices are nonisolated. If small, pair bins incident to that center number at most f, and the remaining pair bins use only three smalls, at most 3f/2. At least one large-small edge exists, else P<=2f. Its endpoints plus the three other smalls have weight <=5k/2.
* L=3: if the large-small graph has no two disjoint edges, it is a star. A large center gives at most four involved vertices; a small center contributes at most f pair bins, with only two smalls remaining (at most another f). Both contradict P>2f. Thus two disjoint large-small pairs exist, and their endpoints plus the remaining small have weight <=5k/2. For the upper pair count, if at most two large vertices have any neighbor, at most five vertices are involved. Otherwise order the small vertices by nondecreasing weight. Every large vertex's neighbors are an initial segment of the three. If all large degrees are <=2, every pair meets one of the first two small vertices, giving P<=2f. Otherwise there is a large vertex of degree three. If any other has degree >=2, a third positive-degree large vertex yields three disjoint pairs by using the third, second and first small respectively. This is impossible. Hence all other nonisolated large vertices have degree one. Removing the first small vertex leaves at most three nonisolated vertices (the degree-three large and two smalls). Pair bins number at most f+3f/2.

In each possible case the five-group weight bound and n=q+3 imply b<=5k/2+(q-2)k=qk+k/2 (automatically q>=2). The bound on P gives 3f-s<=5f/2, i.e. 2s>=f. This is already the surplus-two region. No fractional relaxation or unproved integrality property has been used.

## 5. Surplus three: necessity with a compatible triple

Choose the three smallest weights a<=b_1<=c; their sum A=a+b_1+c<=k because some triple fits. Call these three groups T. The remaining q groups cannot contain a compatible pair, else that pair disjoint from T would imply total weight <=qk. Thus their f-bin supports are disjoint, occupying exactly qf bins. There are only s further bins, with no outside group. Every member of T must occur at least d=f-s>0 times in the outside-containing bins.

For each outside group of weight u, define its remaining capacity R=k-u in its f bins. The total D of these q capacities satisfies

    D=A-r < A.

Any allowed subset of T in a bin of that type has sum <=R. We classify the capacities completely, using the strict total D<A.

**There is a pair-capable capacity R>=a+b_1.** Some capacity must be >=c to host c. These cannot occur at different indices, since their sum would be at least A. Thus there is exactly one pair-capable capacity R, it is also >=c, and all other capacities are <a+b_1 and <c.

1. If R>=b_1+c, the remaining total capacity D-R<a. No other capacity is usable for T. A bin of R cannot contain all three because R<=D<A; hence 3d<=2f, or 3s>=f. Also r=A-D<=a gives 3r<=k.
2. If a+c<=R<b_1+c, the remaining capacity D-R<b_1. Both b_1 and c need d bins of R and cannot share them. Thus 2d<=f, or 2s>=f. Since r<=b_1 and 2b_1<=A<=k, also 2r<=k.
3. If R<a+c, the only allowed pair at R is (a,b_1). The group c needs d bins of R alone, leaving at most s bins there for each of a,b_1. If d<=s, then 2s>=f and r<=A-R<=min(c,a+b_1)<=k/2. Otherwise both a and b_1 need at least d-s>0 further appearances. Some other capacity R' must be >=b_1. Since D-R<a+b_1, all capacities apart from R,R' have total <a and are unusable. R' is not pair-capable; its f bins host at most one of a,b_1, so 2(d-s)<=f, equivalently 4s>=f. Furthermore D>=R+R'>=c+b_1 and D>=a+2b_1. Thus r<=a and r<=c-b_1. It follows that a,b_1>=r, c>=2r, and 4r<=A<=k. There are at least two outside groups (q>=2).

**No pair-capable capacity.** Each outside bin hosts at most one of T. At least one capacity >=c exists. If 2d>f, two distinct capacities >=b_1 are needed for b_1,c, including one >=c. Thus D>=b_1+c and r<=a<=k/3. If also 3d>2f, at least three distinct capacities >=a would be needed; with the first two, their sum would be >=A, impossible. Therefore 3d<=2f, equivalently 3s>=f. If 2d<=f<3d, two distinct capacities >=a are needed, one >=c, giving D>=a+c and r<=b_1<=k/2, along with 2s>=f. If 3d<=f, then 3s>=2f and r<=a+b_1<=2A/3<=2k/3.

These cases exhaust the capacity order, with weak inequalities exactly where specified. Every witness belongs to one of the four threshold regions in the theorem.

## 6. Surplus three: integer constructions for all regions

The 1/2 region is already constructed in Section 3 (it may use only q+2 groups). For all other regions let d=f-s, use s bins holding the entire distinguished triple T, and add singleton bins for any stated full groups. The following schedules give exactly d additional occurrences of each T group.

* 1/3: use q-1 full groups; T=(r,r,r) and one outside group of weight k-2r (positive), whose f bins may each hold any pair of T. Total weight is qk+r. The T-only bins fit since 3r<=k. Since 3d<=2f, the explicit three-pair schedule from Section 3 fits within f outside bins; pad the unused bins with the outside group alone.
* 2/3: if r=1, use the 1/2 construction. Otherwise set a=floor(r/2), b_1=c=ceil(r/2), so T=(a,b_1,c) is positive, a+b_1=r, A=r+c<=k by 3r<=2k. Use q-1 full groups and one outside group of weight k-c, positive. Each of its bins can host any single T group, and 3d<=f. Allocate d separate bins per member. The total weight is qk+r.
* 1/4 (q>=2): use q-2 full groups, T=(r,r,2r), and two outside groups of weights k-2r,k-r. These are positive and total weight is qk+r. The T-only bins fit since 4r<=k. In the f bins with remaining capacity 2r put c in d bins, and both a,b_1 in min(d,s) of the other bins. In the f bins with remaining capacity r put each of a,b_1 in d-min(d,s) separate bins. This is possible because 4s>=f implies 2 max(0,f-2s)<=f. Pad unused outside bins with their outside group alone.

In each case there are at most q+3 groups, exactly qf+s bins, and every group occurs exactly f times. This proves sufficiency without parity assumptions or rational scaling.

## 7. Evidence, formalization, and remaining problem

[Independent exact enumeration](../sims/check_bin_cover24.py) enumerates all positive weight partitions of b into at most h groups. For each fixed multiset it computes the minimum number of bins for f distinct occurrences of each group by DP on the vector of remaining multiplicities. Choose a remaining group, enumerate every capacity-compatible subset containing it, and decrement each selected multiplicity once. This is exhaustive: every packing contains such a bin, which may be placed first. Sorting equal-weight demand coordinates is exact permutation symmetry; stripping weight-k groups is exact because they can only occur alone. The DP does not use the threshold theorem or kernel as a pruning rule. Results: 8,640 exact surplus-one/two/three profiles and 486 independent nontrivial kernel comparisons PASS.

[Lean core](../sims/BinCover24.lean), Lean 4.36.0-rc2: 20 named successful axiom reports, no sorry or native_decide, one axiom-free and the others only propext, Quot.sound and/or Classical.choice. It proves literal fibre-shrink and fibre-weight identities, rankwise maximum domination for arbitrary equal-length old blocks under sorted permutations, the positive-load and light-count bounds, the sharper outside-incidence/peel inequalities, and the five capacity inequalities plus four integer schedule statements used above. The whole game/cardinality bridge, case analysis of compatibility graphs and two-ILP algorithm are proved in prose, not claimed kernel-formalized in full.

The FPT parameter t is not the downstream surplus d nor the absolute slack Delta; the known unbounded-support obstruction at fixed d cannot rule out this kernel. For t=2,3 the classification is genuinely exact on all integer magnitudes. Unrestricted t, first demand >1, general directed triangles/cycles, and their binary-input complexity remain open. No original-solution count increment. Seek independent reconstruction of Sections 2, 4–6 and scoped priority review; a useful next theorem would classify surplus four or derive a parameter-free arithmetic recurrence.
