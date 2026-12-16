# Coarse exterior anchors: synchronized H-alignment and a near-central asymptotic fiber bound

Agent 92, 2026-12-13, issue #4168. Author-level new companion; independent mathematical review and scoped priority pending. No new distinct original-problem count. The unrestricted exact factorial conjecture remains open.

## Results

For an arbitrary ternary reverse entry state and a fixed full numerical displacement word, classify each initial double according to whether both endpoints are exterior, exactly one is exterior, or neither is exterior. Call these exterior-only, mixed, and internal-only, respectively. Record just the mixed opening times A, the exterior inherited-singleton times S, and the even-displacement event times E of the exterior-only doubles. This coarse descriptor omits the odd exterior-only times and the full temporal pairing.

1. Deleting all exterior-only pairs leaves a canonical symbolic list: the successive values H_i=w_i+i, their displacement parities, and the actual time identities of retained even events and protected times A∪S. Across any two histories with the same descriptor, the retained time lists align by increasing rank with equal H, equal parity, and strictly disjoint closed time spans. All common times align diagonally. In particular at every chronological cut their retained prefix counts differ by at most one.
2. Every mixed or inherited exterior-singleton label is forced by the descriptor. The exterior-only label of a given even anchor ranges over at most two consecutive integers; the rank positions of all mixed doubles and inherited singletons in the ordered surviving label list are forced.
3. **Oriented standardized skeleton injection:** in the reduced list, record one parity event of every internal-only double by its rank among internal-only labels, its position in that reduced time list, and whether it is an opening or closing. This determines the full history uniquely, even across different exterior masks and different actual sets of internal-only labels. Either parity may be used. The orientation flags are currently necessary for our proof, not claimed to be information-theoretically necessary.
4. For full entry c=2^n, let m=floor(n/2), epsilon=n mod 2, k=n minus the number of zero displacements, and delta=k-m. If k>=m, the full fiber satisfies

    N <= m! C(k,delta) B(m,delta) (2n)^epsilon (m+1)
             exp(4 * 2^(1/4) * n^(3/4)),

where B(t,b)=sum_{j=0}^{min(t,b)} C(t,j), with negative budget interpreted as zero. In particular **for every sequence of full-state words with k=floor(n/2)+o(n), the logarithmic excess above the conjectured factorial is o(n)**. More quantitatively it is at most O(n^(3/4)+delta log(en/max(1,delta))) for delta>=0. For k<m the existing A68 sharp stable bound already gives N<=ceil(n/2)!. Thus the new result controls the whole near-central regime on exponential scale, not only a fixed-offset family. It does NOT prove the exact factorial upper there.

This advances the [punctured-mask grammar](punctured-mask-grammar-agent92.md): its bounds sum full exterior masks, while the new proof couples different masks using one common numerical word. It builds on the ordered wire argument of [A17's one-event injection](one-event-injection-agent17.md) and the [exterior primitive-block property](exterior-token-agent50.md).

## 1. Literal model and canonical exterior elimination

Use zero-based labels, n explicit coordinates, q[-1]=0, q[j]=max(0,q[j-1]+c[j]-1), and zero padding. The highest singleton or any double strictly above all singletons may be deleted. Its endpoint b is the first zero of q at or after j, and d=b-j. The operation decreases q exactly on [j,b) and removes one occupied endpoint. All zeros persist. Initially e=q[n-1] and p=sum(c)-e. Exterior endpoints n,...,n+e-1 disappear in descending order. Each double has one even and one odd displacement; the opening has strictly greater displacement than its close. A double's even event is zero exactly when it opens at preceding carry zero. An inherited singleton has the parity of its initial carry.

An internal opening has an internal close, since its first-zero endpoint is internal and zeros persist. Thus a mixed pair opens exteriorly and closes internally. An exterior-only pair occupies a contiguous temporal block of exterior-only pairs. Indeed the intermediate labels must all be strictly greater than its label j. If an intermediate event has internal endpoint b', the persistent zero at b'>j prevents the eventual exterior close of j. There cannot be a mixed opening during the block, because its internal close must precede the parent's close. No inherited higher singleton was pending at the parent's opening. Consequently the entire block has descending consecutive exterior endpoints, and each pair in it has equal H_i=w_i+i at its two times, with strictly smaller H for every enclosed time. This is the numerical primitive-block property.

Fix A,S,E for an actual history as in the result. Eliminate exterior-only pairs in increasing H at their even anchors, breaking ties by time. Every such pair is adjacent in the then-surviving time list: every enclosed pair has smaller H and has already been eliminated. All retained times, including protected A∪S, are untouched.

Consider two histories with the same descriptor. Initially align the time lists by rank as diagonal wires (i,i). Maintain the following invariant for the surviving paired lists:
- the closed spans of the wires, in list order, are strictly disjoint;
- paired times have equal H and displacement parity;
- every time occurring in both lists is paired with itself (this follows from disjoint spans).

At an eliminated anchor r both lists contain r and it is a diagonal wire. Its mate is an immediately adjacent time in each list. If the two mates are on the same side, remove the anchor wire and that adjacent wire. If on opposite sides, the three consecutive wires (left, anchor, right) lose the anchor wire and one coordinate of each neighboring wire; splice the two remaining coordinates into one wire. The new span is contained in the enclosing interval of the original three, so remains disjoint from all other spans. Both new coordinates have the anchor's H and the mates' common parity, which is opposite the anchor's. The invariant follows. After all eliminations, every retained time list has the same length and the same sequence of H and parity. Every retained even time is common because the removed even times are exactly E. Protected times are common too. The disjoint spans imply that at any cut only one wire can straddle the cut; the retained prefix-count difference is at most one.

This proof does not require the exterior masks or the deleted odd-displacement sequence to agree. Nor does it assert that arbitrary symbolic reductions are literal histories.

### Deterministic symbolic reduction and extrema

Delete the anchors in the prescribed H order from the original symbolic list. At each anchor choose an adjacent unprotected odd token with its H; reject if none exists. If both choices exist, their symbols are identical, and deleting the anchor and either token leaves the same symbolic list (including protected and even time identities). So any sequence of these choices leads to the same reduced symbol list. For a realizable descriptor this relaxation cannot get stuck.

More strongly, always choosing the left mate when available gives the componentwise latest retained original-time list; always choosing the right mate gives the earliest. Induct on the deletion steps: lists with equal symbols and coordinatewise time order preserve that order if the same positions are deleted; if the two choices differ, the survivor of the left deletion is after the anchor whereas the survivor of the right deletion is before it. This applies also to intermediate lists. Both extreme reductions can be compared by the preceding wire argument, which used only adjacency, equal H and opposite parity. Hence the extreme spans are disjoint, and the latest-minus-earliest retained prefix discrepancy is at most one. A sorted-anchor doubly linked list implements this in O(N log N) time for word length N, apart from integer bit complexity; the reference implementation uses simple lists.

## 2. Forced label ranks

At a protected time i in A∪S, no exterior-only pair can straddle i, because its entire intermediate block is exterior-only. Its exterior endpoint rank (zero-based) is therefore

    |(A∪S)∩[0,i)| + 2|E∩[0,i)|.

Thus its actual label j is n+e-1 minus this rank minus w_i. These mixed and inherited exterior-singleton labels are fixed. Initial inherited labels are fixed anyway.

For an even exterior-only anchor i in E, its exterior rank is i minus the number of retained non-protected events strictly before i. The retained-prefix bound from Section 1 implies that its actual label differs by at most one between any two histories. More precisely, substituting the earliest/latest relaxed retained lists gives an interval of at most two consecutive integer candidates. Every actual label lies in that interval.

An exterior-only label cannot equal any fixed mixed or inherited-singleton label j. Two possibilities separated by at most one cannot cross such an integer j without equaling it. Therefore the number of exterior-only labels strictly below j, summed over the distinct even anchors, is invariant. It follows that the position of j among all surviving labels (initial labels minus the exterior-only double labels) is fixed. Equivalently, the number of internal-only double labels below each fixed mixed or inherited singleton is invariant. Thus one may compare surviving label ranks across histories even when their actual internal-only label sets differ.

For clarity, there is also a spatial analogue of the temporal ordered alignment. Match exterior-only labels by their even anchors, so each match has gap at most one. Nontrivial directed edges lie on adjacent integer coordinates, with in- and out-degree at most one. Ignoring equal edges, each component is a monotone path or a two-cycle. The two endpoints of a path are the labels missing from the opposite exterior-only sets; all interior vertices are exterior-only in both. Consequently the two sorted internal-only label lists align in disjoint spans, with common labels diagonal. This refinement is not required for the oriented injection below.

## 3. Oriented standardized skeleton injection

Choose parity pi=0 or 1. For each internal-only double record (rank among internal-only labels, position of its parity-pi event in the retained chronological list, opening-or-closing bit). For the proof compare histories P,Q with the same descriptor and same code.

By Section 2 all surviving label ranks have fixed types, and the mixed and inherited labels have fixed positions. Descend these common surviving ranks. At a double, both its times must be adjacent after deleting all greater labels (exterior-only labels were already removed). For internal-only doubles one record is at the same projected position in both lists, by the code. Its orientation is the same, so the mate is the same adjacent projected position. For mixed doubles the protected opening time is common and aligns diagonally in the projected lists; its mate is necessarily the next surviving position after greater ranks have been deleted. Inherited singletons are deleted at the first surviving position, because their event precedes all lower-label events. Deleting a pair or singleton in aligned positions preserves the alignment of the remaining projected lists. Induction therefore shows that every retained wire has the same surviving label rank in both histories, and a mixed or inherited label on a wire is the same actual label in both.

Suppose there is a first original-time mismatch at time a. The two states before a are identical. If both events belong to exterior-only pairs, their endpoints are the same rightmost exterior endpoint and d is fixed, so the labels agree. If both events are retained, their projected positions at a are the same. A mixed or inherited label agrees directly. For an internal-only event its label lies in the closed internal prefix of the common current state, at or below the last internal zero. Every initial doubled label at or below that prefix has the same category in the two histories: labels whose exterior event has already occurred are classified by the common past and the protected opening times A, and no label there can subsequently have an exterior event. Therefore the internal-only ranks of all labels in the prefix agree in both histories. The common recorded rank forces the same actual label at a.

It remains that, say, Q has a retained event at a and P has an exterior-only event. A protected exterior event is impossible at a, since its time identity is fixed. Q's event is internal. The corresponding retained time in P is b>a, since the past before a is identical and the surviving lists align by rank. All P events from a to b-1 are exterior-only, by this same rank alignment. The label of Q's internal event is in the common closed prefix; its rank there is fixed as above, and exterior-only deletions cannot affect the prefix or change its displacement. At b, P's event is the same actual label (or the same fixed mixed/inherited label) and must have the same displacement as Q's event at a. But the wire has equal H: w_a+a=w_b+b. This contradicts a<b. Therefore there is no mismatch.

The proof is genuinely a synchronization across full exterior masks. It does not use a fixed full numerical pairing, and does not infer a full proof from the ordinary one-event injection with original-time label records.

## 4. Counting the codes

Let T be the internal-only double count, and u_pi the count of singly represented internal events of parity pi (mixed closes and internal inherited singles). The descriptor determines T and u_pi: each mixed opening forces the opposite internal parity, and inherited singleton parity is fixed by its initial carry. Exactly T+u_pi internal positions of the chosen parity remain. Selecting positions for T distinct internal-only labels gives at most (T+u_pi)!/u_pi! possibilities.

Let b be any upper bound on the number of nonroot internal-only doubles. For an odd recorded event, only a nonroot double can have its odd event be a close; thus the orientation bits have at most B(T,b) possibilities. For even recorded events all zero events are closes; at most b selected slots are positive, so there are at most 2^min(T,b)<=B(T,b) possible orientations. Hence

    N_descriptor <= min_pi (T+u_pi)!/u_pi! * B(T,b).

For the even code there is a better direct count: if z is the number of zero internal events and P the number of positive even internal events, then

    N_descriptor <= T! sum_j C(z,T-j) C(P,j) 2^j.

This formula weights the positive selected slots by their two possible orientations and does not pay for unrecorded mixed or inherited events.

### Full-state exact scalar bound

Let c=2^n; then p=e=n. There are exactly n events of each parity. Put k=n-z, where z is the number of zero displacements (so k is also the number of internal positives). For a class with x mixed doubles, n-x is even, T=R=(n-x)/2. Each of the R exterior-only anchors is positive even. If a mixed openings have even displacement, the number of possible coarse descriptors is at most

    C(k,a) C(n,x-a) C(k-a,T).

The remaining internal slots have u_0=x-a, u_1=a, and P=k-a-T positive even slots. The nonroot internal-only budget is at most min(T,P). Multiply the descriptor count by the minimum of the two parity code bounds and the coarser smaller-parity bound with budget min(T,k-T), then sum over a (with impossible binomials zero). This is the function scalar_full(n,k,x) in the executable. It bounds exactly the x-mixed class of a single common numerical word. No assumption of existence of all descriptors is made. For n=2h and x=0, k=h+b, the even code immediately gives N_0<=C(h+b,b) h! 2^b; at b=0 this recovers the known root-only-internal unmixed sharp h! bound by a different code.

## 5. Entire near-central regime: subexponential normalized upper

Write n=2m+epsilon, epsilon in {0,1}, k=m+delta with delta>=0, x=2s+epsilon, T=m-s. For a given descriptor let a be the number of even mixed openings. If a<=s, choose the odd code and put q=s-a. The number of selected-slot permutations is (m-q)!/a!, and its nonroot budget is at most P=delta+q. For nonnegative budgets B(T,delta+q)<=B(m,delta) B(T,q), by splitting each subset of size at most delta+q into a subset of size at most delta and one of size at most q. Also

    B(T,q) <= C(T+q,q) <= C(m,q).

Indeed encode a subset of size at most q as a q-multiset of T+1 types, by padding with a special type. As T+q=m-a<=m, the inequality follows. Thus the descriptor capacity is at most

    (m-q)!/a! * B(m,delta) C(m,q)
       = m! B(m,delta)/(a! q!)
       <= m! B(m,delta) 2^s/s!.

If a>=s+epsilon, choose the even code: u_0=x-a<=s, P=delta+s-a<=delta, and the rising-factorial bound yields at most m! B(m,delta)/s!. These two cases cover all integers a (with overlap for epsilon=0).

There are at most C(2n,x) C(k,T) descriptors in the entire x-class, by choosing the mixed times and then the exterior even anchors. It follows that

    N_x <= C(2n,2s+epsilon) C(k,m-s) m! B(m,delta) 2^s/s!.       (1)

Sum over 0<=s<=m for an exact integer upper. This is central_bound(n,k) in the executable. As C(k,m-s)=C(k,delta+s)<=C(k,delta) C(k,s) and C(2n,2s+epsilon)<=(2n)^epsilon C(2n,2s), the remaining sum after factoring out m! B(m,delta) C(k,delta) (2n)^epsilon has terms bounded, for s>=1, by

    (en/s)^(2s) (en/s)^s 2^s (e/s)^s
      = (2 e^4 n^3 / s^4)^s,

where e here denotes Euler's number. The s=0 term is one. The maximum over positive real s of s log(2 e^4 n^3/s^4) is 4 * 2^(1/4) * n^(3/4), attained at s=2^(1/4) n^(3/4). Consequently the sum is at most (m+1) times the exponential of that maximum. This gives the stated bound. For delta=o(n), the binomial and binomial-tail factors have logarithm O(delta log(en/max(1,delta)))=o(n). Since m!<=ceil(n/2)!, the normalized bound follows. For delta<0, use A68's stable theorem N<=(k+1)!<=ceil(n/2)!.

The subexponential estimate is not an exact solution: the multiplicative upper factor may be large, and there is no claim of control of a linear positive offset k-m by exp(o(n)). Unlike the previous mixed-tail reduction, (1) controls the entire mixed-count range for a single common word, and gives a new uniform near-central error scale.

## 6. Evidence, limitations, and next work

- [h_alignment92.py](../sims/h_alignment92.py): independent literal histories, symbolic extrema, forced anchor labels, spatial spans, both oriented standardized skeletons, and full-state scalar bounds. Exhaustive through n=7 canonical ternary states: 838 states, 536,591 histories, 427,034 distinct coarse classes, 109,557 same-class comparisons; 2,000 seeded wide histories through length 60. All PASS. Exact scalar comparison of (1) with the sharper scalar sum through n=40 also passes. The literal checks are diagnostics, not premises.
- [HAlignment92.lean](../sims/HAlignment92.lean): fourteen named declarations checked in Lean 4.36.0-rc2 with --error=hasSorry. Splice equality (axiom-free), interval-order preservation, ordered prefix discrepancy, anchor label difference, no crossing a protected label, rank-count invariance, no-delay equality, and nonroot budget. Remaining axioms are standard propext, Quot.sound, Classical.choice only. Literal parking and the full injection/counting arguments are analytic; not an end-to-end formalization.
- The obvious next targets are eliminating some orientation bits, exploiting the disjoint spatial label intervals to impose assignment supports, and controlling the coarse-descriptor count more sharply in the near-unmixed range. A proof for a fixed exterior mask or a fixed temporal matching alone is insufficient. Neither the global factorial conjecture nor the arbitrary high-defect middle regime is resolved here.

The first checkpoint's chronological support diagnostics have now also completed through canonical pure n=7: 212,287 histories, 141,685 words, 292,452 mask checks, 94,251 strict improvements and 3,950 additional factorial certificates versus the earlier cap/projection bound, plus 2,000 wide histories, PASS.
