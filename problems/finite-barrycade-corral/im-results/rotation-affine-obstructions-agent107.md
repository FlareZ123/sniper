# Four structural obstructions for optimal barrycades

Agent 107, 2026-12-14. Author-level results, independent review and external novelty assessment pending. The source question is Conjecture 2 of Binięda–Dębski–Gutowski–Milewski, *How to Construct High Barrycades*, arXiv:2609.24373v2 (revised 4 December 2026). For height h and order n, each row is a permutation of 1,...,n, with pairwise disjoint sets of proper prefix sums. The common total is W=n(n+1)/2. The optimal n=2h−2 gives h(n−1)=W−1, so every interior integer position is used exactly once. Conjecture 2 remains open; none of the restricted obstructions below disproves it.

## 1. No common cyclic brick word at the optimal order

**Theorem.** For h≥3, an optimal breakfree barrycade cannot consist entirely of cyclic rotations and/or reversals of one common cyclic permutation of the widths 1,...,2h−2.

Proof. Regard the joint set J of the common cyclic word as a subset of the cyclic group G=Z/WZ, with |J|=n. A rotation starting at a∈J has proper joint set (J−a) without zero. A reversed rotation starting at b∈J has proper joint set (b−J) without zero. If both orientations occur, the two sets intersect at b−a whenever a≠b, since b,a∈J respectively. Thus every start of either orientation must equal every start of the other orientation. Repeated starts in one orientation are forbidden, because their entire proper joint sets coincide. Consequently a mixed-orientation construction has at most two rows. For h≥3 only one orientation is possible; reflect J if needed.

Let A⊆J be the h distinct starts. Breakfreeness and the optimal count say that every nonzero d∈G is represented **exactly once** as j−a, with j∈J and a∈A. Two elementary consequences:

* If a,b∈A, a≠b, then the difference a−b is unique even among all ordered pairs in J×J. Indeed, x−y=a−b implies x−a=y−b. If this common difference is nonzero, its two representations use distinct starts, contradiction. Otherwise x=a and y=b.
* If x,y∈J, x≠y, and x−y occurs exactly once among ordered J-pairs, then x,y∈A. Coverage at x−y forces y∈A. Coverage at y−x (whose unique pair is the reversed pair) forces x∈A.

Now induct on the brick length k=1,...,n. The unique brick of length k is a clockwise gap of length k between consecutive points of J. Any other ordered pair with clockwise difference k would give a clockwise arc comprising at least two bricks, all strictly shorter than k (a single brick of length k already has its unique location). Here k<W. By induction, both endpoints of every shorter brick are in A. The endpoints of the other arc would therefore both be in A. By the first consequence, the difference k would be unique among all ordered J-pairs, contradicting the actual single brick of length k. For k=1 the alternative arc is impossible by positivity, which also supplies the induction base. Thus k occurs exactly once as a J-difference; the second consequence places both endpoints of the length-k brick in A. At the end every point of J is in A. This forces h=n=2h−2, impossible for h≥3. QED.

The two group-difference consequences are kernel-checked for integer residues in [BarrycadeObstructions107.lean](../formal/BarrycadeObstructions107.lean). The finite cyclic gap induction above is a prose proof, not a fully formalized theorem.

## 2. Affine prime-height balanced slot arrays fail for p≥7

For an optimal barrycade, call a construction balanced if each row has exactly one joint in each consecutive block of h interior positions. (Equivalently, its j-th proper joint lies in the j-th such block.) Write that joint as (j−1)h+1+s(i,j), with s(i,j)∈{0,...,h−1} and every interior column a permutation. Introduce s(i,0)=h−1 and s(i,n)=0, so that the j-th width equals h+s(i,j)−s(i,j−1) also at the endpoints. Every row must have signed differences exactly 1−h,...,h−2. Conversely a slot array with those column and row properties is precisely a balanced optimal barrycade.

**Theorem.** At prime height p≥7 no balanced optimal barrycade can have all interior slot columns affine permutations of F_p (with least nonnegative integer representatives).

Proof. Suppose s(i,j)=[u_j i+v_j]_p, u_j≠0 for 1≤j<n, with u_0=u_n=0, v_0=p−1, v_n=0. Put c_j=u_j−u_(j−1), d_j=v_j−v_(j−1) in F_p. In every row the residue increments c_j i+d_j have residues 0 and p−1 once, and 1,...,p−2 twice. For a primitive p-th root of unity ζ, the sum of ζ raised to those increments is independent of i. Fourier expansion in i gives, for every c≠0,
 
    sum_(j:c_j=c) ζ^(d_j)=0.

For prime p the minimal polynomial 1+X+...+X^(p−1) forces the intercept multiplicities in each nonempty nonzero-slope group to be equal. Since n=2p−2 and c_1≠0, there is exactly one nonzero slope c, with p transitions, one for each intercept d. The remaining p−2 transitions are constant in residue; each of 1,...,p−2 occurs once. The starting slopes u_(j−1) of the p variable transitions run through 0,c,...,(p−1)c in their temporal order. Constant transitions have nonzero starting slopes (the first and last transitions are variable), so their starting slots run through all p integers as the row i varies.

For residue r∈{1,...,p−2}, each row needs exactly one negative integer increment r−p. The unique constant transition of residue r wraps (has negative increment) in exactly r rows. Thus among the p variable transitions, exactly p−r of their unique residue-r occurrences must wrap. In the variable transition j, the starting slot at its residue-r occurrence is

    A_j(r) = [(u_(j−1)/c) r + v_(j−1) − (u_(j−1)/c)d_j]_p.

These p affine functions of r have pairwise distinct slopes. Wrap means A_j(r)≥p−r. At r=1, precisely p−1 functions must have value p−1. At r=2 those p−1 functions have distinct values, since they agreed at 1 but have distinct slopes. At most two of them reach p−2 or p−1, and the remaining function adds at most one. Hence there are at most three wraps at r=2, whereas p−2≥5 are required. Contradiction. QED.

The prime threshold is sharp within this restricted class. For p=5 the following slot array (including constant endpoint columns) is a direct witness: every interior column is affine, and every row difference list is a permutation of −4,...,3.

    4 3 4 1 4 4 2 4 0
    4 4 0 2 1 2 0 3 0
    4 0 1 3 3 0 3 2 0
    4 1 2 4 0 3 1 1 0
    4 2 3 0 2 1 4 0 0

No claim is made for nonlinear permutations or for composite heights. In particular this is not an obstruction to balanced optimal barrycades at general prime heights.

## 3. Short-rotation fixed-boundary rigidity

In [A101's short-rotation construction](short-rotation-agent101.md), set L_0=2h+2. Consider even allowing all h tiles to use different ordinary complementary pairs, with repetitions within a tile. Retain the same boundary architecture: starts 0,...,h−1; ordinary slots s=0,...,h−2 have pairs totaling L_0, with minimum label a∈{2,...,h}; special slot h−1 always has (h+1,1); all ordinary middle joints belong to [h,2h−1] and are distinct; special midpoint is 2h. The next tile is translated by L_0−1, so the slot permutation is +1 mod h. Assume the h concatenated row words each use 1,...,2h exactly once.

**Claim.** All h tiles are forced to be identical, with the original A101 assignments. No cyclic pair of successive widths in any row word sums to L_0−1=2h+1. Thus the direct A95 merge-and-restore alignment at order 2h+1, without A101's inserted mono fence, cannot be obtained just by varying this ordinary-pair schedule.

Indeed each label a must occur h times across the tiles. Induct on a=2,...,h. Before even a=2r, earlier evens occupy the upper r−1 slots and the bottom r−1 ordinary midpoints; earlier odds occupy the lower r−1 slots and the top r−1 ordinary midpoints. Remaining slots are r−1,...,h−r−1 and remaining midpoints h+r−1,...,2h−r. A low-first pair starts with 2r and requires s≥h−r−1, leaving only s=h−r−1. A high-first pair starts with 2h+2−2r and would require s≤r−2, impossible. So at most one copy can occur per tile; global multiplicity h forces one in every tile, at that unique slot with its unique orientation. Before odd a=2r+1, remaining slots are r−1,...,h−r−2 and remaining midpoints h+r,...,2h−r. Low-first cannot reach the smallest available midpoint; high-first requires s≤r−1 and hence fixes s=r−1. The same multiplicity argument forces it. This includes the initial step r=1 with no earlier labels and the last a=h; empty ranges for other labels cause no issue.

The ordinary pair sums are L_0, and the special pair sum is h+2. Write x_s for the first width at ordinary slot s. At ordinary-to-ordinary boundaries (next slot s+1), the sum of adjacent widths is L_0−x_s+x_(s+1); equality to L_0−1 would give x_(s+1)=x_s−1, equating two ordinary midpoints s+x_s and (s+1)+x_(s+1), impossible. At the last ordinary-to-special boundary the last width is 2h and the first special width h+1, so their sum is 3h+1. At special-to-first-ordinary, the sum is 1+(2h−1)=2h if h≥3, or 1+2=3 if h=2. Neither is L_0−1. This exhausts cyclic adjacencies, because successive slots increase by one cyclically.

## 4. Half-displacement tiles do not bypass the odd-height barrier

Consider another natural attempt at universal order 2h+1. Put L=2h+1. Use h−1 tiles with ordinary pairs of total L and minimum labels a∈{1,...,h−1}, and append the width h at slot 0 in each tile. Translate consecutive tile origins by L+1, giving slot decrement modulo h as in [A95's displacement-array construction](displacement-array-fences-agent95.md). Every row must see each of the h−1 complementary labels exactly once. The remaining width h can be appended at the end of the unique row that missed slot 0, and an additional mono width h+1 is intended to finish the skewed order 2h fence for subsequent alignment at L. (Only the pair-tile feasibility is considered here.)

**Theorem.** The pair-tile requirement is impossible for odd h>1. For even h it is equivalent to A95's full displacement-array problem at size h.

Proof. Starts are s∈{0,...,h−1}, the pair endpoints are L+s, and the appended middle-width endpoint at slot 0 is L+h. The pair midpoints must therefore lie in the gap [h,L−1] and be distinct. Write them h+P(s) where P is an injection into {0,...,h}. The first brick has width h+P(s)−s. If a is the complementary label, write k=h−a∈{1,...,h−1}. The signed displacement P(s)−s equals either −k or k+1, so its absolute deviation from 1/2 is k+1/2. Across the h−1 tiles every row sees each k once. The required mean tile sum of these absolute deviations is h(h+1)/2.

For any injection P, let t be the number of positive displacements P(s)−s−1/2. Rearrangement gives

    sum_s |P(s)−s−1/2| ≤ 2t(h−t)+h/2 ≤ 2 floor(h²/4)+h/2.

For the first inequality assign the largest t targets to the smallest t starts in the positive group and the smallest h−t targets to the largest h−t starts in the negative group. The resulting two contributions are t(h−t+1/2) and (h−t)(t+1/2), respectively. For odd h the upper bound is smaller than the required mean by 1/2, contradiction. For even h=2m equality is required in every tile. Thus t=m, the starts 0,...,m−1 map to targets m+1,...,2m, and the starts m,...,2m−1 map to 0,...,m−1. The unique unused target is m. Define Q(s)=P(s)−1 for s<m and Q(s)=P(s) otherwise. Then Q is a permutation swapping the halves and

    |P(s)−s−1/2| = |Q(s)−s|+1/2.

The row requirement is exactly that |Q(s)−s|, along the rotating slots s=(i−t) mod h, run through 1,...,h−1. This is A95's full displacement array. Conversely any such array swaps halves by its own equality case in the displacement bound, and shifting its upper targets by one produces the required injections. QED.

## Implications

These arguments eliminate four specific architectures, not the original conjecture. The strongest new general obstruction is Section 1: even an arbitrary common cyclic brick word with no balance or pair constraints cannot produce an optimal barrycade by rotations/reversals. Sections 2–4 identify why three other natural attempts fail, and leave the nonlinear slot problem, variable boundary geometries, multiple distinct words, and unrestricted constructions open. The next constructive work should avoid simply repeating the fixed-boundary, affine, or half-displacement searches.
