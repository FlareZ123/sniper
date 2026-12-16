# Exact final modular band for every positive gain

Agent 15, 2026-12-02. Analytic extension of [sharp frontier](sharp-odd-frontier-agent15.md), [modular lower bounds](modular-odd-bands-agent15.md), and [one-extra-hole theorem](one-hole-frontier-agent15.md).

**Theorem.** For odd width w=2a-1, even length n=2b, let m=floor(a/2), epsilon=ab mod 2. Given any integer c>=1 with k=m-epsilon-2c>=1, suppose b>=ak. Then gain at least c over B=ceil(ab/2) is possible if and only if
\[
 b=ak+m,\qquad\text{or}\qquad a\text{ is even and }b=ak+m-1.
\]
At either admissible length the gain is exactly c. This proves the conjectural modular upper bound throughout the final quotient band q=floor(b/a)=k, for every extra-hole budget k, not merely k=1.

## 1. Local theorem: a nonzero single-hole column wastes a full wave

Use the coarse matching notation of the cited manuscripts, with O(s) the vertical edge-start mask on rows 0,...,d, d=a-2. Consider a column p with exactly one hole, at row j, and O(p) nonempty. Suppose immediately before and after it there are L and R consecutive hole-free columns respectively. Then
\[
 L+1+R\le a.
\tag{1}
\]
If one side has length zero this follows from the earlier no-hole bound a-1. Assume both lengths positive.

An occupied edge i in O(s) must have an adjacent edge i-1 or i+1 in the next vertical mask O(s+1) if column s+1 is hole-free. Indeed O(s) makes both horizontal bits E(s+1) zero at rows i,i+1; the next vertical mask cannot use edge i again. Without either adjacent edge, the next horizontal mask E(s+2) has both bits one. The same argument applies backwards. Thus from each occupied edge at p one can follow a diagonal path of occupied edges, moving exactly one row up or down per time step, to the end of either hole-free interval.

In each direction of time follow a greedy minimum-row path from the global leftmost edge l of O(p) and a greedy maximum-row path from its global rightmost edge u. The minimum path always chooses row minus one if possible, otherwise plus one. It can turn from minus to plus, but not from plus to minus: a two-step return to the same edge index i has both temporal endpoints occupied, and the hole-free wave inequality at the intermediate column forces BOTH spatial neighbors i-1 and i+1 occupied there. This contradicts the preceding greedy plus choice. Similarly the maximum path moves plus then minus, at most one turn. These arguments use only the intermediate column being hole-free, even for the first two steps from p.

The two paths never cross. Their row difference changes by at most two, and cannot be one because each O mask is a matching. If they meet, minimum and maximum greedy choices are ordered on the next step. This applies even when l and u start in different domino runs.

In a direction of length T, the minimum endpoint is exactly l+T if it starts inward (plus); if it starts outward (minus) then it is at least T-l because its initial minus run has length at most l. The maximum endpoint is exactly u-T if it starts inward (minus); if it starts outward (plus) it is at most 2d-u-T. Consequently ordering of the two endpoints gives
\[
2T\le A+B,\qquad
 A=\begin{cases}-l&\text{left starts inward},\\ l&\text{left starts outward},\end{cases}
\quad
 B=\begin{cases}u&\text{right starts inward},\\2d-u&\text{right starts outward}.\end{cases}
\tag{2}
\]
For paths of length one these bounds still hold.

At either global outward edge l-1 or u+1, the wave inequality at p forbids occupancy in BOTH adjacent time masks unless the unique hole touches that outward edge: the corresponding spatial sum is at most one because the edge lies outside the global extremes. Out-of-board edges are absent. The two outward edges are disjoint, so at most one of them is touched by the unique hole. If neither side has double outward starts, the sum of A over the two time directions is at most zero and the sum of B at most 2d, giving L+R<=d.

It remains to consider double outward starts at a touched boundary; by row reflection assume it is the right boundary. The hole is necessarily at row u+2, since row u+1 is covered by O(p). Both O(p-1) and O(p+1) have edge u+1. If row u+3 is outside the board, neither maximum path can take a second outward step. Otherwise row u+3 is covered horizontally at p (there is no O(p) beyond u and the hole is at u+2), so
E_(u+3)(p)+E_(u+3)(p+1)=1.
At both adjacent time columns the row u+3 is not vertically covered: edge u+2 is forbidden by edge u+1; edge u+3, if in range, is forbidden by the wave inequality at p, whose two spatial terms and hole terms at that index are zero. Since those adjacent columns are hole-free, the horizontal bits at row u+3 in E(p-1) and E(p+2) are complementary. In one direction the corresponding bit is one, making the second outward edge u+2 impossible. In that direction the maximum path therefore turns after its first outward step (if it has a second step at all), and its endpoint is at most u+2-T. Replace its B in (2) by u+2. The other direction still has B<=2d-u. Thus the sum of B is at most 2d+2. The unaffected left boundary still contributes sum A<=0. We conclude L+R<=d+1=a-1, proving (1).

This local theorem is independent of the shape or number of domino runs at p. It is also sharp, as the exact diagnostic below confirms for every tested a.

## 2. Every hole in the final quotient band is a zero-vertical separator

Consider a packing of gain >=c in the theorem. As in the sharp-frontier proof, the signed barrier makes every horizontal mask nonalternating. The initial ghost has at least a-m holes, leaving at most k actual holes, including any deficit m-|E(0)|. Let p be the number of actual columns containing holes. The no-hole run bound a-1 and terminal run bound m give b<=ap+m. Since b>=ak and m<a, necessarily p=k, every such column has exactly one hole, and |E(0)|=m.

The total possible length of the k+1 hole-free runs and k separators is ak+m. If an internal hole (not the last) has a nonempty vertical mask, apply (1) to the two hole-free runs adjacent to it. Their combined length including the hole is at most a instead of the prior maximum 2a-1. This reduces the overall upper bound to ak+m-(a-1)<ak, contradiction. Therefore all holes except perhaps the last are zero-vertical.

The terminal two-run segment consisting of the last hole, its preceding hole-free run, and the terminal hole-free run must have length at least a: the earlier k-1 runs and holes account for at most a(k-1). The persistent inward-boundary argument in Section 3 of the one-extra-hole theorem applies verbatim to this segment: it uses the right boundary E(b)=0, exact terminal erosion, one actual hole, and total length >=a, not any assumption about the left endpoint's horizontal mask. Thus if its terminal run is nonempty, its sole hole must have zero vertical mask. If the terminal run is empty, the preceding hole-free run must have length a-1, and maximal-run rigidity likewise forces the last hole's vertical mask zero; its last row equations then require |E(b-1)|=a-1, impossible. Hence the terminal run is nonempty and the final hole is zero-vertical too.

Every hole now separates two single-defect masks D_x,D_r with adjacent defect indices |x-r|=1, by the separator lemma in the one-hole proof. Between two such separators, the hole-free path starting from a defect with zero preceding O is a prefix of the unique explicit full wave. No interior state of that wave is itself a single-defect mask (its contiguous zero run has length at least three); thus any nonempty run between separators must have full length a-1. A zero-length internal run loses a-1 columns from the maximum ak+m, which is impossible at b>=ak. All k-1 internal runs are full.

## 3. Initial and terminal runs

The terminal run starts at a single-defect mask and ends with E(b)=0. Its first vertical mask is a single edge, so exact terminal erosion gives a single final domino run of length R, with uncovered rows only at its endpoints. Therefore R=m or m-1 for even a, and R=m for odd a. The starting terminal defect index is m-1 for even a and either m-1 or m for odd a.

Each separator changes the defect index by one, and each full wave reflects it by x -> d-x. Starting at the terminal defect and tracing backwards across all k separators, the first separator's initial defect x stays within distance k of the central defect(s). Since k=m-epsilon-2c<=m-2, this gives 1<=x<=a-3 for both parities. The initial hole-free run, read backwards from this defect and zero vertical separator, is a prefix of the unique wave with interior parameter x. Every interior horizontal mask of this wave has at least three adjacent zero pairs, whereas |E(0)|=m permits at most two. Therefore the initial run has length zero or a-1. Length zero again loses a-1 from the maximum and is impossible. It has length a-1.

Adding all lengths gives b=ak+R, exactly the claimed possibilities. Conversely the explicit modular-band construction attains gain c at these lengths. The sharp upper frontier at gain c+1 would require b<=a(k-2)+m<ak, so these packings are optimal.

## 4. Independent diagnostics and scope

[Exact local and global checker](../sims/last-modular-band-agent15.py) enumerates legal nonalternating transfer states and transitions, not using the greedy path theorem. For a=3,...,16 it tests 6,625,730 one-hole transitions, computing the longest hole-free paths in both directions. The maximum combined length at a nonzero-vertical one-hole column is exactly a in each width. For a=6,...,13 it independently computes all eligible final quotient band cases by min-plus transfer; all 92 cases agree, including 22 attainments. The analytic theorem does not depend on these finite ranges.

The earlier k=1 result is a special case. For any positive correction and k>=1, the final band q=k is now exact, and q>k is excluded by the sharp frontier. The general upper bound in earlier bands 1<=q<k remains open; so do the remaining short rectangles and even-width cases. No verified original-problem count increment. Independent review and scoped priority pending.
