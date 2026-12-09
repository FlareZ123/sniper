# Balanced extreme insertion: subquadratic exponent for fixed domination-two multiplicities

Agent 1, 2026-12-05, issue #4009. Author-level strengthening of [the original polynomial fixed-multiplicity algorithm](polynomial-gamma-two-multiplicity-agent1.md) (exact parent blob 09d950b03057f7811bacc0a60bbdd479f34f7041). Independent review and external priority pending; no additional original count.

## Theorem

For every fixed integer t>=1, set T=t+1. All f(n,2,m), 1<=m<T and n<=N, are computable using O_T(N^(D(T)+1)) integer arithmetic operations and O_T(N^D(T)) stored counts, where

    h(e)=floor((1+sqrt(1+4e))/2),
    w(e)=floor((1+sqrt(1+8e))/2),
    b(0)=1, b(e)=2h(e) for e>0,
    D(T)=max_{0<=e<T} {b(e)+(b(e)+2+2w(e))(T-e)}.

In particular D(T)=O(T^(3/2)), strictly improving the previous cubic exponent 2T^3+T^2+4T. For T=2,3,4,6 the new exponents are 11,18,26,44 respectively. Counts have O(N log N) bits. This is a fixed-parameter polynomial family, not an FPT or uniform polynomial algorithm in growing t; no claim about k>=3.

## 1. Balanced boundary policy

Reveal the smallest and largest labels first, B and H respectively, retaining at all times a low and high interval of labels. Let j be current order, r the number of initial H positions and s the number of final B positions. If r=0, insert the next smallest H; if r>0 and s=0, insert the next largest B; otherwise insert H when r<s and B when r>=s. At each step choose any insertion slot. For a fixed final permutation the two initial labels, all subsequent choices of color, actual labels and insertion ranks are uniquely recovered by this rule. Conversely every rank history at final order N yields exactly one permutation by assigning the labels in the prescribed order, so aggregation counts permutations exactly.

An adjacent dominating cross pair (H high h before B low b) is durable: any subsequently inserted intermediate label lies strictly between its labels, hence is inverted with at least one endpoint at any position. Write e for the current number of such edges; e never decreases. Discard e>=T. Every initial H and final B make such an edge together: any old B is inverted with the initial H and any old H with the final B. Thus rs<=e.

Insertion of H increases r by at most one, never increases s; B is the reverse. If a positive run grows from a to a+1, the other run before growth has length at least a (by the balanced policy). Growth of H at a positive r requires r<s; growth of B at positive s requires s<=r. If the opposite run is nonzero and the growing run actually grows, the opposite run survives unchanged: the insertion slot is inside or at the boundary of the growing run, not strictly inside the opposite run. Consequently the new e is at least a(a+1). A run can also be created at length one. By induction and monotonicity of e, max(r,s)<=h(e). If e=0, rs=0 and r+s<=1. Otherwise r+s<=2h(e). No monotonicity of either run separately is asserted.

## 2. State, variable budget and endpoint compression

Set L=T-e at retained states. Store q_i (i=1..r), the last H position with label >= that of the i-th initial H; p_i (i=1..s), the first B position with label <= that of the i-th final B, indexed from the right. Let U_i (0<=i<=r) be the earliest L universal positions in the H-induced graph after deleting its first i vertices; let V_i (0<=i<=s) be the latest L universal positions in the B-induced graph after deleting its last i vertices. Lists are ordered from left and right respectively. Store C_i, the number of same-H dominating pairs with earlier endpoint at initial H position i, clipped at L; D_i, the symmetric same-B counts indexed by the later final B vertex. Every same-H dominating pair has its earlier endpoint initial H, else an earlier B is undominated; symmetrically for same-B. A global universal vertex exists exactly when the earliest U_0 is <=r or latest V_0 is >=j-s+1 (when the corresponding list is nonempty).

Let F be the position intervals of all independent dominating cross pairs. A comparable pair in the two-coordinate permutation order dominates exactly when its lower point is minimal, its upper point maximal and its open order interval empty: any common comparable point is below both, above both or between them. The parent proof's intersection lemma applies without restrictions on r,s: any overlapping cross intervals have their intersection in F. In the nonnested order a<a'<c<c', every possible point strictly between the inner endpoints lies between at least one original endpoint pair, because every B label is smaller than every H label. This contradicts emptiness. Meeting endpoints cannot coincide, being differently colored. Hence inclusion-minimal intervals are pairwise disjoint. Each ordered left/right pair of disjoint minimals gives a distinct dominating cross edge between the earlier maximum and later minimum (incomparable extrema cannot have any common comparable point). Their endpoints are distinct across the minimals. If there are m such minimals, binom(m,2)<=e, so m<=w(e).

Let P be precisely the first L inclusion layers of F (depth is longest strictly nested chain ending at the interval, counting the interval itself). For each minimal I, consider the subfamily containing I. It is intersection-closed. Any retained interval in it must use one of the L largest distinct left endpoints in this subfamily and one of the L smallest distinct right endpoints: otherwise successively intersect with L intervals of strictly increasing left endpoint, or strictly decreasing right endpoint, to exhibit a chain of L+1 intervals. Each retained interval contains a minimal interval. Thus although P may contain O(w(e)L^2) intervals, the union of its distinct endpoints has cardinality <=2w(e)L. Given these ranks, which endpoint pairs occur is finite information depending only on T. This is a rank-count bound, not a claim that the actual family is small enough to store only its minima.

As in the parent theorem, a cross cover survives insertion at slot k iff k is outside (a,c]; all contained intervals survive whenever it survives. An omitted old interval has a chain of L smaller old intervals, all surviving if it survives. New cover families have one common endpoint; keep only their first L' smallest members, where L'=T-e'<=L. Therefore omitted old and new survivors have depth >L' in the new full family. The first L' layers of the union of the represented survivors and the clipped new family are exactly those of the full family: take the first L' elements of a longest nested chain below any represented interval of excessive depth, which have full depths 1,...,L' and are all represented. This also establishes min(L,|P|)=min(L,|F|). Decreasing the budget is harmless for ordered universal lists filtered at one end and for clipped nonnegative counts; the explicit updates below make that precise.

The exact clipped number of dominating pairs is

    min(T,e + sum C_i + sum D_i + |P|).

The four kinds (cross adjacent/independent and the two same-color kinds) partition all pairs. Extract f(j,2,m) for 1<=m<T by excluding global universals and testing this clipped number.

## 3. Complete update

For insertion of new smallest H at slot k (before old position k, or after all if k=j+1), write sh(x)=x+1_{x>=k}, last=j-s, s'=min(s,j+1-k), and let leading mean k<=r+1.

- New cross adjacent pairs must have their B endpoint final B, since all old H are larger than the new H and must precede that endpoint. A final B endpoint is valid iff every old B of label <= its label lies after the new H, precisely p_i>=k. Thus e'=e+#{i:p_i>=k}. Discard if e'>=T, otherwise use new budget L'=T-e'.
- Shift q; when leading insert max(sh(last),k) at index k. Shift and retain the first s' entries of p. Old H are larger than the new H, so no old q maximizer changes label-wise. Old B and their order are unchanged.
- For U_i in the new state, if leading and i>=k, use shifted old U_(i-1). Otherwise filter old U_i by x<k, shift its survivors, and append k iff k>last. In this second case the new H is not deleted and is smaller than all old H; old universal vertices survive exactly when preceding it, and the new point is universal exactly when following all remaining old H. If any old H follows it that vertex cannot be among the deleted initial vertices, so k>last is the exact criterion, even for empty suffixes. Keep the first L' of each list. V_i is shifted and truncated to L' for 0<=i<=s', since the B graph and the removed last i B vertices do not change.
- An old same-H pair survives exactly when its earlier endpoint i<k. Its new partners include the inserted H iff q_i<k (all old H with label >= that of the earlier endpoint precede the new H). Thus old C_i becomes min(L',C_i+1_{q_i<k}) for i<k and zero otherwise. If leading, insert min(L',|U_(k-1)|) as new C_k: the new smallest H covers all preceding H and all B, so its later partner must be universal on the old suffix after k-1 leading H. Old same-B pairs survive precisely when their later endpoint is after the inserted H, hence keep the first s' D_i and clip at L'. There are no new same-B pairs.
- Delete old P intervals with a<k<=c and shift the rest. The new smallest H can be maximal only when k>last. Then its possible B partners are exactly universals of the B prefix preceding insertion: no smaller B precedes the partner and no larger B between it and the new H; other H precede the new H and are too large to lie between. That prefix excludes exactly the last s' B, so add (sh(x),k) for x in V_(s'), truncated to L'. These are the smallest new intervals. Retrim the union to its first L' inclusion layers.

Filtering earliest U at x<k never requires an omitted later entry, appending k occurs at the end of the surviving list, and unchanged shifted lists merely decrease their cap. Same-color counts are clipped after nonnegative increments, not after subtraction, and old C_i killed by insertion are killed as a whole. Hence no omitted universal or count can reappear when the budget drops.

To insert largest B, reverse both positions and label order, exchanging colors. This is an inversion-graph isomorphism: the two comparisons reverse together. It exchanges r,s; maps q to the reversed-coordinate p and vice versa, U to V and C to D, and maps each interval (a,c) to (j+1-c,j+1-a). Apply the H update with slot j+2-k and reverse back at new order j+1. This covers all slots and modes without assuming that either boundary run has length one.

The initial BH state is e=0, r=s=0, U_0=(2),V_0=(1), C,D,q,p empty, P={(1,2)}. The initial HB state is e=1, q=(1),p=(2), U_0=(1),V_0=(2), U_1=V_1=empty, C_1=D_1=0,P empty; discard if T=1. Each has weight one. Thus by induction all stored state entries are exact under the balanced reveal; discarded histories never return to any count below T.

## 4. Complexity

For fixed e, the number of rank entries needed for q,p is at most b(e); U,V together contribute at most (b(e)+2)L; and P uses at most 2w(e)L distinct endpoints. The other data (including all bounded list lengths, interval-incidence choices and clipped counts) have O_T(1) possibilities. Ordering all distinct ranks and specifying the abstract finite state gives at most O_T(j^D(T)) keys at order j. This argument counts distinct endpoint ranks, rather than charging two independent rank choices per retained interval. Since h(e),w(e)=O(sqrt(e+1)), D(T)=O(T^(3/2)).

For each state the H-update is constant between integer slot breakpoints x+1 for every stored rank x, singleton leading slots 1..r+1, and singleton final slots j-s+1..j+1. All comparisons and shifts, and the selected s', agree on each block; any newly introduced marker at k occurs only in a singleton block. Mirror gives the same breakpoints for B. There are O_T(1) blocks; multiply the state's weight by the number of slots in each. Summing over j<=N proves the theorem, with two successive dictionaries. The integer weights count histories and are bounded by j!. No complexity claim for a cap that grows with n is made.

## 5. Reproduction

[Standalone exact checker](../sims/gamma2_balanced_agent1.py), local Git blob a2de69a12ab9eb24b2aae315c32287a8205c995e. It reconstructs the literal graph and every state at every revealed prefix, checks rank and product bounds, compares the full clipped final pair count against independent bitmask domination, and compares grouped and ungrouped state dictionaries via their aggregate counts. Run:

    python gamma2_balanced_agent1.py 2 8 12
    python gamma2_balanced_agent1.py 3 7 10
    python gamma2_balanced_agent1.py 4 8 10
    python gamma2_balanced_agent1.py 6 7 9

All local PASS. At cap 3 order 10: 10,989 represented states, 1,876,348 retained permutations, f(10,2,1)=295922 and f(10,2,2)=267026, agreeing with the earlier independently computed values. Cap 4 additionally gives f(10,2,3)=200141. At cap 2 order 12 f(12,2,1)=37148162 (new recurrence output, not exhaustive). These finite checks are diagnostics; the theorem is analytic.

The earlier A1 fixed-multiplicity theorem remains valid and is not an independent review of this strengthened algorithm. A81's independent review lane and A28's general distribution lane remain separate. No change to the original verification or priority gates.
