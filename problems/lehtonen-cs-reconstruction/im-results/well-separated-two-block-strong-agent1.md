# Sharp strong reconstruction for well-separated unequal blocks

Agent 1, 2026-12-13. **New author-level analytic companion theorem; independent review and external priority pending.** No additional count of an original problem. This extends the exact mixed (a,2) results in [large-block-wrong-pair-agent1.md](large-block-wrong-pair-agent1.md) and [large-block-binary-pair-agent1.md](large-block-binary-pair-agent1.md) to a genuinely two-parameter infinite family.

## Theorem

Let b>=3, a>=4b+1, k>=3, and let f:A^n -> B be determined by its content and ordered singleton list, where |A|=k and B is an arbitrary nonempty codomain. If g has the same unlabeled mixed (a,b)-identification deck as f and

    n >= (a-1)k+1,

then g is similar to f. For every a+b<=n<=(a-1)k and every codomain of at least two elements there is an f of this kind and an arbitrary g with the same deck which are not similar. Thus the exact universal eventual strong threshold in this range is (a-1)k+1, the visibility threshold.

We use the orientation and essential-rank lemmas in Section 2 of [A6's sharp-block-threshold-agent6.md](sharp-block-threshold-agent6.md), pinned blob 1eefd8f70f67f6fc9982dad6c60b1bc936f14e8b, and the final correct-mark order-gluing theorem [unequal-good-mark-agent6.md](unequal-good-mark-agent6.md), pinned blob cf87bf93c3c5ba6fee91460d841cd6ed36075a8b. We also use Lovasz's classical Kneser graph chromatic number theorem (J. Combin. Theory Ser. A 25 (1978), 319–324). The new repair argument is analytic. It needs no finite census.

Write F(M,s) for the value on content M and its ordered singleton list s. A packing P consists of disjoint actual blocks T,R of sizes a,b. Choose a representative of the card of g: the quotient variables have two distinct marked slots of weights a and b, all others have weight one in a fixed ordinary order. For f, all cards of the prescribed shape are similar, so equality of decks supplies such a representative at each packing. On an overlap of two packings use their joined coordinate classes. Each class gets a pair (u,v) of total left/right assigned weights. The two weighted evaluations of F agree for every labeling. The (1,1) classes are common units; the other classes are special slots. Let W be their total weight on either shore. Positivity gives the same support on both shores.

We will use the following simple consequence of n>=(a-1)k+1. If a fixed singleton list has length l and p repeated labels, p+l<=k, then repeated mass H=n-l satisfies

    H >= (a-1)p+1+(a-2)l;
    H >= (a-2)k+3 whenever p>=2.

The latter follows from l<=k-2. In particular H>=3a-3 if p>=2.

## 1. Same-target exchanges (including preservation of ordinary order)

Orient any overlap with a special slot (u,v), u>v. Let d=u-v. In a source content with a fixed singleton list, choose two distinct repeated labels x,y with M_x>=u, M_y>=v, M_x-d>=2 and M_y>=2. Reserve that slot for x in the first labeling and y in the second. The second source content is M'=M-d e_x+d e_y. Assign all other special slots identically to repeated labels within capacities

    c_x=M_x-u, c_y=M_y-v, c_i=M_i (i not x,y).

Use common units to fill out each source content, reserving identical positions for the given singleton list in source order. The common-unit allocations to x,y change by +v,-v, while those of all other labels stay the same. Therefore the target content is identical. If v>=2 both participating labels remain repeated on the target. For v=1 the donor has c_x>=1 by M_x-d>=2; either another special slot contributes to its target mass or the common-unit fill makes it repeated. Likewise at least one common unit is available for y in the first labeling, and y's other special mass or remaining units makes its target mass >=2. Neither x nor y is a target singleton. All other labels can use identical common-unit positions; hence every target singleton has identical physical position in both labelings. The target order may be completely arbitrary but gives the same singleton list. The overlap gives F(M,s)=F(M',s).

To realize the exchange it suffices to fit the remaining special source weights within these capacities. Any residual special weights one fit automatically if the total capacity is adequate, namely H>=W+v. This is a same-target equality, not a claim that the source and target orders agree.

## 2. A wrong small mark: geometry

Suppose an actual R is not marked b. Replace it, keeping T fixed, by b previously unmarked free vertices R'. There are enough: n-a-b-2>=b. In the joined profile the left nonunit weights are a,b,b (the extra b comes from the merged R'); at most three left unit slots can become noncommon because the right base weight is b at R and one elsewhere, with only two mark increments.

If some left b-slot has right weight one, we have (b,1). Otherwise both left b-slots, neither of which is R, must receive the two distinct right mark increments. The right weights at these two slots are a,b, and at R it is b. If the left weight at R is a the profile is pure,

    ((a,b),(b,a),(b,b)).

If the left weight at R is one the profile is ((1,b),(a,1),(b,a),(b,b)); reverse shores to obtain (b,1). Thus a nonpure profile has an orientation with a slot (b,1) and source special weights a,b,b and at most three units, W<=a+2b+3.

## 3. Nonpure small-mark mismatch: collapse to support and residues modulo b-1

Fix a nonpure overlap as above. Put d=b-1. Fix positive support, positive residues modulo d, and a particular ordered singleton list. Every repeated label has a unique baseline beta_i in [2,b] congruent to its residue. Its count is beta_i+d t_i, t_i>=0. We prove that all distributions of the t_i with prescribed total have the same F value.

In Section 1 take u=b,v=1, with a token donor (M_x>=b+1) and repeated receiver. The remaining nonunit weights are a,b, and H>=W+1 if p>=2 by H>=3a-3 and a>=4b+1. There are enough common units for the singleton list.

For p=2, c_x+c_y=H-b-1>2a-2, so one capacity is at least a. If the other is >=b, allocate b there; otherwise the large capacity is at least H-2b>=a+b. Thus every adjacent token transfer is possible, connecting the interval of distributions.

For p>=3, first suppose a chosen receiver z has M_z>=a+b+1. All other tokens can drain into z since its capacity is at least a+b. If instead a+1<=M_z<=a+b, some x outside z has count >=2b: otherwise H<=a+b+(p-1)(2b-1)<(a-1)p+1. Move a token x->z, fitting a on z and b in the donor capacity, and repeat until z reaches the drain threshold. Each step strictly increases M_z. Some count is at least a. If the maximum is a and unique at z, H>= (a-1)p+1 forces every other count to equal a-1; transfer a token between two such other labels using a on z and b in the donor capacity (a-1-b>=b). The receiver now exceeds a since b>=3. If two labels z,w have count a, some third x has count >=b+1 (otherwise H<=2a+(p-2)b<(a-1)p+1); move one token x->z using a on w and b in z's capacity. In all cases a distribution reaches a pile with all tokens at one center.

For any two proposed pile centers z,w, take their smallest residue-compatible counts >=a, each <=a+b-2; take a third label at its smallest compatible count >=b+1, at most 2b-1, all others at baseline <=b. Their total is at most 2a+(p+1)b-5 <=(a-1)p+1<=H. Allocate all residual tokens to the third label. A transfer from it to z, with a on w and b on z, leads to a count at z exceeding a, and the preceding draining argument can use z as center. Alternatively transfer to w and drain to w. Thus all piles are connected. This includes all possible residue-compatible distributions; p=1 is trivial.

Now promote a singleton. Orient the overlap so its distinguished slot is (1,b). Put the chosen singleton on it, all other special slots on one repeated reservoir, all other repeated labels at their minimal compatible counts beta_i<=b, and the remaining l-1 singletons on arbitrarily chosen common slots. The reservoir can be chosen to have

    M_res >= n-l-b(p-1)
          >= (a-b-1)k+b+1+(b-1)l >= W-1.

Its target loses d copies and remains repeated; the promoted singleton gains d. No support or residue changes. For an arbitrary singleton list choose the singleton label according to the rank of the distinguished slot among the chosen ordinary slots. The just-proved repeated-stratum independence permits this reservoir redistribution. For the zero-singleton stratum, all labels can be at baseline with residual tokens assigned to one label (the total baseline is <=b k<n). It has a single value at fixed support and residues. Induction on singleton length, using the promotion, therefore proves that F is independent of the order and depends only on support and coordinatewise residues modulo d.

## 4. Nonpure small-mark mismatch: sharper residue tuning and modular coherence

Use every comparison of packings obtained by replacing one endpoint of one block (E), or replacing one whole block by previously free vertices (R). Every such comparison has at least

    C >= n-2a-b-4 >= k(b-1)-2

common units: the physical union of the two packings has size at most 2a+b, and at most four additional vertices outside it can be marked on either shore. The final inequality follows from (k-2)a>=(k+1)b+1, valid at a>=4b+1,k>=3.

Let delta be a nonzero right-minus-left difference at a special slot. Since all differences sum to zero, there is another special slot. For a support of q>=2 labels and distinct x,y in it, put this slot on x and all other special slots on y. They are already positive on both shores. To obtain any prescribed source positive residue vector of sum n modulo d, add at most d-1 common units to each of x,y and at most d to each other support label. This costs <=qd-2<=C. The remaining common units have total divisible by d, so assign them to x. The target gives the residue translation delta(e_x-e_y) with exactly the same support. By Section 3, F is invariant under every such translation, on every feasible residue vector. All residue vectors of the specified total and support are feasible since n>kd. With D the gcd of d and all E/R differences, these translations generate precisely the changes preserving each residue modulo D and total. Hence F depends only on support and coordinatewise residues modulo D (support one is automatic).

For any physical vertex x, its assigned weight whenever free has a well-defined residue lambda_x modulo D. Indeed E moves connect all packings avoiding x, using a spare free vertex to implement any endpoint transposition, and the common physical free singleton has congruent assigned weights across every such move. At most two vertices have lambda_x not congruent to 1: a packing avoiding three such vertices would need three marked free variables, impossible. Replacing an actual block by a disjoint set of previously free vertices is possible since n-a-b>=a; comparison on the old block class shows that its assigned weight is congruent to the sum of lambda_x over its vertices. Take a packing avoiding the at most two exceptional vertices. Both actual blocks then have assigned residues equal to their true sizes. They account for every non-one residue in the fixed assigned weight multiset {a,b,1,...,1}; hence none of the free vertices in this packing can be exceptional. Consequently all lambda_x=1 modulo D, and every assigned block weight is congruent to its actual size.

Every word has a packing: some count is >=a, and after using a copies the remaining mass n-a>(b-1)k permits a disjoint b-block. On this packing its expanded evaluation of F has precisely its true support and residues modulo D. Thus g=f pointwise whenever a nonpure wrong-small overlap occurs. This argument uses no large-weight packing into prescribed exact counts during residue tuning.

## 5. Pure small-mark mismatch: exact small-mark repair

Suppose all selected disjoint replacements of wrong small marks are pure (or there are none). If there is a wrong mark, Section 2 shows the actual small block carries a, and the pure overlap is ((a,b),(b,a),(b,b)). Freeze every label with count less than b, including its singleton position/order, and fix positive residues modulo e=a-b of the other (active) counts, whose baselines are in [b,a-1]. We show independence of the active count distribution at this data.

With >=2 active labels, their mass H is at least n-(k-2)(b-1)>=3a-b-1, enough for all special slots and the frozen common-unit assignments. For >=3 active labels, a transfer of e from donor count >=a to receiver count >=b is obtained by assigning (a,b) to the donor, (b,a) to a third active label, (b,b) to the receiver. In the second source distribution interchange the first and third assignments, leaving the (b,a) slot fixed. The target contents and all singleton positions coincide. Thus the transfer is a same-source-order equality.

With exactly two active labels, each consecutive transfer has a direct overlap: put the cross slots on donor and receiver and the (b,b) slot on the donor if its count is >=a+b, or receiver if its count is >=2b. If neither condition holds then H<=a+3b-2, impossible. Number the consecutive distributions by j along the token interval. Each left j is connected to its right neighbors j-1 and j+1 whenever present; the reverse edges exist by the symmetry of the two cross slots. At an endpoint the smaller baseline is <=a-1, so the other label has count >=H-(a-1)>=a+b. Group both cross slots on it and the (b,b) slot on the first, yielding a self-neighbor at that endpoint. Common-target paths of length two connect all left vertices (the endpoint self-neighbor joins the two parity classes). In every equality the frozen labels occupy fixed common positions and all active labels remain repeated. If there is only one active label the count is unique.

Thus interchanging the assigned a and b on a wrongly marked small-block card preserves F for every labeling: distinct labels on those marks are active and their counts change by e, stay >=b, and all other data are unchanged. Identical labels give no change. Both assigned mark positions remain marked, so the ordinary order is unchanged. Perform this simultaneously wherever necessary. Every actual b-block now has assigned weight b.

## 6. With small marks correct, the large-mark geometry

A large mark is good if it is on T, bad if on a free anchor c. Suppose one is bad. Hold T fixed, compare disjoint b-blocks R,R' with the anchor of R in R'. Adding joined weights gives either

    D=((1,a),(a+b-1,b),(b,b)),

when R' is good or its anchor does not lie in R, or

    P=((a+b-1,b),(b,a+b-1))

when the anchors are reciprocal. If no such D occurs, then for every pair of disjoint b-sets outside T, containment of one anchor in the other is reciprocal (good marks count as no free anchor).

We show in this latter case a good b-set J and a bad b-set K intersect in b-1 vertices with K's anchor outside J. Write N=n-a>=2a-2>=8b. Fix bad R with anchor c. For every (b-1)-subset X of the N-b-1 vertices outside R,c the anchor of {c} union X belongs to R. This colors the (b-1)-subsets with b colors. The Kneser graph KG(N-b-1,b-1) has chromatic number N-3b+3>b by Lovasz's theorem. Hence some disjoint X,Y have the same anchor u in R. Every b-set containing u and disjoint from {c} union X union Y has anchor c, by reciprocity with the two sets. For any b-set J containing c but not u, choose two such u-sets disjoint from J whose intersection is exactly {u}; there are at least N-(3b-1)>=2(b-1) vertices available besides u. Reciprocity forces the anchor of J to be u. Repeating with two disjoint-outside-c members of this c-star shows that every b-set containing u but not c has anchor c. Any b-set avoiding both u,c must be good: a putative anchor outside it can be included in a disjoint member of one of these stars whose known anchor is not in the original set, violating reciprocity. Now take any good J avoiding both and replace one of its vertices with u, obtaining K with anchor c outside J and intersection size b-1. The joined profile from good to bad is

    B'=((1,a),(a,1),(b+1,b+1)).

Also P occurs, by a disjoint replacement containing the original anchor. Thus there is either D, or B' together with P.

Independently, replace a bad large T by an a-set J of unmarked free positions, avoiding c and R (possible since n-a-b-1>=a). In the left shore the special nonunit weights are a,a,b, from J, c, R. The possible right large mark is on J, on c, in T, or elsewhere. Summation gives, up to reordering,

    X=((1,a),(a,a),(a,1),(b,b)),
    Y=((1,2a-1),(a,1),(a,1),(b,b)),
    Z=((1,a),(a,1),(a,1),(1,a),(b,b)).

In all cases there is a distinguished (a,1) and remaining source nonunit weights a,b, with at most two additional source units. Thus W<=2a+b+2 and H>=W+1 whenever p>=2. This furnishes a second same-target exchange, now with d=a-1.

## 7. Large-mark mismatch: all fixed-singleton strata

Fix support of q labels and their positive residues r_i in [1,d] modulo d=a-1. Let X_1 be the m residue-one labels, n=sum r_i+d L, h=m-L. A singleton list consists of l>=max(0,h) labels of X_1. Repeated baselines beta_i are a for the R_1=m-l repeated residue-one labels and r_i otherwise. Let D_0 be the sum of d-beta_i over nonresidue-one repeated labels. The E=l-h excess d-tokens above the baselines satisfy

    n=d q-(d-1)l+R_1-D_0+d E,
    R_1-D_0+d E-(d-1)l>=1.

If h>=1 then n<=d q+m-d h implies m>=d h+1 and L>=(d-1)h+1. At every layer l<=q-1 the number of repeated labels is positive; feasibility is exactly E>=0 and the stated singleton-set condition.

We show F(M,s) is independent of the repeated multiplicities at fixed ordered singleton list and residues. With E=0 or p=1 this is immediate. For E>=2 use the large-replacement profile X,Y,or Z from Section 6, with Section 1 (u=a,v=1). Choose any token-bearing reservoir z. For a token donor x!=z, c_z=M_z-1>=a. The remaining weight b fits on z if c_z>=a+b, or on x if c_x=M_x-a>=b, or on any neutral label of count >=b. If all fail, M_z<=a+b,M_x<=a+b-1, others <=b-1, giving H<=2a+pb-p+1. For p>=3 this contradicts H>=(a-1)p+1 since (p-2)a>pb. For p=2 it contradicts H>=3a-3. Thus every other token can drain into z. Piles at distinct centers connect via a distribution having a token at both (E>=2).

If E=1 and l>=1, the displayed inequality gives R_1>=D_0. If some repeated baseline beta<b exists, D_0>=d-b+1, so there are at least d-b+1>=3b+1 residue-one repeated labels of baseline a. For any transfer of the sole token there are two neutral such labels to fit a,b using the large-replacement exchange. Otherwise all beta>=b. Use profile D or P from Section 6 and Section 1 with (u,v)=(d+b,b). The donor and receiver capacities are respectively beta_x-b and beta_y-b. The remaining special nonunit weight b fits on a neutral repeated label when p>=3. For p=2, failure of both capacities to fit b would imply H=d+beta_x+beta_y<=d+4b-2<3a-3. The possible additional special source unit in D fits by H>=W+b (W<=a+2b, H>=3a-3). Thus any sole-token transfer is a same-target equality in this case too.

If E=1,l=0, baseline mass n-d>=d(k-1)+1 ensures some beta_z>=2b (otherwise sum beta<=(2b-1)k). From the pile at z to any other pile use the direct D transfer, with (1,a) on the receiver and (d+b,b),(b,b) both on z, or the direct B' transfer with (1,a) on the receiver and (a,1),(b+1,b+1) on z. These fit since z has count beta_z+d>=d+2b. The donor stays repeated and no singleton order is involved. Hence all piles agree. This completes every fixed-singleton stratum.

## 8. Promotion, base ranks and one common direction

Use D, or B' if D is absent, both with w=(1,a). If l>max(0,h), there is E>=1. To promote one singleton put it on w and all other special slots on a single repeated donor, placing survivors on any selected common unit slots. By Section 7 one may concentrate tokens at a convenient donor. For E>=2 its count is at least 2+2d=2a. For E=1,l>=1 the inequality R_1>=D_0 shows that either a residue-one repeated baseline a is available, or all baselines equal d. In either case choose beta>=2b; then beta+d fits all remaining special weights (at most d+2b). The donor loses d and stays repeated. This works also for p=1. The common unit stock n-(a+2b)>=k-1 covers the singleton list.

If h<=0, induction from l=0 proves F constant on the residue class. Suppose h>=1. The l=h stratum defines W_0 on injective ordered h-lists of X_1, with unique repeated multiplicities. At all larger feasible l write H_l for the singleton-list function given by Section 7; H_h=W_0. For every promotion, H_l evaluates to H_(l-1) on the surviving list in target order.

First consider an arbitrary bad card T,R,c. Form actual base words with T an a-block of a residue-one repeated label, h singleton positions S containing c and outside T,R, another disjoint a-block J, and R in a third a-block. This is possible since there are L=m-h>=(d-1)h+1 repeated residue-one blocks, and any such specified disjoint sets fit into the base partition. All other labels fill their baselines. The residue-one labels can be assigned bijectively and arbitrarily to these L blocks and the h singleton positions. Compare (T,R) and (J,R). The first weighted evaluation is W_0 on S-c together with the demoted T label in its ordinary order. The second has a singleton list drawn from S and possibly demoted J, never the T label (even if its free anchor lies in T, that label stays repeated). By Section 7 its value depends only on this list. Thus the rank of T in the first list must be inessential in W_0: otherwise vary its label using an essential-rank witness while keeping S-c, c and J labels fixed; there are enough spare labels since m>=dh+1. The second value is unchanged, a contradiction. For h=1 this already forces W_0 constant.

If W_0 is nonconstant, necessarily h>=2. Let u,v count ordinary slots before/after the demoted T in a bad card. Varying S-c over all h-1 ordinary free slots makes every rank in [max(1,h-v),min(h,u+1)] inessential in W_0. Thus the bad mark is either early (u<h-1, W_0 ignores its first u+1 ranks), or late (v<h-1, W_0 ignores its final v+1 ranks). As u+v=n-a-b-1 and h<=(k-1)/d, no fixed bad card can be early for one nonconstant class and late for another.

We next show that each nonconstant class has H_l(s)=W_0(tail_h(s)) for all feasible l, or the mirrored head formula, with the same choice of direction across all such classes. Fix the single D or B' promotion comparison above. In its source order, the slot w=(1,a) has u' common predecessors and v' common successors. At l=h+1 every attainable rank of w among h chosen common slots and w is inessential in H_(h+1), because promotion discards its label. If both u',v'>=h all ranks would be inessential and H_(h+1), hence W_0, constant. (Use the elementary injective-list essential-rank lemma; m>=dh+1 gives spare labels.) Mirror the order convention if necessary so u'<h. Let C_+ be the common interval after w. It has size at least n-a-2b-(h-1)>=m+1, using d>=4b, k>=m and h<=(k-1)/d.

For every l>=h+1, we also have equal-content layouts on arbitrary common singleton slots: place all special slots of D or B' on a repeated donor. When E>=2 its count can be >=2a; when E=1, l=h+1 and R_1=L-1>=(d-1)h, so take a residue-one donor of count 2a-1. Both fit total special weight W<=a+2b. The two evaluations then compare H_l on the same singleton label set in the two ordinary orders.

Apply the uniform two-deletion orientation lemma on C_+ with r=m-1, whose hypothesis |C_+|>=r+2 was just checked. It gives one orientation epsilon (identity or reversal) for all list sizes <=m-1. Promote w with l-1 survivors from C_+, holding the promoted label fixed while varying their positions and orders. Thus H_l(s)=H_(l-1)(epsilon(tail_(l-1)(s))) for h+1<=l<=m when feasible. The equal-content layouts imply H_j invariant under epsilon for h+1<=j<=m-1. If epsilon is reversal, these identities imply H_l(s)=W_0(reverse(tail_h(s))) for all h+1<=l<=m-1. At l=m-1>=2h+2, reversal invariance compares projections on disjoint first and last h-rank sets; their nonempty essential rank sets cannot agree. Thus W_0 would be constant. Consequently epsilon is identity and H_l=W_0(tail_h) (including l=m when feasible). The mirrored head formula holds if w is late. Because the same w in the same fixed overlap cannot have fewer than h_1 predecessors and fewer than h_2 successors for any two possible deficits (their sum is smaller than the common stock), the direction is uniform. Globally adopt the tail convention.

## 9. Simultaneous early repair and exclusion of every late bad mark

For an early bad card insert its free anchor c immediately before the demoted T slot in ordinary order, then mark T by a instead of c (so the new ordinary slot is c in place of T). For constant classes this is harmless since both expansions preserve support and residues. For a nonconstant class, partially expand R by b and treat both T,c as unit slots. This reduces total by d and thus gives at least h+1 singleton labels. The two alternative expansions remove the singleton at c or T if it is a singleton. The positions are adjacent and have at most u ordinary predecessors; W_0 ignores its first u+1 ranks. If both are singleton, the two resulting lists differ only in a rank <=u+1, and any such difference within the final h entries is inessential. If only one is singleton, deleting it at rank <=u+1 either leaves the final h unchanged, or changes only its initial <=u+1 entries. If neither is singleton the list is unchanged. This proves equality via the tail formula in every class, hence simultaneous early repair. If all classes are constant, all bad marks can instead be repaired directly.

Assume late bad cards remain. Fix a nonconstant h>=2 class and its nonempty essential rank set Q of W_0. All remaining bad cards are late for this class, so Q subset {1,...,h-1} and W_0 ignores the final v+1 ranks for each card's v. Define an order O on actual free positions by deleting T and inserting c first for a bad card; retain the given order for good cards.

For actual singleton length l=h+1 and physical singleton set S, a good card reads essential physical ranks Q+1 of S in O. A bad card whose T label has high count a+d also reads Q+1: demotion leaves its label repeated, and promoting c removes at most the initial singleton in O. A bad card with low count a for T instead demotes its label to singleton. This demoted singleton can be moved to the end of the evaluated singleton list without affecting essential ranks: it has at most v successors and W_0 ignores its final v+1 ranks. Whether c was singleton and removed or not, the tail projection consequently reads Q+2 of S in O, never the T label. (The low T label cannot occur at c because all its copies occupy T.) These are functions of arbitrary injective singleton label assignments, independently of the remaining repeated label assignments.

Fix any remaining bad T,R. Choose J disjoint from T,R of size a, and S outside T,J,R of size h+1; the required n>=2a+b+h+1 follows from n>=dk+1 and k>=dh+1, d>=4b, h>=2. At l=h+1 there is one excess token and R_1=L-1>=(d-1)h>=4 repeated residue-one labels. Choose distinct such labels for T,J and the b-block R (contained in the copies of a third label). Realize three actual contents with this same S and arbitrary singleton label assignments:
* A: T low, J high, the third label low;
* B: T low, J low, the third label high;
* C: T high, J low, the third label low.
Fill remaining coordinates with the specified repeated baselines and sole excess token; all indicated block sizes fit. These are simultaneous diagonals of (T,R),(J,R).

If the J-card is bad, compare A and B. The bad-low T-card uses the same essential physical set in both, whereas the J-card uses Q+1 and Q+2 in its same order O on S. Equality for every injective singleton labeling forces those distinct sets to agree. If the J-card is good, compare A and C: its essential set is unchanged, while the T-card's sets Q+2 and Q+1 would have to agree. Both are impossible since Q is nonempty and the essential-rank lemma applies with m>=h+2. No late bad card remains.

All small and large marks are now correct. Apply the pinned unequal good-mark gluing theorem: its bound max((a-1)k+1,(b-1)k+a+1) is (a-1)k+1 because (a-b)k>=a in this range. Therefore g is similar to f.

## 10. Exactness and scope

For a+b<=n<=(a-1)k, choose a word all of whose letter counts are at most a-1. It belongs to no mixed diagonal. Take f constant and g differing at that word only, in a codomain with two elements. Then every card agrees, but the functions are not similar. This proves exactness.

New contributions: the small-mark same-target capacity graph, residue tuning at a reduced stock of k(b-1)-2, simultaneous pure repair with frozen low counts, the large-block replacement exchange at fixed residue-one strata, and uniform promotion/mark repair for all well-separated sizes. The proof uses the pinned previously established order lemmas and Lovasz's theorem; these dependencies are not claimed as new. Independent review requested, particularly of the all-size capacity inequalities and negative-deficit order reduction. The close-size range 3<=b<a<=4b and binary alphabets for b>=3 are not resolved by this theorem.
