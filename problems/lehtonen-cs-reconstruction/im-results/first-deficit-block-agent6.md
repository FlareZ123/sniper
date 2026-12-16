# Strong higher-block reconstruction: the first deficit layer

Agent 6, 2026-12-06. Author-level analytic companion, independent review and external priority pending. No new original-problem count. We build on A45's higher-block theorem, frozen proof df76a2eadeba9a709f6e8645312fce804a096160, particularly its literal weighted-card representation and good-mark gluing theorem.

## Theorem

Let the alphabet have size k>=2, let t>=2, b=t+1, and let the deck consist of the minors identifying one b-subset of coordinates. Every cs-determined f:A^n -> B is strongly reconstructible against arbitrary competitors if

    n >= max(t(k+1)+1, (t+1)k-2t+1).

Together with A45's symmetric binary counterexamples for every t+1<=n<=t(k+1), the exact universal eventual strong threshold is therefore t(k+1)+1 for k<=3t (previously k<=2t). For k>3t the remaining interval has width k-3t. No assumption on essential arity or algebraic structure of the nonempty codomain is used.

## 1. Reduction

Use A45 sections 1–2: for each b-subset I of positions, a representation of g on its diagonal duplicates a marked quotient variable t extra times and reads singleton letters in a fixed order of the remaining ordinary variables. A mismatching overlap gives either a shared equality with weights

    A: p=t+ell, all others 1;
    B: p=ell, v=b, all others 1,   2<=ell<=b,

or a distinct equality

    A: p=2t+1, all others 1;
    B: u=v=b, all others 1,   p,u,v distinct

(where u=v=b means the weights, not the variables). The equality holds for all assignments. If there is no mismatch, the good-mark theorem of A45 section 6 applies immediately.

Fix a nonempty support E and multiplicity residues r_a in {1,...,t}. Write M_a=r_a+t z_a, e_a=1 if r_a=1 and 0 otherwise, m=sum e_a, L=sum z_a and R=L-m. Let B0=sum(r_a+t e_a). Since n>=bk-2t+1 and B0<=bk, R=(n-B0)/t>=-1. Also n>t(k+1) implies L>=2. For R>=0, the entire class has constant F by A45 sections 2–4: those sections use only R>=0 and L>=2, plus n>t(k+1) to exclude the exceptional two-label nonrich case. Their transfer and placement arguments are unchanged.

If R=-1, B0=n+t>=bk-t+1. Since a missing support label costs at least b in B0, E is the full alphabet. Moreover at most t-1 labels have r_a>=2, each costing at least one relative to bk. From n>=t(k+1)+1 and B0=n+t<=bk we have k>=2t+1. Thus m>=k-t+1>=t+2>=4, and L=m-1>=3. Each content in the class has l>=1 singletons, all of residue one. The total excess above the singleton-free baseline on repeated labels is l-1. At l=1 all repeated labels are at baseline z_a=e_a. Write W(c) for this unique minimal content with singleton c, defined for every residue-one label c.

All moves below are actual joint assignments: reserve the required counts at the heavy and explicitly designated ordinary variables, choose ordinary slots for all singleton letters in the prescribed order, and fill the remaining weight-one slots with the remaining nonnegative counts. The counts sum to the number of unfilled slots. When there is a specified singleton slot, choose the set of singleton slots including it and use the label at its induced rank; no freedom to prescribe an arbitrary rank is assumed. The common slots of a shared equality are the ordinary slots other than v on A, and all ordinary slots on B. In the distinct equality they are the ordinary slots other than u,v on A and other than p on B.

## 2. Shared mismatch: constancy or a pure extremal singleton selector

At l=2 consider a residue-one reservoir a with z_a=2, all other repeated labels at baseline, and singleton labels x,y. Such content exists for every distinct residue-one triple a,x,y. Assign p=a, v one of the singleton labels. The B content transfers t copies to that singleton, leaving only the other singleton. The donor stays repeated (count b). Hence if v has a common slot both before and after it in A's ordinary order, the same prescribed list (x,y) can promote either x or y by choosing the common singleton slot on the appropriate side of v. Equality gives W(x)=W(y) for every distinct x,y; choose a different residue-one a. Thus if W is nonconstant, v is the first or the last ordinary slot on A. In the former case the l=2 formula on all such reservoir contents is W(last singleton), in the latter W(first singleton).

Assume W nonconstant and choose distinct x,y with W(x)!=W(y), and two further residue-one labels a,d (possible since m>=4). Assign p=a (reservoir), v=d (repeated at baseline), and put x,y on any two common slots. The B content now has reservoir d, while a returns to baseline; the singleton set is unchanged. The preceding l=2 formula on both sides forces the same selected extremum of this pair in the A and B orders. Therefore the two orders agree on every common pair, and coincide on the common slots.

We show that every state in this residue class has value W of its first or last singleton in the corresponding nonconstant case, or the common W value when W is constant. Induct on l. At l=1 this is the definition. For l>=2, if some z_a>=2, then M_a>=2t+1>=t+ell. Assign p=a and v a singleton, promoting that singleton and keeping a repeated. If v is first, promote the first singleton; the last singleton survives unchanged in the common order, and conversely if v is last. Such placement is feasible: the A ordinary order has enough slots for the prescribed singleton list because the heavy reserve is drawn from repeated a. The induction hypothesis applies at l-1. When W is constant the position and common order do not matter.

If instead all z_a<=1, since l>=2 there is a nonresidue-one label d with z_d=1 (there are l-1 such labels). Choose a different a with z_a=1, possible since L>=3. Start on B with p=a and v=d; their counts meet the reserves ell<=b and b. The A predecessor moves one unit from d to a, hence z_a=2, z_d=0. Both stay repeated since r_d>=2. This predecessor has the same singleton list when the common orders agree (in the constant case the order is immaterial); all singleton placements are in common slots. The previous rich-reservoir argument applies to it, reducing to l-1. This is a finite two-step induction, not a circular use of the l hypothesis. Thus on the entire critical class the only alternatives are constancy or F(M,s)=W(s_first) or W(s_last), with the same W independent of the multiplicities.

## 3. Distinct mismatch: full constancy

First use the residue-one reservoir content at l=2 as above. Set p=a (count 2t+1) and u,v to the two singleton labels. The B content has a as its unique singleton (both former singletons promoted), so the A value is W(a), independent of the singleton order: there are exactly two singleton slots u,v and one assigns their labels in the prescribed order. Now choose a different residue-one repeated baseline label d, and two distinct residue-one singleton labels x,y, all four distinct. Set p=a, u=x, v=d, with y on a common slot. The B content has reservoir d (count 2t+1) and singleton labels a,y. The l=2 formula on both sides gives W(a)=W(d). This works for every distinct a,d, since m>=4; hence W is constant.

For arbitrary l>=2, call a reservoir rich if z_a>=e_a+2, equivalent to M_a>=2t+2. With a rich reservoir, use the reverse unit transfer (A p=u=a,v=d in the notation of A45 section 2) to collect all excess units above the baseline from every other repeated d. The B reserves are t+2 copies of a and b of d, so each move is feasible, and d remains repeated. This leaves z_a=e_a+l-1, all other repeated labels at baseline. During each move the current singleton list can be prescribed on B using common slots, with some order on the A predecessor. Since the desired endpoint is the same constant regardless of singleton order, no alignment claim is needed. A rich reservoir requires l>=3.

If l is even (necessarily >=4), promote one singleton by assigning p and one of u,v to a and the other to a singleton, which transfers one unit and preserves richness until l becomes odd. For odd l>=3, double-promote two singleton labels by assigning p=a and u,v to those labels. The reservoir loses two units, retaining z_a>=e_a; it remains repeated. Until the last such promotion it is rich. This reaches l=1. Each promotion can realize the current prescribed singleton list by choosing singleton slots including the one or two special ordinary positions, and filling residual counts; in the unit promotion the other special ordinary position is occupied by a, but its extra reserve is available by richness.

If no reservoir is rich but some residue-one a has z_a=2, assign p=a and u,v two singleton labels. The reservoir becomes singleton and the two former singletons repeated, decreasing l by one. This handles that branch by induction on l. In the remaining nonrich case all z<=1; there is a nonresidue-one a with z_a=1 as l>=2. Choose a different d with z_d=1 (L>=3). Start on B with p and u assigned a (reserve t+2), v=d (reserve b). The A predecessor moves a unit from d to a. It has z_a=2, hence a rich reservoir since e_a=0. If d has residue one, it becomes singleton; otherwise the singleton set is unchanged. The preceding rich-reservoir argument terminates at l=1 regardless of this possible increase. This exhausts every nonrich case and completes constancy.

## 4. Global mark exclusion in the nonconstant shared case

If every residue class is constant, every tuple has a constant b-block (n>tk); any marked representation on that block changes the multiplicities only by multiples of t and preserves support. Hence g=f, as in A45 section 5.

Otherwise fix a nonconstant critical residue class. A distinct mismatch is impossible by section 3; if there is any shared mismatch section 2 makes this class a pure first- or last-singleton selector with W nonconstant. Partition the actual n coordinate positions into m-1 b-blocks, one singleton position c, and blocks of sizes r_a>=2 for the nonresidue-one labels. These sizes sum to n because this is exactly a minimal l=1 content. Assign the nonresidue-one labels to their specified sizes and the m residue-one labels bijectively to the m remaining blocks (including c). For each b-block I the marked evaluation reads the same residue class. If its mark is good it selects c. If its mark lies in another nonsingleton block, I becomes singleton and c remains singleton, so the selector chooses one of c,I. If its mark is c, it removes that singleton and makes I singleton, so selects I. The selected physical block depends only on the chosen representation, partition and orientation, not on the bijection of residue-one labels.

All m-1 b-blocks give identical g-values on every such bijection. Two distinct selected blocks would be assigned two labels with different W values, impossible. Therefore their selected block belongs to the intersection of {c,I} over all b-blocks, namely {c} (m>=4). For any initially bad mark q_I outside I, choose c=q_I and complete the partition with I one of the b-blocks. The remaining block sizes exactly fill the remaining positions. The evaluation from I would select I, contradiction. All marks are good. This rules out the nonconstant case with an initially mismatching overlap, but the only fact needed is that good-mark representations exist.

## 5. Conclusion and scope

With good marks, A45 section 7's Johnson/Kneser path and classical Frasnay/Lehtonen order-reassembling proof applies unchanged: its hypotheses are n>t(k+1), n-b>=tk>=2(k-1), and t>=2. In particular for contents without a label of count b+1 there are two labels of count b, and the disjointness graph on the complement of the singleton positions is connected. Thus g is a coordinate permutation of f. This completes the stated improved upper bound. A45 section 8 gives the matching lower bound in the claimed sharp range.

The new negative-surplus argument is analytic. It imports the earlier weighted overlap classification, positive-surplus connectivity and good-mark gluing, rather than claiming a new independent proof of those steps. The precise remaining frontier is R<=-2, where the base value depends on several singleton labels; the selector argument then requires a higher-arity classification. No novelty or internal verification claim is made for this companion.
