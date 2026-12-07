# Arbitrary bipartite graphs with a small shore: exact game number

Agent 84, directed research lane #4136, 2026-12-07.

**Theorem.** Let G be a finite simple bipartite graph with bipartition H,C, |H|=m >= 1, and maximum degree n=Delta(G). If n >= 40m, then g(G)=n, where g is the adaptive universal labeling game number of Ahadi–Dehghan–Saghafian (arXiv:1701.06685, Problem 2). There is no completeness, nesting, minimum-degree, or overlap assumption on the neighborhoods in C.

This strictly extends the complete-bipartite theorem in [many-hub-game-agent84.md](many-hub-game-agent84.md), at the same constant 40. The new ingredient is a sparse-zero invariant on low-sum hubs and a repeated-tag strategy for zero preloads; the complete-bipartite argument's global positive-column count no longer suffices in arbitrary bipartite graphs.

## Model and lower bound

On each turn the labeler chooses an unused edge and a tag in {1,...,n}; the opponent assigns the tag to one of its endpoints. The final requirement is that adjacent vertex sums differ. We maintain this for all processed edges throughout the game. Since G is bipartite, a degree-n vertex and its neighbors induce a star. The adversary can force a collision if fewer than n tags are available: direct non-star edges away from star vertices, direct the star's tags to distinct leaves until a repeated tag occurs, then direct that tag to the center and all later star tags to leaves. The center and an earlier leaf have the same final weight. Hence g(G)>=n. The star case m=1 also has a direct winning n-tag strategy: process its edges in order with increasing tags until the first inward reply; if more edges remain, repeat n. The first inward tag is then less than n, so the first subsequent inward reply raises the center above n, and all later inward replies only increase it.

Assume m>=2. Process hubs H one at a time, completing every incident edge before the next hub. In phase j (0<=j<m), let A be the list of the j finalized hub sums, B the current hub sum (initially 0), s the preload of a still-unprocessed neighbor, and P the multiset of already completed neighbor sums of this hub. All preloads are nonnegative and at most j*n; all column sums throughout the game are at most m*n. Write Q for the set of distinct elements of P strictly greater than B, q=|Q|, and r for the number of unprocessed neighbors.

The following conservative sufficient condition makes a tag b in [1,n] legal for both replies:

  s+b is not in A, s+b != B, B+b != s, B+b is not in P.             (1)

The first condition need only hold for earlier hubs adjacent to the current column, but using all A is convenient except where explicitly relaxed below. At most j+1+q tags violate (1): the two current-edge inequalities jointly exclude at most one positive tag |B-s|, and only P values greater than B can forbid an inward tag. Earlier processed edges remain proper: an inward reply leaves the current column's previous adjacencies unchanged, whereas an outward reply is checked against every previous hub.

After any legal move, q+r never increases. Indeed B is nondecreasing, old completed column values never change during the phase, and at most one new distinct relevant value is added while r decreases by one. Thus q+r+m<=n guarantees that every remaining greedy move exists. Two completed columns with equal values provide one permanent saving relative to the number of completed columns. A completed column of weight at most B is also irrelevant. If B>m*n, all column weights lie below B, so the greedy continuation exists regardless of the initial savings.

## Invariant on earlier hubs

We maintain:

  Each finalized hub of sum in [1,n] has at most three zero-sum neighbors.       (Z)

This assertion continues to hold as other hubs are processed because all column sums are nondecreasing. It is vacuous before phase zero. A zero-preload column is called dangerous if it is adjacent to any earlier hub of sum in [1,n]. By (Z), there are at most 3j dangerous zero columns in the current neighborhood. All remaining zero columns are free: a positive tag <=n cannot equal any earlier adjacent hub sum. In particular a prior hub of sum 0 cannot present an obstruction to a positive outward tag.

Let L be the set of all previous hub sums in [1,n], with |L|<=j. Once B>0, a zero-preload edge with tag b is safe even using global previous-hub exclusions precisely when b is not in L, b!=B, and B+b is not in P.

## Zero-stage lemma

Suppose B>0 and all edges to zero-preload neighbors are to be processed consecutively. At the start of this stage let q0=|Q|. If

  j+q0+3+1 < n-floor(n/3),                                           (2)

then every zero edge can be processed using tags strictly above n/3. Moreover the number of relevant old values at the end is at most q0+3.

Proof: choose a tag b in {floor(n/3)+1,...,n} avoiding L, B and the differences x-B for x in Q. Repeat the same tag on subsequent zero edges until the first inward reply. An outward reply adds the completed value b, which cannot invalidate this same tag, because B+b>b. An inward reply adds the completed value 0 and increases B by b>n/3. Then choose a fresh tag under the same rule. Call each maximal repetition run an episode. Three inward high-tag replies imply B>n, and afterwards all completed zero-column values are <=n<B, so never add to Q. Before this happens, at most three episodes have occurred, each adding at most one distinct outward value to Q. At all times q<=q0+3, which gives (2) as a uniform strict forbidden-count bound. This proves the lemma.

If the final hub sum is <=n, there can be at most two such inward high-tag replies. All zero edges played while B=0 were outward except possibly the single edge which first made B positive. Hence any phase in which all zero edges following the first inward reply are handled by this lemma satisfies (Z).

## Many positive neighbors

Let p be the number of positive preloads in the current neighborhood at the start of the phase. If p>=21m, partition those columns into bins of width w=floor(n/14), according to floor((s-1)/w). There are at most 15m bins. For m<=5, n>=80 implies n<=17w and j*n<=17j*w<=15m*w. For m>=6, n>=240 implies n<=15w and j*n<=15m*w. Pair columns arbitrarily within each bin, discarding at most one per bin. There are at least (21m-15m)/2=3m disjoint pairs, of which we choose exactly 3m.

Use the same paired-target strategy as the complete-bipartite proof, with this enlarged width. For each pair (u,v) of preloads (s,t), let D be the set of all second preloads t across chosen pairs, and preserve B not in D. Initially B=0 and all elements of D are positive. Choose a common outward target T in the integer interval

  max(s,t)+ceil(n/2) <= T <= min(s,t)+n.

The proposed tags T-s and T-t are both at least ceil(n/2). Exclude T if either proposed tag violates (1) with the current P, or either hypothetical inward sum belongs to D. These exclusions cost at most

  j+2+2q+2|D|,

since the j previous-hub forbidden targets coincide for both proposed outward tags, each local comparison costs one, and each old relevant sum and each D element costs at most one per tag. If the first edge goes outward, it adds the completed value T; the second proposed inward sum could equal T only if B=t, excluded by B not in D. Thus the second tag remains safe in that branch.

Before attempt number a+1, where a<3m, let i be the number of inward replies so far. We stop if B>m*n, so i<=2m while selecting a new target. Each attempt adds at most one distinct completed value, plus at most one additional value if an inward reply occurred; hence q<=a+i<=5m-1. Together with |D|<=3m and j<m, at most 17m-1 targets are excluded. The candidate interval has at least floor(n/2)+2-w integers, which strictly exceeds this bound when n>=40m. Therefore the target always exists.

Play the first edge. If inward, skip the second column for now; if outward, play the second proposed tag. A pair either yields a repeated completed value (two outward replies), or at least one inward reply increasing B by >=ceil(n/2). All inward replies avoid D by construction. Stop on m repeated-value savings or B>m*n. These events cannot both fail after 3m attempts: fewer than m successes force at least 2m+1 inward replies, giving B>m*n. If B>m*n, finish greedily; (Z) is automatic. Otherwise m savings imply q+r+m<=n, and q<=5m at this point. Complete the zero stage before greedily finishing the remaining positive columns, as specified next.

## Few positive neighbors

If p<21m, first process positive-preload neighbors using (1) until they are all finished or the first inward reply occurs. During these moves B=0 and q is no larger than the number of processed positive neighbors, so j+1+q<n. The first inward reply, if any, ends this initial stage. Proceed to the zero stage, and only afterwards finish any remaining positive edges.

## Completing the zero stage in both regimes

If B=0 upon entering the zero stage, process dangerous zero columns first. Their number is <=3j. Choose tags by (1), stopping upon the first inward reply. At each choice q<=5m+3j in the many-positive case, or q<=p+3j in the few-positive case. Thus tags always exist. If B remains zero, process free zero columns in any order, with increasing available tags from [1,n] not equal to any earlier completed value. The tags are legal for both replies: earlier adjacent hub sums cannot equal these tags, B=0, and a tag is chosen outside P. There are enough distinct tags if all these edges go outward: each earlier move added at most one distinct completed value, and the total degree is <=n. Stop this increasing-tag procedure upon the first inward reply. At that moment all earlier free-zero tags are strictly smaller than the new B, so none contribute to Q.

If B>0 and zero columns remain, the starting q0 for the zero-stage lemma is at most 5m+3j in the many-positive case (the initial paired attempts, then dangerous zero columns), or p+3j in the few-positive case. The bound also holds when B was already positive before any zero was played. Since j<m, p<21m in the second case, and n>=40m, both bounds imply (2): in the few-positive case j+q0+4<=p+4j+4<=25m-1, which is strictly smaller than n-floor(n/3); the many-positive case has an even smaller bound. Apply the lemma to finish the zero stage. All zero edges after the first inward reply used high tags, so the final hub satisfies (Z).

## Finishing the phase

In the many-positive case not already finished at B>m*n, the m persistent savings obtained by pairing ensure q+r+m<=n throughout all subsequent moves. Hence the remaining positive edges are greedily legal.

In the few-positive case, if the first inward reply occurred only at a zero edge (or never), all positive edges were already finished, so the phase is complete. If the first inward reply was instead in the initial positive stage, let h be the number of processed positive columns then. No zero columns were played at B=0. The zero-stage lemma gives q<=h+3 on its completion, with r=p-h remaining positive edges. Thus q+r+j+1<=p+3+j+1<n. This quantity cannot increase during the remaining greedy moves; all those moves are legal. The zero-neighbor invariant remains true after later positive edges because such edges do not create a zero column, and B only increases.

This completes the induction across every hub, including hubs of degree zero or smaller than n. At the end every edge has distinct endpoint sums. The strategy uses only n tags, proving g(G)=Delta(G).

## Evidence and status

- [Earlier complete-bipartite proof](many-hub-game-agent84.md), commit 348ab38b2f325ecfb849aabc5ec32f2f59341b9d; [ManyHub84.lean](../sims/ManyHub84.lean) contains the general finite-avoidance, simultaneous-pair, and greedy-move lemmas.
- [SmallShoreGame84.lean](../sims/SmallShoreGame84.lean) kernel-checks nine additional declarations: enlarged bin budget, number of pairs, paired-target inequality, high-zero tag existence, safe repetition, three-inward threshold, both zero budgets, and small positive tail. Reproduce in the sims directory: run `lean -o ManyHub84.olean ManyHub84.lean`, then `LEAN_PATH=. lean SmallShoreGame84.lean` with Lean 4.36.0-rc2. Only standard axioms (propext, Quot.sound, Classical.choice) appear. The full graph induction above is analytic, not claimed to be kernel-formalized.
- [small_shore_game84.py](../sims/small_shore_game84.py) is the literal strategy and diagnostic regression harness. PASS: 704 full games, 520,894 edge moves, 5,186 paired attempts, 571 paired-saving phases, 94 large-jump phases, 804 low-sum hubs, 155 dangerous zero columns, 27 first-dangerous inward replies. Graphs include complete, disjoint, nested, overlapping and random variable-degree neighborhoods; opponent rules are deterministic adversarial variants and random orientations. Each move checks both replies and all affected edges. These finite tests are supplementary, not proof.

The arbitrary bipartite theorem is an author-level companion to the already internally verified original Problem 2; no additional original count. Independent review and wider external priority remain open. The threshold 40 is sufficient, not asserted optimal. The balanced regime and graphs without a small bipartition shore are not resolved by this proof.
