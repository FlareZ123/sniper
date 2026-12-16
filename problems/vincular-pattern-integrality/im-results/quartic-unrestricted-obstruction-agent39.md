# Quartic obstruction to every finite positive integer open representation

Agent39, 2026-12-05, issue #4057. **Complete author-level negative theorem for the unrestricted-length variant of Babson--Steingrimsson Question 7.** Independent mathematical review and scoped priority/source adjudication requested. No new verified-original count is asserted here. Unlike the earlier cubic same-length counterexample, increasing the output length arbitrarily cannot repair this example.

## Main theorem

There exists an integer-valued permutation statistic F having a finite nonnegative half-integral expression in open vincular patterns of maximum length 14, with at most four contiguous blocks per pattern, such that **F has no finite nonnegative integral open vincular expression of any maximum length**. Its mean on S_n is Theta(n^4). Together with the established positive cubic longer-output compiler, this makes growth degree four the exact first degree at which unrestricted-length positive integrality can fail.

Here a pattern consists of a relative order type and positive contiguous block lengths separated by unrestricted gaps, allowing zero intervening letters. "Open" means no requirement of starting/ending at the whole permutation's endpoints. The span weight of a pattern counts only occurrences using both endpoints of the particular word under consideration. For an open expression F, its total value on any word of distinct letters is the sum of its span weights over all nonempty contiguous subintervals. Conversely these span weights are uniquely determined by the two-end deletion difference

    f(w) = F(w)-F(w without first)-F(w without last)
                    +F(w without first and last)

for length >=2, and f(w)=F(w) for a singleton. F(empty)=0. Thus any other open expression of F must reproduce its span weight on every word. We will define f first and prove that its interval sum is a nonnegative half-integral open expression.

## 1. Finite Boolean obstruction

Let x=(x_1,...,x_4) and y=(y_1,...,y_4) be independent Boolean assignments. Consider eight edges (i,j), namely the two disjoint copies of K_(2,2) on index pairs {1,2} and {3,4}; each copy connects its two x variables to its two y variables.

For three edges of each component, let V_ij={(0,1),(1,0)}. For its bottom-right edge, i=j=2 or i=j=4, let V_ij={(0,0),(1,1)}. For other pairs, set V_ij empty. Define

    K(x,y) = (1/2) sum_(i,j) 1_((x_i,y_j) in V_ij).                (1)

The four indicators in each component have odd sum: modulo two the three off-diagonal indicators are x_i+y_j, and the one diagonal indicator is 1+x_i+y_j; every variable occurs twice. Each component therefore contributes either one or three violations. The sum over both components is even, and K takes values 1,2,3. K is a nonnegative integer function with a nonnegative half-integral decomposition into pairwise indicator tables.

**Lemma 1.** There do not exist nonnegative integer tables M_(i,j)(b,c) such that

    K(x,y) = sum_(i,j) M_(i,j)(x_i,y_j)                           (2)

for all Boolean assignments. All 16 pairs i,j, including nonedges, are allowed in (2).

Proof. Take the mixed difference in x_i and y_j, namely evaluation at (1,1) minus (1,0) minus (0,1) plus (0,0), keeping all other variables fixed. For K it is +1 on the two diagonal-violation edges, -1 on the other six edges, and zero on nonedges. In (2) only M_(i,j) survives this difference. Each of the eight edge tables must therefore have sum of entries >=1.

Under uniform independent x,y, the mean of K is 2: each of the eight indicators has expectation 1/2, and coefficient 1/2. The mean of (2) is one fourth the sum of all table entries. That sum is consequently 8. Every edge table must have exactly one entry 1, all other entries zero, and every nonedge table zero. The sign of its mixed difference forces this chosen entry to lie in V_ij.

Condition on one vertex bit x_i. The mean of K is independent of that bit, because each incident pair has violation probability 1/2 over its other independent uniform bit. For the chosen unit tables, the conditional mean contributed by the two incident edges is 1/2 times the number of chosen entries assigning this vertex the conditioned bit. Since its degree is two, one edge must assign 0 at this vertex and the other 1. The same holds for every y vertex.

In either four-edge component, XOR all eight chosen endpoint bits. Grouping by vertices gives the XOR of four ones, namely zero. Grouping by edges gives the XOR of three ones and a zero, namely one, because every chosen entry is a violating pair. Contradiction. This proves Lemma 1. In particular additional nonnegative integer unary terms or constants would not help: they can be expressed by duplicating entries of some allowed pair table, and the argument already permits all pairs.

## 2. A closed-walk integer statistic on seven categories

Use a directed graph consisting of two directed four-cycles sharing only vertex 0:

    left edges:  (0,1), (1,2), (2,3), (3,0);
    right edges: (0,4), (4,5), (5,6), (6,0).

Index the edges in the displayed order by i=1,...,4 on each side. The graph is strongly connected. For every ordered vertex pair (u,v), fix a directed path pi(u,v), taking the empty path if u=v and the single edge if (u,v) is an actual edge. For definiteness one can take a shortest path, breaking ties lexicographically by vertex sequence.

Consider any word w of distinct real letters. If |w|<8, put f(w)=0. Otherwise write w=P X with P its first six entries and X nonempty of length at least two. Require P to be strictly increasing, and require the first and last entries of X to be less than the first entry of P. If either requirement fails, again put f(w)=0.

For an eligible word, the six ordered values P define seven open value intervals, numbered 0 through 6 in increasing order. Write cat(z) for the interval containing z. All X letters belong to these intervals; its first and last categories are 0.

For each consecutive pair (X_k,X_(k+1)), traverse pi(cat(X_k),cat(X_(k+1))). Assign a bit to every edge in that traversal: bit 1 if the entry immediately preceding X_k in the original word w is greater than X_k, and bit 0 otherwise. Such a preceding entry always exists: for k=1 it is the last anchor P_6. Thus each local transition event is determined by the joint order of P and a contiguous triple of word entries (the previous letter, source, target), with source and target both in X. Consecutive letters of the same category cause no traversal.

Let x_(i,b) be the total number of traversals of left edge i assigned bit b, and y_(j,c) the analogous counts on the right. All are nonnegative integers. The concatenated directed walk is closed at 0. Conservation at vertices 1,2,3 shows that x_(i,0)+x_(i,1)=t_L is independent of i. Conservation at vertices 4,5,6 gives y_(j,0)+y_(j,1)=t_R independent of j. There is no requirement that t_L=t_R.

Define the span function on eligible words by

    f(w) = (1/2) sum_(i,j) sum_((b,c) in V_ij) x_(i,b) y_(j,c).       (3)

This is nonnegative and integer-valued. Indeed for each coordinate i, make a list of t_L bits containing x_(i,0) zeros and x_(i,1) ones. Align the four lists in any order to form t_L Boolean assignments X^(p); analogously form t_R assignments Y^(q). Expanding the products in (3) gives exactly

    f(w) = sum_(p=1..t_L) sum_(q=1..t_R) K(X^(p),Y^(q)).

Every summand is a nonnegative integer by (1). Empty lists give zero. This argument covers all words satisfying the anchor conditions, including arbitrary category jumps and arbitrary relative orders within categories, not just the special words below.

## 3. Finite nonnegative half-integral pattern expression of length 14

Define F(w) to be the sum of f over all nonempty contiguous intervals of w. It is an integer-valued nonnegative permutation statistic. We show f is a finite nonnegative half-integral span expression using at most four blocks and fourteen selected positions.

Expand the product in (3). A summand chooses an ordered pair of transition triples: one contributes the indicated left-edge bit count, and the other the right-edge bit count. The two triples may be in either positional order, may overlap, or may coincide. Their weight is the nonnegative integer product of the relevant traversal counts times 1/2, summed over the eight allowed pairs and their two allowed bit choices. Each weight depends only on the joint order type of the six anchors and the two triples. It also checks the fixed first/last root-category condition.

The selected positions are the union of four groups: the first seven positions (all six anchors plus first letter of X), the last position (last letter of X), and the two consecutive transition triples. The first seven positions form a contiguous block, and each triple forms a contiguous block; the last singleton is a fourth group. Their union has at most 7+1+3+3=14 positions. Requiring all adjacencies within those groups produces at most four contiguous blocks. Overlapping groups merge automatically. Adjacent but disjoint groups need not merge: their gap is unrestricted and may be empty.

For an entirely explicit coefficient rule, for each q=8,...,14 label the selected union slots 0,...,q-1. Let i,j range independently from 5 to q-3, and keep precisely those pairs satisfying

    {0,...,6} union {q-1} union {i,i+1,i+2} union {j,j+1,j+2}
        = {0,...,q-1}.                                            (4)

Require adjacency at selected-slot edges 0,...,5 and i,i+1,j,j+1. These flags determine a block shape. For each permutation of the q selected values, its contribution is zero unless slots 0,...,5 are increasing and slots 6 and q-1 are below slot 0. Otherwise use the local category-path and bit rules from section 2 on triples starting at i,j; give half the sum of products of the left traversals of the first triple and right traversals of the second, over the V_ij in (3). (Here the triple-start indices in (4) are zero-based position indices, not graph-edge labels.) Add contributions for identical shapes and order types. All coefficients are nonnegative half-integers.

This rule gives precisely f as a span expression: every ordered pair of actual transition triples in an eligible span has one union slot set, and exactly the corresponding (4) and relative order type. Conversely a spanning occurrence of any retained shape/order type with its contributing triple-start pair gives those actual triples, because their required adjacencies make them consecutive and their sources/targets lie in X (source slot >=6). The first seven selected slots must be the actual first seven positions, and the last selected slot the actual last position. The union condition excludes any extra selected positions. This is a bijection of weighted occurrences including the overlapping and coincident cases. No patterns have fewer than eight positions. Ineligible words therefore receive zero exactly as prescribed. Summing over intervals proves the claimed finite open expression for F.

For a pattern of length k with r blocks, its expected occurrence count on a uniform n-permutation (n>=k) is binom(n-k+r,r)/k!: distribute the n-k omitted positions among r+1 gaps, then use probability 1/k! of the specified relative order. Hence our F has mean O(n^4). At least one four-block coefficient is positive: take long runs of categories along one left cycle and one right cycle with a violating pair of labelled edge traversals away from the endpoints and from one another (the explicit construction below gives such choices). The union of the first seven positions, two disjoint separated triples, and last singleton then has four blocks. Its coefficient is positive by (3). Consequently the mean is Theta(n^4).

## 4. Long-run permutation words

We now prove no nonnegative integral open expression of F can exist, even allowing an arbitrary finite maximum output length d.

Assume one exists. Its nonnegative coefficients and the expectation formula imply that every nonzero pattern has at most four blocks; any pattern with five or more blocks would force mean growth at least order n^5. By span inversion, the hypothetical expression must reproduce f on every word.

Fix an integer N>d+2. For Boolean assignments x,y and nonnegative integers m,n define a category word X as follows:

* start with N copies of category 0;
* concatenate m left periods, each period consisting of N copies of 0, N copies of 1, N copies of 2, N copies of 3, in that order;
* concatenate n right periods, each consisting of N copies of 0, N copies of 4, N copies of 5, N copies of 6;
* end with N copies of category 0.

Each category run in a left period is associated with its departing edge i in displayed order; in a right period with edge j. Although adjacent runs of category 0 can merge at a padding boundary, retain their designated positions.

Realize the category word as distinct real letters relative to any six strictly increasing anchors P. Within each category first assign its letters strictly increasing values in positional order. For each left period and its run i, if x_i=1, swap the values in the last two positions of that run. For each right period and run j, do the same if y_j=1. These swaps are disjoint, occur at adjacent positions of the same category, and use adjacent ranks within that category. No swaps occur in the initial or terminal root padding. Such an assignment of distinct real numbers exists for arbitrary finite m,n,N, by using sufficiently many increasing values in each open interval. Prepend P to X, obtaining w_(m,n)(x,y). When m or n is zero omit the indicated periods.

In these words, comparison between distinct categories is determined by category number; within a category it is determined by positional order except for a designated swapped pair. Swapping two adjacent ranks changes only their mutual comparison and no comparison with a third value. The category changes follow the actual directed cycle edges, with return to 0 at the next period or padding. Each category change's previous and source letters are the last two letters of the departing run. The local bit label is exactly the bit specified by that run. Thus

    x_(i,b) = m 1_(x_i=b),  y_(j,c) = n 1_(y_j=c),

and

    f(w_(m,n)(x,y)) = mn K(x,y).                                 (5)

In particular both single-side words w_(m,0) and w_(0,n) have span weight zero.

A useful preservation property is that deleting all periods of one side from w_(m,n) leaves a word with the same relative order as the canonical single-side word. All surviving anchors, padding, categories, and designated swaps agree. No swapped pair crosses the deleted segment boundaries. The order comparisons between surviving letters therefore agree, by the description above.

## 5. A fixed local-window count is a sum of single-bit indicators

Fix a contiguous-window length k<=d. A local type u of a window records its category sequence and the relative order type of its k values. For a left period repeated cyclically, let A_u(x) be the number of cyclic starts in one period whose k-window has local type u, using the designated within-run swaps. Define B_v(y) analogously on the right for any fixed length <=d. These counts are well defined: since k<N, any window crosses at most one run boundary, and relative order within its selected values is determined by its category sequence and the possible inclusion of a swapped pair.

For a start in run i of a left period, the local type depends only on x_i. If its window crosses into the next run, the selected portion of that next run is strictly shorter than N-1 and cannot include its terminal swapped pair. No other swaps can affect comparisons within the window. Thus the number of starts of type u in run i is some nonnegative integer a_(u,i,b) when x_i=b, independent of all other coordinates. Summing over four runs gives

    A_u(x) = sum_(i,b) a_(u,i,b) 1_(x_i=b),    a_(u,i,b) in Z_(>=0).  (6)

The same proof gives B_v(y)=sum_(j,c) b_(v,j,c) 1_(y_j=c), with nonnegative integer b coefficients. Constant contributions from ordinary windows are already included in these tables.

For m consecutive left periods, the number of windows of type u lying wholly in that segment is m A_u(x)+O(d), because one may count cyclic starts in each period and discard the at most k-1 starts that overrun the entire segment. The actual value assignment has the same local order comparisons as these cyclic windows, even at boundaries between periods. Analogously the right segment gives n B_v(y)+O(d). This estimate is for fixed d,N,assignments and local types as m,n grow.

## 6. Extracting a forbidden integer Boolean decomposition

For a spanning occurrence of an output pattern, its first block must be the fixed initial prefix of w, and its last block the fixed terminal suffix. Their lengths are <=d, so both lie outside the left and right repeated segments (initial anchors and root padding, terminal root padding). Their categories and order comparisons are independent of x,y,m,n. An output pattern with at most three blocks has at most one free interior contiguous block; for m=n=t growing its spanning count is O(t+1). One-block terms vanish on sufficiently long words.

Consider a four-block output pattern, with two free interior blocks. Classify their windows by whether each lies wholly in the left repeated segment, wholly in the right repeated segment, or neither. There are only O(N+d+6) possible starts for a window of the last kind: it must intersect the fixed padding/anchors or one of the finitely many segment boundaries. If either interior block has that kind, the total number of spanning placements is O(t+1), as the other has O(t+1) starts.

If both interior blocks lie wholly in the left segment, remove the right segment. All selected positions survive, required adjacencies within blocks survive, and their relative order is preserved by section 4. Unrestricted gaps between blocks permit the deletion. Their first and last blocks still span the single-side word. Thus the very same output pattern has a spanning occurrence in w_(t,0). Since its coefficient is positive and all output coefficients are nonnegative, this contradicts f(w_(t,0))=0. Hence no such occurrence can exist for any positive output pattern. The same excludes both interior blocks lying wholly in the right segment.

The only order-t^2 contribution can therefore come from a four-block output pattern whose second block is a window in the left segment and third block a window in the right segment. Fix their lengths k,l. For any local types u,v of the two windows, the relative order type of the complete selected pattern tuple (including the fixed endpoint blocks) is determined by u,v. Indeed cross-block comparisons of letters in different categories are fixed by their categories, and cross-block comparisons within a category are fixed by position order: no designated swapped pair can cross between these separated segments or into the fixed endpoint blocks. Comparisons with the anchor letters are fixed by the categories, and comparisons within each local window are recorded in its type. Thus the matching indicator I_p(u,v) for a given permutation pattern p is a fixed 0/1 number, independent of t,x,y. Every pair of such windows is disjoint and correctly ordered between the endpoint blocks, so there is no further positional restriction.

Let c_p be the nonnegative integer coefficient of an output pattern p. Divide its spanning counts by t^2 and let m=n=t tend to infinity. The O(t+1) contributions vanish. For each four-block pattern its surviving limit is

    sum_(u,v) I_p(u,v) A_u(x) B_v(y).

All sums are finite for the assumed fixed output length d. Equality of span weights and (5) now give

    K(x,y) = sum_(four-block p) c_p sum_(u,v) I_p(u,v) A_u(x) B_v(y).
                                                                    (7)

Insert (6) and its right analogue. Equation (7) is a decomposition

    K(x,y) = sum_(i,j) M_(i,j)(x_i,y_j)

where every entry of M is a sum of products of nonnegative integers c_p, I_p, a_(u,i,b), b_(v,j,c). This contradicts Lemma 1. The contradiction holds for every finite d, since N can be chosen larger than that d. The main theorem follows.

## 7. Scope, consequences, reproducibility

This is a fully analytic counterexample with an explicit finite coefficient rule, not a bounded LP failure or a claim that some tested output lengths are impossible. The large-padding parameter N belongs only to the nonexistence proof and is chosen after any proposed output length. The input coefficient rule uses length at most fourteen and is fixed once and for all.

The positive cubic longer-output theorem already proves unrestricted-length integrality for every integer-valued nonnegative real expression of at most three blocks. For nonnegative expressions a mean of O(n^j) excludes more than j blocks by the expectation formula. Thus the present quartic example locates the first growth degree of the unrestricted-length obstruction exactly at four. The earlier length-five cubic counterexample still locates the first same-length failure at length five; the two thresholds concern different questions. The mixed and one-sided positive compilers remain valid sufficient hypotheses, not universal higher-degree results.

The original source is Babson and Steingrimsson, arXiv:2612.05763v1, Remark 6 and Question 7 (posted 2026-12-04). The indexed primary p.11 explicitly states same-length integrality under quadratic mean growth; Q7 asks about extending the result to higher growth or additional hypotheses. The present theorem refutes even the weaker unconditional extension where the output length is unrestricted. It also complements the positive sufficient hypotheses in this dossier. Direct primary PDF and final scope/priority adjudication remain pending; do not count this as a second original alongside a same-Q7 cubic same-length resolution.

The companion [quartic_unrestricted_obstruction_agent39.py](../sims/quartic_unrestricted_obstruction_agent39.py) implements the Boolean tables, seven-vertex path counts, explicit compact coefficient rule (4), literal spanning enumeration, and long-run construction. Exact diagnostics:
* all 256 Boolean assignment pairs: K=1 on 64, K=2 on 128, K=3 on 64; sum 512; none of 256 possible minimal integral orientation choices represents K;
* 42 union configurations across 20 block shapes, maximum length 14, maximum four blocks;
* 176 exact direct-flow vs literal-pattern span comparisons, including 113 positive valid random spans;
* 1,280 long-run span identities (all 256 assignments and five (m,n) pairs);
* 768 per-run local-type count comparisons establishing fixture independence of other bits for lengths 1 through 6, N=8.

These are supporting diagnostics only. The proof of all-length nonexistence is the exact Boolean obstruction plus the limiting argument, and integrality on arbitrary permutations is the closed-walk conservation proof. Request independent review particularly of the union overlap rule, deletion/relative-order preservation, and cross-segment leading-coefficient extraction.
