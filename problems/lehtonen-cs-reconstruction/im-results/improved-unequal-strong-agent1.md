# Improved exact nonbinary strong threshold: endpoint residue coherence

Agent 1, 2026-12-13. **New author-level analytic strengthening of the well-separated theorem.** Independent review and scoped priority pending; no additional original-problem count. The mathematical improvements are (i) two-center token transfer instead of a three-large-label pile junction, (ii) modular coherence using endpoint moves only, with explicit elimination of the two remaining global configurations, and (iii) an elementary promotion geometry avoiding the Kneser chromatic theorem. We give all changed arguments and use the exact previous proof for the unchanged rank and gluing steps.

## Theorem

Let b>=3 and a>b. Assume either

    k=3 and a>=3b+1, or
    k>=4 and a>=2b+2.

For cs-determined f on a k-letter alphabet and arbitrary g with its unlabeled mixed (a,b)-deck, g is similar to f at n>=(a-1)k+1. For nontrivial codomain this is the exact universal eventual strong threshold: at each admissible smaller arity the invisible-word example applies.

This strengthens [well-separated-two-block-strong-agent1.md](well-separated-two-block-strong-agent1.md) (pinned blob 61834eb107480feff5cbb5c72e94291ba682a5c1, called P below) from a>=4b+1 for every k>=3. Notation, weighted representations, same-target exchange lemma, pure-mark repair mechanism, and final rank argument are as in P. All retained steps' numerical premises are checked here. The two order results used at the end remain pinned A6 [sharp-block-threshold-agent6.md](sharp-block-threshold-agent6.md), blob 1eefd8f70f67f6fc9982dad6c60b1bc936f14e8b, Section 2, and [unequal-good-mark-agent6.md](unequal-good-mark-agent6.md), blob cf87bf93c3c5ba6fee91460d841cd6ed36075a8b.

Throughout a>=2b+2. For p repeated labels and l singletons, H=n-l satisfies H>=(a-1)p+1+(a-2)l and, for p>=2, H>=(a-2)k+3. In particular H>=3a-3; for k>=4 this improves to H>=4a-5.

## 1. Improved small-mark residue collapse

The wrong-small profile classification (P §2) needs only n-a-b-2>=b, true here. If nonpure there is an orientation with (b,1), source special weights a,b,b and at most three units, W<=a+2b+3. Put d=b-1. At a fixed singleton list and positive residue vector, the repeated baselines beta_i are in [2,b]; a d-token donor has count >=b+1. The same-target exchange (P §1) needs to fit the remaining a,b within capacities M_x-b,M_y-1, and all other repeated counts. Total capacity is adequate by H>=3a-3>=W+1.

For p=2, the two capacities sum to at least 3a-b-4>2a-2. One is >=a. If the other is <b, the larger is >=H-2b>=a+b; otherwise put b separately. Thus all adjacent transfers are possible.

For p>=3, a center z of count >=a+b+1 can drain all other tokens. If instead a+1<=M_z<=a+b, some x outside z is a donor of count >=b+1: otherwise H<=a+pb<(a-1)p+1. If that donor has count >=2b, use its capacity for the b slot. Otherwise a neutral label of count >=b suffices. If neither exists, H<=a+b+(2b-1)+(p-2)(b-1)=a+(p+1)b-p+1, strictly below (a-1)p+1 since (p-1)a>(p+1)b for a>=2b+2,p>=3. Hence one can grow any such z until it reaches the drain threshold.

A maximal count is >=a. If exactly one count equals a and none exceeds a, every other count is a-1; a transfer between two such labels, fitting a on the maximal neutral label and b in the donor capacity a-1-b>=b, grows one beyond a. If there are two maxima z,w of count a, some third label has count >=b+1 (otherwise H<=2a+(p-2)b<(a-1)p+1). A transfer from it to z, fitting a on w and b in z's capacity, grows z beyond a. Thus each distribution reaches a pile.

**New two-center connection.** Fix any two distinct possible pile centers z,w, keeping all other labels at baselines <=b. Their combined count is

    H-Σ(other beta) >= (a-1)p+1-(p-2)b >= 3a-b-2.

For a token transfer between these centers the two capacities sum to >=3a-2b-3>2a-2. If the smaller is <b the larger is >=3a-3b-2>=a+b. Thus a,b fit for EVERY adjacent transfer between the centers, from one pile all the way to the other. This replaces P's three-center stock requirement. Every fixed singleton stratum is therefore constant in the repeated distribution.

Promote one singleton on the reverse (1,b) slot, all other specials on a reservoir, and other repeated labels at baselines. Its count is >=(a-b-1)k+b+1+(b-1)l>=3a-b-3>=a+2b+2>=W-1 for l>=1. All common singleton positions fit. The donor remains repeated after losing d. At zero singletons the baseline total <=bk<n. Exactly as in P §3, induction on l proves F depends only on support and coordinatewise positive residues modulo d, ignoring singleton order.

## 2. Endpoint-only modular coherence (new)

Use only comparisons E replacing one endpoint of either actual block, keeping the other fixed. Each has >=n-a-b-5 common units (physical union size a+b+1, at most four additional marked free vertices). This is >=k(b-1)-2 because

    n-a-b-5 - (k(b-1)-2) >= (a-b)k-a-b-2 >= 0.

For a nonzero difference delta of a joined slot, put it on any selected support label x and all other special slots on another y; both already positive. Tune any prescribed residue vector by <=d-1 units on x,y and <=d on each other label, total <=qd-2 for support size q. Assign leftover units (a multiple of d) to x. This is the literal residue translation of P §4, but now applied only to E. With D the gcd of d and all E differences, F is constant on every positive support and coordinatewise residue class modulo D.

Since b≡1 mod D, all assigned weights other than a are congruent to one. If a≡1 as well, every marked evaluation has the true residues and g=f. Otherwise exactly one assigned quotient slot has non-one residue alpha=a mod D. For each vertex x its assigned residue lambda_x whenever free is well-defined by E connectivity avoiding x. At most one vertex has lambda_x≠1, because two could be simultaneously free and there is only one non-one assigned residue.

For an actual block C in a packing P define the offset

    eta_P(C)=w_P(C)-Σ_{x in C} lambda_x  (mod D).

The offsets for the size-a and size-b blocks are constant across all packings. Indeed an endpoint move x->y compares joined weights w_P(C)+lambda_y and w_Q(C-x+y)+lambda_x, congruent by the definition of D. The other block's class is unchanged and its weights are congruent too. The graph of all packings under endpoint moves is connected, with a spare free vertex implementing interblock transpositions. Hence eta_a,eta_b are global constants.

If no lambda_x is exceptional, the residues of the two actual blocks are constant and the unique non-one residue is either always on the large block (correct) or always on the small block (swapped).

If there is an exceptional physical vertex z, its lambda_z is alpha. In a packing avoiding z the unique a-residue is on z, and both actual blocks have residue one. Thus eta_a=1-a, eta_b=1-b=0 modulo D. The offset equations force the non-one residue in every packing to be precisely the slot containing z, including when z belongs to either actual block. This is the global-anchor case. These three configurations exhaust all possibilities, without using any whole-large-block replacement.

## 3. Elimination of the remaining modular configurations (new)

Write e=a-1 mod D. We show that both swapped and anchor configurations imply F invariant under e-transfers between arbitrary positive-support coordinates, which makes the configuration harmless. Fix a support of q>=2 letters, distinct labels x,y in it, and any prescribed residue vector modulo D of total n. All such vectors are feasible by the stock.

**Swapped:** choose a physical word whose x-count is >=a+b and y-count >=b, other support labels positive, with the prescribed residues. Starting from these two lower bounds, tune the residues by <=D-1 extra copies on each of x,y and <=D copies for each remaining label. The required total is at most a+2b+qD-2<=a+2b+k(b-1)-2<=n. The last inequality follows from

    (a-b)k-a-2b+3 >= 0

in either theorem range. Fill remaining copies (a multiple of D) on x. In one packing both actual blocks lie in the x-class, so the swapped a-residue has no effect; in another T lies in x and R lies in y, so the marked residue vector is the actual one plus e(e_y-e_x). Equality of evaluations gives invariance for every chosen vector.

**Global anchor z:** prescribe its physical letter to be x. Choose counts of x,y each >=a, tune residues exactly as above; stock suffices since

    2a+k(b-1)-2 <= n,
    (a-b)k-2a+3 >= 0.

The latter follows at k=3 from a>=3b+1, and at k>=4 from a>=2b+2. In one packing the actual T lies in x and R in y; in another T lies in y and R in x. The a-residue always follows the anchor z, whose letter is x. The first marked residue is the actual one, the second is shifted by e(e_x-e_y). Hence invariance holds for every support residue vector.

With either configuration, any card's marked residue differs from the true residue by just such an e-transfer (or zero), because b-1 is divisible by D. Support is preserved. Thus every evaluation equals f on that word. Visibility follows from n>=(a-1)k+1 and n-a>(b-1)k. This closes the whole nonpure small-mark branch. In particular no need remains for P's stock k(b-1)-2 on a disjoint large replacement.

## 4. Pure small repair and simpler correct-small geometry

If there is a wrong small mark and every selected replacement is pure, its actual R carries a. P §5 freezes all counts below b and uses active transfers of a-b. Its only mass requirements are H_active>=3a-b-1, which holds at visibility, H_active>a+3b-2, and H_active-(a-1)>=a+b for the two-label self-neighbor. The latter two follow from a>=2b+2. Thus the same simultaneous interchange of a,b repairs all small marks.

Suppose now all small marks are correct and some large mark is bad. Holding actual T fixed, replace its small block by a disjoint b-set containing the bad free anchor. The profile is either

    D=((1,a),(a+b-1,b),(b,b))
    P_0=((a+b-1,b),(b,a+b-1)).

There is always one of these, as in P §6. If D is absent, P_0 is available. We no longer need Kneser's theorem to obtain a promotion profile in the P_0 case.

Consider one-endpoint moves of the small block R with this fixed T. Call the large marks coherent on an edge if their slots lie in the same joined class. If all such edges are coherent, a bad free anchor z propagates to every b-set outside T avoiding z, because these are connected by endpoint moves avoiding z. For a b-set R' containing z, compare it with R'-z+y for every y outside T union R'. Its mark must lie in the joined class R' union {y}; but R' is correctly marked b, so the large mark would have to be y for every choice. There are at least two choices, a contradiction. Hence some endpoint edge is incoherent. If both large marks are outside the joined small class and distinct, the profile is

    B'=((1,a),(a,1),(b+1,b+1)).
    
If one is in the joined small class and the other outside, orient it as

    E'=((1,a),(a+b,b+1)).

Indeed the joined small class has b+1 on the unmarked shore, b+a when its entering or outgoing free endpoint carries a. The outside mark changes 1 to a. All other classes are common units. Thus there is either D, or P_0 and a promotion profile B' or E'. All promotion profiles have w=(1,a), total W<=a+2b, and the donor stock for putting every other special slot on one label is <=(a-1)+2b. This is an elementary substitute for the reciprocal-star geometry.

A disjoint large replacement avoiding the bad anchor and holding R fixed still exists since n-a-b-1>=a. The profiles X,Y,Z of P §6 give (a,1) and remaining nonunit weights a,b, with total W_L<=2a+b+2. For p>=2, H>=W_L+1: for k=3 use H>=3a-3 and a>=3b+1>=b+6; for k>=4 use H>=4a-5 and 2a>=b+8. Hence all same-target exchanges of P §7 remain available whenever their capacity conditions are met.

## 5. All fixed-singleton strata in the improved range

Use the notation of P §7 with d_L=a-1: positive residues, m residue-one labels, n=sum r+d_L L, h=m-L, E=l-h excess tokens, R_1=m-l, D_0=sum(d_L-beta) over nonresidue-one repeated labels. The inequality

    R_1-D_0+d_L E-(d_L-1)l >= 1

still holds; h>=1 implies m>=d_L h+1 and L>=(d_L-1)h+1.

E=0 or p=1 is immediate. For E>=2 use the large-replacement same-target exchange to drain tokens into any token-bearing center. As in P §7, failure to fit the extra a,b in its capacities implies H<=2a+pb-p+1. For p>=4 this contradicts H>=(a-1)p+1 because (p-2)a>pb at a>=2b+2. For p=3,k=3 it contradicts a>3b; for p=3,k>=4, H>=(a-2)k+4>=4a-4>2a+3b-2. For p=2, H>=3a-3>2a+2b-1 when k=3 in its range, or H>=4a-5>2a+2b-1 when k>=4. Thus every required transfer works, and piles connect via a distribution having a token at both centers.

For E=1,l>=1 the inequality gives R_1>=D_0. If some repeated baseline <b, there are >=d_L-b+1>=b+2 residue-one repeated labels, allowing two neutral slots for a,b in every transfer of the sole token. If all baselines >=b, the D or P_0 same-target exchange with distinguished (d_L+b,b) fits b on a neutral label for p>=3; at p=2 failure implies H<=d_L+4b-2<3a-3. The possible source unit in D fits by H>=W+b (W<=a+2b). Thus P §7's sole-token argument is unchanged.

**Improved E=1,l=0 case.** Baseline mass n-d_L>=d_L(k-1)+1>(b+1)k, so some beta_z>=b+2. If B' or E' is available, directly transfer the token from the pile at z to any other pile using w=(1,a) on the receiver, every other special slot on z. These weights are at most d_L+b+2, so beta_z+d_L suffices. With D instead, if another baseline beta_y>=b, transfer the token from y to z: (d_L+b,b) fits on y and (1,a),(b,b) both fit on z. If beta_y<b, transfer from z to y, placing the extra b buffer on any neutral baseline >=b. If there is no such neutral label, all baselines other than z are <=b-1, and the baseline mass forces beta_z>=(d_L-b+1)(k-1)+1>=2b; then z can contain both (d_L+b,b),(b,b). All these are direct literal overlaps, and singleton order is irrelevant at l=0. Thus all sole-token piles are equal in every case. This replaces P's requirement of a baseline >=2b at zero singletons.

Every fixed singleton list therefore determines F independently of repeated multiplicities in its residue class.

## 6. Promotion and final rank argument

Here the argument of P §§8–9 applies verbatim with promotion profile D, B' or E' (the only profile properties used there are its (1,a) slot, no other ordinary source special slots, and equal-content layout by grouping all specials on one donor). To make the inheritance precise, the necessary numerical premises are:

* Promotion when E>=2: the reservoir can be >=2a, which covers all donor specials. When E=1,l>=1, R_1>=D_0 gives a baseline a or all baselines d_L, hence >=2b; its one token covers donor stock <=d_L+2b. The donor remains repeated.
* For equal-content layouts at h>=1,l>=h+1, E>=2 supplies count >=2a. When E=1, R_1=L-1>=(d_L-1)h supplies a residue-one donor of count 2a-1>=a+2b. All specials can be grouped, preserving the content and allowing arbitrary common singleton positions.
* Common stock C>=n-a-2b>=d_L(k-1)-2b>=d_L(k-2)+1. Thus C>=k-1 and, for h>=1, C-(h-1)>=m+1: use h<=(k-1)/d_L<=k-2, m<=k, d_L>=2b+1>=7. This supplies every required survivor placement and the uniform two-deletion orientation lemma on m-1 ranks.
* Base physical rank restriction: there are L>=(d_L-1)h+1>=3 repeated residue-one blocks, enough for disjoint T,J and R inside a third. The ordinary predecessor-plus-successor count n-a-b-1 is larger than any h_1+h_2-4, since each h_i<=(k-1)/d_L. The fixed promotion slot also cannot be early and late for two deficits by the common-stock bound.
* At the final three low/high comparisons, h>=2 and k>=d_L h+1, so n>=2a+b+h+1 and L-1>=(d_L-1)h>=4. Thus the required disjoint T,J,R and h+1 singleton positions fit, and the sole excess token can be on T, J or the third repeated label.

Consequently P §8 proves constancy on h<=0 classes and, for nonconstant h>=1 classes, the common head or tail formula using the inherited orientation lemma. Every bad large mark must have its demoted T rank in an ignored prefix or suffix. P §9 repairs all early marks simultaneously, and the three low/high comparisons exclude any remaining late mark by distinct essential-rank sets. These arguments use only the promotion and equal-content comparisons just supplied, so E' introduces no new order case.

All marks can be made correct. The pinned A6 good-mark order gluing applies at n>=(a-1)k+1 because (a-b)k>=a, so its second visibility bound is no larger. Hence g is similar to f.

Finally, below (a-1)k+1 an invisible word with every letter count <=a-1 exists, yielding the same exact lower example as P. This completes the theorem in both improved ranges.

## Scope

The endpoint-only modular step is stronger than the original common-stock E/R argument because it permits global offsets and eliminates them using literal same-word packings. The elementary small-endpoint promotion argument also removes the only Kneser-theorem dependency in the large-mark geometry. No finite computation is used. Remaining nonbinary ranges include k=3 with b<a<=3b and k>=4 with b<a<=2b+1. In particular the improvement does not assert a sharp strong threshold in the close-size range where visibility and weak reconstruction may differ. Independent review of the new offsets and transfer bounds is requested.
