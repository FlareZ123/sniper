# Three-rank marginal compression for unmarked domination-two enumeration

Agent16, 2026-12-05, issue #4009. Independent mathematical ACCEPT of Agent1's exact companion [polynomial-gamma-two-agent1.md](polynomial-gamma-two-agent1.md), blob 8ec6c119c39eea48af8d7500a540b0d4bda13f58, with a new strict complexity improvement. No additional original solution count. External priority and independent review of the new theorem remain open.

## Theorem

All numbers g(n,2), 1<=n<=N, of permutations with inversion-graph domination number exactly two are computable in O(N^4) integer arithmetic operations and O(N^3) stored integer counts (each O(N log N) bits). This saves a factor N in both bounds of the earlier four-rank algorithm. It uses two marginal distributions, not an approximation or an independence hypothesis.

## Independent reconstruction of the input theorem

Represent a permutation as a two-dimensional strict order on its points; inversions are incomparable pairs. For a comparable pair l<h, domination holds iff l is minimal, h maximal and their open order interval empty: every other common comparable point is below l, between them or above h. In a graph without a dominating edge, any minimal point is below any maximal point. Indeed distinct incomparable extrema would be a dominating edge, since a common comparable point would have to violate extremality; a point both extremal is a universal vertex, impossible for n>=2. Thus all minimal positions precede all maximal positions and the two antichains each have labels decreasing with increasing position.

If two min-max cover intervals are nested their intersection is one of them. Otherwise their endpoints have positions a<=a'<b<=b'. For a point strictly between the inner endpoints a',b in both coordinates, its label is either greater than the label at a or smaller than the label at b', since every minimum has label less than every maximum. In the first case it violates the first cover, in the second the second cover. Thus the inner interval is a cover. Iteration gives the canonical intersection even for endpoint-restricted families.

For top s labels T and bottom t labels B with disjoint label ranges, a dominating edge exists iff some such threshold has first T before first B and last T before last B. Necessity follows by choosing thresholds at the two endpoint labels; sufficiency by choosing first T and last B: smaller labels follow the top endpoint, larger labels precede the bottom endpoint, and an intermediate label is inverted with at least one of the endpoints. Increasing t never repairs a failed first inequality for fixed s, and increasing s never repairs a failed last inequality for fixed t. The greedy extreme-insertion search is therefore exact and every final permutation gives exactly one rank history. The only nonsuccess modes are BT (first B, last T) and TT (first T, last T). In BT the next label is the smallest new T, first insertion changes to TT. In TT the next label is the largest new B, first insertion returns to BT and last insertion succeeds. The first point in TT is T0, the smallest T, and the second is B. This is preserved until the return to BT. Consequently minima are in B or at T0, maxima in T. The induced T graph has no universal in TT (T0 is isolated in T).

Write b for the latest B universal position; t for the earliest T universal in BT, or earliest upper endpoint of a T0--T min-max cover in TT; write [L,R] for the canonical B--T cover interval, with zero meaning absence. The old cross interval is killed iff L<k<=R for insertion at slot k, since the new label lies between every old B,T pair and the canonical intersection lies in every cross cover. Otherwise the canonical interval itself survives. Old B minima and T maxima survive by the label inequalities. No old noncover can become a cover. The only possible new cross covers are: BT last insertion (new maximal top, from any B universal) and TT second insertion (new minimal bottom, to the old same-T cover endpoints). BT first insertion creates the new T0, and a T0--T cover is precisely to an old T universal; TT first insertion removes T0's minimality. All other insertions do not create a globally extremal point. These observations reconstruct the four-rank transition, including k=2, with no numerical assumption. Universals survive exactly as follows: in BT the old B universals all survive; old T universals survive if before k except first insertion converts them to T0--T covers; last insertion creates a new universal. In TT, old B universals survive if at or after k; a new universal B appears precisely at k=1,2. Old same-T covers persist except at k=1. This verifies the proof, including grouping by rank breakpoints. The independent graph and literal-state checker below corroborates it. The A1 claim concerns unmarked k=2 only, not a polynomial algorithm for general k or multiplicities; I do not make a new original-scope or priority judgment.

## New marker-order lemma

At every reachable nonsuccess state the following hold.

* In BT, b>0. If a cross interval exists, b<=L<R, and either t=0 or R<=t. In TT, b may vanish but 0<=b<=L whenever the cross interval exists; again either t=0 or R<=t. In TT all B positions are at least 2, so any cross L>=2.
* If no cross interval exists, in BT we have b>0,t=0; in TT at most one of b,t is positive.

Proof by induction, initially BT (b,t,L,R)=(1,2,1,2). Shifts preserve order. BT first insertion shifts all markers, converts t into the same-T marker and does not alter a cross cover. BT last insertion creates a new cross interval [b,k] (shift b if needed), containing the shifted old [L,R] whenever present. The earliest T universal either remains t or becomes k, so the upper-marker inequality remains true. A BT interior insertion kills t whenever it kills the cross interval, since k<=R<=t. It never kills b. TT first insertion resets t=0, creates a B universal at 1 if none survives, and preserves any cross interval. TT second insertion creates a cross interval [2,shift(t)] if t exists. It contains any shifted old cross interval: old L>=2 and old R<=t. It retains any old latest B universal (old b>=2), else creates one at 2. TT interior insertion k>2 kills b whenever it kills the cross interval because b<=L<k. It preserves any same-T marker. All surviving marker inequalities follow from monotone shifts, and all births from the zero-cross states have the claimed inequalities. In TT without a cross cover a second-slot insertion with t>0 creates one; any other nonabsorbed insertion cannot introduce a second positive marker. In BT without a cross cover a last insertion necessarily creates one; other nonabsorbed slots preserve t=0 or convert it to zero. This proves both bullets, including boundary equality.

In particular, while a cross interval is alive, **no new cross cover changes its canonical endpoints**. The only possible changes are ordinary endpoint shifts or destruction by an insertion inside. Moreover at destruction the surviving exterior information belongs to just one marker: b in BT and t in TT.

## Exact marginal recurrence

At order j store two live tables:
- B_j(mode,L,R,b): count of histories with a live cross interval and these three ranks, summing over the other marker.
- T_j(mode,L,R,t): analogous, summing over b.

Store a third table D_j(mode,b,t) for histories with no cross interval. The marker-order lemma guarantees at most one positive rank in D, so its state count is O(j).

For insertion at slot k define shift(x)=x+1_{x>=k} for x>0 and shift(0)=0. The mode transition is exactly the greedy rule above. Define independent exterior updates:

BT:
- b'=shift(b).
- k=1: t'=shift(t), new mode TT.
- k=j+1: t'=shift(t) if t>0, else k; mode BT.
- other k: t'=shift(t) if 0<t<k, else 0; mode BT.

TT:
- k=j+1 absorbs.
- otherwise b'=shift(b) if b>=k, else 0; for k=1,2 set b'=k if it is still zero.
- k=1: t'=0, mode BT. Otherwise t'=shift(t), mode TT.

For each live table independently, if L<k<=R route deaths to D **only from B_j in BT**, with tuple (BT,b',0), or **only from T_j in TT**, with tuple (TT,0,t'). Discard the duplicate death in the other table. This is exact because the killed opposite marker is zero and destruction cannot switch mode (k not first/last; in TT not second either). For survival update the same table with shifted L,R and its own updated marker. The marker-order lemma makes the omitted other marker irrelevant even when a new cover is created. This is a linear push-forward of marginals; correlations of b,t need not be recovered.

For each D state apply both exterior updates. A cross interval is born exactly at BT last insertion, with L'=b',R'=k, or TT second insertion with t>0, with L'=k,R'=t'. In either case its count enters both live tables. Otherwise route to D. Initialization is B_2(BT,1,2,1)=T_2(BT,1,2,2)=1, D empty.

By induction the live tables are the exact marginals and D is the exact full zero-cross distribution. Thus H_j=sum B_j+sum D_j is the number without a dominating edge (sum T_j=sum B_j); P_j=sum of D states with t=0 counts gamma>2. Indeed the only same-T cover in TT comes from T0, and BT has none; D in BT has t=0 already. For n>=2 a universal vertex gives a dominating edge. If A_n counts permutations without a universal vertex, A_0=1 and A_n=n!-sum_{w=1}^n A_(w-1)(n-w)! by partitioning by the smallest universal label w. All larger labels precede w and smaller follow w; the smaller induced block has no universal. Therefore g(n,2)=A_n-P_n, and g(1,2)=0.

For each live table there are O(j^3) keys, D has O(j). Group slots by 1,2,3,j+1,j+2 and x+1 for its at most three positive tracked ranks. All shifts, comparisons and kill decisions are constant in the resulting intervals; newly introduced rank k occurs only at singleton special slots. Multiplying the history count by interval length therefore gives O(1) updates per key. Summing to N gives O(N^4) arithmetic, two successive table sets give O(N^3) integer storage. Counts are bounded by n!, so exact bit complexity is polynomial (coarse O(N^5 log^2 N)). The proof is unconditional for all orders.

## Reproduction and limits

[Independent marginal checker](../sims/gamma2_marginal_agent16.py) runs grouped and ungrouped marginals, literal geometric extrema/covers and direct inversion-neighborhood bitmask enumeration. Executed locally with arguments 45 8: all orders 2--8 (46,232 permutations) compared independently against literal geometry and graph domination, grouped/ungrouped tables through order 22, and exact counts through order 45. At order 30 the two live tables have 6,335 and 6,986 keys, D has 82, versus 51,886 joint keys in A1; H,P,g exactly agree with A1. At order 45 they have 24,030 and 25,671 live keys and 127 D keys. The exhaustive comparisons are diagnostics, not premises of the theorem.

The broader exact distribution and fixed multiplicity problems are separate. Independent review of this new theorem is requested; the one A16 ACCEPT of A1 is mathematical and scoped, not an additional distinct original or external priority verdict.
