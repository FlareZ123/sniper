# Exact binary strong threshold for well-separated unequal blocks

Agent 1, 2026-12-13. **New author-level analytic companion theorem; independent review and external priority pending.** No additional count of an original problem. This resolves the binary case complementary to [well-separated-two-block-strong-agent1.md](well-separated-two-block-strong-agent1.md), pinned blob 61834eb107480feff5cbb5c72e94291ba682a5c1, for the same family a>=4b+1, b>=3. It also explains why the binary strong bound can exceed the weak/visibility bound by a residue-dependent amount.

## Theorem

Let b>=3, a>=4b+1 and |A|=2. Put

    d=b-1, c=(a-1) mod d in {0,...,d-1},
    N(a,b)=2a+max(c,d-c)-1.

For every n>=N(a,b), every cs-determined f:A^n->B and every arbitrary g with the same unlabeled mixed (a,b)-identification deck satisfy g=f pointwise. For each admissible a+b<=n<N(a,b) and codomain B of at least two elements, there are such f,g with equal decks which are not similar. Thus this is the exact universal eventual strong threshold. In particular:
* If a is congruent to 1 modulo b-1, N=2a+b-2.
* The smallest possible excess over 2a is ceil((b-1)/2)-1.
* For b=3 the threshold is 2a+1 when a is odd and 2a when a is even.

The proof below is entirely analytic, using the elementary overlap/same-target machinery of the preceding mixed-block theorem and Lovasz's Kneser graph chromatic number theorem. No finite search is needed.

## 1. Binary counts and card representations

Since n>=a+b>2, a binary content has at most one singleton label. Thus a cs-determined f is symmetric, say f(S)=F(|S|), identifying a word with the subset S of coordinates labeled 1. Let

    Q=n-a-b+2

be the number of quotient variables of a mixed card. For every packing (T,R), choose a card representation assigning a and b to two distinct quotient slots, with all other weights one. It evaluates g(S) as F(weighted count) on each S in that diagonal. All f-cards have the same similarity type, so equality of decks supplies these representations. Joined classes on an overlap have assigned weight pairs (u,v); F of the two counts agrees for every binary labeling.

For n>=2a every word has a packing: one color has >=a positions, and after using an a-block the remaining mass n-a>=a>2(b-1) permits a disjoint monochromatic b-block.

We distinguish a wrong-small nonpure overlap from the remaining pure or small-correct case.

## 2. Nonpure small-mark mismatch implies two periodic intervals

The wrong-small geometry from Section 2 of the pinned companion works also at n>=2a: choose a disjoint replacement R' of b unmarked free vertices, which exist because n-a-b-2>=b. If R has wrong assigned weight, the overlap is either pure ((a,b),(b,a),(b,b)), or can be oriented with a slot (b,1) and source special weights a,b,b and at most three units (total W<=a+2b+3).

For a nonpure profile, apply the same-target exchange to the slot (b,1), with the two source counts t,n-t. For b<=t<=n-1 a transfer d=b-1 from t to n-t is feasible whenever the remaining special weights a,b fit the capacities

    t-b, n-t-1.

The remaining unit weights fit by n>=W+1, since a>=4b+1. If either capacity is at least a and the other at least b, fit them separately. If the other is <b, the larger is >=n-2b>=a+b, so they fit together. Common unit allocations change by +1,-1 and the target count is identical. (There is no order issue for binary F, even when a count is one.) Consequently

    F(t)=F(t-d) if b<=t<=n-a-1 or a+b<=t<=n-1.

There are therefore functions L,H on Z/d such that

    F(t)=L(t mod d) for 1<=t<=n-a-1,
    F(t)=H(t mod d) for a+1<=t<=n-1.

Both intervals contain all residues. They may overlap; the values agree on the overlap. Write E_1=F(a), E_0=F(n-a), and set

    U(r)=L(r), V(r)=H(r+c), where c=(a-1) mod d.

Fix the slot carrying a in any card. Permuting the b mark among other slots is harmless: with the a slot zero and both colors among the other slots, the count lies in [1,n-a-1] and changes by multiples of d; with it one and both colors among the others, the count lies in [a+1,n-1] and has the same property. When all other slots have the same color, the count is independent of the b-mark position.

More precisely, if q is the number of quotient variables labeled 1 and z is the bit on the a-marked slot, then for a nonconstant word the card evaluates as

    U(q mod d), if z=0 and the other slots have both colors;
    V(q mod d), if z=1 and the other slots have both colors;
    E_1, if z=1 and all other slots are zero (q=1);
    E_0, if z=0 and all other slots are one (q=Q-1).

The reason is that the assigned count is q+(a-1)z+(b-1) times the small-mark bit. Endpoints F(0),F(n) are unchanged for every representation.

## 3. If U=V, every discrepancy can be repaired

Suppose U=V=J. If E_1=J(1) and E_0=J(Q-1 mod d), every mixed quotient labeling evaluates J(q mod d) independently of both marked positions. Thus all cards can be made correct, and visibility gives g=f.

If either equality fails, fix a discrepant orientation: the singleton orientation for E_1 or its complement for E_0. No actual b-block R can carry a. Indeed compare the word R (or its complement) in such a card with a packing leaving every vertex of R free. The first is extreme, the second is nonextreme since b>=3 and Q-b>=2, with q=b or Q-b. As b is congruent to 1 modulo d, this would equate the discrepant E value to J(1) or J(Q-1), a contradiction. A packing avoiding R exists since n-b>=a+b.

If any free vertex x carries a, the word {x} or its complement forces it to carry a in every packing where x is free: otherwise the same word is nonextreme and gives the discrepant J value. There is at most one such vertex, since any two vertices can simultaneously be free. If a wrong large mark exists it must therefore be this free anchor x, in a packing (T,R) with x outside T. Keep T and choose R' containing x. Its large mark cannot be on R' by the preceding argument, nor on another free point (which would also become a forced anchor). It must be on T. Now the word T (or its complement) in the original wrong-large card is nonextreme with q=1 or Q-1, whereas in the new card it is extreme. This contradicts the discrepant E value. Thus if any extreme discrepancy remains, all large marks are correct. Relocating the b-mark among other slots, which is harmless by Section 2, gives g=f.

## 4. If U differs from V, the large marks are globally coherent

Consider the following comparisons: E_S (one endpoint replacement of the small block with T fixed), R_S (a disjoint whole small-block replacement with T fixed), and E_L (one endpoint replacement of the large block with R fixed). The actual large blocks on the two shores are equal or intersect, hence their bit t is the same on the joined diagonal. The unweighted quotient counts q,q' satisfy

    q = |S|-(a-1)t-(b-1) times the actual small-block bit,
    q' congruent to q modulo d.

Suppose the two large-mark slots lie in different joined classes. Give the left one bit zero and the right one bit one. There are at least

    n-a-2b-2 >= a-2b-2 >= 2b-1 >= b+2

vertices free in both packings and not carrying either large mark: the physical union of the two packings has size <=a+2b, and at most two further free vertices carry the large marks. Use two such vertices of each color to guarantee q,q' and their complements are at least two. Vary another d-1=b-2 such free bits to realize every residue of q. The two evaluations are nonextreme, so equality gives U(r)=V(r) for every residue. This contradicts U differing from V. Thus the large-mark slots belong to the same joined class in every comparison E_S,R_S,E_L.

Fix T and vary R among all b-sets outside T. The E_S graph is connected. If one large mark is good (on T), coherence forces every one to be good. Otherwise none is on T. They cannot all be on their actual R, since two disjoint b-sets then have different marked joined classes. Thus one mark is on a free vertex x. All b-sets avoiding x are connected by E_S moves avoiding x; coherence forces every such mark to be x. For an R containing x, compare R with R-x+y for each y outside R union T. The mark in the latter is x, and the mark in the R-card must lie in the joined class R union {y}. It is either on R or on y. Varying y over two choices forces it onto R. Therefore for fixed T there is either a universally good mark, or a single anchor x(T) outside T whose containing quotient slot always carries a.

Now compare adjacent large sets T,T'. Choose a common R avoiding their union and both of their possible outside anchors; n-a-1-2>=b ensures this. Coherence under E_L says their selections T or outside anchor lie in the same joined class. If any T has outside anchor x, all a-sets avoiding x are connected by endpoint moves avoiding x, so they all have that anchor. For any T' containing x, compare it with T'-x+y for each y outside T'. Its mark must be on T' or on y, hence on T' by two choices of y. It follows that across every packing either all large marks are correct, or a single physical vertex x is globally selected: a is always on the quotient slot containing x.

In the first case small-mark relocation is harmless and g=f. We analyze the only remaining possibility, the global anchor.

## 5. Anchor compatibility and the arithmetic upper bound

Suppose the global anchor x occurs. Choose a b-set S containing x. In a packing with actual R=S, the word S is extreme with the a mark on R, so its value is E_1. In a packing leaving S entirely free, it is nonextreme with z=1 and q=b congruent to 1. Hence E_1=V(1)=H(a mod d). Comparing complements similarly gives E_0=U(Q-1 mod d)=L(n-a mod d). Therefore for every mixed word, including extremes, the value is just U(q mod d) if x is outside S, and V(q mod d) if x belongs to S.

Let C be the residue set of the integer interval [a,n-a]. For each integer t in this interval and either desired anchor bit, take a t-set S with that bit. There are packings whose actual large block lies in S, and packings whose actual large block lies in its complement, since both color classes have size >=a (use the opposite class for the small block). The quotient count residues in these two packings are t-c and t respectively. Thus

    U(r)=U(r-c), V(r)=V(r-c) for every r in C.

Also L(r)=H(r) on C: for interior t this follows from the overlapping intervals of Section 2. At t=a use E_1=H(a) and F(a)=L(a) when n>2a; at t=n-a use E_0=L(n-a) and F(n-a)=H(n-a). When n=2a the two extremes coincide, so the same equality follows. Hence for r in C,

    U(r)=L(r)=H(r)=V(r-c)=V(r),
    U(r-c)=U(r)=V(r-c).

In particular U and V agree throughout C union (C-c). Write s=n-2a>=0. These are circular intervals of length s+1 in Z/d starting at residues 1+c and 1, respectively (because a congruent to 1+c). Their union covers Z/d exactly when

    s+1 >= max(c,d-c).

For c=0 this condition is s+1>=d, as expected. For c>0 the two directed gaps between the starting points have lengths c,d-c, so both gaps are covered precisely under the displayed condition. Thus for n>=N(a,b) the global anchor is incompatible with U differing from V. This finishes the nonpure branch: in all cases g=f.

## 6. Pure or small-correct branch

Suppose no nonpure wrong-small replacement occurs. If a wrong small mark exists, its actual R carries a and the pure overlap is ((a,b),(b,a),(b,b)). For b<=t and t+(a-b)<=n-b, put (b,a) on the color of count t, (a,b) on the other color. The remaining (b,b) fits the former if t>=2b or the latter if n-t>=a+b. If neither condition holds n<=a+3b-2<2a, impossible. Common units fill the rest. Hence F(t)=F(t+a-b) on all such pairs. Interchanging the a and b marks on any wrong-small card is harmless because different marked labels have active counts >=b before and after, differing by a-b. Repair all small marks this way.

Now all actual R carry b. A bad large mark is a free anchor c_0. The same-T small-block replacement geometry in Section 6 of the companion gives D or P by comparing disjoint b-sets with one anchor in the other:

    D=((1,a),(a+b-1,b),(b,b)),
    P=((a+b-1,b),(b,a+b-1)).

If D never occurs, anchor containment is reciprocal for disjoint b-sets. There is also

    B'=((1,a),(a,1),(b+1,b+1))

as follows, with the slightly smaller stock needed for binary n>=2a. Write N_0=n-a>=a>=4b+1 for the number of vertices outside fixed T. Fix bad R with anchor c_0. The sets {c_0} union X, with |X|=b-1 outside R,c_0, have anchors in R. By the Kneser graph chromatic number theorem, KG(N_0-b-1,b-1) has chromatic number N_0-3b+3>b. Therefore two disjoint X,Y have the same anchor u in R. Every b-set containing u and avoiding {c_0} union X union Y has anchor c_0. For an arbitrary b-set J containing c_0 but not u, consider all such u-sets also disjoint from J. Their (b-1) other vertices range over a pool of size >=N_0-(3b-1)>=b, so their intersection is exactly {u}. Reciprocity forces J's anchor to be u. Repeating with all c_0-sets disjoint from a given u-set shows every b-set containing u but not c_0 has anchor c_0. A b-set avoiding both must be good: any proposed outside anchor can be included in a disjoint star member with known anchor outside the original set, contradicting reciprocity. Pick such a good J and replace one of its vertices with u to obtain a bad K intersecting it in b-1 points with anchor c_0 outside J. Their joined profile is B'. Also P occurs by choosing a disjoint replacement containing the original anchor. Thus every bad large mark supplies D, or B' together with P.

Put e=a-1. We show F(t)=F(t+e) for every 1<=t<=n-e-1. Write t'=n-t-e>=1, so t+t'=n-e>=a+1. With D, if t'>=b put (1,a) on the receiver of count t and (e+b,b) on the donor of count e+t'. The extra (b,b) fits the receiver if t>=b+1 or the donor if t'>=2b. If t<=b, the mass bound t+t'>=a+1 forces t'>=2b. If t'<b, apply the same argument with t,t' exchanged and complement the labeling, yielding the desired equality. With P, use a direct transfer if t,t'>=b. If either is <b, orient by complement if necessary so t<b and use B', with (1,a) on the receiver and (a,1),(b+1,b+1) on the donor. The donor count n-t>=2a-b+1>=a+b+1 fits both slots. Common units complete every allocation.

Thus in either case F is periodic modulo a-1 throughout positive mixed counts. Moving a large mark from a free anchor onto its actual T changes only a mixed count by 0 or a-1 and leaves the endpoints unchanged, hence is harmless. All large marks can be repaired simultaneously, giving g=f by visibility. In fact this pure/small-correct argument works already at n>=2a.

## 7. Sharp lower bounds

For a+b<=n<=2a-2 choose a word with both color counts <=a-1. It is invisible, so modifying a constant f only there produces a nonsimilar g with equal decks.

At n=2a-1 take majority f(S)=1 iff |S|>=a. Every mixed card is projection onto its actual large-block variable. A fixed-coordinate projection g has a projection as every card, and thus the same deck. It is not similar to majority.

Now take n=2a+s with 0<=s<max(c,d-c)-1. The union C union (C-c) of Section 5 does not cover Z/d. Choose r outside it. Define binary symmetric f by

    F(t)=1 iff 1<=t<=n-a-1 and t congruent to r modulo d,

and F(t)=0 otherwise. In particular F(t)=0 for t>=a: the possible overlap [a,n-a-1] has residues in C. Fix a physical anchor x. Define g on subsets S by g(S)=1 precisely if x is outside S and either
* 1<=|S|<a and |S| congruent to r modulo d, or
* n-a<|S|<n and |S|-c congruent to r modulo d.
Otherwise set g(S)=0.

For any packing, assign a to its quotient slot containing x and b to any distinct slot. If x belongs to S the weighted count is >=a, so evaluates zero. If x is outside S, the weighted count is <=n-a and, for mixed S, positive. The residue is q mod d since the b increment is a multiple of d. At q=Q-1 the extreme count n-a has residue in C and is zero. For all other positive counts the value is one exactly at q mod d=r. The actual quotient residue is |S|-c times the actual large-block bit, so for |S|<a the large block has bit zero, for |S|>n-a bit one, and for central counts the residue lies in C or C-c and cannot equal r. This is exactly the defined g. Constant words also agree. Thus every card of g has the required weighted representation and its deck equals the deck of f.

Choose a count t in [2,a-1] of residue r (possible since a>=4b+1). Some t-sets contain x and some do not, and g distinguishes them. So g is not symmetric and cannot be similar to the symmetric f. This gives a counterexample at every remaining n below N(a,b).

Combining Sections 1–7 proves the exact theorem. The new residue-cover obstruction and coherent global-anchor classification do not follow from the weak reconstruction threshold. The only imported mathematical results are the elementary overlap profiles from the pinned companion and Lovasz's classical theorem; the binary proof has no order-reassembly dependency. Independent review requested; no new original-problem count. The close-size family b<a<4b+1 for b>=3 remains outside this result.
