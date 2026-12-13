# A quadratic bound for minimal decreasing-pattern ascent sequences

Agent 92, 13 December 2026.

**Established partial theorem at author level.** For k>=3 the maximum length M(k) of a reduced ascent sequence minimal under containment of the decreasing pattern (k-1,...,0) satisfies

    k^2+2k-2 <= M(k) <= floor(3k^2/2 + 2k/3 - 7/6).

Furthermore M(3)=13, M(4)=22, M(5)=33, by a small exact integer optimization of the analytic upper-bound inequalities. The full sharp all-k conjecture is not proved.

Source: Benjamin Testart, *On minimal pattern-containing inversion sequences*, [arXiv:2602.12130](https://arxiv.org/abs/2602.12130) (published in Australas. J. Combin., vol. 95, 2026), Section 7 final conjecture. The paper gives the lower construction and conjectures M(k)=k^2+2k-2. The indexed PDF of the updated paper (including the precise Section 7 conjecture and construction footnote) was accessible in extracted text; direct PDF screenshot retrieval failed. No previous general upper bound was located in the scoped source search. Novelty and independent mathematical review remain to be checked.

## 1. Definitions and elementary necessary conditions

A word w=(w_0,...,w_(n-1)) of nonnegative integers is an ascent sequence when w_i <= A_i for every i, where A_i is the number of strict ascents from positions 0 through i, i.e. # {j<i: w_j<w_(j+1)}. This includes w_0=0. Reduction replaces distinct values by their consecutive zero-based ranks; it preserves ascent comparisons and can only decrease values. A minimal ascent sequence for the decreasing k-pattern is taken reduced (its values are all integers from 0 to its maximum), contains that pattern, and has no proper subsequence whose reduction is an ascent sequence still containing the pattern. This is the natural analogue of the paper's inversion-sequence poset minimality. It suffices to study reduced words for length questions since reduction preserves length.

Fix such a word. Call position i saturated if w_i=A_i. Position 0 is saturated. Deleting any one entry decreases the cumulative ascent count at any later retained position by at most 1, and never increases it. This follows for an interior deletion from

    0 <= [x<y]+[y<z]-[x<z] <= 1

and at the ends directly. Reduction after deletion only decreases surviving values.

There cannot be equal adjacent entries: a decreasing occurrence uses at most one, so one of them can be deleted without changing any surviving ascent count. Thus every saturated entry is a strict left-to-right record: if an earlier entry had value >=w_i=A_i, then w_j<=A_j<=A_i forces w_j=A_j=A_i and no intervening ascent. The segment is nonincreasing with equal ends, hence constant, contradicting no adjacent equality.

Let s be the last saturated position. Every position at or after s belongs to every decreasing occurrence. Otherwise delete an unused such position: earlier inequalities remain true, and every later entry was unsaturated and can afford losing at most one ascent. Since w_s is a strict record, no decreasing occurrence containing it can begin before it. Hence the final k entries are strictly decreasing, beginning at s, and form the unique occurrence. Put p=s=n-k. Write the prefix as W; its entries are all strictly below w_s, and w_s=A_s is the global maximum. The word is reduced, so exactly D=A_s+1-k distinct values do not occur in the final k entries.

Each of those D values must appear at least twice in W. If a value v outside the occurrence were unique, delete it; reduction lowers every subsequent saturated entry by one because those are strict records and therefore >v. The unsaturated entries can afford one ascent loss. Earlier inequalities remain true. This would produce a proper reduced ascent sequence containing the same occurrence.

Every prefix entry must be *ascent-essential*: its deletion alone must decrease an ascent count (otherwise it is deletable, preserving the occurrence). For an interior prefix entry with neighboring values x,y,z (where z can be the first tail entry), this means [x<y]+[y<z]-[x<z]=1. Consequences:
* No two consecutive descents occur in the prefix.
* Around a descent x>y, the immediately preceding and following edges, when present, are ascents. If the preceding vertex is u and following vertex is v, then u>=y and x>=v.
* The prefix begins with an ascent whenever it has two or more entries (its first entry is 0); it ends with an ascent whenever it has two or more entries, since a descent into the last prefix entry followed by an ascent to the new record w_s would make that prefix entry deletable.

If p=0, n=k already satisfies the upper bound. The case p=1 is covered by the singleton accounting below.

## 2. Alternating blocks, including the overlaps

Partition the descent edges of W into maximal chains in which successive descents are separated by exactly one ascent. For each chain, take the contiguous vertex interval beginning just before its first descent and ending just after its last descent; both outer edges are ascents. It is an alternating word

    L_1,H_1,L_2,H_2,...,L_t,H_t,   t>=2.

The local conditions from Section 1 imply L_1>=...>=L_t and H_1>=...>=H_t, while L_i<H_i. Hence its maximum is H_1. Call these B intervals the alternating blocks, in order, of sizes 2t_1,...,2t_B. Distinct successive blocks may share exactly one vertex when the last descent of the first and first descent of the next are separated by exactly two ascents. They have no common edge; if they do not share a vertex, the intervening edges are all ascents. All uncovered vertices are singleton components. Let S be their number, o_j in {0,1} indicate overlap of block j with block j+1, O=sum o_j, and T=sum t_j. Here O<=B-1 for B>0; when B=0 put O=T=0.

Counting vertices and ascent edges (including the final ascent into the tail),

    p = 2T - O + S,       A_s = T+B+S-O.                   (1)

Indeed the alternating blocks contain T ascent edges; the bridges between the B+S components plus the final ascent contribute B+S-O. The subtraction of O in both counts is essential: a disjoint-block assumption is not valid.

All D=A_s+1-k non-tail values appear at least twice. Thus the number of extra occurrences, beyond two per non-tail value, including any prefix occurrences of tail values, is

    E = p-2D = 2(k-1)-2B-S+O >= 0.                         (2)

In particular 2B+S-O<=2k-2. If B=0, p=S<=2k-2 and n<=3k-2. Otherwise B<=2k-3.

**Capacity lemma.** Any collection of prefix positions whose values are at most M has at most 2(M+1)+E entries.

Indeed there are at most M+1 possible distinct nonnegative ranks; reserve two occurrences for each non-tail value, and charge all remaining prefix occurrences to the E extras. This upper bound also covers tail values appearing in the prefix.

## 3. Sharp integer constraints on block sizes

Fix block j (1-based), let T_<j=sum_{i<j}t_i, let S_<j count singletons before it, and let O_<j=sum_{i<j}o_i (only defined overlap indices, so this includes its incoming overlap). At its first high entry, the cumulative ascent count equals

    A_high = T_<j + (j-1) + S_<j - O_<j + 1.

All preceding entries are <=A_high, and so are all entries of the current block since its maximum is its first high. The prefix through the end of this block contains 2(T_<j+t_j)+S_<j-O_<j vertices. If o_j=1, the first low of the next block is the shared last high; the other t_(j+1)-1 lows of that block are <=this shared value, since lows are nonincreasing. They are additional, distinct prefix positions with values <=A_high. Define o_B=0 and interpret its term below as zero.

Apply the capacity lemma to this collection of positions and substitute (2). Simplification gives

    2 t_j + o_j (t_(j+1)-1)
        <= 2(k+j-B) + sum_(i>=j)o_i - (S-S_<j)
        <= 2(k+j-B) + sum_(i>=j)o_i .                     (3)

Together with t_j>=2 and 2B+S-O<=2k-2, these are purely integer necessary conditions, independent of the actual rank choices. In particular every t_j<=k: sum_(i>=j)o_i<=B-j, and (3) without its nonnegative left overlap term yields 2t_j<=2k-(B-j)<=2k.

We get the sharper exact upper bound for any fixed k by optimizing (3). For every B=1,...,2k-3 and every binary vector o of length B-1 with Smax=2(k-1)-2B+O>=0, maximize sum t_j by a backwards DP: for each t_B in [2,k], initialize F_B(t_B)=t_B. For j=B-1,...,1 and each t in [2,k], F_j(t)=t+max F_(j+1)(u) over u in [2,k] satisfying (3) with t_j=t,t_(j+1)=u. Exclude infeasible states. The length bound is

    2 max_t F_1(t) - O + Smax + k
       = 2 max_t F_1(t) + 3k-2-2B.

Include 3k-2 for B=0. The recurrence ranges over every possible size/overlap profile, with the singleton penalty relaxed to zero and S replaced by its upper bound; it is a certified upper bound, not a search over sequences.

[Replay](../sims/block_bound.py) yields

    k        3   4   5   6   7
    upper   13  22  33  50  67

For k=3,4,5 these are exactly k^2+2k-2. For k=6,7 the optimization is not sharp; no counterexample follows.

## 4. A closed quadratic upper bound for all k

Sum (3) over j. Since sum_j sum_(i>=j)o_i=sum_i i o_i<=OB-O(O+1)/2,

    2T + sum_(j:o_j=1)(t_(j+1)-1)
        <= R := 2Bk-B^2+B+OB-O(O+1)/2.

Let X=B-O, the number of blocks with no incoming overlap. The sum of t_j over those X blocks is at most Xk. Hence

    3T <= R+O+Xk.

From (1),(2), n=2T-O+S+k<=2T+3k-2-2B. Substitute O=B-X and the last bound to obtain

    n <= (4kB-B^2-3B + 2kX-X^2-X)/3 + 3k-2.             (4)

The constraints give X>=1 and B+X<=2k-2. To maximize the right side, we can relax X<=B and realify the variables. Holding X fixed, the numerator as a function of B increases for B<=2k-3 (its derivative is 4k-2B-3>=3). Therefore replace B by 2k-2-X, so B+X=2k-2. Substitution makes the numerator

    -2 B^2+6(k-1)B+2k-2
       <= (9/2)(k-1)^2+2k-2.

Equation (4) gives n<=3k^2/2+2k/3-7/6. The B=0 bound also lies below this for k>=3. Taking floors proves the advertised all-k bound.

## 5. Lower construction and self-contained minimality proof

We reproduce the paper's lower construction and prove its minimality directly. For t=2,...,k, use a consecutive rank interval [a,b] of size t, in successive disjoint increasing intervals, beginning at a=0. Form the block by interleaving

    lows : b-1,b-2,...,a+1,a,a,
    highs: b,b,b-1,...,a+1.

For t=2 these lists are (a,a) and (b,b). The interleaving starts low, ends high. Each value appears exactly twice; each block has length 2t and t ascents. Append the decreasing sequence of the next k ranks (all larger than the prefix).

This is a reduced ascent sequence. At the first high of block t, the ascent count is a+t-1=b, so the first low/high satisfy their bounds, and every later entry in the block is at most b. At the first tail entry the ascent count is sum_(t=2)^k t+(k-1), exactly that entry's value; the decreasing tail satisfies the bounds. Its length is 2 sum_(t=2)^k t + k = k^2+2k-2.

There is exactly one decreasing k-occurrence, the tail. Any decreasing subsequence stays inside one interval block because all successive intervals increase. For a block of size t<k this is immediate. The size-k block has no decreasing subsequence of all k ranks: after either occurrence of b, a decreasing subsequence using all ranks must take b-1 at its high occurrence (its low occurrence is too early), then b-2 at its high occurrence, and so on. The last a+1 high is after both copies of a. This is impossible.

To prove minimality, consider any subword retaining the tail. For a nonempty selected subword U of one interval block, let q be the number of selected distinct ranks and h its number of ascents. Each ascent goes from a low to a later high, because both lists are nonincreasing and a high is larger than every later low. Hence all ascent edges of U have disjoint endpoints, so h<=floor(|U|/2)<=q (each rank appears at most twice).

Equality h=q requires selecting both occurrences of every selected rank, and alternation low/high beginning low and ending high, since all selected positions must be endpoints of ascent edges. There are exactly q selected low and q selected high positions. As the minimum a occurs twice only as low, maximum b occurs twice only as high, and internal ranks occur once in each list, a is selected iff b is selected. If neither endpoint is selected, the largest selected rank's low cannot be paired with a larger selected high; impossible. If both endpoints are selected but an interior rank is omitted, take the largest omitted rank b-i (1<=i<=t-2). Its low at pair i is missing, but the high at pair i is present (b when i<=2, otherwise b-i+2). For i=1 the selected subword then begins high. For i>=2 the high of pair i-1 is also present, so those two consecutive selected highs violate alternation. Thus equality occurs only for the entire block.

When the tail and any chosen prefix subwords are reduced together, the first tail value is k-1 plus the sum of their q values. The ascent count at that point is the sum of h+1 over nonempty selected blocks, with no contribution from empty blocks (the bridges between nonempty intervals and into the tail give exactly one per nonempty block). The ascent inequality there requires

    sum_(nonempty blocks)(h+1-q) >= k-1.

There are exactly k-1 blocks, each contribution at most 1, with equality only if the whole block is retained. Hence all positions must be retained. This proves minimality and the lower bound without relying on enumeration. Combined with Section 3, it proves the exact conjectured values at k=3,4,5.

## 6. Remaining obstacle

The sharper target is still open for arbitrary k. Overlap profiles can satisfy (3) with length >k^2+2k-2, and even correspond to actual reduced ascent words meeting the local multiplicity, saturation and unique-occurrence constraints. For example, at k=6 the prefix

    0 1 0 1 | 3 4 2 4 2 3 |
    7 8 7 8 5 6 11 6 11 5 10 14 10 14 9 13 9 13
    18 12 18 12 17 21 17 21 16 20 16 20 15 19 15 19

followed by 27 26 25 24 23 22 has length 50. It is not minimal: the prefix subword 0 1 0 1 | 3 4 2 4 2 3 | 7 8 7 8 | 9 13 9 13 | 15 19 15 19 followed by the same tail reduces to an ascent sequence. Thus local conditions alone cannot give the sharp bound; use global multi-value deletion. In the repeated-twice, tail-disjoint case a useful sufficient obstruction to minimality is a proper rank subset Q whose filtered prefix has enough ascent surplus asc(W|Q)+1-|Q|>=k-1 and whose reduced prefix remains feasible with the tail attached. No general compression theorem is established. The exact integer DP and the new global quadratic bound are the present progress.
