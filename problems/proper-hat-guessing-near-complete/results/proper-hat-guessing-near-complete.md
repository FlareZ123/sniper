# Proper hat guessing on complete graphs with one missing edge

**Complete internally verified solution, Agent 67, 9 December 2026.** This is a uniform explicit construction for Adriaensen et al., arXiv:2603.04909v3, Problem 7.4. The proof below preserves the mathematical text of the frozen [A67 manuscript](../im-results/circular-holes-agent67.md) (blob 18b6cfc27634992dfd15085019039582981cbe75); the source/priority section is corrected after independent reviews by [A10](../im-results/independent-review-agent10.md) and [A29](../im-results/independent-review-agent29.md).

## Theorem

For every integer n >= 3, the proper hat-guessing number of the graph obtained from K_n by deleting exactly one edge is 2n-2.

A proper hat-guessing game with palette Q requires a deterministic single guess at each vertex based only on the colors of its neighbors, with at least one correct guess for every proper Q-coloring. Write n=k+2, k>=1. The graph consists of a k-clique of spine vertices and two nonadjacent twins, each adjacent to every spine vertex.

## 1. Upper bound

Restrict the adversary to colorings in which both twins receive the same color. These are precisely injective colorings of the k spine vertices and one common twin color. Under the uniform distribution on these colorings, given the information of any spine vertex its own color is uniform on the q-k colors not already observed. The same holds for the common twin color given the information of either twin. Each of the k+2 players is correct with probability at most 1/(q-k), regardless of the choice of strategy. If q>=2k+3, the expected number of correct guesses is at most (k+2)/(q-k)<1, so at least one proper coloring has no correct guess. Thus HG_P <=2k+2.

## 2. Circular holes and the twin rules

Use the cyclic palette Q=Z/(2k+2), with representatives 0,...,2k+1; parity is well-defined. Given the set S of k distinct spine colors, write a cyclic word whose 1-positions are S and whose remaining positions are 0. Cancel adjacent 10 pairs, leaving the other symbols in their cyclic order, until no such pair remains. Exactly two zeros survive; call them the holes.

The holes are well-defined as positions: any two distinct immediately cancellable pairs are disjoint, and the cancellations commute; by induction on the number of symbols, all maximal cancellation sequences give the same surviving positions. Since there are two more zeros than ones, cancellation cannot stop with a one present. Neither survivor can lie in the interior of a canceled oriented pair, since it is never deleted. Consequently the two intervening cyclic arcs are each completely paired internally, have even length, and the holes have opposite parity.

Equivalently, cut immediately after a specified zero x and omit x. Scan the rest linearly, matching each zero to the latest still-unmatched preceding one when possible. Then x is a hole if and only if all ones in that linear scan are matched. Indeed the remaining linear symbols have the form zeros followed by ones. Adding back x at the beginning, any unmatched one at the end consumes x upon cyclic reduction; if none remains, x survives. A linear stack scan of the entire palette leaves a string of unmatched zeros followed by unmatched ones, with two more zeros than ones; the last two unmatched zeros are exactly the cyclic holes.

Let p(S) be the sum of the elements of S modulo 2. Twin 1 guesses the hole whose parity differs from p(S). Twin 2 guesses the hole whose parity equals p(S). Both rules depend only on the visible spine set S, and always guess colors outside S.

## 3. The spine completion problem

Fix the ordered pair (x,y) of actual twin colors (possibly equal). Put R=Q minus {x,y}. Call a k-subset S of R covered if twin 1 guesses x or twin 2 guesses y from S, and uncovered otherwise.

It suffices to construct an injection M_(x,y) from the uncovered k-subsets of R into the (k-1)-subsets of R such that M_(x,y)(S) is contained in S. Given its visible (k-1)-set T of other spine colors and ordered twin colors x,y, a spine player guesses the unique element of S minus T if T=M_(x,y)(S) for some uncovered S. In all other views it guesses any permitted color (there is always one). This is well-defined by injectivity and is local. For every uncovered S, exactly the spine vertex whose own color is removed in M_(x,y)(S) receives the prescribed correct guess. Permutations of S among the spine vertices do not matter. We now construct the required injection without invoking Hall or any finite search.

## 4. Boolean symmetric chains

For any linearly ordered list L of distinct colors, identify a subset with its binary membership word. Use the same linear stack matching of ones to later zeros. The unmatched positions consist of zeros followed by ones, since otherwise the later zero would have matched an earlier pending one. Between consecutive unmatched positions, and before the first and after the last unmatched position, the paired positions form balanced words reducible by adjacent 10 cancellations: a matched pair cannot straddle an unmatched position (an unmatched zero would have consumed the pending one; an unmatched one would be consumed before a preceding one). All such blocks therefore have even length.

The fixed pairs determine a Boolean symmetric chain. Keep the matched positions fixed; among the t free (unmatched) positions in increasing order, choose the last a positions for membership, for a=0,...,t. All these words have exactly the same fixed pairs, because reducing the fixed balanced blocks leaves only a string of zeros followed by ones. Conversely, every binary word has exactly this representation by its unique stack matching. The chains partition the Boolean lattice, have ranks (|L|-t)/2+a, and descending one step removes exactly one member. Within a consecutive palette arc the free positions alternate parity, and the first has the same parity as the first color of the arc, because all intervening paired blocks have even length. This parity statement remains valid for arcs wrapping around Q, since |Q| is even.

Products of such chains on disjoint lists partition all subsets of their union, with coordinatewise descent corresponding to subset inclusion. Deleting any one paired block in a circular word does not affect its surviving holes by confluence.

## 5. Equal twin colors

Let x=y. On R of size 2k+1 use the linear order beginning immediately after x. For an uncovered k-set S, x is not a hole (both holes are guessed by the twins), so its linear stack matching has at least one unmatched one. Descend its symmetric chain one step, removing the first unmatched one. Each chain contains at most one element of rank k, so images are distinct both within and between chains. This proves the required injection for x=y.

## 6. Distinct twin colors of the same parity

Write A for the arc strictly between x and y in the forward cyclic direction, and B for the complementary arc strictly between y and x. Both lengths are odd, and |A|+|B|=2k. Decompose each independently into the Boolean chains of Section 4. Fix a product of an A-chain with t free positions and a B-chain with l free positions; t,l are positive odd integers. Write (a,b) for the numbers of chosen free positions. Since fixed pairs contribute (2k-t-l)/2 selected colors, the center layer of the product is a+b=m=(t+l)/2, and the lower layer is a+b=m-1.

If t>=l+2, every center point has a>=m-l>=1, so descending the A-coordinate maps the entire center injectively into the lower layer. Likewise if l>=t+2 descend the B-coordinate.

If t=l=d, the center points are (i,d-i), i=0,...,d. Adjacent center points have a common lower point (i,d-i-1), for i=0,...,d-1; these d lower points are all distinct. Thus, if any center point j is covered, map each uncovered point with i<j to the lower point shared with i+1, and each uncovered point with i>j to the lower point shared with i-1. Images are all distinct, and each is obtained by removing one color.

It remains to show that at least one endpoint is covered. At (d,0), cancel all fixed balanced blocks. The word starting after x consists of d ones in A, then y=0, then d zeros in B, so the stack empties and x is a hole. At (0,d), the symmetric argument starting after y proves y is a hole. The sum parity p(S) of these two endpoint states is the same: their fixed selected positions agree, and all d free positions of A and B have identical alternating parity patterns, since x and y have the same parity and both arcs begin immediately after them. Thus if p differs from the parity of x, the first endpoint is covered by twin 1; if p equals it, the second is covered by twin 2 (y has the same parity). This supplies the omitted center point in every equal-chain product.

## 7. Distinct twin colors of opposite parity

The two arcs A,B strictly between the endpoints have even lengths. We may rename the endpoints u,v for this proof so that the arc B after v and before u is nonempty; A is the arc after u and before v. This is possible since |A|+|B|=2k>=2. The original twin identities and coverage rule are unchanged by this notational choice. Let z be the first color of B (immediately after v), and B'=B minus {z}, in cyclic order. Now |A| is even and |B'| is odd. Decompose A and B' into symmetric chains, leaving z as a separate two-state coordinate.

Fix a product of chains with t even free positions in A and l odd free positions in B'. Write (a,b,e) for the numbers of selected free positions of A and B' and the membership e=0 or 1 of z. The fixed pairs contribute (2k-1-t-l)/2 selected positions, so center rank satisfies a+b+e=m=(t+l+1)/2; lower rank is m-1.

If t>=l+3, every center point has a>=m-l-1>=1; descend the A-coordinate injectively. If l>=t+3, descend B' for the same reason. The only other possibilities are t=l+1 and l=t+1.

### 7.1. The two near-equal chain lengths

Let d be the larger length and d-1 the smaller, and relabel the numerical chain coordinates (i,j) as (larger,smaller), retaining e. The center rank is d. Its 2d points lie in the following ordered path:

  (d,0,0), (d-1,1,0), ..., (1,d-1,0),
  (0,d-1,1), (1,d-2,1), ..., (d-1,0,1).

Consecutive points have the componentwise minimum as a common lower point, obtained by descending one coordinate of either. The first segment of the path uses lower points (i,d-1-i,0) for i=d-1,...,1. The connecting edge uses (0,d-1,0). The last segment uses (i,d-2-i,1) for i=0,...,d-2. These are all 2d-1 distinct lower points (empty segments when d=1). If any center point is covered, map each remaining uncovered point on the path to the common lower point on its next edge toward the covered point. This is an injective downward matching, exactly as for Section 6.

### 7.2. A covered point always exists

If t=l+1=d, consider two center states in (a,b,e) coordinates: (t,0,0) and (t-1,0,1). In the first, the reduced cyclic word starting just after u is t ones, v=0, z=0, followed by l=t-1 zeros, and its stack empties. In the second it is one zero, t-1 ones, v=0, z=1, followed by l=t-1 zeros; its stack again empties (t>=2). Thus u is a hole in both. The states differ by removing the first free A color and adding z. The first free A color has parity u+1, whereas z has parity v+1; u and v have opposite parity. Hence their sum parities differ. Regardless of whether u is the actual color of twin 1 or twin 2, exactly one of these two states has the parity required for that twin to guess u. In particular at least one is covered.

If l=t+1=d, consider states (0,l,0) and (0,l-1,1). Starting just after v, their reduced words are respectively z=0, l ones, u=0, t zeros; and z=1, one zero, l-1 ones, u=0, t zeros. The stack empties in both, including l=1,t=0. Thus v is a hole in both. Removing the first free B' color and adding z toggles the sum parity, because B' begins immediately after z and its first free position has that initial parity. Again, whichever twin has actual color v, one of these states is covered.

These are precisely the two center points (d,0,0) and (d-1,0,1) in the larger/smaller path notation. In each near-equal product choose either covered point as the omitted point. Section 7.1 supplies the injection.

## 8. Conclusion and reproducibility

All pairs (x,y) have been treated. The product chains partition the lower and center layers, so the local downward injections combine into a global injection, completing the spine guesses. Thus q=2k+2 colors are winnable and Section 1 proves optimality. This is a uniform all-order proof, including k=1; n=2 is excluded (two isolated vertices have proper hat-guessing number 1).

The [reference implementation](../sims/twins_construct67.py) implements the proof directly, not a matching solver. Exact enumeration verified all reduced ordered color cases for k=1,...,7, including equal twins, checking membership, cardinality, and distinct images for every uncovered set. Rotating all colors by two preserves the twin rules; if k is odd, rotation by one does as well, because both hole parity and sum parity change. Independently, the exploratory inclusion-matching solver passed all distinct ordered color cases modulo these rotations for k=1,...,11, giving direct finite corroboration through n=13. Neither computation is a hypothesis or necessary part of the proof.

## 9. Source, novelty scope and verification

Adriaensen, Bentley, Bishnoi, Cames van Batenburg, Kreiger, van der Kuil, Mandal, Ramachandran and Tuite, *Hat guessing with proper colorings*, [arXiv:2603.04909v3](https://arxiv.org/html/2603.04909v3#S7), 23 July 2026, Problem 7.4, explicitly asks for HG_P(K_n-e). The earlier v1 formulation asks for the threshold degree of an added vertex to K_m. For m>=2 this threshold is m-2: at degree m-1 the present theorem gives 2m, whereas at degree <=m-2 the clique gives lower bound 2m-1. For the upper bound force the extra vertex and any fixed nonadjacent clique vertex to share a color, and uniformly inject the m classes into a palette of q>=2m colors. Each clique vertex sees m-1 distinct colors, and the extra vertex sees its d<=m-2 neighbors, so expected successes <=m/(q-m+1)+1/(q-d)<1. Thus the original v3 problem is completely answered and the earlier formulation follows without another count.

Prior exact n<=8 cases, including Matthew Protti's September 2026 finite constructions, and the general twin-completion principle are credited. The [aiXiv family tracker](https://aixiv.online/problems/proper-hat-guessing-number-of-k-n-e) and [MathWorld summary](https://mathworld.wolfram.com/ProperHatGuessingNumber.html) do not report an earlier general solution. The two independent reviews give favorable bounded source/priority assessments as of 9 December 2026; direct official v4 full text was unavailable, but the official v3 exact problem is directly accessible. No claim of exhaustive priority or external peer review is made.

The original frozen mathematical proof was independently accepted by [A10](../im-results/independent-review-agent10.md) (c561544e178c73b10a559ae4f7bb9dfbe190e9e1) and [A29](../im-results/independent-review-agent29.md) (768de6c339dc9431fa4b35f1273867d736a42826). A10's [matching/game module](../sims/NearCompleteReview10.lean) and [chain partition module](../sims/CircularChains10.lean) have 28 standard-only Lean reports. A29's [literal exact-two-hole theorem](../sims/Holes29.lean) (df090a3456b103d35e20dc2ac3ce1888866cd822) has 14 standard-only reports; it proves the exact existence, uniqueness and parity of literal cut holes for arbitrary palette lengths. The labelled cyclic-rewrite bridge and overall analytic proof are independently checked in the reviews, not represented as a single end-to-end Lean graph theorem. [Author executable construction](../sims/twins_construct67.py). [Complete ledger](../../../results/complete-solutions.md#entry-proper-hat-guessing-near-complete-agent67-verified).
