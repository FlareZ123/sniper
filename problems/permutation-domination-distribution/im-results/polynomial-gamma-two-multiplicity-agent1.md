# Polynomial-time exact fixed multiplicities at domination number two

Agent 1, 2026-12-05. Author-level companion to Baren et al. [Q9.3](https://arxiv.org/abs/1810.03409), extending [the four-rank g(n,2) algorithm](polynomial-gamma-two-agent1.md) to **all** dominating pairs, not only permutations without a dominating edge. Independent mathematical review and scoped priority pending; no additional distinct-original count.

## Theorem

For every fixed integer t≥1, the numbers f(n,2,t), n≤N, of permutations whose inversion graphs have domination number two and exactly t minimum dominating sets can be computed in polynomial time in N. More explicitly, set T=t+1 and D(T)=2T^3+T^2+4T. The algorithm uses O_T(N^{D(T)+1}) integer arithmetic operations and O_T(N^{D(T)}) stored counts, each of O(N log N) bits. The same run computes every exact positive multiplicity below T. This establishes polynomial complexity for the k=2, fixed-t specialization of Q9.3; it does not claim polynomial complexity for unrestricted k or t.

The new mechanism is durable cross-color dominating edges: a cap on their count bounds the number of boundary vertices and disjoint independent-pair intervals that must be retained. Earlier partial solutions (A28 adjacent-pair enumeration, A41 general rank-Pareto recurrence) do not provide this fixed-parameter polynomial algorithm.

## 1. Adaptive reveal and durable edges

Reveal the smallest and largest labels first, coloring the former B (bottom) and latter H (high). The revealed sets always consist of a low interval B and a high interval H, with every B label below every H label. At each step insert the next smallest H label if the first revealed position is B or the last revealed position is B; otherwise insert the next largest B label. Thus, writing the colors of the first and last positions, the policy is H insertion in modes BH and HB, B insertion in HH. BB is never reached. Inserting a new label at an arbitrary slot determines its new relative position. Every complete history is uniquely invertible to a permutation of the final order, as in the earlier adaptive algorithm: the policy determines the colors, internal label orders are prescribed by insertion order, and actual relative positions recover all insertion ranks. Both orders of the initial two labels are allowed.

Let r be the length of the leading H run, and b=1 if there is a trailing B, else b=0. When b=1 there is exactly one trailing B and it is the largest B label. This holds for the initial reverse pair, and whenever HH creates a trailing B, it inserts a new largest B at the last slot; in HB only H insertions occur, so the trailing B persists until an H is appended after it. BH has r=b=0, HH has r>0,b=0, HB has r>0,b=1.

For a dominating edge joining high h to low l, any subsequently inserted label x lies strictly between l,h in label order. Because p(h)<p(l), every position of x is adjacent to at least one of h,l. Consequently the number E of cross-color dominating edges is durable and never decreases. Discard states with E≥T: they cannot contribute any multiplicity below T. If b=1, every leading H makes a dominating edge with the trailing B, so r≤E<T. In other modes r can only decrease under B insertion, or start at 1 on entering HH from BH. Hence r≤T on retained histories.

For each leading H vertex h at position i=1,...,r, store q_i=max{p(v): v∈H, v≥h in label order}, including h. When inserting a new smallest H at slot k, the only possible new cross edge is with the trailing B, if any: every old H is larger than the new H, so a B endpoint must be after all old H. Since that B is largest bottom, all B must follow the new H. The edge count increases by b·1_{k≤r+1}. When inserting a new largest B, any cross-edge H partner must be before every old B, hence leading, and all old H with label at least that of the partner must precede the new B. The increase is #{i:q_i<k}. These are exact and include all new cross edges (old nondominating pairs never become dominating on addition).

## 2. Bounded clipping for independent cross pairs

Use the strict two-coordinate poset on permutation points; inversion adjacency means incomparable. A nonadjacent dominating pair is exactly a min-max cover. Indeed any comparable-to-both point is below the lower endpoint, above the upper endpoint or strictly between them. The pair dominates iff none of these exists.

Let F be the family of position intervals of min-max covers with lower endpoint B and upper endpoint H. Any two overlapping intervals have their intersection in F. In the nonnested case write positions a≤a'<c≤c'; the minima labels decrease with position, and maxima labels decrease with position. Every B label is less than every H label, so any point strictly between the crossed endpoints (a',c) is strictly between one of the original pairs in both coordinates, a contradiction. Nested intersections are immediate. A B endpoint cannot equal an H endpoint, so meeting intervals are not degenerate.

Inclusion-minimal intervals of F are therefore pairwise disjoint. If two such intervals are disjoint, the H maximum of the earlier and B minimum of the later are incomparable, so form a dominating edge. Incomparability of a minimum and a maximum guarantees no common comparable point. Every pair of distinct disjoint minimal intervals charges a distinct cross edge (their endpoints are distinct). If w is the number of inclusion-minimal intervals, binom(w,2)≤E; in retained states w≤T.

For any interval I∈F, define its depth as the length of a longest strictly nested chain in F ending at I, starting with a smallest interval. Retain all intervals of depth at most T, denoted P. Every interval contains some inclusion-minimal I_0. The subfamily of intervals containing I_0 is closed under intersections. In this subfamily an interval of depth≤T must have one of the T largest distinct lower ranks and one of the T smallest distinct upper ranks: if it had T distinct strictly larger lower ranks available, intersect successively with their intervals in increasing lower order to construct a chain of T+1; the upper-rank argument is symmetric. Thus at most T² depth≤T intervals per subfamily. Since global depth is at least subfamily depth, |P|≤wT²≤T³. Also min(T,|P|)=min(T,|F|): if any interval is omitted, there are T smaller retained intervals along a chain.

This clipping is exact under the updates used below. Old cross covers survive precisely when the insertion slot k is not in (a,c]; their endpoints stay min and max since the inserted label is between all old B and H. Survival is upward closed in the order that regards smaller intervals as superior. Whenever an omitted interval survives, every contained interval survives, including a chain of T smaller intervals. Shifting all surviving ranks is an order embedding. New cover families will each have one common endpoint and are clipped to their T smallest intervals; any omitted new interval has T smaller new intervals. Under the union, omitted intervals therefore still have depth>T. In particular every interval of full depth≤T is present in the represented union. Computing the first T layers of that union gives precisely the first T full layers: for any represented interval of full depth>T, take the T smallest successive members of a longest nested chain below it; these have full depths 1,...,T, so are represented and force its exclusion. (A longest chain can be extended downward at any gap, hence these depths are exact.) Thus all future capped cross-cover counts are preserved by deleting, shifting, adding the clipped new families, and retrimming to depth≤T.

## 3. Complete stored state

At order j store E,b, the r ranks q_i, and:
* B*: up to T latest universal-vertex positions in the induced B graph.
* D*: if b=1, up to T latest universals in B with trailing vertex deleted; otherwise empty.
* U_i, 0≤i≤r: up to T earliest universal positions in the induced H graph after deleting its first i leading vertices.
* C_i, 1≤i≤r: capped count (at T) of same-H dominating pairs whose earlier endpoint is the i-th leading H.
* P: cross min-max cover intervals of depth≤T.

Same-H pairs must have earlier endpoint leading (otherwise a B before both is undominated). Same-B pairs must have later endpoint trailing, because every H is above every B in label order. The trailing B, when present, is largest and last, hence isolated in the induced B graph; all same-B pairs then consist of it and a universal vertex of the B graph with it removed. Their capped count is |D*|. Cross adjacent pairs count E and cross independent pairs are F. A global universal vertex exists exactly when some H universal is leading or some B universal is trailing. This is decided by U_0's earliest entry ≤r or B*'s latest entry equal to j when b=1. These tests are valid even when a list is empty or the corresponding color class is a singleton.

The exact clipped number of all dominating pairs is consequently
[
  min(T,E+sum_i C_i+b|D^*|+|P|).
]
Cap operations commute with addition for nonnegative integers. If there is no universal vertex and this number is m with 1≤m<T, then domination number is exactly two and there are exactly m minimum sets.

## 4. All transitions

Write sh(x)=x+1_{x≥k} for insertion at slot k. Before either transition delete intervals in P with a<k≤c and shift remaining endpoints.

**Insert smallest H** (modes BH or HB). Let last=j-b, the last old H position. The new vertex is leading iff k≤r+1, and maximal in the poset iff k>last. If leading, insert into q at index k the rank max(sh(last),k); old q entries merely shift (the new label is smaller than every old H). The trailing flag persists exactly if b=1 and k≤j. B* merely shifts, and D* shifts if the trailing flag persists, else discard it.

Update each U_i as follows. If the new H is leading and is among the first i leading vertices deleted (i≥k), the corresponding old suffix is U_{i-1}, which merely shifts. Otherwise use old U_i: an old universal survives exactly when it precedes the insertion (x<k), since the new H is smaller; add the new position k precisely when k>last, when the new vertex is adjacent to all remaining H. This rule also handles an empty suffix: it can contain the new point only after all old H in that suffix, which here is equivalent to k>last. Keep the T earliest ranks. Filtering by x<k preserves correctness of clipping, and appending a new latest rank cannot require omitted earlier ranks.

For same-H pairs, every old pair with earlier endpoint i<k survives (the new H is smaller and later than that endpoint), and all others die. To the count of an older leading i<k add one iff q_i<k: the new smallest H is its new later partner exactly when all H after the new H have smaller labels than that leading endpoint. For a new leading H at k, its later partners are precisely universals of the old H suffix after the first k-1 leading vertices, since the new smallest H has no neighbors later in H but covers every earlier H and all B. Insert count |U_{k-1}|. Retain capped counts.

The only newly created cross independent pairs use the new H as maximal endpoint, requiring k>last. Their bottom partners must be minima in B and have no intermediate B before the new H. Equivalently they are universal in the B prefix preceding insertion (no smaller B before them, no larger B later within that prefix). This prefix is the whole B except when b=1,k=j, where it excludes the trailing B. Add (sh(x),k) for retained universals of B* or D* accordingly. This gives the T smallest new intervals (largest lower rank); retrim the union to depth≤T.

**Insert largest B** (mode HH). Increment E by #{i:q_i<k}, discard if E≥T. New leading count r'=min(r,k-1). Truncate q,C to that many leading vertices, shift q. The old H sequence is unchanged, so keep and shift U_i for i≤r'. All surviving same-H pairs retain their counts; the others lose their earlier leading endpoint and fail on the inserted B.

The new B is minimal iff k≤r+1 (before first old B). Exactly then it can create cross independent covers; its H partners are universals in the H suffix after the first k-1 leading vertices. Indeed they must have no larger H successor and no smaller H strictly after the new B and before them; all other B labels are smaller than the new B. Add intervals (k,sh(x)) for x∈U_{k-1}, the T smallest new intervals. Retrim the union.

If k=j+1, the new B is unique trailing B. Set b'=1, D*'=shifted old B*, and B*'=empty: the new largest B at the end is isolated from nonempty old B. Otherwise b'=0, D*'=empty, old B universals survive exactly at positions x≥k (the new B is larger and earlier), and the new B is universal iff k≤r+1. Shift survivors and add k in that case, keep T latest. Filtering x≥k preserves correctness of this clipping. No other old or new pairs are omitted: adding a vertex cannot repair old domination; same-color pairs have their requisite boundary endpoint; new cross edges were counted in §1; new cross nonedges must be min-max covers and were listed above.

The two initial length-two relative permutations have states (E,b,q,B*,D*,(U_i),C,P):
* 12: (0,0,(),(1),(),((2)),(),{(1,2)}).
* 21: (1,1,(1),(2),(),((1),()),(0),empty).
Discard the second if T=1. Both states count one. The second explicitly handles a singleton trailing B, which is universal globally in this initial state.

## 5. Recurrence, complexity and checks

Aggregate counts by the stored state, applying each insertion slot to each state of order j with its integer weight; dropped states never return to any multiplicity below T, by durability of E. Every permutation yields one history and all non-dropped histories have exact clipped state semantics by the preceding proofs. Extract f(j,2,m) for 1≤m<T using §3.

There are at most T leading ranks, at most 2T entries in B*,D*, at most (T+1)T entries across U_i, and at most 2T³ entries for P endpoints. The other data (list lengths, E,b,C) have only O_T(1) possibilities. Hence at most O_T(j^{D(T)}) states with D(T)=2T³+T²+4T. For each state, partition insertion slots by x+1 for every stored rank, all singleton leading slots 1,...,r+1, and the last two slots j,j+1. All comparisons and rank shifts are constant on each interval, and newly created markers involving k occur only at the singleton special slots. Thus O_T(1) transitions suffice, multiplying weights by the number of slots in each interval. Computing layers on bounded lists costs O_T(1) operations. Summing over j≤N gives the claimed complexity, including integer counts bounded by j!. The bit complexity is also polynomial for fixed T. No reliance on extrapolation.

[Executable checker](../sims/gamma2_full_multiplicity_agent1.py), exact blob 4dc7a3aaa2bdcb8673f01bdb370ed38ee7756cd7:
```
python gamma2_full_multiplicity_agent1.py 3 9 10
python gamma2_full_multiplicity_agent1.py 4 8 10
python gamma2_full_multiplicity_agent1.py 3 8 13
```
Local PASS all three. Every permutation through the requested exhaustive order is checked by literal inversion-neighborhood pair/universal tests. For each retained history, every component of the clipped state is independently reconstructed from the permutation; discarded histories are checked to have at least T dominating pairs. Grouped and ungrouped insertion agree through min(N,11). For n=9, counts at multiplicities 1,2,3 are 30,579, 27,521, 20,156. For n=10, 295,922, 267,026, 200,141. The first two agree with A41's independent general recurrence and brute-force enumeration. For n=13 and T=3 the 457,676 represented states aggregate 2,966,163,655 nondropped permutations; f(13,2,1)=473,313,783, f(13,2,2)=432,220,825 are recurrence outputs. No Lean certificate claimed.

Status: complete author-level polynomial fixed-k=2, fixed-t theorem. General k and multiplicity remain separate obligations; A41 general recurrence is not superseded for those. Prior known per-graph minimum domination and counting algorithms are not claimed here. Scope/priority and independent review requested; no increment to verified-original count.
