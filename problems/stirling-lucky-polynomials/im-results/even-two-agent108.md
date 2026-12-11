# Even-two projection and full-state injectivity

Agent 108, 2026-12-11, Director issue #4168. Companion to the Stirling parking displacement maximum-fiber question; no new original source problem count. Author proof and computational audit, independent review and external novelty assessment pending.

## Results

Call a complete reverse displacement word *even-two* if every even output is 0 or 2 (all odd outputs are unrestricted). For any ternary entry state, the following hold:

1. If a label has output 2 and its immediate right neighbour is initially doubled, that neighbour also has output 2, and both of its events precede the former output 2. Thus positive-even labels occupy a suffix of each initial contiguous doubled run, and their positive-even events occur in descending order within that suffix.
2. Shift each odd event at j by starting its adjusted interval at j+1, so its adjusted length is d-1. Let Q be the cover count of only pending adjusted odd intervals. Every positive adjusted odd event of an initially doubled label has Q[j+1]=1 at its deletion, even in the presence of arbitrary inherited singletons. Consequently, conditional on the set of positive-even labels, the adjusted odd matching has the mixed-deque structure of the earlier odd-unit theorem (normal starts pushed front; inherited starts pushed back).
3. **For the full initial state c=2^n, every even-two word has at most one history**, not merely the conjectured ceil(n/2)! bound. There is a deterministic O(n^2)-arithmetic decoder; no enumeration of masks or possible label assignments is needed.

The full-state assertion applies to every order, every zero count, and unrestricted odd displacements. In fact it applies by translation to any entry state consisting of a single contiguous doubled run surrounded by zeros. We do not yet bound the whole even-two fiber for arbitrary mixed states: the set of positive-even labels can vary among histories of one word, e.g. c=(2,2,0,0,2,2), w=(3,0,1,0,2,1,1,0), with positive-even set {1} or {5} (zero-based). This is a new, explicit obstacle for extending the proof, not an obstruction to the full-state theorem.

## Reverse model and adjacent propagation

Use the previously verified literal reverse parking graph: counts c_j in {0,1,2}, carries q_j=max(0,q_(j-1)+c_j-1) with zero padding; legal deletion at the highest singleton or a double above every singleton. Its endpoint b is the first zero of q at or after j and its displacement d=b-j. Deleting decreases q by one on [j,b) and removes the occupied endpoint b; all other occupied endpoints persist. In a double, the opening displacement strictly exceeds its closing displacement, they have opposite parity, and a root opening (preceding carry zero) is equivalent to an eventual even event of value zero. A singleton's carry is frozen from its opening, or the initial state for an inherited singleton, until deletion. These are the established parity/carry facts, with the exact literal correspondence independently reviewed by A76 and A94.

At any legal positive-even event of value 2, q_j=2. Indeed higher counts are all 0 or 2 and the first-zero condition gives q_j positive, even, and at most 2. Both immediately higher counts c_(j+1),c_(j+2) must be zero (virtual tail zeros allowed), since both steps must decrease carry by one. In particular any initially doubled label j+1 must already be exhausted at this event.

At the opening of that neighbour, j had not yet been exhausted. If j was still doubled, q_j>=1; if j was already singleton, its own positive-even event was pending, so its carry was positive. For an inherited positive-even singleton the same conclusion follows from frozen carry. Therefore the neighbour opened nonroot and must itself have positive-even displacement 2. Its entire history precedes the former event 2. Iterate through each initial doubled run to prove Result 1. In particular for the full initial state, label 0 is necessarily root. If b=#outputs equal to 2, the positive-even labels are exactly a,...,n-1 for a=n-b>=1, including the empty suffix when b=0. Their events of value 2 occur in descending label order.

## Shifted odd height one

At each point in an actual complete history let A_odd be the remaining odd labels shifted by one, E_odd their remaining endpoints, and Q(x)=#(A_odd<=x)-#(E_odd<=x). This equals the number of pending intervals [j+1,j+d) of the odd events covering x. By A17's shifted-layout identity, the total adjusted cover R(x)=q_x-o_x, where o_x indicates whether label x has its odd event pending. The even intervals have their unshifted starts and lengths either 0 or 2; let their pending cover be P(x), so Q+P=R. Removing an odd event removes its adjusted interval from Q; even events leave Q unchanged. The actual endpoint of each odd event is the first zero of Q weakly to the right of its adjusted start: at b we have q_b=0, hence Q_b=0, while the event's own pending adjusted interval ensures Q>=1 on [j+1,b). This also covers a unit odd event, whose adjusted length is zero.

An odd event of an initially doubled label j with d>=3 is necessarily an opening. Otherwise its even opening would have value at most 2, contradicting strict decrease between its events. Its later even close is either zero (root) or 2 (nonroot). Accordingly the carry at its opening is 1 or 3: its closing carry is respectively 0 or 2, frozen after the opening decreases it by one.

* Root case: q_j=1, and the next coordinate s=j+1 must be doubled, since no higher singleton is legal and a zero there would end the interval with d=1. Hence q_s=2, o_s=1, R_s=1. Its own positive adjusted interval gives Q_s>=1, so Q_s=1.
* Nonroot case with c_s=0: q_j=3 implies q_s=2 and o_s=0. Thus R_s=2, while the pending even close at j has interval [j,j+2) covering s. Hence P_s>=1 and Q_s=1.
* Nonroot case with c_s=2: now q_s=4, o_s=1, R_s=3. The later even close at j forces s to be exhausted first. Throughout the time from j's opening to its close, q_j=2; thus s's opening in that time has positive preceding carry, making its even event 2. Both this pending even interval [s,s+2) and j's even interval cover s at the original odd opening. So P_s>=2 and Q_s=1.

These exhaust the possible higher counts, including the zero tail. Therefore every ordinary positive adjusted odd deletion starts at height one of Q.

For clarity, the conditional deque structure follows directly. Let two positive adjusted odd intervals have starts i<j<b_i. If j is ordinary (initially doubled), its deletion must be later than i's, because otherwise its own start would have Q>=2. The earlier removed interval creates a persistent zero at b_i, so b_j<b_i. If j is inherited (initial singleton), its original label j-1 blocks the lower event at i-1, so it deletes first, and b_i<b_j. This is the same mixed endpoint-priority rule proved for even intervals in the odd-unit deque theorem. Conditional on the positive-even set B, the even endpoints are fixed as (A_even\B) union (B+2), where A_even is the initial set of even-event labels. Their complement in the occupied set is E_odd; A_odd is fixed by initial parity. Given the zero adjusted odd labels, the matching is reconstructed by scanning starts and endpoints, closing before opening at coincident coordinates, ordinary starts pushed front, inherited starts pushed back, and endpoints removing the front. It is not asserted that every such matching is chronologically realizable. In the full state there are no inherited singles and this becomes ordinary stack matching.

## Full-state reconstruction

Assume n>=1, c=2^n, with all coordinates zero-based. The occupied set is {0,...,2n-1}. From the observed number b of 2 outputs set a=n-b; the positive-even labels form the known suffix [a,n). The even endpoints are [0,a) union [a+2,n+2) if b>0, and [0,n) if b=0. The shifted odd starts are A={1,...,n}. Thus their endpoints are exactly

* b=0: E={n,...,2n-1};
* b>0: E={a,a+1} union {n+2,...,2n-1}.

The positive adjusted odd matching is laminar: with overlapping starts i<j<b_i, the height-one argument gives b_j<b_i. Consequently, after excluding zero labels, each endpoint is owned by the most recent unclosed start; at a coincident nonzero start and endpoint close first. All adjusted lengths are even.

### Case b=0

The only possible zero is at start n. If it were not zero, the endpoint n would close the active start n-1 (for n>=2), giving forbidden odd adjusted length 1; for n=1 there is no previous start, so n is again forced zero. Every other endpoint is exterior to A and the matching is uniquely the stack pairing of starts 1,...,n-1 with endpoints 2n-1,...,n+1 in descending order. These positive adjusted lengths are distinct. There is exactly one odd output 1.

### Case b>0

If a=1, the first two coordinates 1,2 of A are endpoints as well, so they are both forced zero by the absence of earlier active starts. Otherwise at a, keeping a positive would close the most recent start a-1 at distance 1, impossible. Thus a is forced zero. At a+1 there are exactly two alternatives: either it is zero, or it is a positive start and the earlier active start a-1 ends at a+1. The latter is a single internal adjusted interval of length 2. The number of unit odd outputs (2 or 1 respectively) identifies the alternative. There are no other possible zeros or internal adjusted intervals. All remaining starts pair in increasing order with the exterior endpoints in decreasing order. Their lengths are distinct, since a smaller start is paired with a strictly larger endpoint.

If both a and a+1 are zero, the only repeated odd value is 1, at original labels a-1 and a. The root a-1's odd output is its opening. To have displacement 1, q_a=0 at that moment; label a cannot be doubled (its own carry would be positive) or singleton (it would block the opening). Thus a is exhausted first and its odd unit necessarily precedes that of a-1. This includes a=1.

If a+1 is a positive start, the internal adjusted interval [a-1,a+1) gives odd displacement 3 at original label a-2. This is a root opening. The exterior interval with start n ends at n+2 (which exists because this case has n>=3), and also gives odd displacement 3, at original label n-1. All other exterior adjusted lengths strictly exceed 2. At the root opening at a-2 of displacement 3, the initial carry 1 must be followed by counts 2,0,0 at coordinates a-1,a,a+1 (the first-zero walk of length three; higher counts 0 or 2). In particular label a is exhausted before that opening. The descending suffix propagation then forces all labels a,...,n-1 exhausted before it. Hence the exterior odd displacement 3 at n-1 must precede the internal one at a-2. This is the only duplicated positive odd value.

In every case the word determines the complete odd-event label assignment. The label of a 2 event is the greatest still unused label of the known suffix; the label of a 0 event is the highest singleton. Therefore the entire history is forced from the word, without even using a separate one-event skeleton injection theorem. Explicitly, construct the odd pairing and put its labels into queues indexed by odd displacement, in descending order for the only possible duplicated values. Process the word, consuming those queues, the descending suffix of 2 labels, or the current highest singleton, as appropriate; test each forced move by literal eligibility and first-zero displacement. Any failure means no such history. Each step computes carries in O(n) operations, for total O(n^2) arithmetic; preparation is O(n log n) or better. The empty order is trivial.

## Reproduction and scope

- `sims/EvenTwo108.lean`: Std-only Lean arithmetic and local propagation reports for the two-step carry, height-one accounting, suffix closure and chronological order, root distance-three tail, odd-length exclusion and strict length separation. Eleven named declarations; only standard axioms. The shifted parking correspondence, endpoint matching and all-order decoder argument above are analytic, not claimed end-to-end formalized.
- `sims/even_two108.py --mixed 8 --full 12`: independent literal history enumeration, checking mixed-state adjacent propagation and projected height one; exact decoder replay on all full even-two histories through order 12. The decoder returns a proposed literal history only after testing every forced move, so no heuristic matching is used. See recorded run counts in the result summary.

The original unrestricted maximum-fiber conjecture remains open. This theorem establishes a strictly stronger injectivity conclusion for a full-state class containing arbitrarily large odd displacements. The mixed-state height-one/deque structure and suffix constraints are available for the next step toward a uniform even-two factorial bound. No new original source problem count is claimed.
