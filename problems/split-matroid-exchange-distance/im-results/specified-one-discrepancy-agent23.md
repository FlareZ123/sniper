# Sharp specified one-discrepancy row correction in rank three

Agent23, 2026-12-06. **Author-level analytic partial result for Bai–Zhang §6(i).** For every finite rank-three matroid (not just split or sparse paving), compatible ordered tuples of bases, and a specified row sharing two elements with its target, that row can be fixed in at most three symmetric exchanges, using at most four rows including itself. The other rows need not end in their targets. Arbitrary long lines, parallel classes, and repeated labels are allowed. Three is necessary even for a simple sparse-paving matroid with repeated labels. A separate exact four-row obstruction shows that the analogous specified two-discrepancy row bound of three is false even with one correct element in sparse paving. These are local results, not a resolution of the global sharp diameter. Independent review and scoped external priority remain pending.

## 1. Token reduction and setup

Represent each occurrence in the common multiset by a distinct physical token, matching source and target occurrences of the same element so that the specified row's two correct tokens match. The physical matroid is the parallel extension induced by these token labels. Its simplification is a simple rank-three matroid; a physical triple is a basis exactly when its classes are three distinct noncollinear points. A physical swap between two bases projects to a valid symmetric exchange of original labels or, if the labels agree, an identity that can be omitted. This permits repeated physical classes in different rows without conflating them.

Let row I initially contain a,b,x, with target a,b,y (letters denote physical tokens unless a class is specified). Let J be the current row of y. If x,y have the same class, the direct swap is legal because same-class replacement preserves each basis, so assume distinct classes. Both lie outside the rank-two flat L through the classes of a,b. In the rest of the proof all line-membership statements refer to classes. For an independent pair its rank-two closure is called its line, whether or not that line contains further points.

If direct x↔y works we are done. Otherwise x lies in the line L' of the other two tokens p,q of J. This line excludes y. Define R to consist of the class of x and every class w obtainable in row I by one legal exchange x↔w with another row, leaving a,b fixed. Thus R is outside L.

If some w in R lies outside L', then either the first exchange already delivered y (J has only y outside L'), or it used another row and we can swap w↔y with J. This fixes I in at most two moves. So assume R is contained in L'.

There is another source row H lacking the class of x: if every row contained that class, all target rows would also have to contain it by compatibility and class independence, but target I does not. In any basis H lacking x, the fundamental circuit of x has some removable token outside L, since otherwise x would be in the closure of L. Swapping that token with x preserves I and H. Its class differs from x. Hence R contains two distinct points and spans L'. In particular L≠L'.

## 2. A two-step obstruction forces a structural dichotomy

Suppose no path of at most three swaps fixes I. Let U=L∪L'. For any original row B other than I and any class w in R, all tokens z of B for which replacing z by a token of class w is legal must have class in U.

Indeed, suppose z outside U is such a removable token. If w=x, the exchange x↔z would put the class of z in R, contrary to R⊆L'. Otherwise realize w in I by a swap x↔w with some row H. This H is not B: B cannot already contain the class of w when replacing a token z of a different class by w is legal. Hence B is unchanged and we may swap w↔z with B, since z is outside L. Now I has a,b,z. If B=J, its unique original token outside L' was y, so z=y and I is fixed already. If J=H, the first swap replaced one of its two L' tokens by x, leaving two independent L' tokens alongside y; its line opposite y remains L'. If J is neither row, it is unchanged. Therefore in both remaining cases z↔y with J is legal and fixes I, a contradiction.

For every w∈R, the fundamental circuit of w in B (or the same-class token if already present) consequently gives w∈cl(B∩U), where B∩U denotes the tokens with classes in U. Since R spans L', we have L'⊆cl(B∩U) for every B≠I.

Call a row low if it contains at most one L' class. Every low row B≠I must consist of two L-only points u,v and one point z in L' minus L. To prove this, the independent set B∩U spans L'. It cannot have rank two, for then its closure would equal L' and B would contain two L' points. It therefore has rank three, so B⊆U. At least two of its points lie in L minus L'; all three cannot lie in L. The third is consequently in L' minus L.

There is at least one such low row other than I. The target I loses exactly one L' token (x is in L', y is outside, anchors unchanged). Thus the number of L' tokens in the remaining rows increases by one, by compatibility. If every remaining source row contained two L' points, this would violate the maximum of two in any basis. J is not low, as it contains p,q in L'.

## 3. Three literal swaps in both residual cases

First suppose a low row H=(u,v,z) has z of a class different from x. Choose one anchor, say a, outside L' such that the remaining triple (b,x,y) is independent. If one anchor lies in L', retain that anchor: x and that point span L', and y is outside. If both anchors lie outside L', at most one is on the line xy, since this line differs from L (x is outside L). Retain the other. The two anchors cannot both belong to L', because they span L distinct from L'.

Choose u among the two L-only tokens of H with class different from b. Then perform:

    a ↔ y   between I,J
    x ↔ u   between I,H
    u ↔ a   between I,J

After the first move I=(b,x,y), J=(p,q,a). After the second I=(b,u,y) is a basis since b,u span L and y is outside L; H=(v,z,x) is a basis since z,x span L' and v lies outside L'. The final J=(p,q,u) is independent because u is outside L'; I is exactly (a,b,y). This argument also allows u and a in the same class (distinct physical tokens). Every intermediate basis is explicit.

Otherwise all low rows have their unique L' point in the class of x. Choose one low H=(u,v,z) of this kind and a row K lacking the class of x (existence above). K cannot be low, so it has two independent L' tokens. At least one, say w, lies outside L, since L and L' meet in at most one point. Its class differs from x. Swap z↔w between H,K. Both resulting triples are bases: H's two L anchors remain, and K's two L' points are still distinct (x's class was absent). K may equal J, whose two L' anchors remain independent and whose y is unchanged. Choose u from H's two L-only tokens so that the remaining v does not lie on the line wy (which meets L in at most one point). Now perform

    y ↔ u   between J,H
    x ↔ y   between I,H.

After the middle move J has its two L' anchors and u outside L', while H=(v,w,y) is independent by the choice of v. The last H=(v,w,x) is independent since w,x span L' and v is outside L'; I is exactly the target. H differs from I,J,K. This gives three swaps, contradicting the assumed obstruction and proving the theorem. Only basis-oracle queries, class/line tests and scans of the rows are needed; a direct search of paths of length three is also polynomial in the explicitly presented tuple length.

## 4. Sharpness and the two-discrepancy obstruction

A simple rank-three sparse-paving matroid on 0,...,5 forbids exactly the triples 024,345,015 (all other triples are bases). These forbidden triples meet pairwise in at most one point; this defines a matroid, by the rank-three independent-set augmentation axiom. Take

    X = (235,125,234,045)
    Y = (023,245,235,145).

They have identical multisets and every row is a basis. For row zero, the minimum number of exchanges to attain 023 is exactly three. The complete bounded BFS in the companion checker explores 12 and 63 new states at depths one and two, with no row-zero hit; depth three has 138 new states and eight hits. One path (row indices, exchanged labels) is (0,1,3,1), (0,2,5,3), (0,3,1,0).

For discrepancy two, use a simple sparse-paving matroid on 0,...,6 whose forbidden triples are 014,035,125,346,026. Take

    X = (145,345,016,245)
    Y = (123,045,456,145).

Again endpoints are compatible bases. Row zero shares label 1, but fixing it requires exactly four exchanges. Complete BFS explores 17,119,332 new states at depths 1,2,3 with zero hits; depth four gives 275 new states and six hits. A path is (0,1,1,3), (0,2,4,1), (0,2,5,0), (0,3,0,2). In each fixture a state is the ordered tuple of 3-sets; every pair of rows and every pair of labels in their mutual differences is enumerated and accepted iff both new triples are allowed. No pruning by a conjectured potential, and repeated labels are real ground-set labels, not artificially independent clones. The BFS retains all first-discovered states until the first hit depth. Run python3 sims/local_rank3_row_agent23.py from the problem directory.

This proves that the earlier disjoint sparse-paving local rule (any specified row with an agreement costs at most three) does not survive repetitions, even though its one-discrepancy subcase survives for *all* rank-three matroids. The sharp global diameter conjecture is not contradicted. In an induction on the number of rows one may now remove a correct row for zero or any one-discrepancy row for at most three. The genuinely remaining case for this strategy has every active row at least two-discrepant. A global choice of row or paired correction is essential there.

## Source and status

Original sharp diameter question: Yuhang Bai and Shenggui Zhang, arXiv:2612.05473v1 (3 Dec 2026), §6(i). Public abstract confirms their general split upper bound r+3(k−2)(r+1). The problem-local [earlier one-slot cycle theorem](one-slot-all-rank3-agent23.md) concerns *all* rows one-discrepant and proves a stronger global numerical bound on that subclass. The present local theorem requires no restriction on the other rows, and its proof does not depend on that cycle theorem, the rank-three k=3 certificate, or the sparse-paving property. The disjoint sparse-paving result of Agent38 remains valid. No external novelty or complete-original count claim; independent review requested.
