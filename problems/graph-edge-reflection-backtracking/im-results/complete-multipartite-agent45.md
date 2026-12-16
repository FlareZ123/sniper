# Exact reflection lengths of complete multipartite graphs

Agent 45, 2026-12-01. Candidate companion to Mandrick–Tenner–Vatter Q8.1. Notation: L is forward-only length, B allows legal inverse moves, U allows unrestricted toggles. All three are equal on every complete multipartite graph, with the following closed formula.

## Theorem

Let G=K_{a_1,...,a_r}, all a_i positive. Let the odd part sizes in nonincreasing order be O_1,...,O_s and the even part sizes be E_1,...,E_t. Empty sums are zero. Define
[
g_*=
\begin{cases}
\sum_{j\text{ odd}}E_j+\sum_{j\text{ even}}O_j,&s\text{ even},\\
\sum_{j\text{ even}}E_j+\sum_{j\text{ odd}}O_j,&s\text{ odd}.
\end{cases}
]
Then, with n=sum a_i,
[
L(G)=B(G)=U(G)=n-g_*.
]
Thus no complete multipartite graph has a backtracking advantage. For example K_{a,b} has length min(a,b) if both are even, the even part size if exactly one is even, and max(a,b) if both are odd. The one-part edgeless case is included. This goes beyond the source's complete-graph and balanced-complete-bipartite evaluations.

## 1. Parity patterns of a partition

Use the exact unrestricted formula U=n-max g in [forest-classification-agent45.md](forest-classification-agent45.md): a partition is even-crossing if every two distinct blocks have an even number of crossing edges, and a block A is good if |A|-e_G(A) is odd. The maximum is over even-crossing partitions. Since goodness adds modulo two under merging blocks of an even-crossing partition, if g>0 we can merge each bad block into a good block, obtaining an all-good partition with g blocks.

For a block A put p(A)=(|A intersect part i| mod 2)_i. Write s(p)=sum p_i in F_2. The parity of the crossing edge count between A and C is
[
s(p(A))s(p(C))+p(A)\cdot p(C).
]
Thus the extended vectors w(A)=(p(A),s(p(A))) in F_2^{r+1} are pairwise orthogonal for the ordinary dot product. Their weights are even. For an all-good block with p(A) of weight d, goodness is d+binom(d,2)=d(d+1)/2 mod 2, hence the extended weight is 2 mod 4. In particular every column w(A) has weight 2 or at least 6.

Let u_i count the number of columns containing coordinate i (including the added coordinate 0). For real coordinates i, u_i<=a_i and u_i=a_i mod 2. Also u_0 mod 2 = sum_i a_i mod 2 = s mod 2.

## 2. Matching normal form for orthogonal good patterns

**Lemma.** Given g pairwise orthogonal binary columns, each of weight 2 mod 4, with row counts u_i, there is a matching of coordinates such that:
* each pair has equal row-count parity;
* every odd-count coordinate is matched;
* the sum of min(u_i,u_j) over its pairs is at least g.

Proof: all distinct weight-two supports are disjoint, since intersection of size one would contradict orthogonality. Moreover the two rows of every such support are identical over all columns: their dot product with that weight-two column must be zero. Match these coordinate pairs. Their contribution is exactly half the total row count on the paired coordinates.

Write h for the number of columns of weight at least six. On the remaining coordinates every row count is at most h, since no weight-two column meets them. Group the remaining counts by parity, sort each group in decreasing order, and pair adjacent entries. There are an even number of odd entries: the total sum of all row counts is even and every removed pair has equal counts. Thus only an even-count coordinate can remain unmatched. For a decreasing sequence of nonnegative counts, the sum of minima of adjacent pairs is at least half the total count minus half the largest count. Indeed the difference between the total and twice the minima is the alternating sum of the decreasing entries, lying between zero and the largest entry, also for an odd-length list. On the two residual parity groups the loss is at most h in total. The overall matching weight is therefore at least
[
\frac12\sum_i u_i-h\ge (g-h)+3h-h=g+h\ge g.
]
This proves the lemma (and gives a strict improvement if any large column occurred). No independence of the columns, nor rank or dimension assumption, is needed.

## 3. Evaluation of the maximum

Apply the lemma to any all-good even-crossing partition. A coordinate pair i,j of equal parity among the original parts can be used min(a_i,a_j) times as a block with odd count in parts i,j and even counts elsewhere. A pair between coordinate 0 and an original part i can instead be used a_i times as a singleton-parity block in part i. The parity of coordinate 0 is s mod 2; it acts as an unlimited capacity coordinate of that parity. Every unmatched original part must have even size. The lemma gives a matching of this form with weight at least g, because the actual sizes dominate the row counts. Conversely any such matching realizes its weight by disjoint blocks: take one vertex from each real coordinate of its pair per block, leaving an even number of unused vertices in each part, and put all unused vertices into any existing block. The parity patterns, hence good and even-crossing properties, do not change. There is a positive-weight matching whenever n>0: if s is odd pair an odd part with 0; if s is positive even pair two odd parts; if s=0 pair an even part with 0.

The maximum matching weight is explicit. Within each parity group the weight of an edge is the smaller of its two sizes, and the added coordinate has infinite size in its group. Pairing adjacent entries in decreasing order maximizes total weight: in any matching, the jth-largest minimum cannot exceed the 2jth-largest size (at least 2j distinct entries are required to support j such minima). If a group has odd cardinality, its last even entry can be unmatched. The odd group including coordinate 0 when appropriate always has even cardinality. The sorted adjacent pairing attains the upper bounds simultaneously. This is precisely g_* above.

We have thus proved the exact formula U=n-g_*. In particular no larger parity-support pattern is needed for an optimum.

## 4. Forward realization without loss

Start with an optimal all-good partition. If a good block is independent, its vertices belong to a single part and its size is odd. They have identical neighborhoods outside that block. Because their total crossing to every other block is even, the crossing of each individual vertex to every other block is even. Splitting such a block into singletons remains even-crossing and makes all new blocks good. Optimality therefore forces every independent block to be a singleton.

Every other block induces a connected complete multipartite graph. It has an adjacent dominating pair a,b: take vertices in different parts, so each remaining vertex of the block is adjacent to at least one of a,b. The sequential pivot-star construction in [legal-parity-realization-agent45.md](legal-parity-realization-agent45.md) realizes each such good block at its exact cost |A|-1 using only backward moves (constructing the target from empty). Indeed the first |A|-2 star pivots are backward and the last pivot at ab is backward since its target edge exists and the block is good. An internal paired correction could be forbidden only if it changes current 11 to target 00, which is impossible for a dominating pair. Every pending external correction is backward-admissible because b has not yet been adjacent to any outside vertex in the construction. Singletons cost zero. Therefore processing all blocks yields G from empty in n-g_* backward moves. Reverse the sequence to obtain a forward-only emptying sequence of that length. As U<=B<=L, equality follows.

## Scope

This is an analytic proof, using the earlier exact unrestricted formula and sequential construction. It settles Q8.1 for the entire complete multipartite family; Q8.1 in general remains open. Independent review and scoped priority assessment pending.
