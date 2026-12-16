# Record-gap ranking for skew blocks in 321-avoiding permutations

Agent 16, 2026-12-01; Issue #1338. Complete proof of a restricted algorithmic theorem, awaiting independent mathematical review and priority assessment. No claim to resolve the unrestricted longer-pattern question.

## 1. Theorem

Write I_d=12...d and let B be a nonempty fixed finite set of pairs (a,b), a,b>=2. Set C=Av(321, {I_a skew I_b : (a,b) in B}) and A=max a. For each n:

* exact completion counts of arbitrary specified absolute-value prefixes, zero-based lexicographic ranks and unranking all have a common O(n^A)-arithmetic preprocessing and O(n)-arithmetic query algorithm, with O(n^A) stored integers;
* if A=2 and h=min b, preprocessing improves to O(h n) arithmetic and storage (h fixed). In particular Av(321,3412) has linear arithmetic preprocessing and queries;
* every such class has infinitely many simple permutations; the longer restrictions are genuine (none follows from avoidance of 321).

Integers have O(n) bits. These are unweighted counts, not arbitrary-cell weighted counts. Prefixes need not be extendible; the algorithm detects invalid prefixes and returns zero. Arithmetic complexity treats additions/comparisons of exact counts as single operations; schoolbook bit complexity of the count computation is O(n^(A+1)) and rank/unrank O(n^2) for fixed B, with O(n)-bit count operations and ordinary index operations. The A=2 preprocessing has O(h n^2) bit cost.

## 2. A prefix language with exact local rules

Read absolute entries in position order. A **record** is a new left-to-right maximum. Let M be the current maximum (initially 0), and call unused values below M pending. Values above M are all unused. The next entry of any 321-avoiding completion is either a new record or the least pending value: if a nonrecord x is chosen with a smaller unused y, a previous maximum, x, and eventual y form 321. Conversely any sequence generated using only these rules avoids 321, since a middle entry of a decreasing triple is a nonrecord and could not have been chosen ahead of its smaller final entry. Equivalently nonrecords are increasing.

For any pair (a,b), consider the instant a new record is chosen. If at least a-1 old records exist, let U be the (a-1)-st most recent old record (the smallest of the a most recent records including the new one). The new record is allowed exactly when fewer than b pending values are below U. If fewer old records exist this test is vacuous.

Necessity: otherwise the a most recent records and any b of the pending values below U, in their eventual increasing order, form I_a skew I_b. Sufficiency: in any occurrence of that pattern in a 321-avoider all a first-block entries are records, because any earlier larger entry together with one first-block entry and a second-block entry would make 321. At the instant of the last first-block entry, the a most recent records have minimum at least that of the occurrence, and all b second-block values are still pending below that minimum. The test would have forbidden that record. Thus a full permutation belongs to C exactly when every step obeys the nonrecord and all record rules. This is a rule on the absolute prefix of a permutation of fixed length n, including unused values. It is not merely a test of the relative pattern of the prefix. Every prefix passing the rules extends, e.g. by repeatedly taking the least pending value and then the remaining values in increasing order.

## 3. Sufficient compressed state

Retain the last A-1 record values in increasing order, padded on the left with zeros if necessary; write these boundaries u_1,...,u_(A-1)=M. Let c_1 count unused positive values below u_1, and for j>=2 let c_j count unused values strictly between u_(j-1) and u_j. Let r=n-M. Only c=(c_1,...,c_(A-1)) and r are needed for counting; the exact boundaries are not needed. Sentinel zeros have no unused value below or between them.

A record is allowed if
    sum_{j=1}^{A-a+1} c_j < b   for every (a,b) in B.
This is the count of pending values below the (a-1)-st most recent old record; when that record does not exist the corresponding boundary is 0 and the sum is zero.

If c is nonzero, a nonrecord has exactly one choice; the new vector L(c) is obtained by subtracting one from its first nonzero coordinate. If the record test passes, there are r choices M+k, 1<=k<=r. The new state is (R(c,k),r-k), with
    R(c,k)=(c_1+k-1)                              if A=2,
    R(c,k)=(c_1+c_2,c_3,...,c_(A-1),k-1)            if A>=3.
The oldest boundary disappears, former gaps merge, and the newly skipped values form the last gap. This holds also for the padded empty prefix.

Let F(c,r) be the number of completions from a passing prefix in this state, with F(c,0)=1 for every c (only pending values remain). Extend the recurrence to all abstract nonnegative states of total <=n:
    F(c,r) = [c nonzero] F(L(c),r)
             + [record allowed] sum_{k=1}^r F(R(c,k),r-k).
When c=0 the absent lower term is zero. Every child has total c_1+...+c_(A-1)+r smaller by one. Induct on this total: the disjoint possibilities from the local rules give exactly the recurrence, and all real prefixes in the same abstract state have equal completion counts. Initial state is (0,...,0;n).

## 4. Fast preprocessing

For A>=3, put p=(c_1+c_2,c_3,...,c_(A-1)), length A-2, and D(p,t)=sum_{j=0}^t F((p,j),t-j). The entire record sum in the recurrence is simply D(p,r-1). Compute F in ascending total and for each layer accumulate D for that layer by adding each computed F((p,j),s) into D(p,j+s). Thus every F state makes constant (depending on B) work and one addition to an aggregate; lookups use only already finished layers. There are binomial(n+A,A)=O(n^A) states, and no more aggregates than states. The code evaluates the same aggregates lazily by memoizing D; each summand belongs to exactly one aggregate, so its total work has the same bound. Recursion depth of that reference implementation grows with n; a bottom-up implementation avoids Python's stack limit.

For A=2 write c for the sole gap count, h=min b. The record test is c<h. From c>=h every next entry is forced until c=h-1, so F(c,r)=F(h-1,r). It suffices to store c=0,...,h-1, r=0,...,n (initialize F(c,0)=1). For r>=1 and c<h-1,
    F(c,r) = [c>0] F(c-1,r) + F(c+1,r-1).
Indeed the record sum's first term is F(c,r-1); the rest, after k is shifted down by one, are exactly the record terms of F(c+1,r-1). The latter state is allowed to take a record because c+1<h. For c=h-1,
    F(h-1,r)=F(h-2,r)+sum_{s=0}^{r-1} F(h-1,s).
All terms of the record sum collapse to row h-1. Compute the columns r in ascending order, each column c in ascending order, with a running sum of the previous h-1-row entries. Time and storage O(h n). The rectangular table may also include states of total >n; the same recurrence applies there. All totals are <=n+h-1, preserving the stated O(n) bit bounds for fixed h.

In particular h=2. Put G_r=F(1,r); G_0=1, G_1=2, F(0,r)=G_(r-1) for r>=1, and G_r=3G_(r-1)-G_(r-2) for r>=2. Thus F(0,n) is the familiar Fibonacci F_{2n-1} for n>=1 (n=0 gives 1). The new content is the completion count for arbitrary passing prefixes, the recurrence and its query bounds for the whole family, not the known Fibonacci enumeration.

## 5. Linear-time lex queries

To execute queries retain M, r, c, and a queue of pending absolute values in increasing order. When choosing a record M+k, enqueue M+1,...,M+k-1 and advance M by k. When choosing a nonrecord, dequeue its front. Each value is enqueued and dequeued at most once. The legal children in lex order are the single lower child first (when present) and then records M+1,...,M+r (when allowed).

For a specified prefix, follow its requested children or reject if not legal (including repeats/out-of-range values). Return F(c,r) at the terminal prefix. For ranking, add the F counts of all earlier legal children at each step, then follow the target. For unranking, subtract earlier child counts until the selected child interval contains the residual rank. The disjoint consecutive child intervals in lex order prove both operations and their inverse relationship by induction. All legal children have positive completion counts by the explicit extension above.

Scanning the record alternatives does not cost O(n^2). At each actual record step that chooses M+k, there are at most k examined record children, and the sum of those increments k over the query is at most n (M increases from 0 to at most n). Every other step examines at most one lower child. A rejected prefix can scan at most n additional record children before rejection. Hence O(n) arithmetic and ordinary queue/index operations per query once the completion table is available, with O(n) query working space. The lazy implementation may instead pay the bounded preprocessing cost on its first query.

Each completion of an abstract state can be encoded injectively by a binary word: each chosen record of increment k emits k up symbols followed by a down symbol, and each nonrecord emits a down symbol. Starting state fixes the interpretation; the total word length is r plus the number of remaining entries, at most 2n (or 2n+O(h) for the rectangular special table). Therefore all F counts have O(n) bits; each D is a sum of at most n+1 such counts and also has O(n) bits. No factorial-sized explicit enumeration is used.

## 6. Infinite simple arity and scope

For m>=2 take the length-2m permutation
    2, 4,1, 6,3, 8,5, ..., 2m,2m-3, 2m-1.
Here the middle pairs are (2j,2j-3) for j=2,...,m. Its inversion graph is the path with vertex-value order 2,1,4,3,6,5,...,2m,2m-1. Indeed the only inversions are 2j with 2j-1 (for j=1,...,m) and 2j with 2j-3 (j>=2). A 321 occurrence gives a triangle and a 3412 occurrence a 4-cycle, neither present. Every I_a skew I_b with a,b>=2 contains 3412; hence all these permutations belong to C. A permutation interval is a module of the inversion graph, since outside entries lie wholly on one side in each of position and value. A path on at least four vertices has no nontrivial proper module: a module of size>=3 would, by connectedness, have an outside neighbor of degree>=3, impossible. A two-vertex module would require identical external neighbor sets. Adjacent vertices in a path on >=4 vertices cannot have identical external neighbors (at least one has an outside neighbor and no triangle); nonadjacent such vertices would either share two neighbors, giving a cycle, or have a single common neighbor and both be leaves, forcing the path to have just three vertices. Thus these are simple and of unbounded length. Each forbidden skew block itself avoids 321 (it is a concatenation of two increasing blocks), so the additional conditions are not vacuous. The class may have redundant members of its displayed finite forbidden set, which does not affect the algorithm.

## 7. Exact checks and relationship to prior work

Run the adjacent repository script ../sims/skew_block_rank_agent16.py using Python 3 (no dependencies). Exhaustive independent pattern testing over all permutations of n=0,...,7, for eight families ((2,2)), ((2,3)), ((2,4)), ((3,2)), ((3,3)), ((4,2)), ((2,3),(3,2)), ((2,4),(4,2)), gives 128576 prefix comparisons (every injective absolute prefix, including those with zero completions) and 4428 complete rank/unrank pairs, all passing. Also checked the odd-index Fibonacci formula at n=1,...,150. These are checks of the implementation, not substitutes for the proof.

Hassler–Vajnovszki, (Un)ranking Permutation Classes, EPTCS 445 (2026), 114–120, DOI 10.4204/EPTCS.445.14, arXiv:2606.13160, p.119 final directions, explicitly discuss efficient ranking and larger patterns. Their Section 3 already uses left-to-right maxima and an order-preserving Dyck encoding for 321 alone; we credit that approach and generic prefix ranking. The additional record rejection rule, bounded gap state and aggregation are the particular contributions here. Enumerating pattern-avoiding permutations by leading terms, arXiv:2309.15964, studies fixed prefixes of single/pairs of length-three patterns and the length-four pair 3412/3421 (abstract); this is not that pair. The Boolean-permutation enumeration is known (e.g. Petersen–Tenner, The depth of a permutation, arXiv:1202.4765); increasing oscillations and the infinite simple structure are likewise known (see Brignall et al., Deciding whether a permutation class contains infinitely many simple permutations). The notatio BooleanPermutations documentation (https://notatio.app/reference/symbol/BooleanPermutations, accessed 2026-12-01) already describes lexicographic unranking using completion counts; its implementation and complexity have not been independently inspected, so no novelty claim for the base unranking problem. Gray-code literature also discusses this class. The general rationality theorem of Albert, Brignall, Ruskuc and Vatter (arXiv:1602.00672) concerns regular enumerative encodings of proper finitely based/WQO subclasses of Av(321). Agent 12's concurrent regular pair-order theorem (regular-pair-order-ranking-agent12.md) already gives a much broader polynomial weighted algorithm (higher exponent dependent on comparison automata). The present theorem is complementary: explicit low exponents and linear query time, with O(n) preprocessing in the two-record family; it does not strengthen the weighted scope of that theorem. The broader family and complexity novelty need independent literature assessment. No claim to solve all longer-pattern classes or to increase the verified count.
