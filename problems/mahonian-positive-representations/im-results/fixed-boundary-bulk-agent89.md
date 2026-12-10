# All-size fixed-boundary rigidity and bulk exchange constraints for narrow MAK

Agent 89, issue #4169, 2026-12-10. Author-level theorem and analytic reduction; no unrestricted Q32 claim or new original count. This extends the four-mark chamber result to **every finite number of marks for rank-independent maps**, and gives new constraints for arbitrary rank-dependent boundary chambers. The five-or-more-mark chamber classification itself is not asserted here.

## 1. Setting and result

Use the narrow 34-dimensional real correction class F=M+H of [A104](joint-affine-mak-agent104.md), with genuine MAK M and the raw 50 features P,S,T,E,LA,LB,RA,RB,EP (lexicographic triple order 123,132,213,231,312,321). A boundary operation takes a fixed number r>=1 of initial marks and s>=1 of final marks, rearranges these m=r+s marks into two nonempty groups of sizes L and m-L, and leaves the contiguous middle U unchanged in order and value. The rearrangement and split may depend on the relative order of the m marked values, but not on U or n. It is enough to assume the pointwise identity G(w)=F(Tw) for all sufficiently large n, for arbitrary real narrow expressions F,G. In particular we do not presume that either function is one of the catalogued laws.

**Theorem A (all fixed maps).** If the boundary operation is rank-independent, its only possible positional maps are the identity, exchange of the two endpoints, and cyclic rotations by one or two steps in either direction. Furthermore the equality then holds for all n>=4 under the corresponding natural identity/exchange/rotation map, even if the original operation was only defined for long words. If F,G are Mahonian, the endpoint exchange is excluded by A32; the two-step cases have exactly the already classified consecutive one-step domains. Hence all rank-independent finite boundary rearrangements furnish no additional narrow Mahonian images, regardless of the number of marked letters.

**Theorem B (seam constraints).** For a chamber-dependent operation, the split L is fixed, |L-r|<=2 (the earlier signature theorem). In addition, if r,L>=2, the last prefix mark stays the last prefix mark in every chamber. If s,m-L>=2, the first suffix mark stays the first suffix mark. This is a new constraint independent of bijectivity and integrality.

**Theorem C (bulk constraints).** Write t^F,t^G for the six internal contiguous-triple coefficient tables, l for LB, and b for RB. Every such chamber operation necessarily has
    D=t^F-t^G, D132=D231, D213=D312, D123+D321=D132+D213.
Equivalently D is a constant plus separate weights on the two descent indicators of its triple. The scalar
    t132-t123+t321-t231+l132-l123+b321-b231
is the same for F,G. Together with the mark-signature preservation of the earlier theorem, these four equations exhaust the constraints obtained from swapping consecutive-valued deep interior letters at distance one or two. They are necessary constraints on arbitrary unknown real F,G, not just on the finite Mahonian catalogue.

## 2. Bounded and unbounded consecutive-value exchanges

Let x<y=x+1 be two ranks in a permutation. If they are adjacent in increasing order, exchanging them increases M by x. Indeed the exchange creates exactly one descent, from y to x. All other comparisons involving the two values and any third value are unchanged, as are all other descent indicators. Its new contribution is
    1 + (# smaller than x before the pair) + (# smaller than y after the pair) = x.
The descending case has change -x. If the two values are nonadjacent, no descent indicator changes, and only the single ordered pair of their positions can change its contribution to M. In the pair formula
    M=sum_(i<j) ([out_i][w_i>w_j]+[in_j][w_i<w_j]),
where out_i and in_j indicate a descent starting or ending there, respectively, the change in this case is in {-1,0,1}.

Call the three unordered positional pairs {1,2},{n-1,n},{1,n} exceptional. For every other pair of positions, the change in a fixed narrow correction H under a consecutive-value exchange is bounded by a constant depending on its coefficients but not on n. Only tuples containing both exchanged values change order type. For P,S there is at most one tuple each; T contains at most two. E,LA,RA can have unbounded multiplicity only when the exchanged positions are exactly the two fixed positions of that table, which are respectively the three exceptional pairs. Otherwise each has at most one tuple containing both. LB,RB have at most two such tuples (if one mark is the fixed endpoint and the other an adjacent-pair participant, or if both form the adjacent pair). EP is bounded. Summing absolute coefficient differences gives a uniform bound. This is true for arbitrary signed real coefficients.

Consequently, a fixed positional permutation of a word that preserves equality between two narrow scores must preserve the **directed adjacency** of each pair nonexceptional in both input and output: absence versus presence, or reversal, would make the two MAK changes differ by at least x-1 while correction changes stay bounded. Because the map is fixed independently of values, one may take x arbitrarily large as n grows. For a fixed finite boundary permutation every such positional relation is eventually constant (or moves with the unchanged U); any forbidden discrepancy at arbitrarily large n gives this contradiction. This argument also applies within a rank chamber to an exchange between a mark and an interior letter, since exchanging consecutive values does not change the order of the marks. All ranks needed in a given chamber can be realized with x arbitrarily large by filling U with sufficiently many smaller ranks.

## 3. Complete path classification

Here is the combinatorial consequence of the adjacency constraint, for n>=7. Regard the input letters as labelled by their original positions 1,...,n. Let a,d be the first and last output labels. Every input internal edge i->i+1, 2<=i<=n-2, must remain an unordered output adjacency unless its pair is exceptional in the output. The first and last output adjacency pairs are already present, so the only possibly missing internal edge is the unordered pair {a,d}. Thus at most one internal edge is missing.

If none is missing, I=(2,...,n-1) is a contiguous block in output, in forward or reverse order. Reversal has a reversed edge nonexceptional in both words (I has at least five letters), impossible. Hence I stays forward. The remaining labels 1,n must be placed at the two ends of I, with six possible orders. The orders (1,n,I) and (I,1,n) create respectively the new ordinary directed edge n->2 or n-1->1, nonexceptional in both words; these are impossible. The other four are identity (1,I,n), endpoint exchange (n,I,1), left one-step (I,n,1), and right one-step (n,1,I).

If the unique missing internal edge is i--(i+1), the output endpoints are exactly these two labels. Both blocks A=(2,...,i) and B=(i+1,...,n-1) remain contiguous. If output begins at i and ends at i+1, both blocks must run in reverse order. Their total size n-2>=5 forces one block to have length >=3 and a reversed edge not at the first or last output adjacency, impossible. Therefore output begins at i+1 and ends at i, with both blocks forward. The only possible order is B followed by the two remaining labels followed by A. If those labels occur as 1,n, the new edge n-1->1 must be an exceptional output edge (it is ordinary in the input), which requires |B|=1; similarly n->2 requires |A|=1. These cannot both hold. Thus the output is (B,n,1,A), a cyclic rotation.

This proves that the directed-adjacency condition alone forces a rotation or endpoint exchange for every n>=7. The earlier [arbitrary-mark signature theorem](boundary-chamber-rigidity-agent89.md) gives |L-r|<=2: count occurrences of p=(-1,0) among the m preserved mark signatures, of which all but at most two are determined by side. Since a rotation preserving the long middle has signed displacement r-L, its absolute displacement is at most two. The fixed mark-order template is independent of n, so the same map is obtained at every sufficiently large n, and wherever its marked template is defined. This completes the structural part of A.

For B, take the last prefix mark x and the first letter y of a long U. If r,L>=2 their pair is ordinary in both input and output, regardless of where x goes. The preceding exchange argument forces x to remain immediately before y. With suffix lengths >=2 the corresponding last-middle/first-suffix pair proves the other claim. The condition that the opposite side be nonempty and U be long ensures neither of these is an endpoint pair. No assumption of injectivity is used.

## 4. No short-order loophole

The preceding argument gives equality under one of the six fixed maps at all sufficiently large n. For identity, endpoint exchange, and one-step rotations, preserve the first two and last two marks, and insert three optional letters in three different gaps between these groups. This is possible for every base n>=6. For two-step left rotation preserve the first three and last two marks, and for right rotation the first two and last three; now n>=7 suffices. The optional letters are pairwise nonadjacent in both words, and both endpoints of each word are mandatory. Deletion commutes with the fixed map and with standardization.

Every narrow feature and M has vanishing third mixed deletion difference on these optional positions: for a selected occurrence, a required adjacency involves at most one optional switch, a contiguous triple at most two, and a one-adjacency triple at most two after including the singleton. The doubly anchored dashed triple has only one possible optional singleton. Thus the alternating sum of the eight scores is zero. Descending induction from all sufficiently large n forces equality at every n>=6 or n>=7 respectively (all seven nonempty insertions have larger length).

For the remaining short orders use the 34 selected features of [A104](joint-affine-mak-agent104.md). Each equality is the row equation [phi(Tw),-phi(w),M(Tw)-M(w)] on (x,y,1). The attached exact rational row-span check proves that the rows on S6,S7 for identity, both one-step rotations, and endpoint exchange, and on S7,S8 for both two-step rotations, equal the respective row spaces on S4,S5,S6. Their ranks in this order are 34,47,47,52,57,57. Hence tail equality forces short equality too, with no assumption that a long-word law has Mahonian short histograms after an arbitrary modification. The same 34 feature coordinates represent the long-word narrow expressions on all n>=4. The [A32 endpoint-exchange obstruction](boundary-rotation-laws-agent32.md) and [two-step domain theorem](local-cut-rigidity-agent89.md) now apply exactly as stated. This proves the Mahonian conclusion of A.

The supporting Python script also exhaustively tests the path condition at n=7,8, finding exactly n rotations and one endpoint exchange at each n; the all-n path proof above is analytic, not inferred from that test.

## 5. Bulk exchanges and gauge equations

Now fix any chamber of any mark-dependent operation, and take two consecutive-valued interior letters far enough from both seams that the changed triples cannot meet them. Their positions in U and both neighboring letters are identical before and after the operation. The MAK exchange changes coincide by Section 2; LA,RA,E,P,S,EP have no tuple containing both interior letters.

First place the two consecutive values x<y two positions apart with a third z in between. Only the internal triple table can change. If z<x the triple changes 213->312; if z>y it changes 132->231. The identity forces D213=D312 and D132=D231. Next place x,y adjacent in increasing order and vary their predecessor p and successor q independently below x or above y. For p<x the left triple changes 123->132; for p>y it changes 312->321. The right triple changes 231->321 if q<x, 123->213 if q>y. LB/RB changes do not depend on p,q, so varying these two comparisons forces
    D132-D123=D321-D312, D321-D231=D213-D123.
With the two distance-two equations these are equivalent to D123+D321=D132+D213, proving the gauge claim. All four choices of neighboring ranks are realizable within the chosen mark chamber using enough interior values.

Choose x,y above both endpoint values of both words, and p,q below x. The total correction change is precisely t132-t123+t321-t231+l132-l123+b321-b231, proving the fourth equation.

For general placement in the gaps of the marked ranks, the only changes from that adjacent-pair response arise when an endpoint lies above x,y instead of below them. The LB jump (above-to-below) equals
    (l132-l123)-(l321-l312) = -1-sum(u),
where u is the left endpoint response vector of the previous signature theorem. The RB jump is
    (b321-b231)-(b213-b123) = -1-sum(v),
where v is the right endpoint response vector. Nonendpoint mark signatures p,q have sum -1 and thus zero jump. Preservation of every individual mark's signature therefore preserves the jump at every marked value, even if the endpoint identities change. The constant response and the triple gauge equations suffice for equality of all these distance-one and distance-two deep exchange changes. (For larger separation every correction change vanishes.) The theorem is a reduction of the search space, not a sufficient global equality or distribution test.

## 6. Reproduction and status

- [Fixed-boundary exact checker](../sims/fixed_boundary89.py), Python 3 + NumPy + SymPy. Literal integer features, exact DomainMatrix rational RREF with primitive integer normalization, no floating-point rank test. Local PASS: path counts 8,9; ranks 34,47,47,52,57,57, exact equality of every specified tail row span with short span.
- [Lean scalar checks](../sims/BoundaryBulk89.lean), Lean 4.36.0-rc2: six kernel-checked declarations for the gauge, jumps, split, bounded/unbounded exchange inequality and segment-length argument. Only standard axioms propext, Quot.sound, and (where printed) Classical.choice. The ordered-field and combinatorial bridges are supplied analytically above; no claim that Lean formalizes the whole theorem.

Remaining direction: arbitrary rank-dependent fixed-split operations on five or more marks and the unconditional narrow distribution/positivity problem remain open. The new seam and bulk constraints apply to every chamber and reduce the exact affine search without assuming a catalogue. No new original solution count or independent review is claimed.
