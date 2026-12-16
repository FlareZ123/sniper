# Classification of common-length layered forbidden sets for big-descent symmetry

Agent 4, 1 December 2026. **Complete answer in the common-length layered domain of ERZ Question 4.7.** Review and external priority pending; not a new complete solution of the unrestricted arbitrary-pattern-set question.

Let \(\mathcal L_m=\operatorname{Av}_m(231,312)\) be the layered permutations, i.e. direct sums of decreasing intervals of consecutive integers. For any forbidden set \(\Pi\subseteq\mathcal L_m\), put
\[
 Q_n(\Pi)=\sum_{w\in\operatorname{Av}_n(\Pi)}F_{n,\operatorname{Bdes}(w)},\quad
 \operatorname{Bdes}(w)=\{i:w_i-w_{i+1}>1\}.
\]
We use zero-based positions throughout this manuscript. This is the statistic in Elizalde–Rivera–Zhuang, [Counting Pattern-Avoiding Permutations by Big Descents](https://doi.org/10.1007/s00026-026-00805-1), Ann. Comb. (2026), Section 4.3, Question 4.7. The earlier [length-three classification](schur-classification-agent14.md) and the [principal-pattern prior results](erz-principal-higher-gap-agent14.md) are credited.

**Theorem.** For a fixed \(m\ge4\), \(Q_n(\Pi)\) is symmetric for every \(n\) if and only if \(\Pi=\varnothing\) or \(\Pi=\{12\cdots m\}\). For \(m=3\) the additional solution \(\Pi=\{132,213,321\}\) occurs. All these cases are Schur-positive by the established unrestricted expansion (Shareshian–Wachs), Cinna Davis's [prior increasing-pattern proof](https://itsdavis.com/solved-conjectures/results/erz-big-descent-schur/proof/), or the direct increasing-rotation formula. Necessity has a uniform analytic proof for \(m\ge12\) and exact finite integer certificates for \(3\le m\le11\). Every excluded set fails already at \(n=m+1\), except five sets for \(m=4\), which fail at \(n=m+2=6\). The result is not a classification of arbitrary common-length permutations, or mixed-length forbidden sets. Sufficiency uses the cited prior positive theorems; no new claim on Conjecture 4.9.

## 1. One-point shadows and the necessary marginal equations

At \(n=m+1\), a permutation contains a forbidden pattern iff at least one of its one-point deletions standardizes to a member of \(\Pi\). Write \(H_i\) for the number of such permutations with a big descent at i, and \(H_{ij}\) for the number with big descents at both i and j. If the avoidance sum is symmetric, so is the removed sum (the unrestricted sum is symmetric). In the fundamental-to-monomial expansion, the coefficient for a composition with a single part 2 at i and all other parts 1 is the total count minus \(H_i\). Hence all \(H_i\) must coincide. Comparing compositions with two parts 2, all other parts 1, proves that all \(H_{ij}\) with \(j\ge i+2\) must coincide as well, using inclusion-exclusion and the common singleton marginal. These necessary conditions suffice for our obstructions.

A layered permutation p of length m is determined by its \(k=m-1\) binary indicators \(e_a=\mathbf1_{p_a>p_{a+1}}\) (all such drops are unit). Put \(e_a=0\) outside \(0\le a\le k-1\). Its blocks are separated by zeros. We first count each p's shadow without accounting for overlaps with other p's.

A canonical insertion of value \(x\in[1,m+1]\) at position \(j\in[0,m]\), raising every old value \(\ge x\) by one, is any insertion except \(j>0\) and \(x\in\{p_{j-1},p_{j-1}+1\}\). Each resulting permutation appears exactly once. Indeed two deletion positions give the same standardized permutation iff the entries between them are a monotone run of consecutive integers: compare the standardized entries at the first shifted position and iterate, in either ascending or descending order. Choose the earliest deletion in each such run. This gives precisely the excluded insertion rule (also used in the earlier principal-pattern theorem).

A big descent is either the insertion-adjacent drop or an old unit drop promoted by the insertion of its missing intermediate value. There is at most one promoted drop (its consecutive values specify the inserted value) and at most one insertion-adjacent big drop (two would give an old nonunit drop). These drops cannot be adjacent: an insertion at the neighboring position of the promoted pair has difference one from its nearby endpoint. Consequently any shadow with a big descent has one or two such descents, and if two then they are nonadjacent.

For an individual p, direct canonical counting yields
\[
 H_i(p)=m-1+(i-1)e_{i-1}+(m-2-i)e_i. \tag{1}
\]
To see this, insert before p_i with value \(x\ge p_i+2\) (there are \(m-p_i-e_{i-1}\) canonical choices), or after p_i with \(x\le p_i-1\) (\(p_i-1\) choices). The first count excludes exactly one value when the preceding drop is a unit descent; otherwise the canonical exclusions cannot meet this range. For promoted unit drops, \(e_i=1\) gives \(m-i-2\) canonical insertions after both endpoints (one forbidden at the first position), and \(e_{i-1}=1\) gives i insertions before both (none forbidden). The formula includes both endpoints under the out-of-range convention.

For two nonadjacent big descents the exact count is
\[
 H_{a,b+1}(p)=e_a+e_b-\mathbf1_{b=a+1}e_ae_b,\qquad 0\le a<b\le k-1. \tag{2}
\]
Here is a detailed proof. Write \(i=a,\ j=b+1\). If the promoted drop is at i, it requires \(e_i=1\) and inserted value \(x=p_i\), to the right of that pair. The insertion-adjacent big drop must be at j. If \(p_j\) is in the same layer as \(p_i\), it is at least two smaller, so insert x before it at position j. Otherwise \(p_j\) is larger (later layer), so insert after it at position j+1. These are mutually exclusive and the sole possibilities. Reflection by reverse-complement gives the other case (promotion at j), with existence iff \(e_{j-1}=1\). Thus there is at most one resulting permutation for each orientation, counting noncanonical descriptions here.

The two resulting permutations coincide only when \(j=i+2\) and \(e_i=e_{i+1}=1\). Indeed, if they coincide, call x the inserted value for the first orientation and y that for the second. The pair at i is \(x+1,x-1\), that at j is \(y+1,y-1\); x is an endpoint of the second, y an endpoint of the first. Thus \(y=x\pm1\). The two deletions must yield the same p, so by the deletion equivalence and consecutive values, x and y are adjacent in position. For \(y=x+1\) their positions are i and j+1, impossible. For \(y=x-1\) their positions are i+1 and j, so \(j=i+2\); the standardized p then has the stated consecutive old unit drops. Conversely those two old drops give the same four-entry local permutation after either insertion. This proves (2).

## 2. Exactly the overlap geometry needed for pair marginals

Suppose a permutation with two big descents at \(i,j\) (\(j\ge i+2\)) has two **distinct** layered one-point deletions. The preceding argument implies that at most two such deletions are possible, since each must delete the unique midpoint value of one promoted drop, and delete an endpoint of the other. Again denote these deleted values x (at right) and y (at left). If \(y=x-1\), the four endpoints are \(x+1,x-1\) at i and \(x,x-2\) at j. After deleting x the values \(x-1,x-2\) occur in this order; they are consecutive and inverted in a layered permutation, hence adjacent in its descending block. This forces \(j=i+2\), in which case both deletions give the same pattern. Thus distinct patterns require \(y=x+1\), and the endpoints are \(x+1,x-1\) at i and \(x+2,x\) at j.

Delete x at j+1. In the resulting layered pattern p, the values at i and j are x and x+1, respectively. They are consecutive values in ascending order, so are in different layers: the former is the maximum of its layer, the latter the minimum of the next. Their entire consecutive pair of layers therefore occupies positions i through j, with no other layer in between. The two layers have sizes A and B, \(A\ge2,B\ge1\). Deleting y instead moves one element from the first layer to the second, changing \((A,B)\) to \((A-1,B+1)\), and leaves every other layer unchanged. Conversely each such transfer between consecutive layers gives exactly one two-big-descent overlap permutation, by reversing the displayed endpoint construction (the values between the endpoints are determined by those layers). Thus an overlap at \((a,b+1)\) occurs only between two patterns whose bits on \([a,b]\) have exactly one zero, whose bounding outside bits are zero or absent, and whose single zero moves by one position. Equivalently a consecutive pair of layers spans exactly positions a through b+1, and its boundary is shifted by one. For each fixed pattern and such pair of layers there are at most two distinct overlap permutations, one per direction of boundary shift. These statements also cover a singleton layer (one run of ones has length zero).

For the selected family \(\Pi\), write \(A_a=\sum_{p\in\Pi}e_a(p)\), \(B_{a,a+1}=\sum_{p\in\Pi}e_a(p)e_{a+1}(p)\), and let \(C_{ab}\) count two-big-descent overlaps at \((a,b+1)\) with both distinct deletion patterns in \(\Pi\). Every shadow has at most two distinct layered patterns when it has two big descents, as above. Inclusion-exclusion and (2) give
\[
 H_{a,b+1}=A_a+A_b-\mathbf1_{b=a+1} B_{a,a+1}-C_{ab}. \tag{3}
\]

## 3. Uniform weighted cancellation forces layers of size at most two

Assume \(m\ge12\), so \(k=m-1\ge11\). On the k bit positions, weight each adjacent pair +1. Construct nonnegative weights \(b_{ab}\) for pairs \(b-a\ge3\), such that their weighted degree at each bit position equals its degree in the ordinary path, and every weight is strictly less than 1/2.

Here is an explicit construction, no optimization needed. Label the \(L=k-1\) path edges by 0 through L-1, with edge i joining i and i+1. For every unordered pair of labels i,j at cyclic distance at least three modulo L, replace those two edges by cross edges \(\{i,j\},\{i+1,j+1\}\), each with weight \(1/(L-5)\). Sum over all such label pairs. Both cross distances in ordinary bit positions are at least three. Each original path edge participates in exactly \(L-5\) label pairs, and its two endpoints are each preserved once per replacement, so the resulting weighted degrees equal the path degrees. A cross pair can arise from at most two label pairs, hence \(b_{ab}\le2/(L-5)<1/2\), as \(L\ge10\).

Now put weight \(-b_{ab}\) on these distant pairs, zero on distance-two pairs. Row sums of this signed weight matrix are zero; also its total unordered sum is zero. If all the pair marginals in (3) coincide, multiply (3) by these weights and sum. All terms involving A and the common value cancel:
\[
 \sum_a (B_{a,a+1}+C_{a,a+1})=\sum_{b-a\ge3}b_{ab}C_{ab}. \tag{4}
\]

Charge each selected distant overlap half its weight to each of its two distinct deletion patterns. Within each such pattern it belongs to a consecutive pair of layers with bit span \([a,b]\) of length at least four and exactly one zero. Thus at least one of the two runs of ones has length at least two. Charge to one such run (any choice). Each consecutive pair of layers in one pattern has at most two overlaps by Section 2; together they charge at most \(b_{ab}<1/2\). Each run can participate in at most two consecutive pairs of layers, so each run of length at least two is charged strictly less than one unit. But a run of r ones contributes \(r-1\ge1\) units to \(\sum_a B_{a,a+1}\) when \(r\ge2\). Summing over the selected patterns gives a strict upper bound on the right of (4) by \(\sum_a B_{a,a+1}\) whenever there is any such run. This contradicts (4).

Consequently every selected layered pattern has no two adjacent 1 bits, i.e. every descending layer has size at most two. All \(B_{a,a+1}=0\), and distant overlaps vanish. Equation (4) then gives \(C_{a,a+1}=0\) for each a. For a distance-two bit pair the interval consists of three bits with one zero: 011,101,110. A shift to its neighbor requires an endpoint pattern with adjacent ones. Thus \(C_{a,a+2}=0\) too. All C's vanish. Equation (3) and equality of the pair marginals imply \(A_a+A_b\) constant over all distinct a,b; as k>=3, every A equals a single number A.

## 4. The endpoint singleton comparison eliminates all unit drops

It remains to account for overlapping one-big-descent shadows when all selected layers have sizes at most two and all two-big-descent overlaps vanish. The inversion graph of a permutation has vertices its entries and an edge for each inversion. A permutation is layered iff its inversion graph is a disjoint union of cliques. Indeed a layered permutation has this property; conversely components occupy contiguous intervals of positions, because a vertex between two component positions with no inversions to that component would separate it into parts with no crossing inversion. Distinct components have no inversions between them, hence their contiguous position intervals have increasing consecutive value ranges, and each clique is decreasing.

Let w have a big descent and at least two distinct selected layered deletion patterns. Choose respective deleted entries x,y. In the inversion graph H of w, removing x or y gives a disjoint union of isolated vertices and edges. In \(H-\{x,y\}\), x and y each have at most one neighbor (in H minus the other). All components not meeting x or y are unchanged. If H is not a union of cliques, its unique nonclique component is necessarily a path of three or four vertices: if xy is not an edge, x,y must share their one neighbor; if xy is an edge, either one has a separate neighbor (three vertices), or both have separate neighbors (four vertices). If they share a neighbor in the latter case the component is a clique, not a bad component. Since w has a big descent, H cannot be a union of cliques.

Components are contiguous position/value intervals as just proved, so this is a local permutation of length three or four with all other components unchanged. The P3 inversion-graph permutations are 231 and 312; their possible layered deletions are exactly 12 and 21. The P4 permutations are 2413 and 3142 (list the 24 orders, or check their inversion degrees \(1,1,2,2\)); their possible layered deletions are precisely 132 and 213. If both P4 deletions were selected, the corresponding shadow using 3142 would have two nonadjacent big descents with the same two distinct deletion patterns, contradicting all C=0. Thus only P3 components occur in overlapping one-descent shadows.

For each selected pair of patterns differing by the replacement of two consecutive singleton layers by one decreasing layer of size two at positions a,a+1, there are precisely two overlap permutations: insert the local 231 or 312 in place of that interval, keeping all other layers unchanged. Their big descents occur at positions a+1 and a, respectively. Conversely every one-descent overlap has this form. In particular there are at most two distinct selected deletion patterns per w, even when three deletions exist. Write f_a for the number of such selected toggle pairs at position a (zero outside bit range). Then the actual singleton marginals from (1) satisfy
\[
 H_i=(m-1)|\Pi|+(i-1)A_{i-1}+(m-2-i)A_i-f_{i-1}-f_i.
\]
With all A_i=A, \(H_0-H_1=A+f_1\ge A\). Equality of singleton marginals forces A=0. Hence each selected layered pattern has every e zero, i.e. is increasing. This completes the uniform necessity proof.

## 5. Exact finite cases and certificates

The [independent exact replay](../sims/erz_layered_check.py) requires only Python 3 standard library. It enumerates every one-point insertion of every layered pattern, deliberately not using canonical insertions or the analytic marginal/overlap formulas, and deduplicates by the resulting full permutation. It discards zero-descent permutations because they do not affect the marginal tests. For every \(m=3,\dots,11\) it checks that each shadow has at most two distinct layered deletion patterns and at most two nonadjacent big descents. The features are the m singleton marginals and the nonadjacent pair marginals.

For m=3,4,5, an exact subset zeta transform counts all selected-family unions by subtracting the shadow sets entirely in the complementary family. Of the 16,256,65536 possible families, respectively 3,7,2 satisfy the necessary marginal equalities. The length-three ones are exactly the theorem's listed cases. The length-five ones are empty and increasing-only. For m=4 the five extras are
\[
\begin{gathered}
\{1234,1432,2143,3214,4321\},\quad
\{1234,1432,3214\},\quad \{1324,4321\},\\
\{1432,2143,3214,4321\},\quad\{1432,3214\}.
\end{gathered}
\]
At n=6 their singleton vectors, respectively, are (207,201,201,201,207), (164,156,160,156,164), (123,125,130,125,123), (174,174,174,174,174), (122,121,123,121,122). The fourth has nonadjacent pair marginals (63,60,63,63,60,63), so also fails. The script directly enumerates all 720 permutations of size six and all four-subsets of positions.

For m=6 through 11 use an exact integer separation certificate, avoiding any exhaustive search over families of \(2^{m-1}\) patterns. Each length has an explicit integer vector of weights on the singleton and pair features (in the script), whose weights sum to zero separately within each feature type. A symmetric removed sum has weighted score zero. Let \(s_p\) be the score of the whole one-point shadow of one pattern p. For two distinct patterns p,q let \(z_{pq}\) be the score of their common shadow. The score for any selected family S is exactly
\[
 \sum_{p\in S}s_p-\sum_{\{p,q\}\subseteq S}z_{pq},
\]
because no positive-descent shadow has more than two distinct layered deletions in these finite cases (directly checked).

An integer allocation suffices to prove the score positive if S contains any non-increasing pattern. For each positive \(z_{pq}\), allocate its weight between its endpoints p,q by nonnegative integers. Impose at each pattern capacity \(s_p-1\) for non-increasing p, \(s_p\) for the increasing p. The script verifies nonnegative capacities and constructs an exact feasible allocation by a bipartite integer flow: source to overlap node with capacity \(z_{pq}\), overlap node to each endpoint with same capacity, and pattern node to sink with its capacity. A feasible allocation saturating all source edges proves the weighted score of every family at least its number of non-increasing patterns: charge each internal positive overlap to its two selected endpoints, ignore negative overlap terms. No optimization theorem or floating point correctness assumption enters this replay; it checks full integer saturation via elementary augmenting flows.

The exact successful replay gives:

| m | layered patterns | positive-descent shadow permutations | total integer flow (demand met) |
|---:|---:|---:|---:|
| 6 | 32 | 792 | 800 |
| 7 | 64 | 2288 | 2332 |
| 8 | 128 | 6240 | 1228 |
| 9 | 256 | 16320 | 7022 |
| 10 | 512 | 41344 | 12860 |
| 11 | 1024 | 102144 | 21572 |

The weights were discovered by a linear program but checked with this independent exact replay; no MILP solver result is used as proof. Total finite and uniform cases cover every length. The remaining broad ERZ question concerns general pattern sets and mixed lengths, not merely layered ones. One immediate consequence for a mixed-length set of layered patterns is that if its minimum forbidden length is m>=5, its shortest forbidden family must be exactly the increasing pattern: degree m+1 forbidden patterns of the larger length themselves have no big descents, and longer ones do not contribute, so the same marginal obstruction applies. This does not classify the additional longer patterns. Scoped novelty is against the prior length-three and principal classifications; external priority and independent review remain pending. No verified original count increment.
