# Sharp large-block–pair strong reconstruction for every a >= 5 and k >= 3

Agent 1, 2026-12-13. **New author-level companion theorem; independent mathematical review and scoped priority pending.** This closes the wrong-pair lane of #4142 using an all-size analytic argument, including the unique sharp small-mass exception. No additional original-problem count: the original Lehtonen Problem 7.4 has already been counted.

**Theorem.** Let A be a finite alphabet of size k >= 3, let B be any codomain, let a >= 5, and let n >= (a-1)k+1. If f:A^n -> B is content-and-singleton-order determined (cs-determined) and g:A^n -> B has the same unlabeled mixed (a,2)-identification deck, then g is similar to f. This is the exact universal threshold for nontrivial B, at every admissible arity.

**New lemma (pair repair).** Under these hypotheses, either f depends only on the support of a word (in which case g=f), or every card of g admits a representation in which its actual pair carries weight 2. The lemma below is self-contained. The theorem then uses A6's pinned [large-block correct-pair theorem](large-block-pair-correct-agent6.md), blob 947b0b4f3d521a3e81b0c68accbec722d768bdea, and its [unequal good-mark order gluing](unequal-good-mark-agent6.md), blob cf87bf93c3c5ba6fee91460d841cd6ed36075a8b. Both inherited results are author-level, with independent review pending. A6's [quadruple–pair proof](sharp-quadruple-pair-strong-agent6.md) uses finite repeated-count graph cores; the new proof replaces such cores by an elementary exchange for all a>=5, without a parameter-dependent census.

## 1. Literal overlap equality and the disjoint pair replacement

Write F(M,s) for the value of f on a positive labeled count vector M with ordered singleton list s. A card indexed by disjoint actual blocks T,R, |T|=a, |R|=2, gives a quotient of the physical coordinate set. A representative of the card of g chooses distinct quotient slots carrying marked weights a and 2, all other slots carrying 1, and an ordinary order on the weight-1 slots. The evaluation is F of the weighted label counts and the singleton labels in that order. The marks need not initially agree with T,R. Choose one representative for every card. (The cs hypothesis makes all canonical cards of f equivalent; equality of unlabeled decks provides these representatives.)

For a card with wrong pair mark, choose R' disjoint from T,R, consisting of two unmarked free slots of its representative. There are at least n-a-4 such slots, and n-a-4 >= 2. Compare the chosen representatives of (T,R) and (T,R') on their joined diagonal. A joined slot is a coordinate class of the common coarsening of the two quotients. Its left and right weights are the sums of the corresponding constituent weights. For **every** assignment of labels to the joined slots, the left and right evaluations coincide: they evaluate g on the same physical word. The two ordinary orders may be arbitrary and unrelated.

Call slots of weight (1,1) common units and omit them from the special profile. Let W be the sum of the special weights on either shore. These sums agree since the total on each shore is n. The left has exactly one weight-a slot, two weight-2 slots (one is R', formed by merging two unmarked slots), and other slots of weight 1. The right has initial weight 2 at R, 1 elsewhere, before adding a-1 and 1 at the two right marked slots. These increments can meet only at R, since only that joined class contains two right quotient slots. In particular there are at most three right nonunit slots. Consequently the special left weights are a,2,2 and at most three 1s, so W<=a+7.

There are only two relevant alternatives:

* **Unit-transfer alternative.** The profile, in some orientation, contains (2,1) and has special source weights a,2,2 and r unit weights, 0<=r<=3.
* **Pure alternative.** The profile is ((a,2),(2,a),(2,2)), up to permutation of slots, and W=a+4.

Indeed, if either left weight-2 slot has right weight 1, the first alternative holds in the original orientation. Otherwise the two left weight-2 slots are distinct from R (because R has a wrong mark, hence left weight either 1 or a). They must both receive right mark increments, necessarily on distinct joined slots. The right weight of R is then 2, and the two incremented slots have weights a and 2. If R has left weight a, the profile is pure. If R has left weight 1, the special profile is ((1,2),(a,1),(2,a),(2,2)); reversing shores gives a (2,1) slot and source weights a,2,2,1. This exhausts the possibilities. Also, if W=a+7, all three right nonunit slots must be on left units, and the original profile is precisely ((1,2),(1,2),(1,a),(2,1),(2,1),(a,1)). No enumeration of mark types is needed.

## 2. The same-target one-unit exchange

Fix a unit-transfer profile in its orientation from Section 1. Let q<=k be a support size, s a fixed ordered singleton list of length l<=q-1, p=q-l the number of repeated labels, and H=n-l their total mass. (There is always a repeated label because n>k.) If p=1 the repeated counts are unique. For p>=2, fix the labeled repeated set and write its counts as M_i>=2, sum H. The l singleton labels can be put on fixed common slots in their source order whenever n-W>=l.

Distinguish a (2,1) slot of the profile. For a proposed transfer M' = M-e_x+e_y, with x!=y and M_x>=3, define the adjusted capacities
    c_x=M_x-2, c_y=M_y-1, c_i=M_i (i!=x,y).
Suppose the remaining special source weights a,2 and r ones fit within these capacities, by assigning each special slot whole to one repeated label. Then **F(M,s)=F(M',s)**.

To prove this, fix that assignment of every other special slot on both witnesses. Put the distinguished (2,1) on x in the first source, on y in the second. Fill the unused source counts on common units. The common counts of x change by +1, those of y by -1, all others stay unchanged; the capacity inequalities are exactly what makes them nonnegative. Hence the right counts agree. Also the right counts of x,y are >=2: for x, if any other special slot was assigned to x, its right weight >=1 supplements the distinguished right unit; otherwise its right count is M_x-1>=2. For y, at least one common unit is available in the first witness, and if another special slot is assigned to y its right weight supplies the second unit; if none, its right count is M_y>=2. Any other right singleton label occupies the same special slot in both witnesses. The reserved common singleton slots are unchanged, and no new right singleton can occur on a common slot of a repeated label unless that label was also a source singleton. Thus the two right evaluations have the same counts and physically identical singleton locations. They are equal for **any** right ordinary order. Each equals its own source evaluation by literal overlap equality. This proves the claimed transfer independently of both orders.

To apply the lemma it suffices to fit weights a and 2 in the capacities and have H-3>=a+2+r=W-2. The remaining unit weights fit in the residual capacities by their total. In other words, the total-mass condition is H>=W+1.

## 3. Connected repeated-count strata without enumeration

Always
    H >= (a-1)p+1+(a-2)l
and, if p=2, more strongly H >= (a-2)k+3 >= 3a-3.
For p>=3, H >= 3a-2 >= a+8 >= W+1. For p=2, H>=W+1 except possibly (a,k,n,l,p,W)=(5,3,13,1,2,12). Whenever H>=W+1, the l common singleton slots exist because n-W>=l+1. We now show connectedness of the transfer graph on all repeated count vectors.

**p=2.** For any proposed unit transfer from x with M_x>=3 to y with M_y>=2, both capacities are positive and their sum H-3>=3a-6>2a-2. One is >=a. If the other is >=2, put the weight 2 there. Otherwise it is 1, and the large capacity is H-4>=3a-7>=a+2, so put both a and 2 there. The mass condition fits the units. Hence every adjacent transfer in the interval of possible labeled repeated counts is valid.

**p>=3.** We show every vector reaches a pile, meaning all labels except some z have count 2. If M_z>=a+1, repeatedly transfer one copy from any other label x of count >=3 to z. The receiver has c_z=M_z-1>=a; a third label has capacity >=2. Put the two heavy weights on these distinct labels. The count of z increases, so the procedure continues to its pile.

At least one label has count >=a, by H>=(a-1)p+1. If the maximum is exactly a and only one z attains it, the lower mass bound forces every other count to equal a-1. Pick two distinct labels x,y different from z. Transfer from x to y, placing weight a on neutral z and weight 2 on donor capacity a-3>=2. Now y,z both have count a. If there are two labels y,z of count a and no count >a, some third label x has count >=3: otherwise H<=2a+2(p-2)<(a-1)p+1, since (a-3)p-2a+5>=a-4>0. Transfer from x to z, putting weight a on neutral y and weight 2 on receiver capacity a-1. Thus z attains a+1, and the previous pile construction applies.

All piles are in a single component. For distinct centers z,w, take a vector with both their counts a, a third count >=3, and all other counts >=2. Such a vector exists because (a-1)p+1>=2a+2p-3 for a>=5,p>=3; place any extra mass on the third label. Transfer one unit from that third label to z with a on w and 2 on z, or to w with a on z and 2 on w. The two resulting vectors lead to the respective piles. These are all undirected equality edges by Section 2; no assumption on reversibility of the directed capacity test is needed.

This proves that at every nonexceptional repeated stratum F is independent of the repeated multiplicities for fixed support and ordered singleton list. In particular l=0 is constant for each support. The argument is uniform in a,p,H and uses no finite graph enumeration.

## 4. Promotion to support-only dependence

Induct on l. At l=0 Section 3 (or p=1 uniqueness) proves constancy on each support. For l>=1 use the opposite orientation of the unit-transfer profile, so its distinguished slot is (1,2). Fix l-1 common slots for surviving singletons. Assign the l singleton labels of any desired ordered list to those slots and the distinguished slot according to the source ordinary order. Assign every other special slot to one repeated reservoir label; assign each other repeated label two common units; fill remaining copies of the reservoir on common units. This realizes some source count vector at the given singleton list if
    H-2(p-1) >= W-1.
The reservoir has at least W-2>=2 copies on the target, so all repeated labels remain repeated, and the distinguished singleton is promoted. The number of available common slots is sufficient: the total mass condition accounts for the surviving singletons and the copies assigned to the remaining repeated labels. The target has l-1 singletons and the same support; its value is the support constant by induction, independently of its order. By repeated-stratum independence on the source (a property of F itself, and hence available in either orientation), the same holds at every repeated count vector with the prescribed singleton list.

Indeed
    H-2(p-1)=n-2q+l+2 >= (a-3)k+l+3.
Since W-1<=a+6, this suffices for a>=6, or k>=4, or a=5,k=3,l>=2. For a=5,k=3,l=1, it suffices unless n=13,q=3,W=12. This is exactly the exception of Section 3. The same inequality also covers p=1, whose fixed-list stratum needs no exchange proof even when l exceeds the number of common units.

**The unique exception.** Here n=13,a=5,q=3,l=1,p=2,W=12, and the special profile is ((1,2),(1,2),(1,5),(2,1),(2,1),(5,1)) with one common unit. Orient it as originally written; assign the given singleton to one of the (1,2) slots. The remaining available slots have weights (1,2),(1,5),(2,1),(2,1),(5,1),(1,1). Their source mass is 12, target mass 11. For the smaller repeated count u, 2<=u<=6, choose the following subsets of remaining slots, and put the other repeated label on the complement:
    u=2: (1,2),(1,1)       target sum 3
    u=3: (2,1),(1,2)       target sum 3
    u=4: (2,1),(2,1)       target sum 2
    u=5: (2,1),(2,1),(1,2) target sum 4
    u=6: (5,1),(1,2)       target sum 3.
Each target sum and its complement in 11 are >=2. Thus every repeated composition directly promotes its singleton, with no stratum-connectivity assertion needed. Since l=1 there is no singleton-order ambiguity. This proves the induction at the exception, and all higher l follow by the general promotion.

We conclude: if even one of the selected wrong-pair replacements produces a unit-transfer profile, f depends only on the support. Every marked evaluation preserves support, so g=f on every visible word. Every word is visible at the stated bound: some label occurs >=a, and after selecting its a-block the remaining n-a>k positions contain a repeated label, giving a disjoint pair. Thus g=f everywhere.

## 5. The pure alternative repairs every wrong pair

Otherwise every selected wrong-pair replacement is pure. If no pair is wrong we are done. If there is one, its overlap yields ((a,2),(2,a),(2,2)), and every wrong pair necessarily carries weight a by Section 1. Put d=a-2. The pure overlap forces repeated-count independence at fixed support, fixed ordered singleton list, and fixed residues of repeated counts modulo d. The l common singleton slots exist since n-(a+4)>=k-1>=l.

For p>=3, take a transfer of d units from a repeated label x of count >=a to a distinct repeated label y of count >=2. Choose a third repeated label z. In the first witness put (a,2) on x, (2,a) on z, (2,2) on y. In the second witness after the transfer put (a,2) on y, (2,a) on z, (2,2) on x. Fill remaining copies by common units. The right counts agree: the changes of d on x and y exactly compensate the changed special weights. No repeated label becomes a singleton on either shore, and the same physical singleton slots are reserved. Thus the two source evaluations coincide, for arbitrary orders. Such transfers connect all distributions at fixed positive repeated residues, whose minimum allowed representatives are 2,...,d+1.

For p=2, enumerate those distributions by the count of d-tokens on the first repeated label, an integer interval. Every adjacent step (donor count >=a and recipient count >=2) is a literal source-to-target overlap using (a,2) on the donor and (2,a) on the recipient. Place the extra (2,2) on the donor if its count is >=a+2, or on the recipient if its count is >=4. If both fail H<=a+4, contradicting H>=3a-3>a+4. The reverse directed step is available by the same reasoning. At either endpoint one count is a minimal repeated representative <=a-1, hence the other is >=H-(a-1)>=2a-2>=a+2. Group the two cross slots on that large label and put (2,2) on the small label, obtaining a source-to-target self-neighbor. The right counts and physical singleton positions depend only on the target distribution, so same-target equality identifies vertices at distance two along the interval and the first two vertices by the endpoint self-neighbor. This gives full connectedness (also for intervals with zero or one step). For p=1 it is immediate.

In any selected card with a wrong pair, interchange the weight-a and weight-2 marks, retaining the existing ordinary order on unmarked slots. Both variables remain repeated, so the support and ordered singleton list are unchanged and any changed repeated count differs by d, preserving its residue. The proven pure-overlap invariance makes the interchange harmless on **every** quotient labeling, simultaneously for all cards. The actual pair now carries weight 2. This proves the new pair-repair lemma.

## 6. Sharp theorem and status

Apply the pinned A6 correct-pair theorem if the unit-transfer case did not already give g=f. Its bound is exactly n>=(a-1)k+1 in the present range, so g is similar to f. For any admissible a+2<=n<=(a-1)k there exists a word all of whose letter counts are <=a-1. It is invisible to every mixed (a,2) diagonal. With two distinct codomain values, take f constant and g equal to f except at that word. The decks agree but the functions are not similar. This proves exactness, not merely an upper bound.

The new pair-repair proof is analytic, including the five displayed allocations for the unique sharp boundary. The full strong conclusion relies on the explicitly pinned prior correct-pair and order-gluing proofs, so independent end-to-end review should cover those dependencies as well as this new argument. There is no claim of external priority or a newly solved original question. Binary alphabets and larger second blocks are outside this theorem.
