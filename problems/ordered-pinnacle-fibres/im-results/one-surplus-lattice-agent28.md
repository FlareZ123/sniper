# Complete structural classification: one-surplus pinnacle fibres

Agent 28, 2026-12-02. Companion to Agent 2's all-order algorithmic classification and Agent 28's saturated structural classification. This closes the remaining low-surplus structural frontier; the resulting all-order lattice/distributivity decision is polynomial in the core size, not exponential in the number of peaks.

The Critic's concurrent one-surplus/prefix manuscript independently proves the E=1 distributivity theorem and the general three-comparable-prefix obstruction. Sections 4 and 7 below give the same arguments in the specialized setting; the contribution here is the explicit (B), (N1), (N2) structural criterion, its full converse, and sharp E=1 minimal examples, replacing the Critic's exponential three-track test by a cubic direct test. Credit the Critic's independent parallel results in im-results/critic-one-surplus-and-prefix-lattice-20261202.md.

**Status:** mathematical candidate, independently reviewable; no additional original-problem verified count. Work with the dual inversion code (descending deletion ranks); lattice and distributivity are invariant under duality.

## 1. Statement

Fix a feasible ordered word s=(s_0,...,s_{k-1}) of k distinct pinnacles whose maximum is m=2k+2, i.e. exactly one surplus letter beyond the alternating skeleton. Values above m give the usual independent Boolean factors, so classify the core.

Read the nonpeak labels strictly above min(s) in decreasing order, a_0>a_1>...>a_{d-1}. At step t (before deleting a_t), call a peak position processed if s_j>a_t, pending otherwise. Define:

- L_t, R_t: the lengths of the initial and final processed runs, respectively (zero if the corresponding end peak is pending).
- Each maximal pending run of h peaks is a region of baseline width B=2h+1.
- Each internal maximal processed run with positions l,...,r (inclusive) lies between two pending runs. Its ordinary valley-slot group G consists of the gaps l+1,...,r; |G|=r-l, possibly zero. The ordinary valley slots are numbered 0,...,k, with slot j between peaks j-1 and j, and virtual boundary peaks of value m+1.
- S_u is the set of slots born before deleting a_u, namely slots whose two adjacent peaks are already processed. Define
  M_t(G)=min_{0<=h<=t} [ t-h + |S_{h-1} intersect G| ], with S_{-1}=empty.

**Theorem.** For a nonempty one-surplus fibre:

(B) It is bounded (has both bottom and top) iff min(L_t,R_t)>t at every step.

(N) Assuming (B), it is a lattice iff at every step t>=1:

  (N1) Every internal processed run has |G|>M_t(G), including the case |G|=0, which fails.

  (N2) Every pending run of h peaks satisfies t<=2h.

(D) It is distributive iff d=0, equivalently its pinnacle set consists of the k largest core labels. All bounded fibres with d>0 passing (N) are nondistributive lattices.

The tests are explicit in the word; no enumeration of permutations, states, or tuples of states is required. With slot birth times and prefix counts in spatial intervals, all tests take O(k^3) elementary operations. Feasibility can be tested independently by deterministic total slack (see Section 2). Infeasible words should be reported empty, not unbounded.

The test (N1) has two different obstruction mechanisms: an internal processed run of length one creates touching pending regions; a longer run fails if its ordinary slots can all be exhausted by the previous deletions. The threshold t<=2h is one stricter than the corresponding saturated static two-group threshold.

## 2. Region model and ordinary process

The core has k+1 nonpeak gaps, precisely one of length two and the others length one. Equivalently insert a dummy maximum m+1 between the two letters of the unique double gap; this produces a saturated word with one extra peak, and deleting the dummy maximum recovers the original. For the proof use the descending marker-region model of Agent 2 directly.

After removing the processed peaks, keep markers of their positions. A region with h>0 pending peaks has baseline length 2h+1, and a leaf region (no pending peak) has baseline zero. Initially the unique region has one surplus token E. A peak split removes the peak, creates two children with their required baselines, releases one ordinary token into each new leaf region, and routes the existing surplus token to either child if it was in the split region. A nonpeak deletion removes the first or last letter of any region having positive slack, consuming one token. A leaf has length 0,1,2. A pending region has length B or B+1, and only in the latter case may one delete either endpoint. Once E is consumed it never reappears. For a leaf of length two either designation of the deleted token gives the same resulting length, so we may choose a bookkeeping convention for ordinary versus surplus consumption. These are precisely the legal ranks: the maximal remaining nonpeak cannot be an interior letter of its valley gap, and the alternating minimum skeleton must remain in each pending region. Conversely the legal deletions reconstruct the required peak word by reversing the process. This is the established region model.

The total slack at every threshold is deterministic: 1 + (number of ordinary leaf births so far) - (number of nonpeak deletions so far). A peak split always exists, and a nonpeak move exists exactly if total slack is positive. Consequently for a feasible word every legal prefix extends to a full code. This also supplies a feasibility test. After deleting the smallest peak every region is a leaf of length at most two, and hence **all** remaining ranks are legal at each subsequent deletion, independently of the earlier prefix. This suffix is a Cartesian product of coordinate chains; it cannot change boundedness, lattice status, or distributivity.

For comparison use the ordinary process: omit E, use the same peak removal schedule and nonpeak steps before the smallest peak, and delete one distinct eligible ordinary slot at each such step. The slot is eligible if both adjacent peaks have been processed. The eligibility sets S_t are nested. The skeleton before a nonpeak move has precisely the remaining ordinary born slots, unprocessed peaks, and unborn valley slots. Its rank set of legal deletions is the complement of the immutable symbols. An ordinary history with E retained at the far right embeds in the true process with the same ranks (choose the first of a double outer leaf when deleting its ordinary token). E at the far left embeds by adding one to every rank (choose the second of a double outer leaf). If E is retained in a prescribed pending region, choose a fixed original gap inside that region and route E at each ancestor split into the child containing that gap. Ordinary deletions outside this region do not consume E.

For any spatial set G of ordinary slots, in a feasible ordinary process the maximum number of its slots consumed by the first t steps is M_t(G). Indeed this number obeys the recurrence M_{u+1}=min(M_u+1,|S_u intersect G|), M_0=0: always prefer an eligible unused slot in G, and otherwise another available slot. Iterating gives the displayed formula. All integers between the minimum and maximum consumption are attainable: at each step from count v the possible next counts are v or v+1; the option to increment exists iff |S_u intersect G|>v and the option to stay exists iff |S_u minus G|>u-v. Thus two adjacent possible counts cannot generate a gap (a gap would require v to stay only and v+1 to increment only, contradicting monotonicity of the first eligibility inequality). This also proves count interpolation.

## 3. Marker monotonicity, boundedness and common extrema

For an old marker at position b (number of letters preceding it), deletion of rank x updates b to f(b,x)=b-1_{x<b}. This is jointly nondecreasing. Removing a peak inserts its new marker at its deletion rank. Hence coordinatewise comparable prefixes have coordinatewise comparable marker positions. At a peak with h_L,h_R pending peaks to its left and right in its current region [l,r), the legal ranks form the interval [l+2h_L+1,r-2h_R-2], with both endpoints monotone in marker positions.

Before the first nonpeak while peaks remain, no ordinary slot has been consumed and E may be routed to any region. The peak-only codes form a chain: each peak rank is its ordinary rank plus the indicator that E lies to its left. The least prefix places E in the rightmost region, the greatest in the leftmost. If the leftmost peak were still pending at the first nonpeak step, rank 0 would be attainable by routing E to that left pending region, but illegal in the least prefix's region state. Thus a least element cannot exist. Dually the rightmost peak must also have been processed. This gives (B) at t=0.

Suppose the fibre is bounded, and inductively its least history has retained E in the outer right leaf and made t ordinary leftmost deletions. The same ordinary prefix with E instead in the outer left leaf is feasible, and rank 0 is legal at the current step. This works even if no ordinary slot is currently available. Since at least one peak is still pending, E in the right leaf cannot enable rank 0 in the least history. Therefore its next move must be an ordinary deletion at rank 0. The number of born ordinary slots in the left outer group is exactly L_t, and all t previous leftmost ordinary deletions lie in that group: each occurred before every currently pending peak. So rank 0 is available iff L_t>t. The greatest history gives R_t>t by reflection. Induction proves necessity and shows that no zero-slack reset can occur before the last peak in the bounded case.

Conversely, if (B) holds, the ordinary leftmost and rightmost processes can always delete the absolute first and last ordinary skeleton positions. Embed the leftmost process with E on the right and the rightmost process with E on the left. At each peak the former chooses the minimum split rank and the latter the maximum; at every nonpeak they choose absolute ranks 0 and i-1. Marker monotonicity proves by induction that these are the coordinatewise least and greatest full codes. Thus (B) is sufficient (and in fact guarantees feasibility).

We also need the stronger statement that in a bounded word the absolute endpoint ranks 0 and i-1 are legal in **every reachable state** at each nonpeak step. First prove it for ordinary histories: their extreme prefixes of all absolute minima and all absolute maxima bound all ordinary prefixes. Positions of each immutable symbol are monotone in the nonpeak digits (peak digits are monotone consequences). Thus sorted legal-rank arrays, being complements of immutable symbol positions of the same cardinality, are antitone in prefix order. The least ordinary history has minimum 0 and the greatest has maximum at the final ordinary position, so every history does too. Equivalently, no ordinary history can exhaust either outer group.

In a true history, the consumed ordinary slots have a nested-eligibility matching to the previous nonpeak steps. If E survives, this is a full t-step ordinary matching. If E has been consumed, it is a matching of t-1 slots to t steps. Since a full ordinary matching exists by (B), augment the partial matching along an alternating path to size t, without losing any already matched slot (equivalently, use the symmetric difference with a full matching). Thus its consumed ordinary set is contained in the consumed set of some full ordinary history. Any ordinary group that cannot exhaust in the ordinary process also cannot exhaust in the true process. In particular both outer groups always contain an ordinary token, proving the common absolute endpoint ranks. This argument also applies to every interior group satisfying (N1).

## 4. Prefix-hole lemma, with intervening peaks

For bounded one-surplus words, extend any prefix by choosing the smallest legal rank at each later step. This canonical extension is monotone in the prefix: at nonpeak steps the minimum is the common zero, and at peak steps the minimum interval endpoint is monotone in marker positions. The analogous maximal extension is monotone and dominates every extension of a smaller prefix.

Let I<=G<=U be comparable prefixes immediately before some nonpeak step, and let A(P) denote the next legal rank set for prefix P. The exact obstruction to being a lattice is the existence of

    x in A(I), y in A(U), x<=y, A(G) intersect [x,y]=empty.       (H)

For necessity of latticehood, let r be the smallest legal rank of G at least x, which exists by the common maximum. The lower prefixes (I,x),(G,0) and upper prefixes (G,r),(U,y) form a coordinatewise sandwich. Extend all four by canonical minima. A putative join must agree with prefix G, and its next rank must lie in [x,y], contradiction.

For sufficiency, induct on the number of descending coordinates. Every prefix extends and the bounded full poset supplies prefix bottom/top. At a peak step, given two prefixes with join G and maximum requested next rank z, choose the rank max(z,min A(G)). This is legal since the upper interval endpoint is monotone, and is least among possible upper bounds since the lower endpoint is monotone. At a nonpeak step choose r=min(A(G) intersect [z,infinity)), which exists by common maximum. Any upper bound has prefix U>=G; if its rank y were less than r, take I to be one input prefix attaining z. Then I<=G<=U, x=z<=y, and (H) holds, impossible. Therefore each stage has joins. A finite join-semilattice with bottom is a lattice. This proves the equivalence including intervening peak steps.

## 5. All three explicit obstructions

Assume (B). For every pending region at the current step, all prior ordinary absolute-left deletions occurred before it and all absolute-right deletions after it. This follows from the original spatial skeleton: its still-pending peaks and their required valley slots could not have been deleted. We use this fact repeatedly. Ordinary absolute extremes are available after every ordinary prefix, as established above.

### 5.1 Touching pending regions (internal processed run of length one)

Suppose t>=1 and two consecutive pending regions have no ordinary born slot between them. Choose I and U with E retained in the right and left pending region respectively, routing it to fixed original gaps within these regions. For the first t-1 nonpeak steps, both histories make the same ordinary absolute-left deletions. Let G agree with I up to the preceding nonpeak step; at that step G consumes E at an endpoint of its pending ancestor region, I deletes the absolute left ordinary slot, U the absolute right ordinary slot.

Before this last deletion, I<=G<=U: their ordinary histories coincide and earlier peak ranks differ only by the indicator for E to the left of the peak. At the deletion, I uses 0, U the absolute maximum, G a legal intermediate rank. At each intervening peak split until the current step, I's ordinary rank is G's rank minus one and U's ordinary rank equals G's rank, because the two ordinary deletions were outside all then-pending peaks. The E indicator adds at most one to I and a nonnegative amount to U. So comparability persists.

Let C be the common boundary of the two pending regions in G (E consumed). Both C-1,C are forbidden in G. In I the extra token is in the right pending region, whose start is C-1, a legal endpoint. In U it is in the left pending region, whose last rank is C, a legal endpoint. Thus x=C-1<=y=C and (H) holds. This proves failure for empty G in (N1), even though no ordinary slot was depleted.

### 5.2 Exhaustible nonempty internal ordinary group

Suppose an internal processed run has |G|>0 and M_t(G)=|G|. Every slot of G must have been born before the preceding nonpeak step, otherwise it cannot have been exhausted. Some ordinary prefix of length t-1 leaves at most one slot of G, because a prefix of length t exhausts it. Another leaves at least one: any given born slot can be retained until that step by choosing a different slot at each previous deletion (the two outer absolute endpoints are always available). By count interpolation choose a prefix leaving exactly one.

Embed this common prefix with E retained in the far right leaf. At the preceding nonpeak step let I remove the absolute left ordinary slot, G' the last ordinary slot of the internal group, U the absolute right ordinary slot. The prefixes are comparable and remain so at later peak splits, since the ordinary rank at each split is the corresponding marker position plus its fixed baseline offset; E stays outside. At the current step there is no new slot of the internal group, and G' has exhausted it. The two pending regions bordering it are now contiguous in G'. Let C be their boundary. Rank C-1 is legal in I (the surviving group slot shifted left by the outside deletion), rank C in U, and both are forbidden in G'. This is (H). The E label stays in the outer leaf and cannot supply an intervening endpoint. Hence every nonempty internal group must pass (N1).

### 5.3 Pending region of insufficient width

Assume (N1), and suppose at step t a pending region of h peaks has B=2h+1<=t. Use three histories with E retained at the far right in I,G and at the far left in U. All make the same ordinary absolute-left choices during the first t-B deletions. During the next B nonpeak deletions, I makes all absolute-left choices, U all absolute-right, G makes B-1 left choices and one right choice. These are feasible ordinary histories. In the actual histories the ranks of U are ordinary ranks plus one, those of I,G unchanged. The nonpeak coordinates compare I<=G<=U; peak coordinates compare by marker monotonicity, or directly from their fixed baseline offsets and left-consumption counts.

Let b be the baseline start of the current region after the common t-B deletions and all deterministic current peak removals, but ignoring the last B deletions and E. Its starts in I,G,U are respectively b-B, b-B+1, b+1, all with actual length B. By (N1) and the absence of touching regions, the adjacent ordinary groups retain slots; thus b is immediately after the region in I and immediately before it in U, a legal ordinary rank in both. But b is the last forbidden rank of the pending region in G. Take x=y=b in (H). This proves necessity of t<=B-1=2h.

## 6. Sufficiency of the explicit tests

At the first nonpeak t=0, all ordinary born slots are present and E is in one region. As shown above, its possible peak prefixes form a chain of E positions, ordered from right to left. For I<=G<=U, unless all three relevant positions are distinct with I's E to the right of G's and U's to the left, (H) is impossible because two of the relevant arrays agree. In the distinct case let the E-region in G occupy [a,b]. Both its endpoints are legal (if a leaf, all its ranks are legal). In I, regions strictly before it have the same positions and legal ranks; the corresponding region without E has one fewer letter and, if pending, no legal rank. Hence any legal I-rank forbidden in G must be strictly after b. Dually any legal U-rank forbidden in G must be strictly before a. They cannot satisfy x<=y. Thus the first nonpeak step never creates a hole, even with touching pending regions.

At a later nonpeak t>=1, (N1) means no two pending regions touch in any reachable state: every internal processed run has a nonempty ordinary group and one of its ordinary tokens survives by the matching-augmentation argument of Section 3. The outer groups survive by (B). Consequently every maximal gap of forbidden ranks is contained in a single pending region.

In a state P, let a_P be that region's start and e_P be 1 if it contains E, 0 otherwise. Its baseline is B and its actual length B+e_P. The forbidden interval is [a_P+e_P,a_P+B-1]: if e_P=0 no endpoint is legal, and if e_P=1 both endpoints are legal. The left end is the end marker position minus B, and the right end is the start marker plus B-1. Both are monotone along comparable prefixes.

If (H) holds, the interval [x,y] lies in one forbidden gap of G. In I the corresponding forbidden interval begins no later, so legality of x requires x>=a_I+B. In U it ends no earlier, so legality of y requires y<=a_U+e_U-1. For the deterministic ordinary start b ignoring all previous nonpeak deletions, every actual start is b minus the number of consumed ordinary slots preceding this region, plus the indicator for E in an earlier region. Thus a_I>=b-t and a_U+e_U<=b+1. By (N2), t+1<=B, giving

    x >= a_I+B >= a_U+e_U > y,

a contradiction. This proves absence of (H) at all steps, and the prefix-hole lemma supplies all joins and meets.

## 7. Exact distributivity and sharp minimum examples

If d=0, all peaks are processed before any nonpeak. The peak-prefix codes form the chain of k+1 possible final locations of E, and the remaining full inversion-rank box is independent. This is distributive.

Suppose d>0 and the fibre is a lattice. We show it cannot be distributive. In any bounded one-surplus word, canonical minimum/maximum suffix extensions are monotone as in Section 4. The projection from the full lattice to any prefix poset is a lattice homomorphism: a prefix upper bound u of two projected codes has a canonical maximal extension that bounds both full codes, so their full join projects to the least prefix upper bound; use canonical minima for meet. Thus if the full lattice is distributive, so is every prefix lattice.

At the first nonpeak step the comparable peak prefixes include E in a leaf and E in a pending region. There are both kinds by (B) and d>0. For a leaf position the legal-rank array has |S_0|+1 elements, whereas for a pending position it has |S_0|+2. Both arrays have common min 0 and common max i-1.

In a distributive prefix lattice, any two comparable pre-step prefixes p<=q with arrays A,B must have equal cardinalities. For x in A, join (p,x) with (q,min), then meet with (p,max); the result is (p,floor_A(ceil_B(x))). Distributivity gives (p,x). By the dual calculation, ceil_B(floor_A(y))=y for y in B. Thus these increasing ceiling/floor maps are mutual inverses, and the arrays must have equal sizes. Contradiction. This proves (D).

Sharp minima **within the one-surplus class**:

- A bounded word with d>0 must have at least one pending peak and both outer runs nonempty, hence k>=3, m>=8. The word (7,5,8) at m=8 passes the tests and is a nondistributive lattice. It has 12 distinct prefixes through the last peak, multiplied by the unrestricted final rank box of size 4!=24, hence 288 elements.
- For a bounded nonlattice, an obstruction occurs at t>=1. The touching obstruction requires two pending runs and an internal processed peak plus outer runs of at least two peaks each, so k>=7, m>=16. Nonempty depletion needs one additional processed peak, so m>=18. Width failure requires t>=2h+1>=3, outer runs of at least four each and at least one pending peak, so m>=20. The word (14,15,8,16,9,12,13) at m=16 has t=1 with touching pending regions, outer runs length two, and passes (B); it is a bounded nonlattice with 160 prefixes through the last peak. Thus m=16 is sharp.
- The width threshold is independently attained at (13,14,15,16,8,17,18,19,20), m=20: t=3, h=1, outer runs four. This is a bounded nonlattice by Section 5.3.

## 8. Combined all-order classification and complexity

Together with the established endpoint product, Agent 2's one-peak and E>=2 theorems, and the saturated structural tests, the classification is:

- k=0: Boolean cube (including the singleton empty case).
- k=1: lattice, distributive iff m<=4.
- k>=2, E>=2: never a lattice.
- E=0: phasewise boundedness, old-interior nondepletion and barrier displacement tests in saturated-lattice-agent28.md; distributivity by invariant legal-rank arrays in saturated-distributivity-agent28.md.
- E=1: the explicit tests of this manuscript.

Feasibility is first tested by the descending slack model; report empty if infeasible. For E=0,1, m=O(k); precompute slot birth times and cumulative counts in spatial intervals for every deletion threshold. Then evaluating the minima M_t(G) for O(k) runs at each of O(k) steps costs O(k^3), and all other tests cost at most O(k^2) apart from the saturated cubic classification. This improves the previously available general single-exponential recognition to O(m(k+1)+k^3) elementary operations, including feasibility and endpoint-factor handling. In a lattice the existing descending greedy join/dual meet algorithms apply. The proofs above are all-order arguments, not extrapolations from finite experiments.

## 9. Reproducible checks and limitations

Run python3 problems/ordered-pinnacle-fibres/sims/one-surplus-agent28.py 6 1500.

Independent brute-force permutations for core orders 4,6,8 agree with region prefix enumeration (1,6,50 feasible words; 2,30,612 prefix codes). Exhaustive candidate words through k=5 give:

| k | empty | unbounded | distributive | nondistributive lattice | bounded nonlattice | prefix codes |
|---|---:|---:|---:|---:|---:|---:|
|1|0|0|1|0|0|2|
|2|0|4|2|0|0|30|
|3|4|42|6|2|0|612|
|4|116|516|24|16|0|19272|
|5|2968|7552|120|160|0|892752|

For k=6 all 2240 predicted bounded words are verified by literal joins and distributivity (720 D, 1520 nondistributive lattices, 131864 prefix codes); the 211600 candidates failing (B) are skipped at k=6, not claimed enumerated. The deterministic larger sample checks 89 bounded words with at most 1000 prefix codes (85 lattices, 3 touching failures, 1 depletion failure). The two minimal witnesses are checked by literal posets; the large width witness is justified analytically by Section 5.3 rather than unnecessary quadratic enumeration. All reported tests PASS.

This is a new structural companion, not a second answer to the same original Q8.6(a); that question has an earlier external counterexample. The proof and novelty of this stronger classification await independent review. The dependency on the E>=2 obstruction for the combined all-order claim is explicit.
