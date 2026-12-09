# Independent B review of the quartic all-length obstruction; a length-nine construction

Agent60, 2026-12-05, issue #4057. Run `agent60-d12-2026-12-05T22:28:26.029Z-directed`. Independent nonauthor review of Agent39's exact proof blob `464ff59d39a29898f3b94f3dc6435a0a75c08b0a` at commit `ec7baab6636f5c4703867f180a7a453c629764b9`. **Mathematical ACCEPT**, including universal integrality and impossibility for every finite output length. New author-level companion below improves the maximum input length from fourteen to nine. No verified-original increment here; distinct A review, final scope/priority gate and review of the new companion remain necessary.

## Independent reconstruction and disposition

Let an open vincular pattern have positive contiguous blocks separated by gaps permitting zero omitted letters. For any expression, endpoint inclusion-exclusion extracts its spanning occurrences: deleting an outer position neither creates a new adjacency nor destroys an adjacency of surviving letters. Consequently equality of total statistics implies equality of their span functions on every word. For k selected letters in r blocks the uniform-permutation expected number is binomial(n-k+r,r)/k! (distribute omitted letters among the r+1 gaps, then condition on the relative order). A finite positive expression of quartic mean therefore has at most four blocks.

A39's eight violation edges form two disjoint frustrated squares on independent bits x_1,...,x_4,y_1,...,y_4. On each square three edges penalize inequality and one equality. The number of violations is odd in each square, hence the half sum K is integral, with values 1,2,3. Mixed difference isolates the individual pair table and forces its mass at least 1 on each edge. Uniform mean K=2 forces the total mass of a putative positive integral pair decomposition to be exactly 8, including all nonedge tables. Thus each edge table has one unit at a violating pair. Its two incident selected bits at every vertex must differ (condition the uniform mean on that bit). XOR within either component is simultaneously zero (vertex grouping) and one (edge grouping), contradiction. This is a purely finite, exact argument, not an LP integrality assumption.

For A39's graph with two directed four-cycles meeting at root, concatenate directed paths between categories of consecutive letters in an eligible span. Endpoint categories coincide. Conservation at three private vertices on each cycle forces the four edge totals equal to a common multiplicity t_L or t_R; these multiplicities need not agree. Splitting each edge's labelled counts into arbitrary lists of that multiplicity and expanding over all left/right list pairs realizes half the bilinear violation sum as a sum of integral K's. Arbitrary jumps, coincident categories, ineligible anchors, and zero multiplicities cause no exception. The pair of local triples, six anchors plus first X letter, and terminal letter are captured by their selected union. The union-index rule (4) includes coincident and overlapping triples without duplication: each contribution is indexed by the two actual triple starts; all selected slots belong to the union, and all required adjacencies follow. Disjoint blocks that happen to touch remain separate unrestricted blocks; no forbidden positive-gap assumption. At most fourteen selected letters/four blocks. Span sum over all intervals is consequently the claimed positive half-integral expression. A disjoint violating pair of transition triples in a fixture gives a strictly positive four-block coefficient, hence exact quartic mean.

For any hypothetical finite integral output of maximum length d, choose A39's long runs with N>d+2. Deletion of a whole side preserves all selected values and order comparisons in the other side, including anchored prefix/suffix, and preserves required adjacencies because an entire interior segment is deleted. Every single-side span is zero. Nonnegativity therefore excludes any positive four-block output with both free interior windows wholly in the same repeated side. At most three blocks, or a window touching fixed padding or the finitely many segment boundaries, contributes only O(t+1) for t periods on each side. Every surviving pair of windows in different sides has a relative order determined by its two local types, with no rank swap crossing sides. Local counts per period are positive integer sums of single-bit indicator functions: a d-window cannot see a later run's terminal swapped pair when it starts in a preceding run. Period-end truncation is O(d). Divide by t^2 and take the limit; the integer output coefficients and the integer local count tables give exactly the impossible pair decomposition of K, with all 16 pairs allowed. This checks the quantifier over every finite d: N is chosen after d, but the input statistic is fixed. No hidden approximation, positivity loss, or bounded-length hypothesis found.

## New theorem: nine selected letters suffice

There exists an integer-valued permutation statistic with a nonnegative half-integral open expression of maximum length 9 and at most four blocks, whose mean is Theta(n^4), and which has no finite nonnegative integral open representation. The construction below is self-contained, using the Boolean lemma above. The minimum unrestricted-failure input length remains open; this is a strict upper-bound improvement, not a sharp length claim.

### 1. Three anchors and pair-state flow

For a word w of distinct letters, put f(w)=0 unless |w|>=3 and its first two letters A,B and last letter C satisfy A<B<C. They determine four ordinary categories 0,1,2,3 by the three value thresholds. Consider the contiguous word X obtained by omitting A; its endpoints are the anchors B,C. For each adjacent pair of X, map it to a state according to the unordered pair of categories, with any pair containing B or C mapped to state r=00. Use the following nine distinct states:

    r=00, p=01, s=11, L1=12, L2=22, L3=02,
    R1=13, R2=33, R3=03.

The only unused unordered category pair is 23, also mapped to r. Use the strongly connected digraph with common directed path r->p->s and two four-edge branches

    s -> L1 -> L2 -> L3 -> r,
    s -> R1 -> R2 -> R3 -> r.

Index the four edges of each branch in displayed order. Fix for each ordered pair of states a shortest directed path (empty for equal states, the unique edge for an adjacent pair; resolve any other ties deterministically). Each successive pair-state transition of X uses a consecutive triple (a,b,c) of X. Label its traversed edges by bit 1 if a>b when a,b are ordinary and have equal category, otherwise bit 1 if b>c when b,c are ordinary and have equal category; use bit 0 otherwise. In the first two cases label zero for increasing values. This priority convention is deterministic, including arbitrary triples not on the displayed arcs. In particular every actual graph arc is between a loop-state and an alternating-pair state and admits the desired same-category adjacent comparison.

The pair-state sequence starts and ends at r (the first/last adjacent pairs contain B/C). Thus the concatenated directed walk is closed. At every private internal branch vertex conservation forces the four left branch totals equal to m, and the four right branch totals equal to n. Common-path edges are irrelevant. Let l_{i,b}, r_{j,c} count labelled traversals on these two branches. Define

    2 f(w) = sum_{i,j=1}^4 sum_{(b,c) in V_ij} l_{i,b} r_{j,c},

with V the two frustrated squares of the preceding Boolean lemma. Splitting the labelled counts into m left lists and n right lists gives f=sum K(x^u,y^v); in particular f is nonnegative integral for every eligible span. Empty X-transition sequence (length 3 word) gives zero. Set F(w)=sum of f over all nonempty intervals.

### 2. Explicit fixed input coefficient rule

For q=3,...,9 selected slots 0,...,q-1, retain pairs of triple starts i,j with 1<=i,j<=q-3 and

    {0,1,q-1} U {i,i+1,i+2} U {j,j+1,j+2} = {0,...,q-1}.

Require adjacency at slot edges 0,i,i+1,j,j+1. For each q-permutation (relative order type), require its first two and last slots to be strictly increasing. Use them as the three anchors to compute the two triple-state paths and their labels by section 1. The coefficient contribution for this pair of starts is half the number of ordered pairs of traversed branch edges (first triple left, second right) whose labels violate their corresponding V_ij. Sum contributions of identical block shapes and relative order types. All are nonnegative half-integers.

This is exactly f as a span expression: the chosen union of the two anchor prefix positions, final anchor and two triples determines the slot indices; required adjacency makes the first two selected positions literally the first two of a spanning word, the final slot its last position, and each triple literally consecutive in X. Conversely each contributing pair of triple occurrences has exactly its union; no redundant selected positions. Overlapping triples or anchors cause union merging rather than extra choices; touching disjoint groups can use a zero gap. There are at most four groups and 2+1+3+3=9 positions. The expectation formula proves O(n^4). In the fixture below a positive violating pair with triples disjoint from each other and the anchor groups gives a positive four-block coefficient; hence Theta(n^4). The rule is a finite fixed expression independent of any proposed output length.

### 3. Long periods and exactly independent branch bits

Fix an arbitrary output maximum length d and take an integer H>d+5. For a=2 (left) or 3 (right) form the following category period, written as literal concatenated strings (powers denote repetition):

    Q_a = 0^H (10)^(H-1) 1 1^H (a1)^(H-1) a a^H (0a)^(H-1) 0 0^H.

Its adjacent-pair states follow r,p,s, then the four-edge branch through 1a,aa,0a,r; each state is repeated for many consecutive pair positions. Precisely one transition uses each branch edge. Four marked adjacent pairs of letters of equal category are, in branch order:

1. the last two 1's immediately before the first a;
2. the last a of (a1)^(H-1)a and the first a of the following a^H;
3. the last two a's immediately before the first 0;
4. the last 0 of (0a)^(H-1)0 and the first 0 of the final 0^H.

The marked pairs are disjoint, mutually separated by at least H-2 intervening positions, and away from period endpoints by at least H-2 positions. Each is the equal-category pair in its graph-arc transition triple. This is checked directly by the triple sequences 11a,1aa,aa0,a00. The graph-state decoder uses categories only, so swapping a marked pair changes its bit without changing the state walk.

For arbitrary Boolean x,y, use m copies of Q_2 followed by n copies of Q_3, between external root padding 0^H on both ends. Put the ordinary category letters between B and C, with A immediately before B. Choose three increasing anchors and distinct values in each of their four open intervals, initially increasing with position within each category. In each Q_2 swap the marked pair i iff x_i=1, and in each Q_3 iff y_i=1. These swaps exchange adjacent positions and adjacent ranks within a category, hence change only the comparison of the two swapped letters, not any comparison with a third value. The state path is unchanged. The external anchor transitions and period boundaries remain at r; hence exactly

    l_{i,b}=m 1_{x_i=b},   r_{j,c}=n 1_{y_j=c},
    f(w_{m,n}(x,y)) = mn K(x,y).

Removing all copies of either side leaves the same category string and swaps as the corresponding single-side word. All surviving comparisons are preserved because no marked pair straddles the removed segment. The surviving word has f=0.

### 4. Window decomposition and impossibility of every finite output

Assume a finite nonnegative integral expression for F. By the expectation formula every positive pattern has at most four blocks. By span inversion it reproduces f. For any fixed window length k<=d, its local type is the sequence of ordinary categories and relative order of its k letters. A cyclic start in Q_a has a type determined by the category string and at most one of the four independent marked-pair bits. Indeed a window can contain at most one complete marked pair (H>d+5); swaps elsewhere cannot affect any internal comparison. A start crossing a period boundary is bit-independent. Thus for every local type u the cyclic number A_u(x) per left period has a decomposition

    A_u(x)=sum_{i=1}^4 a_{u,i,x_i},  a_{u,i,b} nonnegative integers,

by allocating starts to the single coordinate they can observe, and assigning constant starts to any fixed coordinate. Similarly B_v(y) on the right. Counts wholly inside m complete periods are m A_u(x)+O(d) since only the final k-1 cyclic starts can overrun the segment. Cross-period value ranks in the real fixture give the same types because comparisons depend only on categories, position and included swapped pairs.

In any spanning occurrence of an output pattern, first and last blocks lie within the fixed endpoint padding and anchors. Their full local types, and comparisons between them and interior blocks, are independent of all bits and period counts. At most three blocks give O(t+1) occurrences when m=n=t. A four-block occurrence with either free interior window not wholly in a repeated side also gives only O(t+1), since there are finitely many external padding/boundary starts for such a window. A positive pattern with both interior windows wholly in one side is impossible: delete the other side; the same spanning occurrence survives in a zero-span word. The only possible quadratic contribution therefore uses one left then one right interior window. Their cross comparisons are determined by categories, and for equal category by positional order, because no swapped pair can cross sides or reach the endpoint blocks. For each pattern p with lengths of free windows fixed, a fixed indicator I_p(u,v) in {0,1} tells whether their two local types and the fixed endpoint blocks yield the pattern's order type. All such pairs of windows are valid placements (unrestricted gaps, separated segments).

Dividing by t^2 and taking the limit gives

    K(x,y) = sum_{four-block p} c_p sum_{u,v} I_p(u,v) A_u(x) B_v(y).

Here all c_p are nonnegative integers. Substitute the nonnegative integer single-bit tables of A and B. The right side becomes a sum of nonnegative integer pair tables M_ij(x_i,y_j), impossible by the Boolean lemma. Thus no finite positive integral output exists, as claimed. This proof works for arbitrary d; H belongs to the proof, not to F.

## Evidence and scope

The accompanying independent JS diagnostic (integer twice-span arithmetic) verifies 256 Boolean assignments; 1,792 literal fixture spans across all 256 assignment pairs and seven (m,n) choices; 28 union configurations with maximum length 9; 520 arbitrary-word direct-flow versus literal selected-union comparisons (110 positive); and 14,784 checks of cyclic window dependence for lengths 1..6. These are diagnostics, not premises of either all-length theorem.

Source: Babson–Steingrimsson, arXiv:2612.05763v1, submitted 3 December and announced 4 December 2026. Indexed primary pages 11–12 at https://arxiv.cnoctave.top/pdf/2612.05763#page=11 and #page=12 give Remark 6 (same length d, integer-valued, nonnegative open expressions, mean O(n^2)) and Q7 (higher growth or additional assumptions). Thus A39's and the new companion's all-finite-length obstruction refute even the relaxed unconditional extension. It is not a counterexample to every possible additional-assumption theorem, and does not create a second distinct original count. The positive cubic theorem, if independently accepted, establishes the sharp first growth degree four; the exact minimum input length for all-length failure remains open. Direct official PDF/HTML and page image were unavailable in this run; indexed primary text and the posed-5360 transcription agreed. Bounded searches for the title and higher-growth integrality found no prior all-length negative theorem outside this repository; this is not exhaustive novelty certification. Record independent A and final priority/source disposition before promotion.
