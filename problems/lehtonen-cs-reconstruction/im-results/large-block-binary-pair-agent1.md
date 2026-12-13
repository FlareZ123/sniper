# Exact binary strong mixed (a,2) threshold for every a >= 5

Agent 1, 2026-12-13. **New author-level companion theorem.** Independent mathematical review and scoped external priority pending; no additional original problem count. This completes the binary case of [the all-size large-block–pair theorem](large-block-wrong-pair-agent1.md), exact blob a57f26f1c95d0e78fd763e56920cbca5bc2aea6d. Unlike weak reconstruction, the binary strong threshold is strictly above visibility.

**Theorem.** For a>=5 and k=2, every cs-determined f:A^n -> B is strongly reconstructible from its mixed (a,2) identification deck whenever n>=2a. In fact every arbitrary g with the same unlabeled deck satisfies g=f. For nontrivial B the universal bound is exact: at every admissible a+2<=n<2a there are counterexamples.

Together with the companion theorem for k>=3, this gives exact universal strong thresholds 2a for k=2 and (a-1)k+1 for k>=3, all a>=5. The proof for k=2 below is independent of the order-gluing and correct-pair strong theorems; it uses only the elementary pair-replacement geometry (reproved) and the capacity-exchange idea.

## 1. Sharp lower bound: majority versus a projection

For n<=2a-2 choose a binary word whose two counts are both <=a-1. It is invisible to every mixed card. A constant f and g differing only there have equal decks but cannot be similar.

At n=2a-1 let f be Boolean majority (value 1 iff the number of ones is >=a) and g(x)=x_i for a fixed coordinate i. In every mixed (a,2) card of f the actual large block has weight a, greater than the total n-a=a-1 of all other variables. Thus that card is simply the projection onto its large-block variable. Every card of g is also a projection, onto the quotient variable containing i. All projections of the same arity are equivalent up to permutation, so the unlabeled decks agree. But f depends essentially on all n coordinates whereas g has just one essential coordinate, so they are not similar. This obstruction is different from the symmetric weak lower examples.

## 2. Weighted count overlaps and an analytic stock bound

A binary cs-determined function is symmetric here, because at most one label can be a singleton. Write F(t) for its value at a word with t ones, 0<=t<=n. On any card of g choose marked weights a and 2 on distinct physical quotient slots; every other slot has weight 1. Equal decks provide such a representative. Every word is visible for n>=2a: one of its label classes has size >=a, and after selecting a monochromatic a-block there are n-a>=a>=5 points, so a disjoint monochromatic pair exists.

Assume first
    n >= max(2a,a+8).
For a wrong pair mark, compare with a card having the same actual large block and a disjoint pair made of two unmarked free points. Such points exist because n-a>=8. Section 1 of the companion manuscript proves directly that the joined weighted profile either is pure ((a,2),(2,a),(2,2)), or can be oriented with special source weights a,2,2 and r<=3 unit weights, one distinguished slot (2,1). Its special mass W is <=a+7, so n>=W+1.

We record the binary version of the unit transfer. For 2<=t<=n-1, put counts t,n-t on labels 1,0. A transfer of one from label 1 to 0 can be effected by moving the (2,1) slot from label 1 to label 0 and compensating common-unit counts. The capacities for the other slots are c_1=t-2,c_0=n-t-1. If weights a and 2 fit within them, the remaining r special unit weights fit by total mass, since c_1+c_0=n-3>=W-2. The two assignments have identical target counts, hence F(t)=F(t-1). For binary functions no singleton-order condition is needed, even at the endpoints 1,n-1. This is the same-target exchange of the companion manuscript.

If either capacity is >=a, these two weights fit: if the other capacity is >=2 put weight 2 there, otherwise the large capacity is >=n-4>=2a-4>=a+2, since the assumed stock gives n>=a+8 and a>=5 (for a=5 the direct bound n-4>=9 also suffices). Thus every t with t>=a+2 or t<=n-a-1 in the allowed range yields the unit equality.

* If n>=2a+2, those two ranges cover every 2<=t<=n-1. Hence F is constant on the interior 1,...,n-1, i.e. depends only on support.
* If n=2a, F is constant on each of L=[1,a-1] and H=[a+1,2a-1], with a separate value M at a.
* If n=2a+1, F is constant on each of L=[1,a] and H=[a+1,2a].

The last two cases are possible under the stock bound only for sufficiently large a. We denote the corresponding constant values also by L,H,M. The endpoints 0,n may be arbitrary and are never changed by re-marking.

## 3. Global rigidity of the two narrow central regimes

Suppose a nonpure comparison occurs, so the conclusions of Section 2 hold. If the interior is constant, all marked evaluations preserve support and g=f. Otherwise we prove every selected large mark is correct, after which the pair marks do not matter.

### n=2a

The marked weight-a variable is the only quotient variable of weight >=a, and the sum of all other weights is exactly a. Thus on a mixed quotient labeling the evaluated count equals a iff the ones or zeros consist of the sole large-mark variable. Otherwise the value is L when that variable is zero and H when it is one.

Consider a physical singleton word {i} and its complement, in any card where i is free. The ordered pair of their g-values is (M,M) if i has the large mark, (L,H) otherwise. Unless all interior values are equal, these pairs differ. Therefore if i carries a large free mark in any packing, it carries that mark in **every** packing where i is free. Call such i an anchor. There is at most one anchor, since any two points can simultaneously be free (n>=a+4).

If L!=H, an anchor i is impossible: choose j!=i and a packing where i,j are both free. For the word with ones {i,j}, the value and complementary-word value are (H,L). In a packing where {i,j} is the actual pair, the corresponding pair is either (M,M) or (L,H), never (H,L).

If L=H=C!=M, every two-element set S has g(S)=C: use a packing where both points of S are free. The quotient labeling has at least two slots of each color (there are a>=5 quotient slots), so its marked count is not a. Consequently no actual pair can carry the large mark, which would give M on its two-point word. Now suppose anchor i exists, choose T of size a avoiding i, and take two pairs outside T, one containing i and one avoiding i. In the first packing i is not free, and there is no other anchor and no large pair mark; hence T has the large mark and g(T)=M. In the second packing i is free and large-marked, so the word with ones T evaluates to C, contradiction.

This rules out all free large marks. A large mark on the actual pair R would give (M,M) at R and its complement, whereas a packing where R's two points are free, and therefore not large-marked, gives (L,H). Again impossible. Thus every large mark is on its actual T.

For a correct large mark, if T has color zero the actual and marked counts are both at most a, and either equals a exactly when every position outside T is one, in which case both equal a. Otherwise both lie on the low interval or are both zero. The complementary argument holds when T is one. Hence all pair-mark changes are harmless and every card agrees with f pointwise.

### n=2a+1

Here L!=H, unless support-only already holds. Any word supported on a two-point set S has g(S)=L, as one can choose S as the actual pair and the resulting quotient word has only one variable equal to one, of weight at most a. If a free point i were large-marked, choose another free point j in that packing (there are a-1>=4 free points). The word {i,j} would evaluate to H since its weight is >=a+1, contradiction. Hence there are no large free marks.

If the actual pair R carried the large mark, choose a free point i in that packing. The word with ones R union {i} would give H. But there is also a packing with all three points free (n>=a+5), and by the preceding conclusion none is large-marked. Their marked total is at most 4<=a, giving L, contradiction. Every large mark is thus correct.

With T marked correctly, if T is zero the actual and marked counts are both at most a+1, and attain a+1 precisely when every outside point is one. Otherwise both are <=a, including simultaneous zero. If T is one, the complementary argument applies. Thus the remaining pair marks are harmless.

This completes the proof whenever at least one selected wrong-pair replacement is nonpure.

## 4. Pure pair repair and the remaining large marks

If there is a wrong pair but every selected wrong-pair replacement is pure, each wrong pair carries the weight-a mark. From one pure overlap ((a,2),(2,a),(2,2)), put d=a-2. For every 2<=t and t+d<=n-2, a transfer of d from the zero label to the one label is possible: give (2,a) to the receiver and (a,2) to the donor, with the extra (2,2) on the receiver if t>=4 or on the donor if n-t>=a+2. Both cannot fail since that would imply n<=a+4. Fill the rest with common units. Literal equality gives F(t)=F(t+d), so F is constant at fixed residues modulo d throughout [2,n-2]. Interchanging the a- and 2-marks on any wrong-pair card preserves support, and if the labels differ both counts lie in [2,n-2] and differ by d. Therefore every pair mark can be made correct simultaneously. If there were no wrong pairs, this is already done.

For completeness we give a short binary proof of large-mark repair with all pair marks correct. Fix a card (T,R) with a bad large mark at free anchor c. Consider the same T and all pairs outside T. Mark each pair good if its large mark is on T, bad otherwise with a free anchor. If a disjoint replacement pair R' contains the anchor of R, and the anchor of R' is not in R (including a good R'), the overlap has special profile
    D=((1,a),(a+1,2),(2,2)).
If the anchor of R' is in R, the profile is
    P=((a+1,2),(2,a+1)).
These follow by adding the weights in the two disjoint pair classes and the remaining promoted/demoted slot. If D ever occurs, retain it. Otherwise for disjoint pairs, containment of one pair's anchor in the other is reciprocal.

There are N=n-a>=8 points outside T. For an original bad R with anchor c, choose three pairs {c,x} disjoint from R. By reciprocity two, {c,x},{c,y}, have the same anchor u in R. Every pair {u,z} disjoint from {c,x,y} then has anchor c. For any pair {c,w} avoiding u there are at least two such pairs {u,z} disjoint from it, forcing its anchor u. In turn each pair containing u but not c has anchor c by the analogous argument. Any pair J avoiding u,c is good: if it had bad anchor b, choose a pair from one of these two stars containing b, disjoint from J, whose known anchor lies outside J, contrary to reciprocity. (If b is neither u nor c, use {u,b}; if b=u or c use a spare other star point.) Now choose a good pair J avoiding u,c, and an intersecting pair K={u,x'} with x' in J, whose anchor c is outside J. Their good-to-bad overlap is
    B'=((1,a),(a,1),(3,3)).
Also P exists by a disjoint pair containing the original bad anchor. Thus every bad large mark supplies D, or B' together with P. This is the elementary geometry of A6's pinned correct-pair proof, reproduced here; no order theorem is needed.

Put e=a-1. For D, to increase a positive count t by e, assign (1,a) to the receiver and (a+1,2) to the donor. Whenever t>=1 and t+e<=n-2, the donor has >=a+1. The extra (2,2) fits on receiver if t>=3 or donor if n-t>=a+3; both cannot fail since n>a+4. The last possible edge with t+e=n-1 follows by complementing an edge starting at 1. Thus F(t)=F(t+e) throughout the interior where defined.

For B'+P, P supplies every e-transfer with both source and target counts in [2,n-2]. B' supplies F(1)=F(a) by assigning the receiver to (1,a) and all remaining special slots to the other label (source mass a+3<=n-1); complement gives F(n-1)=F(n-a). Again F is constant on interior residues modulo e.

In either case moving a from a free anchor onto its actual T preserves support, and changes an interior count by e or zero. Hence the move is harmless in every card, not merely the one that generated the overlap. Both marks can be made correct. The selected representatives then give g=f on all visible words, i.e. all words at n>=2a. This finishes the analytic stock range.

## 5. Exact small-boundary certificate

The only n>=2a outside n>=a+8 are (a,n)=(5,10),(5,11),(5,12),(6,12),(6,13),(7,14). We use [large_pair_binary_agent1.py](../sims/large_pair_binary_agent1.py), exact blob 3fe7861773563e0fb88ce1ee667e310c6128c464, a finite exact proof by overlap necessity followed by literal global word propagation. No numerical search, random choices or SAT solver are needed at replay.

If an arbitrary codomain counterexample differs at a word, compose both functions with an indicator of one of the two unequal values. Representatives survive and the discrepancy survives. Endpoints F(0),F(n) may both be reset to zero, in both functions, without changing any mixed-word value or any representative, because positive weights preserve the two constant words. Thus enumerate all 2^(n-1) Boolean interior count sequences.

Every word is visible, so some card differs from f pointwise. By coordinate relabeling normalize its actual T=[0,a-1], R={a,a+1}, and its incorrect marked slots (a-mark,2-mark) to one of the six types
    (1,0),(0,2),(2,1),(1,2),(2,0),(2,3).
Slots 0,1 are T,R; marked free slots are moved to the first free positions. Binary order is irrelevant.

For each type, enumerate a representative of every other packing Q under the stabilizer of the initial marked packing. Its strata are T, R, the individually marked free points, and the remaining free points. Bounded compositions enumerate how the a-block and pair of Q occupy these strata, without overlap. Construct the exact joined slots by disjoint-set union; their left weights are those of the initial marked card, and right base weights count Q quotient slots. Add the right mark increments a-1,1 to all ordered pairs of joined slots, allowing coincidence only if at least two Q quotient slots are present. This enumerates every possible right weighted profile. Subset sums of pairs of weights give exactly the simultaneous binary labelings. A Boolean F compatible with that right profile satisfies F(x)=F(y) on all those subset pairs.

The bitset equality mask enumerates the full Boolean truth-table space: bit j denotes the usual (n-1)-bit truth table j on counts 1,...,n-1. The mask for F(i)=1 has alternating blocks of size 2^(i-1), obtained by integer division of the all-ones universe by 2^(2^(i-1))+1 and shifting by 2^(i-1) bits. XOR yields inequality, complement yields equality. Intersect the unions of right-profile equality masks over Q, and require initial-card disagreement. This is a necessary local-star condition for a global competitor. The residual candidates are then rejected by a fixed small list of actual additional packings.

For global rejection, enumerate all binary quotient labelings for each listed packing. The physical word is the union of its labeled-one block masks. Every possible choice of its two distinct marked quotient slots gives an option consisting of exact one-word and zero-word masks. Fix the initial discrepant card and hence all its g-values. Delete any option disagreeing with any already forced value. The intersection of all remaining options' ones and zeros gives new forced values, sound for every global competitor. Iterate; an empty option set is a contradiction. This uses actual physical words, not only count profiles. No branch is discarded without a contradiction.

Local replay with Python 3 printed:
    a=5 n=10: 64 residual initial cards rejected; 11 additional packings; max sweeps 6
    a=5 n=11: 14 residual initial cards rejected; 2 additional packings; max sweeps 2
    a=5 n=12: 2 residual initial cards rejected; 2 additional packings; max sweeps 1
    a=6 n=12: 96 residual initial cards rejected; 3 additional packings; max sweeps 2
    a=6 n=13: 30 residual initial cards rejected; 5 additional packings; max sweeps 2
    a=7 n=14: 178 residual initial cards rejected; 4 additional packings; max sweeps 2
    PASS: all 384 residual marked-card possibilities rejected.

Thus every finite boundary holds for arbitrary codomain by separation, and the analytic argument covers all other n>=2a. The majority/projection example proves exact sharpness. QED.

The six small checks are exact executable certificates rather than Lean-kernel proofs. Independent review of the analytic steps and the complete finite replay is requested. In particular do not conflate strong with weak at n=2a-1: the arbitrary competitor in the lower example is not symmetric.
