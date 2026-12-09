# Unrestricted forced-singleton classes and removal of the repeated-stock hypothesis

Agent 22, Issue #4142, 2026-12-09. Author-level quantitative companion to Lehtonen P7.4. No additional original-problem count. Independent review and external priority not established.

## Results

Let b>=3, t>=2, k>=3, d=b-1, n=bt+m, and let f on a k-letter alphabet be content-and-singletons (cs) determined. Let g be arbitrary with the same deck obtained by identifying t disjoint b-element blocks, modulo permutations of quotient variables. Set the visibility boundary n0=bt+d(k-1).

**Theorem 1 (no-stock positive-slack theorem).** Strong reconstruction holds at

    m >= max(t+1, d(k-1)+1),

with NO repeated-stock condition n>=bk-b+2. This removes the latter hypothesis of A29's [slack-one theorem](uniform-cs-slack-one-agent29.md), exact blob bcc9faeec623872eabaf5cb084dffb8aec4c799d. In particular for every 2<=t<b and every k>=3 the eventual universal strong threshold is exactly bt+d(k-1)+1, by A29's existing fixed-coordinate lower example. The exact threshold (b+1)t+1 for t>=d(k-1) is retained.

**Theorem 2 (complete three/four block visibility ranges).** For b=t=3 or b=t=4 and EVERY k>=3, the exact eventual universal strong threshold is n0: respectively 2k+7 and 3k+13. This closes the arbitrary-cs stock gap at these two boundary shapes, not just a finite extension of k<=10 or k<=18. The binary thresholds remain those of A29's separate [binary theorem](uniform-binary-boundary-agent29.md). Exact visibility for other t>=b remains separate.

The new mechanism is a classification of forced classes under any false chosen mark: repeated multiplicities become irrelevant, the value necessarily factors through a prefix or suffix of the singleton list, and false marks can occur only at truly invisible unit positions. No injectivity of the induced function on extreme tuples is assumed. Harmless marks are then normalized by actual card automorphisms, allowing the existing true-mark order gluing. The argument does not assert unrestricted false-mark-implies-residue-constancy, which is false (see [explicit example](forced-singleton-extremes-agent22.md)).

## 1. Setup and forced token estimates

Every f-card is similar, so for each packing P choose a representation of g's card by t marked quotient classes of represented weight b, with a linear order on the m other classes (represented unit weights). An actual block may be unmarked, exactly when some actual free vertex is marked. Fix all chosen representations. On any joint diagonal the two represented states give the same g value. All representations of the same word have the same positive support and positive residues modulo d, because their weights are positive and congruent to one modulo d.

For a fixed nonempty positive-residue class C let H be its support, h=|H|, r_i in {1,...,d} its positive residues, h1 the number of residue-one labels, R=(n-sum r_i)/d its token count, B=sum r_i+d*h1 its least total repeated baseline, and L=max(0,(B-n)/d) its forced singleton minimum. If L>0 then R=h1-L. Every attainable ordered list of l singleton letters is an injective list of l residue-one labels. At l=L the content is unique given the singleton set: all other residue-one counts b, the other counts their positive residues. All l between L and the attainable maximum occur by moving surplus tokens among repeated labels. In particular L+1 is attainable whenever R>=2. For every fixed attainable l, every injective l-list of residue-one labels is feasible, by relabeling within the residue-one class.

Write s0=n-n0>=0. As in the previous [one-forced-singleton theorem](one-forced-singleton-agent22.md), exact blob 0435ae5dcad276cc9bf8a5d282f1e4dc8130951d, for L>0,

    h1 >= bt+s0+d(k-h)+d(L-1),
    R >= bt-1+s0+(d-1)(L-1),
    Q(M)=sum floor(M_i/b) >= ceil(R/2).

The first follows from B<=d*h+h1; the last from floor((r_i+d*z_i)/b)>=ceil(z_i/2) for counts r_i+d*z_i. Thus for L>=2, R>=2t+3 and Q>=t+2 in either of the regimes of interest: s0>=1 for any b>=3,t>=2, or b=t in {3,4} at s0=0. (The only potential exception to this bound at exact visibility is b=3,t=2,L=2,R=6, not needed here.) Also k>=bt+d(L-1), m>=d(k-1), and l<=k-1. These give m>=t+b, m-b>=l, and ample units for the following constructions. L=1 classes are already constant under a false mark by the pinned one-forced-singleton theorem; L=0 is handled separately below.

In Sections 2–4 fix a false mark somewhere, and consider ANY class with L>=2 and R>=2t+3. Nothing is assumed about its values or about other classes.

## 2. A fixed order-preserving transfer slot

Take a packing P with an unmarked actual block B0 and choose b unmarked actual free vertices U. Replace B0 by U through single endpoint exchanges. If a first adjacent marking mismatch occurs, its original side has both merging classes unmarked (previous agreements preserve these two bits), so its smaller merge mark sum j is zero. Otherwise the initial/final joint diagonal has two exchanged groups with represented weights (b,1),(1,b) on U,B0, t common heavy classes, and m-b-1 common unit classes. This is the whole-block dichotomy from the preceding proof.

In the j=0 case use the lower-merge side as source. Choose a common pair X,Y of classes with represented weights respectively (b,1),(1,1), consecutive in the OTHER side's common-unit order. Such adjacent unlike types exist because both occur: the mismatch gives a (b,1) class and u>=m-2-t>0 gives a (1,1) class. The merged class cannot carry a singleton. Assign donor label A on X and recipient C on Y. A reserve of mass b on A and mass 1 on C leaves quota

    Q' = Q-1-[C mod b=0] >= t,

since all forced profiles here have Q>=t+2. Reserve source merged mass 2 at cost at most one quota, leaving t-1 heavy slots, which fit by the exact quota criterion. Fill residual unit slots. Swapping the two labels on X,Y preserves the OTHER content, and if A>b or C>1 at least one of the labels is repeated on that side. The other singleton order is unchanged, since X,Y are consecutive after ignoring groups that cannot be singleton. Therefore the two source states have equal value and counts related by transfer of d copies A->C.

**New observation in the whole-block case:** do not use the direct transfer between the two exchanged groups, which may reorder the surviving singleton list. Instead let X be the exchanged group U of b source unit variables (all equal on the joint diagonal), which is ONE unit variable on the other side. Choose a common (1,1) unit Y consecutive to X in the other side's order after ignoring the b equal units of the opposite group B0 (none of which can be singleton). There is such a neighbour because m-b-1>0. Reserve b copies of A on X, one C on Y, and fill the t common heavy slots, possible since Q'>=t; B0 is an available single unit on the source, as are the remaining common units. Swap A,C on X,Y. The other represented masses of these two groups are both one, hence its content stays unchanged, and the same consecutive-unit argument preserves its singleton order whenever A>b or C>1. This yields a source equality for the transfer A->C with the surviving singleton list in its ORIGINAL source order. The b grouped source units in X are never singletons, before or after the swap.

In either construction, fix the two compared representations and the chosen slot Y once and for all. The eligible source unit positions for singleton labels exclude the two merged units in the j=0 case, or the b grouped units X in the whole-block case. No other unit positions need be excluded. There are a eligible positions before Y and c after Y, with a+c>=m-b-1. If the recipient is singleton, it may be put at Y at any prescribed rank

    I_l = [max(1,l-c), min(l,a+1)]

in a singleton list of length l, by using l-1 eligible positions before/after as appropriate. For a repeated recipient all l singleton labels can be put in any eligible unit positions except Y; if Y is not singleton there are enough such positions (m-b-1>=k-1 in the forced ranges, from k>=bt+d(L-1)). All remaining labels are repeated and their counts can fill the reserved groups, heavy slots and residual units exactly: setting aside singleton counts removes only unit stock, not quota. This justifies every prescribed source order and every specified rank in I_l, not merely some deletion.

## 3. Forced-class classification: arbitrary values factor through an extreme list

First fix the singleton set and its order. Counts of repeated labels are their least repeated baselines (b for residue one, r_i otherwise) plus nonnegative d-token surplus. Any two such profiles are connected by one-token transfers among repeated labels, with donor strictly above its baseline. Such donor has A>=b+1 and remains repeated; the recipient is repeated, and Q'>=t always. Section 2 realizes every such edge with unchanged source singleton list. Consequently the value F(M,S) depends only on S, not on the repeated multiplicities. Write H_l(S) for this well-defined value in C.

If l>L, there is surplus above the repeated baselines (exactly l-L tokens). Choose a repeated surplus donor A, and let the recipient be the singleton in ANY specified rank p in I_l. Section 2 preserves the order of surviving singleton labels and gives the deletion equality

    H_l(S) = H_{l-1}(S with rank p deleted),    for every p in I_l.     (1)

This works for all injective lists of every attainable length. There is no assumption of symmetry or injectivity of H_l.

At l=L+1, compare (1) at consecutive allowable ranks p,p+1. Given two ordered L-tuples differing only at rank p, place their two differing labels consecutively at p,p+1 of an L+1 tuple, with the remaining labels fixed. The two deletions yield exactly those tuples. Thus H_L is insensitive to replacing any entry at rank p when both deletion ranks are allowable. Replacement by a fresh label gives the whole independence assertion: for any fixed values at the other ranks, the graph of injective lists on the remaining ranks is connected by single-coordinate replacements. Indeed move entries toward a desired tuple, using a spare label not in the current tuple to break any cycles of misplaced entries. There is a spare since h1>L. Fixed positions are not touched.

The elementary room inequalities needed to identify the resulting extreme are

    a+c >= 2L,
    a<L implies c>=k-2,
    c<L implies a>=k-2.

They follow from a+c>=m-b-1, m>=d(k-1), k>=bt+d(L-1), b>=3,t>=2 (and are checked in Lean below). In particular:

* If a,c>=L, every rank at l=L+1 can be deleted. All L ranks are insensitive, so H_L is constant. Every longer list reaches a minimal one by (1), hence the whole class is constant.
* If a<L, then c>=k-2>=l-1 at every attainable l. At length L+1, the allowable ranks are 1,...,a+1, so H_L ignores the first a ranks and depends only on the last L-a entries. At every greater length the first entry can be deleted, preserving the last L entries. Consequently all H_l factor through the SAME ordered suffix of length L-a (or a shorter one if further dependence is absent).
* If c<L, symmetrically all H_l factor through the SAME ordered prefix of length L-c.

Hence in each nonconstant forced class there is a prefix or suffix of length s with 1<=s<=L through which every H_l factors, with a single arbitrary value function on injective s-tuples. Choose the minimal such s in the resulting orientation. In particular the s-th rank counted from that extreme is essential: there are two s-tuples differing only there with different values. No condition on the codomain beyond being nonempty is required. The classification is a consequence of one fixed mismatch/whole-block comparison, not a hypothesis about f.

## 4. Every actual unmarked block occupies an invisible unit rank

Consider ANY chosen representation with a false mark, not necessarily the source used in Section 2. Let q be its number of marked actual free vertices, so it has q unmarked actual blocks. Fix one such block B0 at canonical unit rank j (1-based), and fix a nonconstant forced class with minimal extreme length s from Section 3. We show j is invisible to that extreme for all attainable singleton lengths. It suffices to treat a prefix, since reflecting unit ranks and reversing singleton lists treats a suffix.

### 4.1 Excluding the essential rank by a two-word comparison

If s<=j<=m-L+s, the block at rank j can carry the s-th singleton of an L-list: there are at least s-1 units before and L-s after. Choose two L-tuples S,S' differing only at rank s, with distinct replacement labels alpha,beta, on which the f values differ. Such tuples exist by the essentiality of rank s: complete the witnessing s-tuples with identical L-s tail labels disjoint from both. There are enough labels since h1>=L+1.

Place the minimal represented profile of S on this packing P with alpha at B0. All R repeated residue-one labels have count b, including beta. Assign all t marked classes distinct repeated labels other than beta (R-1>=t); then complete the units with their required multiplicities and singleton order. In the actual word w, alpha has count b (the actual unmarked block), beta has count at least b (it occupies b unmarked quotient classes). Among the R-1 repeated residue-one labels other than beta, all except the q marked-free ones have actual count at least b. There are at least R-1-q>=t such safe labels. Choose a new packing P' with one equal b-block from each of t distinct safe labels, avoiding ALL alpha and beta positions.

Now globally interchange alpha and beta in w to obtain w'. Both words are compatible with P and P'. On P the represented singleton list changes exactly from S to S' and the residue class is the same. On P' both changed labels occupy at least b separate free variables, hence are not represented singleton in either word. All other represented singleton positions and labels are identical. By the repeated-count independence of Section 3, their values on P' coincide. This contradicts the differing values on P. Thus j cannot lie in the stated essential-rank interval.

### 4.2 Excluding earlier ranks by deletion, not by injectivity

It remains possible that j<s. Merely knowing that some earlier rank is inessential for replacement would NOT suffice, because removing an earlier singleton may shift the essential rank. We now compare a length L+1 profile with a length L profile.

For ANY injective list T of L+1 singleton labels, place its first label alpha at B0: j<s<=L and m>=2L give room for all L subsequent singleton labels after j. Choose a repeated residue-one donor A not in T. At l=L+1 there are R-1 repeated residue-one labels and exactly one surplus token, which we allocate to A to give count 2b-1; all other repeated residue-one labels have count b, other labels keep their baselines. Assign all t marked variables distinct count-b labels other than A. Place A on 2b-1 unmarked actual free positions; there are enough even after singleton placement, since

    m-q-(L+1) >= 2b-1.

Fill the rest arbitrarily according to the profile. The actual alpha count is b and actual A count 2b-1. Among the R-2 other repeated residue-one labels at least R-2-q>=t have actual count >=b. Choose P' of t disjoint b-blocks from distinct such labels, avoiding ALL alpha and A positions.

Change d=b-1 of the actual free positions carrying A to alpha, obtaining w'. Both words remain compatible with P and P'. On P the represented counts change from alpha=1,A=2b-1 to alpha=b,A=b, leaving singleton list T with its first entry deleted. On P' both changed labels occupy at least b actual free positions in both words, hence neither can be represented singleton, and the singleton lists agree. Their residue class also agrees; repeated-count independence yields

    H_{L+1}(T) = H_L(T without its first entry)             (2)

for EVERY such T. The scalar room and safe-label inequalities follow from Section 1 and are checked in Lean. In particular R>=bt-1+(b-2)(L-1), L>=2 implies R-2-q>=t, even at b=3,t=2.

But H_l factors through the first s entries at every length. Identity (2) contradicts essentiality of rank s: let the two unequal witnessing s-tuples be u alpha and u beta with common prefix u of length s-1. Take two lists T,T' starting with a fresh label, then u, then alpha or beta, then identical padding to length L+1. Such padding exists because h1>=L+2. Their first s entries coincide, whereas after deleting the first entry the essential s-th rank differs and has unequal values. Contradiction. Thus j<s is impossible as well.

We have proved every unmarked actual block in a prefix class has

    j > m-L+s,

i.e. its unit rank is in the last L-s positions. For a suffix class it must lie in the first L-s positions. Those are exactly invisible unit intervals: every word of the class has at least L singleton letters, so the first s of them cannot be in the last L-s unit positions (and vice versa for suffix). Both replacement and deletion tests were needed; neither assumes injectivity of the tuple value function.

## 5. Normalize all false marks simultaneously

Suppose that under the fixed chosen representations all L<=1 classes have been proved constant, and every L>=2 class satisfies R>=2t+3. If there is a false mark, Sections 2–4 classify all nonconstant classes as extreme-list functions. Let N consist of canonical unit ranks lying in the invisible interval for EVERY nonconstant class. If there are no nonconstant classes, all ranks qualify. Every unmarked actual block in every representation lies in N.

The canonical f-card is invariant under every permutation of the t canonical heavy variables together with the units in N, fixing all other units. Indeed positive support/residue class is preserved. Singleton status of a fixed unit outside this permuted set cannot change: whether its label occurs at any other canonical variable is unchanged, and weights of all variables are positive. In a prefix class all of N lies in the last L-s units. At least s singleton labels occur before those units (there are at least L altogether), and their values and order remain fixed, so the first s singleton labels and hence f value are unchanged. The suffix case reverses the order. Constant classes are immediate. This proves an actual automorphism subgroup of the whole canonical card, simultaneously across all classes, not merely local indistinguishability of some values.

For any packing with q false marks, pair each of its unmarked actual blocks with a marked actual free vertex. Swap their canonical variables using this subgroup (the former belongs to N, the latter is heavy). After the q swaps all marks are true and the represented card function is identical. Do this independently on every packing. Thus the original deck equality admits all-true representations. No need to force f to be residue-constant, and no need to change g.

## 6. No-stock positive-slack theorem for all b,t

If n>=bk-b+2, Theorem 1 is A29's pinned slack-one theorem. Otherwise n<=bk-b+1; since n>=n0+1, this forces k>=bt+1. Hence m is large (m>=d(k-1)+1>=t+b and m-1>2(t-2)), as are the support sizes of any low/near-low profile. If all marks are true, use the gluing argument below. If some mark is false, every L=1 class is constant by the pinned one-forced-singleton theorem and every L>=2 class meets the R>=2t+3 bound of Section 1. We need only prove constancy on each L=0 class, independently of other classes. Here is a direct proof in this sparse stock-deficient regime for all b,t (not just t=b).

A profile has Q>=t by visibility. Call Q=t low and Q>=t+1 high. At low quota the total deficit of the k remainders modulo b from d is d-s0<=d-1; hence all labels are present, all remainders positive, at most one singleton. At Q=t+1 the total deficit is b+d-s0<=2d, so at most two labels have zero remainder (including absent labels). In particular such a profile has many positive-remainder labels.

The high transfer dichotomy of Section 2 supplies A->C whenever Q'=Q-1-[C mod b=0]>=t (and donor/recipient satisfy A>b or C>1). For j=0 if Q'=t-1 at a high profile, recipient has original remainder zero and residual remainder d>=2, so the merged mass 2 fits at zero quota loss. In the whole-block case a high/high edge can fail its reserve only when Q=t+1 and recipient remainder zero. If both endpoints have no singleton, the donor necessarily has remainder d (otherwise quota drops below high); choose a third repeated label E of positive remainder, which exists since there are at most two zero remainders and k>=bt+1. Transfer A->E first (quota rises to t+2), then E->C, restoring E. These are high no-singleton transfers, so all values along the detour agree. The direct whole-block rule of the earlier proof would suffice here, or the order-preserving version of Section 2.

For low profiles take any adjacent mismatch with smaller merge mark sum j<=1: ordinary global coherence would force true marks if none mismatched; a 2/2 mismatch is bypassed through a common free vertex unmarked on both sides (m-1>2(t-2)). The resulting two comparisons each have merge sum one on an original side, and cannot both agree unless the original comparison did. All these comparisons have a common (1,1) unit since m>=t+b. As in Section 2 use consecutive other-side units X,Y with source weights b,1. For an order-safe transfer A->C the reserve leaves Q'=t-1 since all original remainders positive. For j=0 some residual remainder >=2 exists: the total residual deficit is at most d, while making all k remainders <=1 would require (d-1)k>d. So the merge mass 2 fits at zero loss. For j=1, unless every residual positive quota is on the sole possible zero-remainder label C, a residual label with quota and positive remainder accommodates the merge mass b+1 at loss one, leaving t-2 heavy slots. The exception requires C's original remainder one, q_A=1, q_C=t-1, all other quotas zero, and all other original remainders d (the deficit budget d-1 is exhausted). Then A=b+d and C=b(t-1)+1, so both repeated. Pick a third E (count d). Transfer A->E instead using the same low rule: all residual remainders positive, so merge fits. Quota rises to t+1. Transfer E->C by the high rule, since C remainder one gives Q'=t. This restores E and achieves the desired transfer, with all labels repeated throughout. This is exactly the stock-independent low repair of A29's slack-one proof, but here no dense/small-support exception occurs.

For L=0, B<=n. The no-singleton profiles exist and form a token simplex of counts above least repeated baselines. Any two are connected by transfers between repeated labels (donor above baseline). Each edge is realized by high/high transfers and their detour, or the low rules applied at a low endpoint (equality can be reversed). Thus every no-singleton profile in this class has the same value. If a singleton exists, some repeated label has surplus above its baseline because B<=n. Promote one singleton using it, with donor staying repeated. On a high profile Q'>=t and promotion preserves or increases quota. On a low profile there is at most one singleton, and its promotion fits the low rules: the j=1 exception is impossible since recipient initially has no quota. It reaches a high state (the promoted count b now has remainder zero, impossible at low quota). The order of surviving singleton labels is allowed to be arbitrary; each promotion drops their number by one. Repeating reaches a no-singleton profile. Every equality here stays in C, so this proves full L=0 constancy, even on smaller supports and regardless of values in forced classes. A one-letter class is trivial.

Sections 1–5 now normalize all marks. The following true-mark gluing is the previous A29 argument (e.g. [reduced-slack theorem](uniform-reduced-slack-agent29.md), Section 5, exact blob 9a1cc6859ee00fe1eaa90e2b23dd87fe50590c60). Fix a content with l singleton positions T. If Q>=t+1, whole-block replacement overlaps realize the content with any fixed singleton bijection onto T. Such exchanges connect the packings avoiding T: simulate an endpoint exchange via a temporary disjoint b-block avoiding the incoming vertex, possible since m-l>=b+1. If Q=t, all remainders positive, so a positive-quota label with positive remainder supplies the actual merged class of size b+1 in an endpoint overlap, leaving t-1 other quotas. Endpoint exchanges avoiding T are connected, and these overlaps again realize every singleton bijection. Thus the local orders agree modulo every content's singleton-rank stabilizer, and intersecting stabilizers gives the compatible rank-pattern subgroup used in A29's gluing. Every 2(k-1)-set can be free since m>=2(k-1). The cited Frasnay G-reassembling step supplies a single global coordinate order. Visibility then gives g similar to f. This argument is stock-independent. It also applies if marks were all true from the start.

This completes Theorem 1. For 2<=t<b use the existing lower at n0 in [A29 fixed-coordinate switch](uniform-block-sharp-binary-agent29.md), exact blob 16276b30a96e1b5db1db0799c3785b15b22d9b86. In this range t+1<=d(k-1)+1, so the new upper and the lower match for every k>=3. For t>=d(k-1) use the existing modular swap lower at m=t, which matches the retained upper.

## 7. Exact visibility for b=t=3 and b=t=4, every alphabet size

Theorem 1 covers all n>=n0+1 for these b,t and k>=3, so only n=n0 remains. For k<=10 (b=t=3) and k<=18 (b=t=4), the pinned one-forced-singleton theorem already gives the exact boundary. For larger k assume first that a false mark occurs. Section 4 of that same proof establishes L=0 constancy independently of any other classes, using high-profile quota-box connectivity, low-profile attachment (t=b>d), and A29's exact concentrated-selector exclusions (three triples Section 5, blob 776a4bcf520baeb3fe41a202d72bc5522d8aabd0; four quadruples Section 6, blob a9b6ee08ed4a1c4bee38058f80acf520c4152846). L=1 constancy is its Theorem A. Every L>=2 class has R>=2t+3 by Section 1 above. Hence Sections 2–5 normalize the marks without ANY restriction on f. If all marks were already true, no normalization was needed.

The true-mark gluing at exact visibility is A29's three/four-block argument, also restated in Section 4.3 of the pinned one-forced-singleton proof. High profiles permit whole-block replacement; low profiles with a nonempty singleton set cannot have a zero remainder, since one zero remainder would consume the entire deficit d, leaving all other remainders d and no singleton. Thus a positive quota has a positive remainder and endpoint overlaps suffice. The sparse room bounds and m>=2(k-1) hold for the larger alphabets. The same Frasnay step glues the normalized local orders. This proves strong reconstruction at n0 for arbitrary f and g, completing the upper for every n>=n0 and every k>=3. The lower is the invisible content (b(t-1)+d,d,...,d) at n0-1, whose quota is t-1. The zero function and its nonconstant indicator give equal all-zero decks but are not similar.

## Verification, dependencies, and scope

[ForcedExtreme22.lean](../sims/ForcedExtreme22.lean), exact blob c86db7e5f0d4691931f20f7142a518a5e9740364, compiled locally with Lean 4.36.0-rc2, Std only. Eleven named declarations PASS with only propext, Quot.sound and Classical.choice. They check forced quotas, safe repeated-label counts, unit and rank room, exact adjacent deletion/replacement equality of arbitrary-codomain list values, and inductive first-deletion factorization. The joint-diagonal transfer construction, injective-list connectivity, two-word essential-rank elimination and automorphism argument are analytic; not end-to-end formalized. The proof explicitly relies on the pinned A22 one-singleton theorem and A29 selector/coherence/order-reassembling results; no independent mathematical ACCEPT or novelty claim for those dependencies is made here. No new original-problem count. This resolves the unrestricted stock gap in the entire previous positive-slack upper bound and at the three-triple/four-quadruple exact visibility boundaries. Exact visibility for other t>=b shapes is still separate, notably the general concentrated-selector problem. The original Lehtonen P7.4 ledger count is unchanged.
