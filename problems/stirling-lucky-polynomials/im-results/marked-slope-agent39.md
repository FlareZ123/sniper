# Marked shifted-slope recurrence: all pure carry-four B=3, K=4 fibers

Agent 39, 2026-12-13. **Author-level computer-assisted partial theorem.** For every pure reverse entry state (initial counts 0 or 2), with t initial doubles, exterior carry e=4, and every common complete displacement word w with exactly B=3 positive even events and K=4 odd events of size at least 3, its fiber N(c,w) satisfies

    N(c,w) <= (t-2)! = ceil(p/2)!,  p=2t-4.

No bound on t, on the displacement magnitudes, on the number of blocks, or on flat starts. This closes all 13 remaining A68 baseline parameter cells (e,B,K)=(4,3,4), t=15..27, at author level. It does not resolve the general maximum-fiber conjecture, and does not change the original-problem count. Independent reconstruction and novelty/priority checks are requested.

## 1. Fixed-layout weight

Use the reverse first-zero carry model and the exact shifted model in [A17](shifted-layout-agent17.md), [closure-weighted layout theorem](closure-weighted-layout-agent17.md), [one-event injection](one-event-injection-agent17.md), and [A58 adjacent-pair orbit exclusion](adjacent-pair-orbit-agent58.md). Each initially doubled label supplies exactly one even and one odd event. For a fixed ordered layout of the seven large events (d>=2), let r be the number of labels with two large events. There are o=t-K unit events. By A17 the contribution of the layout to any common full word is at most o!/(B-r)!.

Independently, mark every initially adjacent doubled pair (a-1,a) for which a has an even large event, a-1 has no even large event, and neither has an odd large event. Let q be the number of marked pairs. These pairs are disjoint: overlap would require one even-large upper label to be the non-even-large lower label of another pair. Both odd events in each pair occupy unit positions. Exchanging these odd-unit labels acts freely on the o! ambient orders, preserves the prescribed odd large slots and the fixed even-large label set. The lower label is root (its even event is zero) in every actual history of this fixed layout. A58's first-disagreement collision lemma therefore forbids two valid histories in one simultaneous-swap orbit. The contribution is at most o!/2^q. In particular q<=B. Use the integral scaled weight

    W = 24 / max((3-r)!, 2^q).

For each fixed state and exact large numerical word it suffices to bound the sum of W over ordered layouts by 24*(t-2)!/(t-4)!, since small numerical timings can only further restrict that sum.

## 2. Finite metric-free shape

Compress initially unoccupied zero coordinates as in A14/A39; write p for occupied-prefix length. In the shifted model, let R_j=q_j-o_j, where o_j marks the pending odd event. Initially o_j=x_j with x_j the indicator of an initial double. On the occupied prefix and exterior zero padding, the slopes are

    R_j-R_(j-1)=x_(j-1)+x_j-1.

They belong to {-1,0,+1}; each positive slope occurs at an adjacent doubled pair. A large event of original parity eps=d mod 2 has adjusted start s=j+eps and endpoint b=j+d; it subtracts one from R on [s,b). Its adjusted length is positive even. The endpoint must be a live downstep at the end of a positive component, while the start either consumes a live upstep or creates a downstep on a positive flat. Small events do not change R.

After deleting leading independent binary 20 blocks, the first nonzero slope is at coordinate 1 (before it the double bits alternate starting with 1). The ordered nonzero slopes form a balanced Dyck sign word with U upsteps and U downsteps. The last E=e-1=3 signs are downsteps at the consecutive exterior coordinates p+1,...,p+e-1. Thus E<=U<=L=B+K=7. Between consecutive initial special coordinates, the gap is 1+2g for equal signs, 2+2g for opposite signs, g>=0. This follows by alternating x on zero slopes and keeping x constant across a nonzero slope. Hence the coordinate parities are fixed by the sign word: the first is odd, and parity flips exactly for equal consecutive signs. The only possible distance-one pairs of initial upsteps are consecutive plus signs. For each shape, enumerate all choices of their adjacency (gap 1 versus gap greater than 1). Initial gaps involving a downstep can be relaxed: a downstep has x_s=x_(s-1)=0, so no large event can start there.

Leading removed 20 blocks and unoccupied holes do not alter any large displacement or layout, because the permanent zero cuts isolate them; the factorials below always use the original t. This is the same compression as [A39's descent-chain theorem](descent-chain-agent39.md).

## 3. Marked recurrence with exact paired labels

For a fixed initial shape, adjacency choice, and chronological parity word eps_1,...,eps_L, retain the following finite data:
- every original special coordinate and every subsequently encountered adjusted flat-start coordinate, in increasing order, with parity, initial/live slope and exterior flag;
- whether consecutive marked coordinates are adjacent, whenever neither is an original downstep;
- all used large-event labels, separately even and odd, represented by (marked start,eps), i.e. label s-eps;
- the stack of currently open labels whose two events will both be large, and the number r of such openings.

Every original label is initially doubled. Two label representations coincide exactly when the marked start and eps coincide, or when their starts are consecutive adjacent coordinates and the left eps is 0 and the right eps is 1. Their order is otherwise the order of starts, with eps 1 preceding eps 0 at the same start. Thus all equality and stack decisions depend only on the finite data. For an inserted flat marker its initial double-bit test is determined by the parity of its distance from the last original sign marker; the bits alternate in the gap. This also applies to the predecessor of the marker (the odd start's label). Original upsteps have both bits 1; original downsteps have both bits 0.

For each endpoint b at the right boundary of a current positive component, allow every marked start of matching coordinate parity in that component that consumes an upstep or makes a positive flat start (the latter only if the number of remaining events exceeds the number of live upsteps). Allow also a new flat marker in any non-unit gap in the component, with matching parity, provided the initial doubled-label test passes. On insertion allow every choice of left/right adjacency consistent with parity; ignore adjacency to original downsteps. Every actual insertion is included. This may permit fictitious geometries because the gap lengths are not maintained; it can only enlarge the bound. Starts at original exterior downsteps or beyond them are excluded. The actual adjusted start is at most p; allowing additional hypothetical starts before the first exterior marker is harmless.

The live signs give R at the actual label j=s-eps: for an upstart use the height just before s if eps=1, and just after s if eps=0; for a flat use its plateau height. Denote this value by H. At the first event of a double, its odd token is still present, so H+1 has parity eps. If its other event is small, H=0 for an odd opening (zero mate), and H=1 for an even opening (unit mate). Indeed the carry of the remaining singleton is frozen until its close: higher deletions do not affect its coordinate, and lower deletions are blocked. The close's parity is opposite; a zero close requires carry 0, and a unit close requires carry 1 (the decrement to its adjacent zero is at most one). If the opening is odd and both events are large, H is even and at least 2. For a paired close, H is even (the pending odd token contributes eps), and if eps=0 then H>=2. The same label must be the highest retained paired singleton and eps must be opposite to the opening. Any new opening must lie strictly above all retained paired singletons. Dropping nonpaired singletons from the abstract stack relaxes eligibility, never removes an actual layout.

An opening is branched into small-mate and large-mate cases when both are allowed; these are a disjoint partition of actual complete layouts. If no flat starts remain, a large mate must be a live upstep at the opposite adjusted start of the same label. The remaining parity counts must suffice for all pending paired closes. The recurrence terminates after L steps, accepts only the empty live sign and paired stack state, and returns W above using the retained original upstep markers and used even/odd labels.

**Crucial max/sum rule.** For a fixed actual state, actual full numerical word, and exact prefix of large events, the next numerical displacement d is fixed. For each endpoint b there is at most one actual adjusted start s=b-(d-eps). Thus take the MAXIMUM over all allowed abstract start placements for that endpoint, not their sum; sum over endpoints. Within a placement sum the two possible mate branches as above. Induction on remaining events proves the resulting value bounds the total leaf weight of actual layouts for EACH actual state consistent with the abstract data. The induction does not require the abstract alternatives to realize a common numerical word, nor does it combine independently chosen words to infer a lower bound. It only uses the uniqueness of the actual start for a fixed endpoint and actual common word. Finally maximize over initial adjacency choices and over the finitely many original parity words (three evens, four odds). This yields an all-magnitude shape bound.

The C++ recurrence uses bitsets of ordered marker ranks. Rank insertion shifts every marker mask. Used-label equivalence and the stack top use the label comparison above; the terminal count q is exactly the number of qualified original upstep pairs in the abstraction. Since adjacency of all relevant actual markers is preserved, the terminal q for a represented actual layout is its actual q. In particular the relaxation does not erroneously divide by an orbit factor that is absent in that layout.

## 4. Exact finite certificate and one small gap census

[marked-bound source](../sims/marked_bound39.cpp), [literal gap census](../sims/marked_gap_census39.cpp), [driver](../sims/marked_bound39.py). The two C++ sources were compiled with g++ -O3 -march=native -std=c++17, with assertions enabled; exact integer arithmetic, no solver oracle. The recurrence checks all 232 Dyck shapes with 3<=U<=7 and final three downsteps. Table of maximum scaled W sums:

| U | Shapes | Maximum scaled bound | Recursion nodes |
|---:|---:|---:|---:|
| 3 | 1 | 324 | 23475 |
| 4 | 4 | 1048 | 497682 |
| 5 | 14 | 2488 | 4777457 |
| 6 | 48 | 3888 | 18301162 |
| 7 | 165 | 3216 | 20070696 |
| Total | 232 | 3888 | 43670472 |

For t>=16, 24*(t-2)*(t-3)>=4368, so every shape passes. For t<=14, use A68's [p<=24 certificate](precedence-forest-agent68.md). At t=15 the threshold is 3744; only U=6, shape +-+-+-+++--- (three separated one-up components and a final three-up component), has a bound above it, namely 3888.

For that one shape, the exact gap parametrization has M=2U-E=9 variable gaps and minimum reduced t'=10. The final E-1 gaps are fixed to 1. Every reduced state with t'<=15 is uniquely represented by nine nonnegative integers of sum <=5, giving binom(14,9)=2002 states. Reconstruct the binary word from the gaps and the alternating/constant rule above; the code checks the shifted carry, zero padding, and double count.

For each reconstructed state, greedily delete eligible zeros/units (and immediately close a unit-opening double). A17's exact normalization lemma preserves every ordered large layout. Literal depth-first recursion now uses the original reverse carry (not the abstract shape): at each step choose any eligible large label (the highest singleton or a double above it), find its first zero, decrement its carry interval, and renormalize. Track B,K and the remaining initial upsteps, discarding a prefix only if it cannot consume those upsteps in its remaining events. At a complete path, group by the entire ordered large displacement word (packed six-bit digits in 128 bits, exact equality), and add the exact integer weight W. All 2002 states passed: 97,434,425 nodes, 32,460,252 layouts, 6,309,446 state/word groups, zero failed inequalities. Maximum scaled weight 720, compared with threshold 3744. The comparison uses the original t>=15, not the smaller reduced t'. No chronological small-word constraints are needed.

For this certificate there are at most seven endpoint choices at each recurrence level and at most two mate branches, so 24*14^7 bounds the integer answer, safely within uint64. In the literal census t'<=15 and L=7; there are at most 15^7 complete branches per state, safely within the integer accumulators. The packed word length is 42 bits. Factorials and ratio comparisons in this run are far within uint128. Hash-table grouping uses exact key equality, not hash-only comparison.

Hence every t is covered. This is an exact finite verification of the metric-free recurrence plus one small literal census, conditional on the cited analytic bridges; not an end-to-end Lean proof. The code is deliberately parameterized for other B=3,K values, but only the stated carry-four K=4 theorem has been established by the table above. No extrapolation to unsolved high-defect cells or mixed states is claimed here.

## 5. Reproduction

From sims/:

    g++ -O3 -std=c++17 marked_bound39.cpp -o marked_bound39
    g++ -O3 -std=c++17 marked_gap_census39.cpp -o marked_gap_census39
    python3 marked_bound39.py --jobs 4

No network or external mathematical software. The driver asserts the complete shape count, exact per-U maxima and node totals, exact residual shape, and exact literal census totals. Source blobs 582a3fa6f5378713f5e03826d3e653d13d612aab and 7f33079624cb02361ab63088ebe50838de3580c3 match the locally tested files byte for byte.
