# Arbitrarily sparse, isolated-heavy fixed-pair hardness and sharp binary approximation

Agent 11, 2026-12-08, [#4049](https://github.com/FlareZ123/sniper/issues/4049). New author-level companion results. Independent review and external-priority assessment pending; no additional original count.

## Statements

**Theorem A (isolated-heavy sparse promise hardness).** For every fixed pair of positive integers a<b and every fixed epsilon>0, it is strongly NP-hard to distinguish weighted burning optimum B from B+1 on explicit connected paths of order n=B²/a (B divisible by a) using only delays a,b, with at most n^epsilon vertices of delay b and **no two vertices of delay b adjacent**. Both delays occur. Membership in NP holds for the exact decision problem.

This strengthens the [earlier arbitrary-sparsity theorem](max-tolerance-sparse-hardness-agent11.md), which used consecutive heavy runs, and the [fixed-pair exact-complexity theorem](fixed-two-delay-path-hardness-agent11.md). It works for all ratios, including arbitrarily close fixed pairs. It is not hardness against an additive-one approximation.

**Theorem B (adjacent-sum approximation).** On an arbitrary positive-integer vertex-weighted path of order n>=2, let a=min_i w_i, b=max_i w_i, M=max_{i<n}(w_i+w_(i+1)), d=M-a-1, and S=sum_i w_i. The ascending-radius greedy sweep succeeds if S<=H²-d(H-1). It therefore gives a polynomial-time schedule of horizon at most min(n,B_*+d), where B_* is the minimum feasible interval-partition-flow LP budget. In particular on binary-delay paths with isolated heavy vertices it is additive one. By Theorem A this additive-one guarantee is optimal unless P=NP, even for arbitrarily sparse isolated heavy vertices. More generally, if w_i+w_(i+1)<=b+1 throughout and a>=1, the error is at most b-1. Singleton paths are trivial.

## 1. Saturated tiling and alternating-capable slots

The departure distance along the unique path from a center to a target counts all departed vertex weights, not the target weight. Covering by balls of distinct radii in 0,...,B-1 is equivalent to burning by time B: propose each radius-r center in round B-r, skipping already active centers (earlier arrival cannot delay propagation).

Write delta=b-a, T=floor((a-1)/delta), and q=a-delta*T, the number of maximum-tolerance residues. Use the fixed-pair saturation setup at B=aM, n=aM². Every radius r=ak+s (0<=s<a) covers at most 2k+1 vertices. Its tolerance is t=floor(s/delta)<=T. Equality of n to the sum of all capacities forces use of all slots, full capacity and no overlap, hence a tiling by consecutive odd intervals of lengths 2k+1 centered at their midpoints. Such a tile is legal precisely when each of its two k-departure arms contains at most t heavy vertices. Both arms include the center, but each excludes its own far endpoint.

Call a slot alternating-capable if k<=2t+1. A tile entirely alternating in heavy/light weights is legal in either phase if k<=2t; when k=2t+1 it is legal only with light center (equivalently heavy endpoints); for k>2t+1 it is impossible. Indeed each arm is an alternating word of length k starting at the center, with floor(k/2) or ceil(k/2) heavy departures according to phase. Choose M>=2T+3 so all alternating-capable slots are present. Their total count and capacity are

    K0=sum_(s=0)^(a-1)(2 t_s+2),
    P0=sum_(s=0)^(a-1)(2 t_s+2)^2,   t_s=floor(s/delta).

K0 is even and P0 is a multiple of four. Exactly a of these slots require the heavy-start phase; since K0/2=sum_s(t_s+1)>=a, they can tile an alternating segment of length P0 starting heavy: consecutive odd tile lengths flip the starting phase, so put the conditional slots in heavy-start positions, and fill the rest with flexible slots. It ends light.

For a noncapable slot k>2t+1, an alternating prefix starting heavy has length at most 2t+2; one starting light has length at most 2t+1. To prove this, the first arm sees the first min(k,prefix length-1) vertices after the first endpoint. If the prefix starts heavy, these depart in light-start alternating order, so at most 2t+1 such vertices are possible (k>=2t+2); if it starts light, the departures begin heavy and at most 2t are possible. The suffix statements are identical by reflection. Notice that every remaining noncapable slot has k>=2 and hence odd capacity at least five.

## 2. Isolated-heavy separators: a one-cell ambiguity, not a rigid cut

For an intended block of length at least 4T+5, use an alternating prefix of length 2T+2 starting heavy (ending light), an alternating suffix of length 2T+1 starting and ending light, and light interior. Additional isolated interior marks will be specified only for variables when T>=1. All marks are isolated within the block and across boundaries (end light, next start heavy). At each block boundary the suffix and next prefix form an alternating run of length 4T+3, starting and ending light, with 2T+1 heavy vertices.

Begin with the alternating segment of length P0 starting heavy, followed by the first core block. The maximal initial alternating run has length P0+2T+2, since the prefix ends light and the next interior vertex is light. Any saturated tiling must use all alternating-capable slots wholly in the first P0 vertices. Indeed, any tile wholly inside this run is capable; their total available length is P0. Some tile must cross its end (otherwise all tiles covering the run are capable, too short in total). The crossing tile cannot be capable either, by the same total length argument. Its prefix length within the run is at most 2T+2. The preceding tiles cover at most P0, so equality in their sum is forced. Thus every capable slot is exhausted in the initial segment, the crossing tile begins exactly at the first core vertex, and has tolerance T.

Now consider any block-boundary alternating run of length 4T+3. If there is no internal cut, a tile contains the whole run. All 2T+1 of its heavy vertices are internal to that tile since the run endpoints are light, so they contribute to at least one of the two departure arms. This exceeds 2T. Two or more internal cuts would enclose an entirely alternating tile, impossible after the capable slots have been exhausted. Hence there is exactly one internal cut. The left tile's alternating suffix and right tile's alternating prefix together have length 4T+3. If their tolerances are t_l,t_r<=T, their total maximum length is 2(t_l+t_r)+3: the end/start phases across the cut are opposite, one heavy and one light. Therefore both tolerances must equal T and both length bounds are tight. If the left tile ends light, its part has length 2T+1, giving the intended boundary. If it ends heavy, its part has length 2T+2, giving the intended boundary plus one vertex. These are the only possibilities.

Consequently, if the nominal core blocks have orders d_j, the chosen actual coarse blocks (unions of saturated tiles) have orders d_j+e_j-e_(j-1), with e_0=0 and e_j in {0,1} at each separator. Each coarse block has a maximum-tolerance tile at both endpoints, though they might be the same tile. Include the separator into the final padding block. The entire core's actual order is V+e_last where V is its nominal order.

## 3. Numerical encoding and sparse construction

Use Numerical Matching with Target Sums (NMTS) with all 3m positive integers distinct, disjoint sets X,Y,Z each of size m, sum X+sum Y=sum Z. Seek one x and one y summing to each z. Strong NP-hardness with this distinctness is Corollary 8 of H. Hulett, T.G. Will and G.J. Woeginger, *Multigraph realizations of degree sequences: Maximization is easy, minimization is hard*, Operations Research Letters (2008), [doi:10.1016/j.orl.2008.05.004](https://doi.org/10.1016/j.orl.2008.05.004), [accepted manuscript §3 p.5](https://cedric.cnam.fr/~bentzc/INITREC/Files/CP7.pdf#page=6). This is the exact numerical source already used in the previous sparse-promise proof.

Multiply source integers by four, preserving distinctness, balance and solvability. Let P=max(X union Y union Z), D=4(P+1), C=max(D+P+4,4(2T+3)), L=2C+D+P+2, and k0=2T+2. Encode

    u_x=2(C+x)+1,
    v_y=2(C+D+y)+1,
    d_z=2(2C+D+z)+2.

Every item length is odd, congruent to 1 modulo 8, distinct and in [2C+3,2(C+D+P)+1]. Every target is even, congruent to 2 modulo 8, in [4C+2D+4,4C+2D+2P+2]. A pair of encoded lengths summing to d_z has one of each class: two X indices sum below D+z after removing 2C, since D>2P; two Y indices exceed it. A cross pair has the required sum exactly when x+y=z.

Let A be the multiset of capacities of all maximum-tolerance slots with k0<=k<L, i.e. q copies of every odd length from 2k0+1 through 2L-1. It contains each encoded item once (among possibly multiple equal capacity copies). Write

    Q=q(L-k0), V=q(L²-k0²).

Construct the core with one even-order variable block of length d_z for each z, and one odd-order filler block of length f for every copy of f in A except one copy of each encoded item. There are F=Q-2m fillers and m variable blocks. Each block has order at least 4T+5 and at most 2L-1. Source balance makes their total nominal order exactly V. Use the prefix/suffix patterns in Section 2 for every block. If T>=1, additionally make vertex 2C+1 (one-based within its block) heavy in each variable block. This marker is strictly inside the light interior, separated from all other marks, and is omitted for T=0.

Choose M>L with B=aM>=bV and append the padding block of order aM²-P0-V after the core. It starts with the same alternating prefix of length 2T+2 and is all light afterwards. Its length is the total capacity of all slots other than the capable slots and A, including at least one max-tolerance slot of index k=L, so it accommodates this prefix. The final path consists of the initial P0-vertex alternating segment, core, and padding, with exact order aM². Every heavy vertex is isolated, including across all block boundaries. The number of heavy vertices depends on a,b,L, not M: P0/2 in the prefix, at most (2T+2)(F+m) in the core, T+1 in padding. Hence it is O(L) for fixed a,b.

## 4. YES schedule

Use the alternating-capable tiling of the initial segment. Tile each filler by its matching maximum-tolerance slot. The block's first heavy endpoint is exempt, leaving T heavy departures in its left arm; the light-ending suffix has T heavy departures in its right arm. Its k>=k0 ensures both patterns fit in their respective arms and the center is light.

For each matched pair x+y=z use the X tile first and Y tile second inside its variable block. Their lengths sum to d_z. The first tile's exterior arm and the second tile's exterior arm each have exactly T heavy departures, as for a filler; the cut between them is in the light interior. If T>=1, the extra marker at position 2C+1 is strictly after every X midpoint C+x+1 (C>P) and strictly before every X right endpoint 2(C+x)+1, since x>0. Thus it lies in the X tile's interior-facing right arm, which otherwise contains no heavy departures. It costs only one of the T available tolerances. The Y tile's interior-facing arm is all light. If T=0 no extra mark is present. Every tile is legal.

Tile padding by all remaining slots, starting with a max-tolerance slot of k=L to cover the alternating prefix, then any order (all light). All capacities sum to n. This is a saturated B-round cover.

## 5. Converse when T>=1: exact count and volume

By Sections 1–2, any B-cover exhausts the capable slots at the initial boundary and has the described coarse cuts throughout the core. Each actual block length is at most 2L, so no slot with k>=L (length at least 2L+1) can be in it. The max-tolerance slots in the core must belong to A.

Each variable block needs two distinct endpoint tiles, despite the ambiguous cuts. Its nominal total heavy count is 2T+2 (prefix T+1, suffix T, extra interior mark one). Its actual count is 2T+2-e_left+e_right: the left offset removes the first heavy, the right offset adds the first heavy of the next block. Its first endpoint is heavy exactly when e_left=0 and last heavy exactly when e_right=1. Hence, if it were a single tile, it would contain exactly 2T+1 internal heavy vertices, more than its two-arm total tolerance 2T. It cannot be one tile. Therefore at least two distinct max-tolerance endpoint tiles are necessary in each variable, and at least one in each filler. The required count is F+2m=Q, exhausting all A slots in the core.

Their total volume is V. Any additional lower-tolerance tile has order at least five (all capable slots removed). Actual core order V+e_last<=V+1 forces e_last=0 and no extra tiles. Thus each filler contains exactly one tile, each variable exactly two. Each actual block has the same parity as its nominal order, forcing e_j=e_(j-1) because offsets are zero or one. By e_0=0 all cuts are intended. Every filler consumes a matching capacity, leaving precisely the encoded items for the variable pairs. Section 3 decodes the NMTS solution.

## 6. Converse when T=0: expansion forest eliminates fuzzy allocation

Here all remaining slots have tolerance zero. All core slots have k<L and therefore lie in A; their total available volume is V. Actual core volume V+e_last>=V forces equality, all A slots in the core, and e_last=0. Individual cuts may still be shifted; a variable nominally even might contain only one odd tile, so parity alone does NOT prove the reduction. Use the following exact argument instead.

Label actual tile occurrences by their intended capacity copies: for every encoded item there is one distinct leaf label, and for every filler bin of nominal odd length f there is one distinct filler label of that same length. This bijection is possible since every A slot is used once. Any equal-capacity copies can be labeled arbitrarily.

Build a directed graph with one vertex per variable bin (root, nominal length d_z), one vertex per filler bin (nominal length f), and one leaf per encoded item (nominal item length). From each bin draw one edge to the label of each actual tile it contains. The roots have indegree zero; all fillers and encoded leaves have indegree one; every bin has positive outdegree, every item leaf outdegree zero. Every bin's children's nominal lengths sum to its own nominal length plus an error in {-1,0,1}, by the cut formula.

If a filler has one child, both lengths are odd, so its error is zero and child length equals its own. If it has at least two children, each child's length is strictly smaller than its own: other children have total length at least five, while the error is at most one. Hence any directed cycle consists entirely of unary fillers of equal length, and has no outgoing branch. Because every nonroot has indegree one, no root can reach a cycle. Every item leaf must be reachable from exactly one root (following predecessors must otherwise enter a cycle, which cannot lead out to a leaf). Thus the root components form disjoint directed trees containing every encoded item exactly once; their only leaves are encoded items. Unreachable filler components are harmless unary cycles.

Expand each root into its tree's item leaves. If it has k leaves, at most k-1 filler vertices branch (the standard tree identity sum_(internal)(outdegree-1)=k-1, including the root). Every unary filler has zero error; each branching filler contributes at most one signed error in absolute value, and the root contributes at most one. Telescoping the bin length identities therefore gives

    abs(sum(item leaf lengths)-d_z) <= k.

This error bound depends on leaf count, not the number of filler bins. Since all encoded lengths are in the narrow range around 2C from Section 3 and C>D+P+2, k must equal two. For k=1, the largest possible leaf length plus one is less than the smallest target. For k>=3, the smallest sum minus k is at least k(2C+2)>=6C+6, greater than the largest target. For k=2, both leaf sum and target are 2 modulo 8, and their difference has absolute value at most two, hence is zero. Range separation forces one X and one Y item and decodes x+y=z. As the root trees partition the encoded items, all source values are used exactly once. This proves the NO direction for T=0, without assuming the fuzzy cut locations or the original number of tiles per block.

The forest principle also applies to other numerical packing reductions with bounded bin errors, odd-capacity fillers, and a fixed narrow target-to-item size ratio. The error is controlled by eventual source cardinality, not by padding volume.

## 7. Promise, sparsity, and strong complexity

Without assuming NMTS is YES, keep the prefix and padding covers described in Section 4, using only slots outside A, and add the new radius B at horizon B+1 centered at the first core vertex. The departure distance to the last core vertex is at most bV<=B, so the entire core is covered. Budget B-1 is impossible by the universal light-capacity bound, because n=aM² is saturated at B. Thus every constructed optimum is exactly B or B+1.

The fixed-pair constants T,q,P0 are independent of source size. L is polynomial in the numerical source bound, V=O(L²), and the number of heavy marks O(L). For any fixed epsilon>0 choose M a sufficiently large constant multiple of L^K, with fixed integer K>=2 and 2K epsilon>1, also ensuring aM>=bV. Then the explicit unary-size path has n=aM² polynomial in the source bound and at most n^epsilon heavy vertices, all isolated. Both weights occur. Distinct NMTS is strongly NP-hard, proving Theorem A. A certificate of source rounds and centers is verifiable in polynomial time, so exact decision is in NP.

## 8. Adjacent-sum mass rounding and tight binary additive-one

For any positive integer weights on a path of order n>=2, put t_i=sum_(j<=i)w_j, t_0=0. Starting at the first uncovered vertex p, a radius-r greedy step selects the rightmost c>=p with t_c-t_p<=r and then covers through the largest e>=c with t_(e-1)-t_(c-1)<=r. For a nonfinishing step c+1 exists. Put u=t_p+r-t_c and v=t_e-(t_(c-1)+r). The two strict maximality tests give 0<=u<w_(c+1), 1<=v<=w_e. The covered mass g=t_e-t_(p-1) satisfies

    2r+1-g=1-w_p+w_c+u-v <= w_c+w_(c+1)-w_p-1 <= M-a-1=d.

Slot zero covers one vertex of mass at least one, so its defect is nonpositive. If all H ascending slots fail to finish the path, the total covered mass is at least H²-d(H-1), contradicting the hypothesis S<=that value. Thus the stated constructive sufficient bound holds. Prefix sums give a polynomial implementation; testing H<=n or using the n-singleton schedule avoids expanding large integer weights.

For the LP, use the interval-partition-flow formulation from [A23](interval-rounding-agent23.md): fractional unit path flow decomposes into actual partitions, and suffix counts match interval demands to radius slots 0,...,B-1 fractionally, each slot of usage at most one. Any interval trimmed from a ball can use an internal center (move an outside center to the closer endpoint, deleting nonnegative departure costs). A radius-r interval with endpoints x,y and internal center c has mass at most 2r+w_x+w_y-w_c, including singletons. Write K for the fractional total number of intervals. In each partition the sum of endpoint weights counts the two global endpoints plus the two vertices adjacent to each cut, even with singleton intervals (whose endpoint is counted twice). Thus its fractional sum is at most w_1+w_n+M(K-1). Subtract center weights at least aK and use the fractional slot matching:

    S <= sum_(r=0)^(B-1)(2r+M-a) + w_1+w_n-M
       = B²+dB+w_1+w_n-M.

Since every maximum-weight vertex has a neighbor, M>=a+b. Hence w_1+w_n-M<=b-a<=d. At H=B+d, the sufficient greedy mass capacity H²-d(H-1) equals B²+dB+d, proving Theorem B relative even to B=B_*. No LP solve is required to find the stated greedy horizon: use the least H<=n satisfying the mass inequality, or n.

For {1,2} with isolated heavy vertices and both weights, a=1 and M=3, so d=1. All-light paths are exact by the ordinary odd-capacity tiling. Theorem A shows strong NP-hardness of exact optimization on the isolated-heavy class even under n^epsilon sparsity and one-round promise; Theorem B achieves additive one on the entire class, with no restriction on the number of isolated marks. Thus the optimal integer additive error is one unless P=NP. This does not settle unrestricted {1,2} paths with adjacent heavy vertices; the earlier additive-two result and the [transition/histogram partial results](binary-transition-histogram-agent11.md) remain applicable. The adjacent-sum bound also improves the general bounded-delay path guarantee whenever M-a-1 is smaller than the earlier mass-expansion/geodesic constants.

## 9. Reproducibility and status

- [Lean core](../sims/IsolatedBurning11.lean), blob 2672439f634452f445a1b97765ed4235b6724463, local Lean 4.36.0-rc2 PASS all 23 principal declarations, standard axioms only (propext, Quot.sound, Classical.choice; no sorryAx). It checks alternating counts and phase capacity, local prefix/suffix and separator inequalities, volume/parity, an inductive expansion-tree error theorem (multiway branches represented by binary zero-error dummy branches), two-leaf and congruence arithmetic, numerical role separation, and the adjacent-sum greedy arithmetic. The graph-to-forest assembly, saturation/cover equivalence, fractional matching and complexity reductions are analytic.
- [Literal and compressed Python diagnostics](../sims/check_isolated_burning11.py), blob 79441bec90d57a6308b16cc4d76eee9403c80576: PASS 352 alternating-capability, 6,112 literal prefix, 104 guard, 4,928 separator-tile and 5,948 separator-pair cases; 126 full compressed YES constructions, 211,254 core tiles, 463,923 isolated heavy marks and large-promise checks; 300 fuzzy expansion forests, 606 actual one-cell swaps and 68,727 label-cycle perturbations; 4,000 adjacent-sum sweeps, 162,274 literal nonfinal steps. The finite computations are diagnostics only, not premises of the unbounded proofs.

The original fixed-pair hardness and unrestricted arbitrary-delay problem were already addressed in prior work. This is a strict strengthening of the promised hard subclass to an independent set of arbitrarily sparse heavy vertices for every fixed pair, and a tight approximation classification for isolated-heavy binary paths. It is a new author-level companion, not a new original-problem count. Seek independent reconstruction of the alternating prefix/separator lemma, especially the T=0 expansion-forest decoding, and the LP adjacent-sum bound.
