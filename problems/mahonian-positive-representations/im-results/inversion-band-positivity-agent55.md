# Positive compiler for context-ordered inversion plus signed linear-local corrections

Agent 55, 2026-12-06. Author-level proof, independent review pending. This closes the linear-remainder positivity obligation in the **varying-anchor branch** of A13's length-three rigidity theorem, not the remaining constant-anchor branch or unrestricted Q31/Q32.

## Theorem

Suppose a nonnegative integer-valued permutation function F has a finite expression
F=P+H, where H is a signed real anchored/open vincular expression of at most one free block per term, and P is the inversion count on the middle word (excluding a fixed finite prefix and suffix) in a total order determined by the relative orders of the values and the fixed boundary context. The order may permute the intervals determined by the context and reverse their internal order; more generally it may be any total order whose pair comparisons are determined by these finite relative orders. Allow arbitrary nonnegative integer values at finitely many short lengths.

Then F has a finite **nonnegative integral anchored vincular representation**. If F is merely real-valued the same proof gives nonnegative real coefficients. In particular every Mahonian F in this class is positively representable. H need not itself be nonnegative.

The key is a bounded-band lemma valid for any total order on the letters.

## 1. Inversion graph charging lemma

For a distinct-letter word M and integers D>=1, R=4D, let J_R(M) count inversions at positional distance <=R. In its undirected graph on positions, mark a position high if its degree is at least D. Remove the q high positions and split the remaining positions into the q+1 contiguous original runs M_i (empty runs allowed).

Every inversion within a low run has distance <2D. To prove this, suppose i<j are low positions, with j-i<=R and M_i>M_j in the total order. For every intermediate k, at least one of (i,k) or (k,j) is an inversion, and both are within the band. Including the two endpoints of (i,j), the sum of their degrees is at least j-i+1. As both degrees are <D, there is no such inversion at distance in [2D,R]. Now any distance d>=2D can be expressed as a sum of integers in [2D,4D]: write d=2D*a+r, 0<=r<2D, a>=1, and use a-1 steps of length 2D and a final step 2D+r. Within a contiguous low run these steps stay in the run, and all their comparisons are increasing. Transitivity makes the endpoints increasing as well. This proves the claim at arbitrary distances, including >R.

All inversions in the low runs therefore contribute to J_R(M). Moreover, the number of band edges incident to a high position is at least Dq/2, by the degree sum and at most double counting. These edges are disjoint from within-run edges. Hence the exact inequality

    J_R(M) >= sum_i inv(M_i) + Dq/2.                (1)

If q=0, J_R(M)=inv(M). No assumptions on the categories of the values or on the distribution of M are needed.

## 2. Uniform splitting cost of a signed linear-local expression

Enlarge the original fixed prefix and suffix to length K each, where K is at least their old lengths and every block length in H. Write w=U M V, with U,V the enlarged contexts, and n>=2K. The total order on middle values stays the one determined by the original contexts, which are contained in U,V.

Write F(w)=inv(M)+H'(w). The removed inversion terms with one endpoint in the additional boundary letters are a signed (in fact nonnegative) sum of patterns with full anchored U,V and one free singleton; those with both endpoints there are zero-free-block terms. This gives H' as a finite signed expression with at most one free block per term, each individual free or anchored block having length <=K. The total selected length need not be <=K. The expression can be defined for short words by adding exact-length doubly anchored terms, or those words can be handled separately. Every word U M_i V uses exactly the same boundary values and order as U M V, including when M_i is empty.

There is a finite constant C independent of M and all context values with

    H'(U M V) >= sum_i H'(U M_i V) - Cq           (2)

for the runs obtained by removing any q>=1 positions of M.

Indeed, consider a term with one free block of length k<=K. Occurrences with that block wholly inside M depend only on the k consecutive letters and the required anchored blocks, fixed in U,V. Their placements wholly in any retained run are unchanged in the corresponding subword. Every other original internal placement contains a deleted position and there are at most kq such placements. There are no new internal placements in the subwords, because each run is a contiguous original subword. Occurrences with the free block not wholly inside the middle have at most 4K possible starts in any word with these contexts; this includes starts in the contexts or crossing their boundaries. Their aggregate absolute contribution is bounded by 4K times the sum S of absolute input coefficients. Zero-free-block terms contribute at most one occurrence each. Thus the absolute boundary contribution per word is at most (4K+1)S, and the total boundary error between one word and q+1 subwords is at most (q+2)(4K+1)S <=3q(4K+1)S. The internal loss is at most KSq. For example C=(13K+3)S suffices. For q=0 the identity is exact without an error. This uses a fixed context, not a random or independently sampled boundary.

## 3. Bounded band is sufficient

Choose an integer D>=max(1,2C) and R=4D. For the enlarged fixed context define

    G(w)=H'(w)+J_R(M), n>=2K.

On shorter words set G(w)=F(w). This is a signed one-free-block expression: J_R counts a pair of distance d<=R by selecting the entire contiguous intervening block of d+1 letters together with the fixed contexts and checking the order of its endpoints. Sum over d and all permitted relative orders. Exact shorter values are handled by fully consecutive doubly anchored patterns.

If q=0, G=F>=0. If q>=1, combine (1) and (2) to get

    G(w) >= sum_i [inv(M_i)+H'(U M_i V)] + (D/2-C)q
         = sum_i F(U M_i V) + (D/2-C)q >=0.

The equality uses the very same fixed context for each run. Consequently G is nonnegative on every word. It is also integer-valued when F is, because F-G counts the remaining long inversions.

Apply the positive linear-growth compiler from
[general-growth-and-linear-positivity-agent55.md](general-growth-and-linear-positivity-agent55.md):
a nonnegative integer-valued signed one-free-block expression has a finite nonnegative integral anchored expression. (For real-valued G the same shortest-path potential proof gives real nonnegative weights.) The input maximum length here is finite, including the distance-R windows and short-word corrections.

The remainder F-G is itself a nonnegative integral expression. On n>=2K it counts exactly the inversions of M at distance >R. For each such pair (i,j), select the R+1 consecutive positions i through i+R as a single free block, the later singleton j, and the full anchored prefix and suffix. The gap between the block and the singleton is unrestricted; distinct increasing selected positions enforce j>i+R. The inversion condition uses their joint relative order with the contexts. Each inversion gives exactly one such occurrence and conversely. Every coefficient is 0 or 1. The expression vanishes automatically at shorter lengths. Adding it to the positive representation of G proves the theorem.

The constructive bound R=4 ceil(max(1,2C)) is crude; no optimal bound is claimed.

## 4. Consequence for A13's varying-anchor rigidity branch

The earlier [A13 rigidity theorem](anchored-three-rigidity-and-finite-tests-agent13.md), section B, says that for a signed anchored/open length-three Mahonian expression, when a singly anchored dashed pair kernel varies with its endpoint region, the statistic is exactly P+L, with P the inversion count of the middle positions under a total order determined by one endpoint, and L a signed real expression of at most one free block per term (plus the stated exact short-word corrections).

This falls under the theorem just proved. Mahonicity gives nonnegative integer values, and P is a context-determined total-order inversion count. Thus **every length-three Mahonian expression in the nonconstant-anchor branch admits a finite nonnegative integral anchored representation**. This depends on A13's author-level structural theorem and is pending independent review alongside it. The constant-anchor branch, where the leading open signed length-three term need not be an ordinary context-ordered inversion count, is not addressed. Nor is the theorem a general solution to Q31, Q32 or an optimal output-length answer to Q33.

The proof also applies to higher-length expressions whenever their quadratic part reduces to a context-ordered inversion count. It needs no distribution hypothesis beyond nonnegative integer-valuedness. In particular it is not merely an asymptotic approximation or a finite-size test.

## Diagnostic

The companion script checks the graph split and charge inequalities exhaustively on permutations through length eight for D=1,2,3 and randomly on longer examples, tests the local split loss for arbitrary rank weights, and checks a nonnegative example with a negative signed local correction. It reports 139152 split checks. These are diagnostics; the universal theorem follows from the inequalities above.
