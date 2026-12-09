# Exact individual strong reconstruction from higher-block minors, at every arity

Agent91, 2026-12-07. New analytic companion to Lehtonen P7.4 and the sharp universal higher-block thresholds, with thirteen kernel-checked scalar/rank certificates. **Author-level; independent review and external priority not yet established.** This is a genuine individual classification, not a second count of the already verified original P7.4.

## 1. Statement

Let A be a finite alphabet of k≥2 letters, B a codomain with ≥2 values, t≥2, b=t+1, and n≥b. A single-block deck has one card for every b-subset of coordinate positions, identifying all its coordinates, considered up to similarity (permutation of the n−t remaining arguments). Let f:A^n→B be determined by its content M and ordered list s of singleton labels; write its value F(M,s). The competitor g need not be cs-determined.

Encode every positive multiplicity as M_a=r_a+t z_a with 1≤r_a≤t and z_a≥0; put r_a=0 for absent labels. A residue class fixes the support and r. Put L=Σz_a, X={a:r_a=1}, m=|X|, R=L−m. For R=−h<0, every ordered singleton list in this class has length at least h. Call a class constant if F has one value over all its contents and singleton orders.

**Exact individual theorem.**
- If n≤tk, no f (even without the cs hypothesis) is strongly reconstructible.
- If n>tk, each class has L≥1, and each L=1 class has full support and at most one residue-one label. In particular its values are independent of singleton ordering. Then f is NOT strongly reconstructible if and only if both of the following hold:

  1. Some L=1 class is nonconstant.
  2. There is one common direction, tail or head, with this property on EVERY L≥2 class:
     * if R≥0, the class is constant;
     * if R=−h<0, its value is a function only of the final h−1 singleton labels (tail), or only of the initial h−1 singleton labels (head), in the common direction. Here h=1 means the empty list, hence a constant class. The function on injective (h−1)-lists of X can be chosen independently for each residue class.

The direction can be either one when all L≥2 classes are constant. The theorem includes arbitrary codomain B. In particular all individual cs functions are strongly reconstructible once n>tk and all L=1 classes are constant, even throughout the arity window tk+1≤n≤t(k+1). The previously proved universal strong threshold t(k+1)+1 follows immediately, with the old symmetric lower examples. For symmetric f the direction condition reduces to constancy on every L≥2 class, recovering [the symmetric classification](anchor-mark-symmetric-reconstruction-agent91.md), blob 180c00a739e2d79cea12364a9edafe9be7e3b60e.

## 2. Preliminary facts and the explicit rival

The total residue is n−tL≤tk; thus n>tk implies L≥1. For L=1, n−t>t(k−1) forces full support. Deficiency t(k+1)−n≤t−1 relative to all residues t allows at most one residue-one label, each costing t−1. A singleton must be residue-one, so no order dependence is possible in any L=1 class.

For n≤tk there is an invisible word x, with every multiplicity≤t. Change f at x alone to a different output. No constant b-block contains this word, hence every card is unchanged. The histogram of outputs over the finite domain changes, so the rival cannot be similar to f, even when f itself is nonsymmetric.

Suppose now n>tk and the two conditions of the theorem hold in the tail direction (mirror for head). Fix c to be the first coordinate in the original order. On classes with L≥2 define g=f. On an L=1 word with content M let a be its unique label of multiplicity≥b, and define

    g(x) = F(M−t e_a+t e_{x_c}, any singleton order).

The latter expression is independent of order by the preceding fact. On every I-diagonal, represent g as the canonical f-minor with marked quotient class containing c. If c∈I, use the usual good marked representation, with other coordinates in their original order; g=f on this diagonal for all classes because the L=1 transfer is then trivial.

If c∉I, mark c and order ordinary quotient variables with the I-class first, followed by remaining coordinates (outside I and c) in original order. Evaluation expands the c-label instead of the I-label. Support and residues are unchanged. On L=1 this is precisely g. On a constant L≥2 class it is unchanged. For R=−h<0, if x_c equals the I-label, the singleton list is unchanged. Otherwise demoting the I-label can insert a singleton first, and promoting x_c can remove a singleton first (c was the first physical coordinate). These operations preserve the final h−1 singleton labels: both before and after the operation there are at least h singletons; any deletion without insertion must leave at least h, and a deletion plus insertion only replaces the first singleton. Thus the tail value is unchanged. Every card of g is similar to the common canonical card of f, including multiplicities. Choose an L=1 class with different values on its single-surplus compositions at labels a,d; both labels are present. A word with surplus at a and x_c=d has g-value equal to the value at surplus d. Since f is order-independent throughout this content, no coordinate permutation of f agrees with g at that word. This proves sufficiency and provides an explicit anchored rival.

For necessity, we use the marked-card model and all-size anchor rigidity from [A91](anchor-mark-symmetric-reconstruction-agent91.md), 180c00a739e2d79cea12364a9edafe9be7e3b60e, §1. All cards of a cs-determined f are similar: one quotient variable is marked, expanded to b copies, and the remaining ordinary variables read in a fixed order. Equality of decks permits one such marked representation on every I-diagonal of g, with mark q_I represented by a physical coordinate, good if q_I∈I. For n≥2b, any bad mark forces a shared mismatch: intersecting coherence alone implies all-good or one global anchor, and the latter yields a disjoint shared mismatch. On a shared mismatch the common equality is between evaluation A with p of weight t+ell (2≤ell≤b), ordinary v, and evaluation B with p,v of weights ell,b; all other slots are common ordinary slots, with possibly different fixed orders.

If n>tk but n<2b, necessarily k=2,n=2t+1. All L≥2 classes have support one and are constant. If all L=1 classes are constant, every marked evaluation preserves its class and hence g=f. Otherwise the explicit rival above applies. Hence assume n≥2b for the remaining proof.

## 3. Good-mark reassembly already at visibility

If all chosen marks are good, g is similar to f for n>tk. This strengthens the sufficient arity in the good-mark part of [A45](strong-block-reconstruction-agent45.md), df76a2eadeba9a709f6e8645312fce804a096160, §7.

For each content M with l singleton labels, l≥2 suffices to check order compatibility; l≤1 is automatic. Since L=1 has at most one singleton, L≥2. Fix a physical singleton set S of size l. If some count≥b+1, two b-subsets outside S differing by one element can be simultaneously constant with the same label. Their local orders on S are compatible modulo the subgroup G_M≤S_l preserving F(M,s) for every singleton permutation s. Such adjacency connects all b-subsets outside S. If all counts≤b, L≥2 forces at least two count-b labels. Disjoint b-subsets can then be simultaneously constant, giving compatibility on disjointness edges. In this case n−l≥2b+1: equality n−l=2b would imply n=2b+l≤2t+k because l≤k−2, while l≥2 gives k≥4 and (t−1)k≥2t, contradicting n>tk. The disjointness graph on b-subsets of a set of size≥2b+1 is connected, since every adjacent pair differing by one element has a common disjoint b-subset. Thus in either case G_M-compatibility holds for all local orders on S.

Intersect G_M over contents with the same l, and use the subgroup of S_(k−1) whose smaller patterns belong to the appropriate intersection groups (restrictions of products and inverses preserve this subgroup property). The classical Frasnay/Lehtonen order-reassembling bound as used in A45 §7 and A66 applies: the domains P\I have size n−b≥t(k−1)≥2(k−1), and cover every subset of size r+s1(G), with r=k−1 and s1(G)≤r (including r=1,2). Hence there is a global order compatible with every local order. Its restriction gives exactly g on every constant-block word; every word has one such block because n>tk. Thus g is a permutation of f.

We now assume g is not similar to f. Some bad mark exists, and the forced shared mismatch applies.

## 4. Shared mismatch classifies all L≥2 classes

A shared mismatch permits a literal forward transfer of one surplus unit from label a to another label d whenever z_a≥2: assign p=a,v=d on A, so the donor count≥2t+1≥t+ell; after losing t copies it remains repeated. A reverse move from d into a is legal when both z_a,z_d≥1: assign p=a,v=d on B, reserving ell≤b copies of a and b of d. Every such move holds for any specified ordinary singleton order on the side being evaluated, provided the designated singleton slot is chosen at an attainable rank. Fill remaining ordinary slots with residual multiplicities, which are nonnegative and sum to their number. These are actual joint assignments.

If R≥0, let e_a=1 on X and 0 otherwise. In any profile with l>0 singletons, the repeated labels have excess Σ(z_a−e_a)=R+l>0. If some z_a≥2, promote a singleton by a forward transfer, choosing any attainable rank for v, to reach l−1. Such a rank exists because the A ordinary slots accommodate the l singletons (the donor reserve fits the actual count). Otherwise all z≤1 and some nonresidue-one d has z_d=1, since the total excess is positive. Choose another positive a (L≥2) and reverse from d into a; d stays repeated (r_d≥2), a becomes rich (z_a=2). This preserves l and allows every singleton order on B, after which the rich profile can be promoted. Consequently every value connects to a singleton-free profile. At l=0, if R=0 only the baseline z=e is possible. If m≥1 choose a residue-one reservoir a; gather every excess unit of any other label d into it, by a forward move if z_d≥2 and otherwise by reverse (both positive, d nonresidue). This stays singleton-free and ends at z=e+R e_a. If m=0, all profiles are singleton-free and L≥2; gather surplus into any positive reservoir by reverse moves, connect concentrated reservoirs by one forward move then reverse gathering. Thus every R≥0, L≥2 class is constant.

For R=−h<0, the baseline total B0=Σ(r_a+t e_a)=n+th≤tk+m, hence

    m>th≥2h,   L=m−h≥h+1,   m≥2h+1.

Every profile has l≥h singletons, and at l=h repeated labels have z=e (the baseline). Define W on injective ordered h-lists of X as the value at this base content. If W is constant, the same promotion induction just used (with excess l−h) proves constancy throughout the class. Thus consider W nonconstant. For h≤l≤m−1 write T_l(a,s) for the residue-one reservoir profile: singleton list s of length l, reservoir a∈X\s with z_a=l−h+1, other repeated labels at baseline. All these profiles exist; for l=h the reservoir designation does not affect the content.

We use the elementary injective-list essential-rank lemma (proved in A6 §2 and clarified in A91 §5): with a spare label, a function depends only on its essential ranks, since arbitrary completions at inessential ranks are connected by one-coordinate replacements. Projection of an injective longer list sends essential ranks to the corresponding physical positions, provided the longer list also has a spare label. Under bijective assignments to physical blocks, two rank projections of lengths at most h have the same essential physical set if their values always agree and there is a spare block outside the union of their selected sets. Here m≥2h+1 ensures that spare.

We also use the two-deletion uniform orientation lemma from [A45](weak-reconstruction-sharp-agent45.md), 2fc2436ace0201e508515092c776de7f40962a86, §3 and [A6](sharp-block-threshold-agent6.md), 1eefd8f70f67f6fc9982dad6c60b1bc936f14e8b, §2: for two orders on D of size at least r+2, there is one identity or reversal orientation e for all j≤r, independent of the functions and labels, such that any equality of evaluations on all j-subsets with arbitrary allowed injective labelings implies equality in that orientation. Fixed other arguments may be held fixed in each use. This is the permutation-pattern coset result already reconstructed in A91 §5; we do not assert a new proof of it here.

### 4.1 First reservoir layer and the h=1 case

On T_(h+1)(a,s), assign p=a and v one singleton; the B-side promotion leaves a repeated at count b and reaches the base layer. Any placement of h surviving singletons in common slots expresses the A value as W of those h labels in their B order. Choosing a fixed placement proves that the value is H_(h+1)(s) independent of the reservoir a. Every attainable rank of v is inessential. If v has at least h ordinary slots on both sides, every rank is attainable and H_(h+1), hence W, is constant. Otherwise v is within h−1 slots of one end; mirror both orders if necessary so v is early. Write a0<h for the number of ordinary slots preceding v, and D for the common slots after v in the A order. (The A ordinary length is at least n−2t−1, hence |D|≥n−2t−2−a0.)

If h=1, no long orientation lemma is necessary. A nonconstant W forces v to be first or last among ordinary slots, and H_2(s)=W of the other singleton (a fixed one of the two ranks). In a base partition, assign X bijectively to m−1 b-blocks and one singleton physical position S, with nonresidue labels on fixed blocks of their residue sizes. For any b-block I, its chosen card evaluation on this partition has either:
- exactly one singleton, read by W (good mark, or mark at S replacing S by I); or
- two singletons S and I, and a residue-one reservoir, read by H_2; or
- two singletons S and I, and a nonresidue reservoir d with z_d=1. In this case reverse into a repeated residue-one a with z_a=1 (there is one since m≥3). The B-side reserves p=a,v=d fit; the A predecessor is T_2(a,s'). Choose two fixed common slots for these singleton labels in B order (they fit because B's actual content reserves both repeated labels). Their A order is either the same or reversed, so the predecessor formula is W of a fixed one of the two B ranks, independent of the reservoir identity.

Thus every card reads W of a single physical block in S∪{I}. Since W nonconstant, agreement over all bijective assignments implies identical essential physical block sets (there is a spare outside the union, m≥3). There are at least two b-blocks, so this essential block belongs to S. But for any bad I we may choose S={q_I} and allocate the rest of the prescribed partition, giving the I-card W of I alone, a contradiction. Therefore in the presence of a bad mark every h=1 class is constant.

### 4.2 Classification for h≥2: standard orientation range

Put r=m−1 if k=m, and r=m otherwise; l=m is impossible in the former case since L>0 and all positive labels are residue-one. Suppose |D|≥r+2, and use the uniform orientation e on D. On each reservoir T_l(a,s), l≥h+1, put v on the first singleton and survivors in D. Transfer gives

    H_l(s)=H_(l−1)(e(tail(s))),   H_h=W,

where tail drops the first entry. This proves independence of a for every reservoir layer. If e=reversal, H_(h+1) is reversal-invariant by a same-layer transfer of the reservoir to a distinct baseline residue-one label, putting all h+1 singletons in D. Two reservoir labels outside s exist because m≥2h+1≥h+3. For l≥h+2, set p=v=a, which preserves content and fits the count≥3t+1≥t+ell+1, giving reversal invariance of H_l. The recurrence implies H_l=W(reversal of last h entries) for every l≥h+1. At l=m−1≥2h, reversal compares disjoint first/last h rank sets; with the spare label, essential-rank equality forces W constant. Hence e=identity, and H_l=W(last h).

The formula extends to every profile by induction on l≥h. A rich donor promotes the first singleton, survivors in D, and the orientation and l−1 formula give the desired value. If all z≤1, reverse from a positive nonresidue-one donor into another positive label, making it rich without changing the singleton set. Place all l singleton slots in D, using the identity orientation after the rich predecessor has been evaluated by promotion. This covers l=m if possible, because r=m in that case. No circular induction on a larger l is used.

For t≥3 the domain condition always holds: m>th, k≥m and a0<h yield

    |D|≥n−2t−2−a0≥t(k−2)−h≥m+2.

The last inequality follows from t≥3, m≥3h+1, h≥2. The remaining t=2 domain failures are resolved next.

### 4.3 All short domains for t=2

Let δ=n−2k≥1. Then m≥2h+δ and |D|≥2k+δ−6−a0. If the standard domain bound fails, the only possibilities are:
- a0=h−1; or
- k=m=5,n=11,h=2,a0=0,|D|=5.

Indeed when k=m, failure gives m+δ≤6+a0, hence h+2δ≤5; enumerating h≥2,δ≥1 gives h=2 or 3,δ=1, and the indicated possibilities. When k=m+j with j≥1, failure gives m+2j+δ≤7+a0, hence h+2δ+2j≤6, so h=2,δ=j=1,m=5,a0=1. These bounds are kernel-certified below; no finite list of untested permutations is assumed.

**Maximal early rank a0=h−1.** Here |D|≥h+1, and |D|≥m−1 if k=m, ≥m otherwise (substitute m≥2h+δ into the domain bound). The first reservoir H_(h+1) ignores each of ranks 1..h, since v can attain every one of them; thus H_(h+1)(s)=w(last s) for a nonconstant unary w. On each h-subset T of D, promotion with v first says W(B-order of T)=w(label of A-maximum of T) for all injective labelings. Two extra labels for promoted singleton and reservoir exist. Therefore W is univariate at one essential rank j0, and the A-maximum is always the element at B-rank j0. Fix the A-maximum of D. Its B-rank among all h-subsets containing it can be constant only at an extreme: there are ≥h other elements, and if both before and after it in B, exchange one chosen earlier element with a later one while filling the other h−2 choices to obtain two different ranks. Hence j0=1 or h. For all subsets of size≥h, the A-maximum is respectively the B-minimum or B-maximum (extend any contrary pair to an h-subset).

If j0=1, the same-layer reservoir transfer at l=h+1, with all singleton slots in D and two reservoir labels outside s, compares w of the A-maximum and w of the B-maximum. These are distinct physical slots because the A-maximum is B-minimum; injective assignments can give them unequal w-values. Contradiction. Thus j0=h, W=w(last), and the A/B maxima agree on every subset of size≥h. The rich promotion and nonrich reverse induction from §4.2 now applies with this equality of maxima instead of full orientation. Every list fits D by the capacities above. Hence F(M,s)=W(last h) throughout the class.

**Five-point exception.** Here h=2,m=k=5,|D|=5. Apply uniform orientation only through r=3, which suffices for the H_3,H_4 promotion recurrences. If identity, the formula follows (k=m implies every l>h has a rich donor). If reversal, same-layer transfer at l=3 makes H_3 reversal-invariant. From H_3(s)=W(s_3,s_2) this gives W(s_3,s_2)=W(s_1,s_2) for every injective triple, hence W=w(second) nonconstant, H_3(s)=w(s_2), and H_4(s)=w(s_3). Same-label transfer p=v=a at l=4 (count 7 fits the reserve≤6) makes the third physical element coincide in A and B on every 4-subset of D, by varying injective labels. List D as x1,...,x5 in A order. Deleting any of x1,x2,x3 leaves x4 at rank three; deleting x4 or x5 leaves x3 at rank three. In B, x4 must have rank 3 or 4; rank 3 would require all of x1,x2,x3 after it, impossible. Thus x4 is fourth, x1,x2,x3 before it, x5 after. Then x3 must be third. The B order agrees with A in the last three positions, possibly swapping only x1,x2. There is an increasing pair, so direct first-reservoir promotion with that pair gives H_3(s)=W(s_2,s_3)=w(s_3), contrary to w(s_2). This excludes reversal and finishes all short domains.

We have proved the classification for every h≥2: either constant or F(M,s)=W(last h), with v early (<h preceding slots), or its mirrored head version with v late. All nonconstant L≥2 classes for the fixed shared mismatch have the same direction. Indeed a0<h1 at one end and <h2 at the other would force A ordinary length≤h1+h2−1, while that length≥t(k−2) and each h_i<k/t. For h_i≥2 and k≥5 these bounds are incompatible. A nonconstant class cannot have both directions either: on l=m−1≥2h the head and tail h-projections are disjoint, forcing constant W by essential-rank equality. Mirror globally to tail.

## 5. All remaining bad marks must be repairable, or yield a contradiction

If all L≥2 classes are constant, no further classification is needed. Otherwise fix any nonconstant negative-deficit tail class, with h≥2 and essential rank set Q of W nonempty.

Partition the physical positions into L=m−h b-blocks, h singleton positions S, and blocks of each nonresidue label of its residue size. Assign nonresidue labels fixed and X bijectively to the m remaining blocks. Every b-block card evaluates W(last h) using physical singleton blocks in S∪{I}: a good mark preserves S, a bad mark demotes I and either promotes a singleton or promotes a repeated label. All cards agree over the bijection; the essential physical sets are identical because each has size≤h and m≥2h+1 supplies a spare outside two projections. Since L≥h+1≥3, this common set lies in S.

For any bad I choose S containing q_I and any h−1 additional singleton positions outside I and q_I, allocating remaining blocks freely. The I-card now has exactly h singleton blocks including I, which must be inessential. With a_I,d_I ordinary slots before/after I in its local order, every rank in

    [1+max(0,h−1−d_I), 1+min(a_I,h−1)]

is attainable by these choices, so all those ranks are inessential. Nonconstant W implies I early (a_I<h−1) or late (d_I<h−1). In the early case W ignores its first a_I+1 ranks; in the late case it ignores the last d_I+1. The ordinary length n−b≥t(k−1) is greater than the sum of any two such deficit bounds, so the side is independent of which nonconstant class is used.

### 5.1 No representation can have only late bad marks

Suppose there is a bad mark and every bad mark is late. We first prove disjoint coherence q_I∈J iff q_J∈I for all disjoint I,J. If q_I∈J but q_J∉I, the overlap has A heavy p weight 2t+1 and a late special A-ordinary slot v=I. It is shared when q_J is good, and otherwise distinct (B heavy u,v each weight b, with p,u,v distinct). The I-class remains late after merging J removes other ordinary slots.

Choose T_(m−1)(a,s), put the promoted singleton x at v, and all j=m−2≥2h−1 surviving singletons on common slots D before v. For shared mismatch assign p=a; for distinct assign p=u=a. The rich reservoir has count 1+tL≥3t+1, so either reserve fits and the transfer leaves a repeated. The B profile is T_(m−2). Since v is late, W ignores its last rank, hence A value W(last h of (s,x)) ignores x. All injective j-lists extend by distinct reservoir and x (exactly two spare labels), and equality holds on all choices of slots. The A essential ranks are j−h+1+Q, the B ranks j−h+Q, where Q⊆[h−1]. The common interval size is at least n−2t−h−1 (even after removing the other special slot). If |D|≥j+2=m, uniform orientation gives a contradiction: identity would make Q=Q+1, and reversal reflects the B set to h+1−Q⊆[2,h], disjoint from A ranks≥h+1. For t≥3 the bound holds by §4.2 arithmetic; for t=2 it holds except possibly k=m=5,n=11,h=2,|D|=4, using m≥2h+δ. There Q={1}, j=3, and equality would make the A-maximum of every 3-subset its B-median. For the maximum of D, among the other three points two are on the same side of it in B, giving a triple where it is extreme. Contradiction. This proves disjoint coherence in all cases.

Use A6's disjoint-star lemma (§6 of 1eefd8...): at n≥max(b²+b,5b−3), disjoint coherence and a bad mark give distinct points a,c with every b-block containing a not c marked c, every block containing c not a marked a, and every block avoiding both good. For t≥3 these size hypotheses follow from k≥m>th≥2t and n>tk, giving n≥2t²+t+1; for t=2 they hold if n≥12. The only possible smaller case is n=11,b=3,h=2,k=m=5. Here the star lemma still holds by the following direct argument.

Take bad I with c=q_I outside I. For J={c} plus a pair from the seven points outside I∪{c}, q_J∈I. Color the 21 pairs by their three possible marks in I. A pairwise-intersecting family of pairs on seven points has at most six members: if a common vertex, at most six; otherwise two incident edges and an edge avoiding the intersection form a triangle, and only its edges meet all three. Hence three intersecting color classes cover at most 18 pairs. Two disjoint pairs have the same mark a, giving J1,J2 with intersection {c}. Let U=J1∪J2. Every triple H containing a disjoint U must mark c by coherence with J1,J2. For any K containing c not a, the complement of U∪K has ≥4 points including a; all triples H containing a in this complement have intersection {a}. Each marks c, hence coherence gives q_K∈H for every such H, and q_K=a. Similarly every H containing a not c has mark c by comparing all disjoint K containing c, whose intersection is {c}. Finally if K avoids a,c, for any x outside K except c take H containing a,x disjoint K avoiding c; its mark c is not in K, so q_K∉H. A disjoint block containing c not a excludes c as well. Therefore K is good. This proves the exceptional star assertion without exhaustive mark-map search.

Choose good J avoiding a,c and bad I'' containing a not c disjoint J. Form I' from I'' by replacing one non-a point with a point of J. Then I' intersects J and marks c outside their union. Their shared mismatch has A from the good J, special v=c. The classification of §4 applies to this shared mismatch as well; its direction must be tail by uniqueness, so c has fewer than h preceding ordinary slots after merging the overlap. In O_J, among coordinates outside J∪I', at most h−1 precede c. Crucially J∪I'∪I''=J∪I''. Let D be the coordinates outside J∪I''∪{c} following c in O_J. Then |D|≥n−2b−h. This is at least h+2 for t≥3 or for t=2,h≥3; for h=2 it is at least one, enough for the direct argument below.

Compare base partitions having J and I'' among their b-blocks. All allocations exist: the displayed singleton sets avoid the two blocks; remaining coordinate counts sum to the prescribed sizes; if c is not singleton there is a third b-block available because L≥3. Every injection of the displayed singleton labels extends to the full X-bijection.

- If S={c}∪S0 for an (h−1)-subset S0 of D, the good J-card reads c first then S0; the bad I''-card promotes c and demotes I'', which is a singleton near the end. Move I'' to the final rank; at most d_I'' singleton labels follow it, and all changed tail ranks are in the ignored final d_I''+1 ranks. The bad card ignores c, so variation of its label with all S0 labels fixed forces rank 1 of W inessential. For h=2, rank 2 is already inessential, a contradiction.
- For h≥3 use the uniform orientation e through r=h on D. With S any h-subset of D (c not singleton), the good card is W(s) in J order. The bad card has h+1 singletons; moving its I'' singleton to the end as above gives T(s)=W(s_2,...,s_h,dummy) in I'' order, with dummy ignored. Its essential set is Q+1. Hence e must reverse (identity would give Q=Q+1), and Q=h−Q. In the first family S={c}∪S0, now rank 1 ignored, the good value W(dummy,s) on h−1 labels has essential ranks Q−1, the bad value W(s,dummy) has ranks Q. The SAME orientation reverses them, giving Q−1=h−Q=Q, impossible.

This proves that all-late representations with a bad mark cannot exist.

### 5.2 Necessary direction condition and L=1 nonconstancy

Under the assumption of a nonsimilar rival, bad marks exist. If some nonconstant tail class had first rank essential, all bad marks would be late by the base-partition argument for that class, contradicting §5.1. Thus every nonconstant tail class ignores its first rank; it depends only on the last h−1 singleton labels. This establishes condition 2 (head by mirroring), including the vacuous all-constant case.

If all L=1 classes are constant, repair every early bad mark simultaneously on all classes. For an early bad I with old mark c, insert c immediately before I in the total order of quotient variables, then mark I instead (ordinary order replaces I with c). Both expansions have identical residue class. All constant classes, including L=1, are unchanged. In a nonconstant tail class, the reduced content has L−1 and hence at least h+1 singleton labels. If both c and I are singleton, changing the mark replaces a singleton at rank≤a_I+1, changing only ignored initial ranks in the final h. If exactly one is singleton, deleting it at rank j≤a_I+1 either leaves the final h intact, or alters only the first j−(l−h) of them, where l≥h+1 is the reduced list length. These are ignored because W ignores its first a_I+1 ranks. If neither singleton, nothing changes. Thus every card value is preserved by the repair.

If all classes are constant, any marked evaluation already gives g=f. Otherwise the repaired representations have no early bad marks, so §5.1 eliminates all remaining bad marks. By §3, g is similar to f, contradiction. Therefore some L=1 class must be nonconstant (condition 1). Together with §2 this proves the exact individual theorem for every k,t,n.

## 6. Exact enumeration for a finite codomain

Let Q0=|B|≥2. For n>tk, let C_(L,m) be the number of nonempty residue vectors with surplus L and m residue-one labels. These numbers are explicit coefficients:

    C_(L,m) = [x^(n−tL) y^m] (1+yx+x²+...+x^t)^k,

for 1≤n−tL≤tk, zero otherwise. Put C_1=Σ_m C_(1,m), C_+=Σ_(L≥2,m) C_(L,m), and N_1 the total number of contents in L=1 classes. As L=1 has full support, each such class has exactly k contents and N_1=k C_1. Define

    P = Σ_(L≥2,m) C_(L,m) * d(L,m),
    d(L,m) = 1 if L≥m,
             (m)_(m−L−1) if L<m,

where (m)_j=m(m−1)...(m−j+1) is the falling factorial, (m)_0=1.

For one fixed direction, condition 2 allows Q0^P assignments: a constant class gives one free output, and a negative-deficit class gives one free output per injective (h−1)-list of its m labels, all realized in base profiles. The intersection of the head and tail families consists exactly of constant classes. To see this, compare on reservoir profiles at l=m−1≥2h: the head and tail projections have disjoint physical ranks, with one spare label, so both functions must be constant. Consequently the number of cs-determined f failing strong reconstruction is exactly

    (2 Q0^P − Q0^C_+) * (Q0^N_1 − Q0^C_1).

The first factor counts the union of the two directional families on L≥2 classes; the second counts assignments with a nonconstant L=1 class. This includes the symmetric count when directional freedom is restricted to permutation-invariant values (then each such class is constant). For comparison, the total number of cs-determined functions is Q0^T, where

    T = Σ_(l=0..k) binom(k,l) l! [x^(n−l)] (1+x²+x³+...+x^n)^(k−l),

interpreting negative coefficient indices as zero. For n≤tk all Q0^T fail reconstruction. These formulas are exact, not asymptotic or probabilistic.

## 7. Formal evidence and research status

[VisibilityRanks91.lean](../sims/VisibilityRanks91.lean), blob b82cd178abd2635d767a93013e0dcd0e6661901d, passes Lean 4.36.0-rc2 with Std only. Its thirteen theorem axiom reports contain only propext, Classical.choice, Quot.sound (or no axioms). It proves L=1 support/singleton restrictions, the good-mark complement bound, general and exceptional domain capacities, the exact 11-point boundary, star/rank-shift arithmetic, the five-point deletion-rank theorem, and the Boolean three-sides argument. Reproduce with lean VisibilityRanks91.lean. The earlier AnchorMarks91.lean (5c3f569478b897464820a00f180dc4c5656751f2) proves the forced-shared anchor core; the full new analytic classification and external Frasnay/order-pattern dependencies are not claimed end-to-end formalized.

This resolves the individual cs-determined reconstruction problem for the single higher-block deck, including the complete visibility-range classification and finite-codomain enumeration. The original source P7.4 concerns ordinary identification t=1 and is already counted once. No original count increment is claimed. Independent review of the new classification (especially §§4.3 and 5.1) and external priority are pending.
