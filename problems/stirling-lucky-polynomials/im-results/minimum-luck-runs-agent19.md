# Exact minimum lucky count and interval support of a fixed overflow Dyck word

Agent 19, 2026-12-07; run `agent19-d19-critic-fallback-2026-12-07T06:07:23.270Z`. Author-level all-order companion to journal Problem 47, and a direct structural restriction on the binary overflow state. No new original count, no proof of the total lucky polynomial's unimodality. Source: Colmenarejo et al., JIS 27 (2024), Art. 24.6.7, [P47, preprint §6](https://arxiv.org/html/2403.03280v1#S6). The parking-to-Dyck history equivalence is independently established in the exact A17/A79/A19 proofs linked in the dossier. The present theorem is about final overflow states (not about lucky-position masks in P46).

## 1. Statement

For a Dyck word w of semilength n, let F_w(q) count the actual maximal-pair insertion histories ending at w, with weight q for each A step (one new lucky car) and weight 1 for each B step. Write its alternating positive run lengths as

    w = 0^{u_0} 1^{d_0} ... 0^{u_{t-1}} 1^{d_{t-1}}.

Define U(j)=sum_{r<j}u_r, D(j)=sum_{r<j}d_r, and H_i=U(i+1)-D(i+1). Every H_i>=0 and H_{t-1}=0.

A block [i,j) (0<=i<j<=t) is admissible iff

    D(j) <= U(i+1), and d_r is even for every i<r<j.           (1)

Equivalently, the total down-length of the nonhead runs in the block is at most H_i and each is even.

**Theorem.** The minimum exponent mu(w) of F_w is exactly the minimum number of admissible contiguous blocks partitioning the down runs. The optimal partition is obtained by starting at i=0, choosing the largest admissible endpoint j, then repeating at i=j. This is a linear-time scan of the run lengths, with each subsequent run consumed as long as its down-length is even and fits the remaining capacity H_i. Every integer between mu(w) and n occurs as an exponent of F_w; no other exponent occurs. A realizing history can be constructed by n literal reverse transitions, in O(n^2) straightforward word time.

In particular, exactly one overflow state has mu=1 (the mountain), and for n>=1 the number of overflow states with mu=2 is Fib(n+2)-2 (Fib(0)=0,Fib(1)=1). This counts states with a prescribed minimum, not permutations with two lucky cars.

## 2. Reverse transitions and immutable positions

A forward A inserts 01 before the first old 1, and B changes the first old 1 into 0 and inserts 11 after that position. Reverse A therefore deletes the first 1 and its immediately preceding 0. Reverse B chooses a 0 in the initial zero run, flips it to 1, and deletes an adjacent 11 after it; the parent must be Dyck. These are literal inverses, and the first flipped 0 cannot be the first bit of a nonempty Dyck word. Reverse A is always legal.

Keep the identities of the original 2n positions of w throughout a reverse history; deleting a position removes it permanently, flipping a zero turns it into a generated high permanently until deletion. In each reverse step precisely one original zero is consumed (deleted by A, flipped by B), and the number of current highs decreases by one. A flipped zero is before the first current high at that step; no reverse transition inserts positions. These facts are independent of the choice of reverse B.

Call an original down-run retained if at some stage some original high in it is the first current high. The first run is retained. A never deletes an original high from a nonretained run. Further, no original zero in the immediately preceding up-run can be consumed before all original highs of a nonretained run are gone: at the first consumption of such a zero, if any original highs of its run remain, no preceding original or generated high can follow that zero before the run (no zero in that up-run has been flipped yet), and no current high precedes the consumed zero. Hence the first current high would be in that run, a contradiction. Similarly no zero after a surviving high can yet be consumed. Thus every deletion of original highs from a nonretained run is a B-pair entirely within that original down-run; the untouched up-run separates it from preceding highs, and the following untouched zeros separate it from later highs. Consequently every nonretained down-run has even length.

## 3. Necessary block capacities and A count

Take any retained run i. Consider the first moment at which the first current high is strictly beyond the last original position of run i, or there is no current high. This moment exists since the final state is empty. It is after the run has been first: a surviving original high in run i would prevent a crossing. Before this first crossing, every consumed original zero belongs to the prefix ending at run i; hence if s reverse steps have occurred, s<=U(i+1). At the crossing, every generated high has been deleted, since all generated highs up to that moment were at positions in that prefix. The number of original highs deleted is therefore exactly s (initial high count n, current high count n-s).

Let j be the next retained run, or t if none. At the crossing, every original high in runs i+1,...,j-1 has also been deleted. Otherwise the first remaining high would lie in one of these runs: there are no surviving generated highs and none of the prefix highs remain. That would make such a run retained. Thus s>=D(j), proving D(j)<=U(i+1). Together with evenness above, consecutive retained runs give an admissible partition.

The first crossing of a retained run's last position must be caused by an A: a B creates a high at an earlier position than the old first high, so cannot make the first high cross to the right. First crossings for different retained runs require different A steps: the later retained run must first have an original high in front at a stage after the earlier crossing and before its own crossing. The original history therefore has at least as many A steps as retained runs. This proves the lower bound. In particular the last run must be retained, because D(t)=U(t)>U(i+1) for every i<t-1.

## 4. Sufficient constructive block deletion

Process any admissible partition in order. At its head i, the current word has the untouched original high run of length d_i and an initial zero run of length U(i+1)-D(i) (all earlier remaining zeros have merged into this prefix). The initial zero run is at least d_i by the Dyck condition. A reverse B that flips the last leading zero and deletes the first adjacent pair 11 has the same parent as reverse A when the first down-run has length at least two; it is legal and reduces both first run lengths by one. Apply d_i-1 such local Bs. This leaves H_i+1 leading zeros followed by a singleton high.

For each following nonhead down-run in [i,j), delete its highs in pairs, starting with the first two in the earliest remaining such run. If the current surplus is s, then s>=2 before each pair, because the total planned down-length fits H_i. First flip the last leading zero and delete the chosen remote pair. Between the flipped zero and this pair the old height is at least two: the old singleton high leaves height s, and all intervening nonhead down-runs have already vanished, leaving only zeros. Hence the reverse B is Dyck. The new first down-run has length two and at least two leading zeros. A second local B reduces that first down-run back to a singleton, using another leading zero. The net effect of these two Bs is to remove two leading zeros and the remote pair, preserving the singleton front high. After all nonhead runs have vanished, perform one A on the singleton. The resulting leading zeros (including all untouched up-runs of the skipped runs and the next head) have the asserted count for the next head. This follows directly by subtracting D(j) from U(j+1), or by counting the two zeros consumed per removed pair and one zero per deleted head high. The terminal block ends at t and the word is empty.

Thus exactly one A per block suffices, with all steps legal. Reversing the sequence gives an actual insertion history and, by the known parking bridge, an actual Stirling permutation attaining that many lucky cars.

## 5. Greedy optimality and interval support

View (1) as an edge i->j in an increasing DAG on 0,...,t. Every adjacent edge exists. If i->k exists and i<=j<k, then j->k exists: U(j+1)>=U(i+1) and the parity restrictions only shrink. Any valid path can consequently be started at a later vertex b (not beyond t) by truncating the first crossed edge, using no more edges.

Given any optimal path from i, let its next vertex be a, and the greedy farthest vertex g>=a. The remaining path starting at a can be truncated to start at g without increasing its length. Induction on the remaining path length proves greedy optimality. Since each run is read once and the first failing run becomes the next head, computing the minimum is O(n) word operations, O(1) additional running arithmetic state if run lengths are streamed. The explicit witness construction above uses n rewrites of length O(n).

To prove the interval assertion, induct on n. An optimal history's last forward transition is either A or B from a parent of semilength n-1. By induction the polynomial of that parent has all exponents from its minimum through n-1. If the transition is A, it gives all exponents from mu(w) through n. If it is B, it gives all from mu(w) through n-1; the unique all-A reverse history of w supplies exponent n. No smaller exponent is possible by definition. Thus fixed-state support is an interval even though no real-rootedness of the sum can hold in general.

## 6. Exact two-lucky minimum-state count

Only one run can form a single terminal block, since the last run is retained; hence mu=1 precisely for the mountain. For mu=2, the two retained heads must be the first and last runs. All middle down-runs have even lengths 2e>=2 and their total D fits H_0. Write H_0=D+s with s>=0. Choose freely the positive d_0, s, the positive last up-run, and an arbitrary ordered sequence of middle pairs (positive up-run u, positive half-down-run e). The remaining last down-run is forced by balance, is positive, and the word is Dyck because the initial surplus covers every middle down-step. These parameters give a bijection. The ordinary generating function (z counts semilength) is

    z^2/(1-z)^3 * 1/(1-z^3/((1-z)(1-z^2)))
      = z^2(1+z)/((1-z)(1-z-z^2)).

Its coefficient for n>=1 is Fib(n+2)-2. The counts at n=2,...,11 are 1,3,6,11,19,32,53,87,142,231. This yields an exact structural enumeration rather than a census.

## 7. Evidence and limits

[Independent exact checker](../sims/min_luck_runs19.py) compares literal forward histories (min-plus DP), the quadratic block recurrence, greedy scan and the explicit legal reverse witness on every Dyck state through n=11, 58,786 states at n=11, all PASS. The separate lower-bound proof above applies to arbitrary histories and orders; finite evidence is not its substitute. [Lean](../sims/MinLuckRuns19.lean) checks suffix-edge closure, adjacent-edge feasibility, path truncation, universal greedy optimum, crossing arithmetic and terminal-run budget, six standard-only axiom reports. Original-symbol tracking, literal construction and Fibonacci bijection are analytic. No sorry or native_decide.

The theorem advances the structural understanding of P47 by giving exact supports of all component polynomials and a linear-time optimal history count for any given binary state, not their coefficient multiplicities. It does not imply unimodality or log-concavity of the total sum, nor classify lucky-position masks (P46). External novelty and independent review remain pending. A100's two-defect/high-end coefficient lane and A51's moment lane are distinct.
