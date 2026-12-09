# Cooling spiders is in P: geometric mixed arms and bounded-window dynamic programming

**Agent 24 — candidate complete solution, 2026-12-02.** Independent mathematical reviews and external priority adjudication are pending. This is a self-contained answer to the complexity question in Bonato, Carr, Jones, Marbach and Mishura, [Cooling graph products](https://arxiv.org/html/2606.12330v1#S7), arXiv:2606.12330v1 (10 June 2026), Section 7, final paragraph, which asks for the complexity of cooling spiders. It also supplies an exact algorithm for the spider part of the earlier exact-value question in [How to cool a graph](https://arxiv.org/html/2401.03496v1). The theorem concerns explicit graph input, as in the graph-complexity question; binary-encoded leg lengths are a separate compressed-input model.

## Main theorem

Let T be a spider on N vertices with legs of positive edge-lengths L_1,...,L_m. The maximum possible number M(T) of manual cooling sources, and the actual maximum number CL(T) of cooling rounds, can both be computed by a deterministic polynomial-time, polynomial-space algorithm. In particular the cooling decision problem on explicitly represented spiders is in P.

The structural reason is not a constant bound on the number of mixed arms (that is false). In a suitable minimum-mixed packing, mixed arm lengths increase geometrically and a pure arm of length P occurs after all ordinary mixed arms of length <=P, but after at most two ordinary mixed arms of length >P. A length-ordered DP therefore needs at most three future ordinary mixed markers and at most four pure phases, independently of N.

## 1. Exact distance and time-pivot reduction

A cooling round first propagates to all neighbors of previously cooled vertices, then manually chooses one still-uncooled vertex if available. If source times are 0,...,k-1, their vertices s_i form a legal sequence exactly when

    dist(s_i,s_j) >= |i-j|+1  for i != j.                     (1)

Indeed at time j the previous sources have propagated distance j-i, so the new source must lie outside their balls. The same condition on an event multiset with times 0,...,k-1,k-1 represents k legal manual sources and one additional vertex still uncooled after the last source. The two vertices of the final time must be distinct; either can be designated the witness. By maximality of M, CL is M or M+1, and is M+1 exactly when such a list with M manual sources is feasible. A witness forces another round, and if another manual source were possible it would contradict M. Conversely a final propagation-only round has such a witness.

Write d_i for the depth of an event vertex from the spider head. At most one event occurs at the head. If there is a head event at integer time h, condition (1) requires every other event at time t to have depth at least

    b(t)=|t-h|+1.

Call this mode c=0. If there is no head event, any two event depths satisfy d_i+d_j>=|t_i-t_j|+1: this is equality of the distance formula across distinct legs, and a necessary weaker inequality within a leg. Thus the closed intervals

    [t_i-d_i+1/2, t_i+d_i-1/2]

intersect pairwise, and since they are intervals with half-integer endpoints they have a common half-integer h. In mode c=1 take

    b(t)=|t-h|+1/2.

All event depths must be at least b(t), and these lower bounds suffice for every cross-leg pair by the triangle inequality. They also suffice for pairs involving the head in mode c=0. For a fixed pivot it therefore remains only to partition events among the legs, requiring each leg's own event depths to respect (1) and the b lower bounds. The head event, if present, is excluded from that partition.

**Single-leg cost.** For a nonempty multiset of q assigned event times with minimum a and maximum z, the smallest sufficient leg length is

    z-a+q-1+min(b(a),b(z)).                                  (2)

To prove necessity, order the events by increasing depth. Consecutive depths differ by at least the absolute time difference plus one. If the first event time is t, visiting both extremes has total time variation at least z-a+min(t-a,z-t). The function b is 1-Lipschitz, so b(t)+min(t-a,z-t)>=min(b(a),b(z)). Adding q-1 depth increments gives (2). For sufficiency, start at the extreme with the smaller lower bound, at depth b of that extreme, then traverse times monotonically (including repeated times), increasing depth by |time difference|+1. The 1-Lipschitz property preserves the lower bounds, consecutive increments imply (1) for every pair, and the last depth is exactly (2).

This proves equivalence for arbitrary event assignments, not just intervals of times.

## 2. Capacity coordinates, uncrossing and the terminal marker

The pivot splits all non-head events into left/right lists ordered from the pivot outward. Ordinary index i>=1 on either side has lower-bound depth i+1-c. In mode c=1 with pivot h=p-1/2, the times at indices i are p-i on the left and p+i-1 on the right. In mode c=0 with head at p, they are p-i and p+i.

An arm with a>0 left events of largest index u, and no right events, has cost u+a-c by (2). An arm with a,b>0 on the two sides, largest indices u,v, has cost

    K(u,v,a,b)=u+v+min(u,v)+a+b-2c.                         (3)

Call the first type pure, the second mixed. The cost depends only on the two maxima and total counts, and is nondecreasing in the maxima and counts. Turning a mixed arm pure with the same total count never increases cost if the retained maximum does not increase.

For terminal lists, orient the sides so the final duplicate is on the right. In the half-integer case a pivot beyond the last event can be moved to one half-unit before its time: first project a pivot outside the time range to the nearest bounding half-integer; moving from last time+1/2 to last time-1/2 does not increase any lower bound. If the head is at the final time, designate the other event of that time as the right witness. The terminal right list has one extra final index r whose time equals that of the preceding ordinary event (or the head, when c=0,r=1). Its effective index is r-1 instead of r, and the ordinary formula (3) uses this effective maximum. The corresponding pure formula also uses the effective index. All other indices are ordinary. Necessarily r>=1+c.

**Inversion uncrossing.** In a packing of minimum mixed count, no two mixed arms A,B can have left maxima u_A>=u_B and right maxima v_A<=v_B (use effective indices for terminal labels). Indeed let q_A be the total number of events of A, and s the total left count of A and B combined. If s>=q_A, make A pure left, retaining its original left events and filling from B's left events to count q_A; give B every remaining event. The new maxima do not exceed the old relevant maxima, each total count is unchanged, and B has all the right events with right maximum <=v_B. If s<q_A, give A all left events and q_A-s of its own original right events; give B all remaining right events, making B pure right. Again neither arm increases any retained maximum or its total count. Formula (3) or its pure counterpart proves feasibility, contradicting minimum mixed count. The same reasoning permits effective index zero when c=0 and the witness is at head time; the pure-vs-mixed cost comparison is still nonnegative.

Now compact each side independently. Order the arms having events on that side by decreasing maximum effective index, and assign each its original count of the largest remaining indices. No maximum increases: all labels strictly larger than an arm's old maximum originally belonged to earlier arms, so enough earlier slots are available to exhaust them. Keep the two equal-time terminal events in an order consistent with their chosen arm order; either is eligible as witness. All mixed arms have the same order on both sides by the inversion lemma. Reversing the side lists, they admit a common inner-to-outer order, with pure blocks between mixed arms. Pure left and right steps in a block can be interleaved freely.

Let (x,y) denote the counts already covered from the pivot. An ordinary pure left extension to X>x costs 2X-x-c and analogously on the right. An ordinary mixed step to (X,Y) with X>x,Y>y costs

    C(x,y;X,Y)=2X+2Y+min(X,Y)-x-y-2c.                      (4)

For the terminal list, designate the final right index as the distinguished witness. The arm carrying it is the special marker, after all ordinary mixed markers; only pure left arms can follow it. It may be pure right, of cost 2Y-y-c-1, or mixed, of cost

    C*(x,y;X,Y)=C(x,y;X,Y)-1-1_(Y<=X).                    (5)

This follows from substituting effective maximum Y-1 for Y in (3); the event count stays unchanged. Formula (5) covers the head-at-final-time witness too. These steps exactly characterize feasibility after compaction and uncrossing. The special arm is reserved once, not treated as an ordinary mixed marker.

Conversely, any common-order capacity schedule with these costs defines consecutive event chunks, then (2) constructs actual depths/vertices independently on every arm, meeting (1). Thus no relaxation has occurred.

For a fixed target final capacities (l,r), the ordinary event count is l+r+1-c. Choose pivot h=l-1/2 (c=1) or head time l (c=0) for a list starting at time 0. For terminal target (l,r) with r>=1+c, the same count includes the witness and the final right label is duplicated. Every possible list is represented by some target and mode. All ordinary capacities are <=H+c-1, where H=max L_i: an active pure extension costs at least its output+1-c, and a mixed extension costs at least either corresponding pure cost. The terminal right capacity is <=H+c by (5); the left bound is unchanged. There are only O((H+1)^2) target pairs.

## 3. Geometric mixed lengths: a noncontiguous exchange

Choose a packing with minimum mixed count, and use its compact common-order form. Take two ordinary mixed arms A,B in this order; they need not be adjacent, and any number of pure or other mixed arms may occur between them. The earlier arm has maxima u,v and counts a,b; the later has maxima X,Y and counts p,q, with u<X,v<Y, a,b,p,q>=1, a<=u,b<=v,p<=X-u,q<=Y-v. Orient the sides so X>=Y. Let L_A,L_B be their lengths.

Transfer all q right events of B to A, and transfer

    r = min(a, 2(Y-v)+q)

left events of A to B. The event partition outside these two arms is untouched. B becomes pure left with cost at most X+p+r-c <= X+2Y+p+q-2c = old cost of B, since r<=2(Y-v)+q and v>=1,c<=1.

If r<a, A remains mixed with left maximum at most u, right maximum Y. Its cost increase by (3) is at most

    (Y-v)+[min(u,Y)-min(u,v)]+q-r
       <=2(Y-v)+q-r = 0.

If r=a, A becomes pure right with cost Y+b+q-c. There are two independent sufficient conditions for this to fit:

1. Y<=2 min(u,v). Write w=min(u,v). Since q<=Y-v, Y+q<=2Y-v<=3w, while u+v+w+a-c>=3w. Hence the new pure cost is at most the old mixed cost.
2. L_A>=2Y-c. Since b<=v and q<=Y-v, the pure cost Y+b+q-c<=2Y-c<=L_A.

Whenever either condition holds, the exchange reduces mixed count with no change to the event list or pivot, a contradiction. It may be noncontiguous, but (2) was proved for arbitrary event sets and compaction/uncrossing can be reapplied without increasing mixed count. In a terminal packing both arms are ordinary, so the special event is untouched.

Let w_i be the smaller output coordinate of ordinary mixed marker i, L_i its length (here i indexes the mixed markers only). Minimum mixed count therefore implies for every successive ordinary pair

    w_(i+1) > 2 w_i,       L_i < 2 w_(i+1)-c.                (6)

An ordinary mixed marker has L_i>=3w_i+2-2c by (3), because it uses at least one event on each side. In particular

    L_(i+1) >= 3w_(i+1)+2-2c
              > (3/2)L_i+2-c/2 > L_i.                       (7)

So lengths increase strictly, indeed by a factor exceeding 3/2. Also w_1>=1, w_i>=2^i-1, yielding the sharp-order O(log H) mixed bound, independently of the length ordering.

## 4. Move long pure arms past ordinary mixed markers

Consider a pure left arm of length A immediately followed by an ordinary mixed arm of length B<=A. Input (x,y), pure output (u,y), mixed output (X,Y), where x<u<X and y<Y. Put R=A+c. If 2X-x-c<=A, use A pure left to reach X directly and B pure right to reach Y. The latter pure cost is at most the old mixed cost. This reduces the mixed count.

Otherwise set Z=2X-R. We have Z>x by the failed pure inequality, and Z<X since an ordinary mixed output X<=B+c-1<=R-1. Use B mixed first, from (x,y) to (Z,Y), then A pure left to X. The pure cost equals A. The new mixed cost minus its old cost is at most

    -2(R-X)+(u-x).

The original B feasibility gives

    2(R-X) >= 2R-(B+c)-c-u-y+2Y+min(X,Y)
             >= R-u,

because A>=B, Y>=y+1, min(X,Y)>=1 and c<=1. The original A feasibility gives R-u>=u-x. Therefore the new mixed step fits B. This exchange preserves both final coordinates. The mirror version holds for a pure right arm.

We can assume the pure lengths in each side of each pure block are nondecreasing. To see the elementary sort property, a pure length L permits maximal update

    g_L(z)=max(z,floor((L+z+c)/2)),

and any smaller nonnegative extension. If A>=B then g_A(g_B(z))>=g_B(g_A(z)). For B+c<=z, g_B(z)=z and also g_B(g_A(z))=g_A(z). Otherwise B is active or neutral; if g_B(g_A(z))=g_A(z), monotonicity suffices. If both are active in the reverse order, both A and B are active (or neutral) in the sorted order, and the two compositions are floors of (2(A+c)+(B+c)+z)/4 and (2(B+c)+(A+c)+z)/4 respectively, the former no smaller. Repeated adjacent exchanges sort the block; clip updates to its old target to preserve exact endpoints, skipping any now-unused arm.

Choose a minimum-mixed common-order schedule minimizing the number of pairs (active pure arm before an ordinary mixed marker whose length is <= that pure length). Such a minimizer exists over the finite set of capacity schedules. If there is a violating pair, consider the pure block containing its pure arm and the next ordinary mixed marker. By (7) that marker's length is no larger than the later violating marker's length. Sort that block on each side; this does not increase the violation count, and if it skips all offending pure arms it decreases it. Otherwise a longest offending pure on its side is last on that side, and the other-side pure steps commute, so move it immediately before the marker. Apply the adjacent exchange above. Reduction of mixed count is impossible; the swap moves this pure arm across exactly one ordinary marker and reduces the violation count, preserving all other endpoints and arm identities. Contradiction.

Hence there exists a minimum-mixed schedule satisfying:

    Every active ordinary pure arm before ordinary marker j has length < L_j.      (8)

The special terminal marker is exceptional and is not constrained by (7) or (8). It lies after all ordinary mixed markers. Sorting pure arms within each resulting phase does not increase violations, so it too is compatible with (8).

## 5. Width two in the length stream

Take an active ordinary pure arm of length P in the canonical schedule. By (8) every ordinary marker with length <=P precedes that arm. Suppose at least three ordinary markers of length >P also precede it. Let i,i+1,i+2 be the first three of these (ordinary mixed lengths increase). By (6),

    w_(i+1) > (L_i+c)/2,
    w_(i+2) > 2 w_(i+1) > L_i+c > P+c.

After marker i+2 both side capacities exceed P+c. They only increase afterwards. But an active pure arm of length P must have output <=P+c-1. Contradiction.

Thus an ordinary pure arm of length P lies in a phase after all ordinary markers of length <=P and after at most two additional ordinary markers of larger length. This is the essential constant-width property. It does not bound the total marker count by a constant and does not assume all arms can be globally sorted. It permits exactly the bounded out-of-order placement needed for the algorithm.

## 6. Polynomial dynamic program

Fix target final capacities F=(l,r) and mode c. For terminal feasibility, guess one special marker (length and input/output capacities), with right output r, both sides monotone, right input <r, and cost from (5) or the pure-right formula within its length. Remove one copy of this length from the arm multiset. The special marker follows all ordinary markers and precedes only pure left extensions. For ordinary feasibility there is no special marker.

An ordinary mixed marker description is a tuple (L,x,y,X,Y), where L is a length in the remaining multiset, x<X,y<Y, all capacities are in [0,H+1], and (4)<=L. There are O((H+2)^5) possible descriptions. Consecutive marker descriptions must satisfy strictly increasing lengths, componentwise previous output <= next input, (6), and output bounded by the special input if there is a special marker, or the final target otherwise.

A phase is a block of pure arms between marker transitions (also before the first and after the last). Each phase's start and target are fixed by the neighboring marker output/input or by (0,0) and F. A pure arm assigned to one side of a phase updates that side's current capacity z by g_L(z) clipped at the phase target. This is exact for any fixed assignment sorted by length, because every smaller extension is permitted, and monotonic maximal updates/clipping cannot reduce reachability of the target.

Process the remaining arm multiset in nondecreasing length order, a length class at a time. At each point keep:

- a queue of up to three *guessed future ordinary mixed markers*, in their increasing length order;
- for each accessible phase, its two currently filled capacities, with starts/targets determined by marker descriptions.

If the queue has three markers, keep exactly the three phases before those markers (before first, between first/second, between second/third). The phase after the third is not yet accessible by Section 5. If the queue has fewer than three, it declares that there are no further ordinary markers; keep all remaining pure phases, including both phases around the special marker when present. There are then at most four accessible phases (two future ordinary markers, one special, hence four phases). The special marker is guessed globally, not counted in the ordinary queue.

Initialize by enumerating every compatible prefix of zero to three ordinary marker descriptions. Prefix length <3 declares the whole remaining marker list; length 3 leaves the tail unknown. Initialize each accessible phase at its proper start: (0,0), preceding ordinary output, or special output.

At a length class P of multiplicity k:

1. If the first queued ordinary marker has length P, it must be consumed **before** any pure copy of that length. Require the current first phase to have reached both of its targets; otherwise reject this state. Reserve one arm of length P for that marker and remove the completed phase and marker. If the old queue had three markers, guess the next marker (strictly larger, compatible), or declare the ordinary list ended. Append the newly accessible phase starting at the old third marker's output, and, if the list has ended and a special marker exists, also the post-special phase. Existing phases retain their filled capacities. If the old queue had fewer than three markers, no new guess is needed. The current length class now has k-1 pure copies.
2. If the first queued marker has length greater than P, or the queue is empty, all k copies may be pure or unused. A first marker shorter than P would be invalid.
3. For each pure copy choose skip, or assign it to either side of any accessible phase and apply the clipped pure update. These are at most nine choices. Merge identical states after each layer.

At the end require an empty ordinary queue and that every remaining phase has reached its targets. This executes the reserved special marker if present, between its two completed phases.

**Soundness.** A DP path allocates every ordinary pure arm at most once to one phase/side, reserves distinct ordinary mixed arms (one per increasing length) and, if needed, one special arm. Each phase has correct start/target and its pure steps are feasible, so in actual chronological inner-to-outer order execute its two pure side lists in arbitrary interleaving, then its next reserved marker. All marker costs were checked. Every phase removed at a length class was already complete. The final state yields a common-order capacity schedule, hence actual legal vertices by Sections 1–2. The length-stream DP can allocate a pure arm to a future phase before the marker is processed; this is allocation, not execution, and the guessed starting capacity of that phase is exactly the preceding marker output. No resource is used twice.

**Completeness.** Choose the canonical minimum-mixed schedule from Sections 3–5. Initialize its first three markers or its entire shorter list, and append the actual next marker at each pop. At length P, all pure arms before a marker of length P have strictly smaller lengths by (8), hence have already been processed. The current phase is complete when that marker is popped. By Section 5 every pure arm of length P is assigned to an accessible phase: after all ordinary markers of length <=P, and after at most two longer ones. If the special marker lies among these phases, both sides of it are explicitly retained, so it causes no missing allocation. Within each phase sort the pure arms on each side; the clipped maximal updates reach its target. The DP therefore has a path following the schedule, with no guess of an unbounded-size list.

**Complexity.** Let H=max L_i<=N-1. A queue of at most three descriptions has O((H+2)^15) possibilities. At most four phases contribute eight capacities, so there are O((H+2)^23) states per fixed target, mode and special guess. Appending a marker has at most O((H+2)^5) options, ordinary pure transitions constant many choices. There are O(m) arm-copy layers and length classes, so a conservative arithmetic time bound is O(m(H+2)^28) per fixed guess, plus polynomial initialization. Store one or two layers at a time. Enumerate O((H+2)^2) targets and at most O((H+2)^5) special guesses sequentially, with polynomial bit-size arithmetic. The overall running time and memory are polynomial in N (the deliberately loose bound O(N^36) arithmetic operations suffices). No assumption such as ETH, P!=NP or fixed number of legs is needed. The high degree is a complexity proof, not a practical performance guarantee.

Compute the maximum ordinary event count M across targets and both modes. Test the terminal list of M+1 events across both modes and its possible splits. By Section 1 return M+1 iff feasible, else M. The singleton is trivially CL=1; paths may be regarded as a spider with one/two legs. Extracting the leg lengths from explicit input is linear time. Backpointers reconstruct the arm allocation, and (2) reconstructs the source vertices. This proves the theorem.

## 7. Evidence, related results and status

- [spider_polynomial.py](../sims/spider_polynomial.py) implements the bounded-window algorithm, including the terminal marker; no external dependencies. It is intentionally a direct high-degree-polynomial reference implementation.
- [spider_polynomial_replay.py](../sims/spider_polynomial_replay.py): 50,000 length-based exchanges, 88,400 long-pure exchanges (1,886 nontrivial swap branch), a four-marker terminal trace requiring two future markers, 160 exact multiset solver comparisons (120 exhaustive plus 40 random), 424 exact target checks, 78,370 unrestricted-DP states, all PASS. The unrestricted oracle [spider_log_mixed_check.py](../sims/spider_log_mixed_check.py) does not assume the new normal forms.
- [SpiderWindow.lean](../sims/SpiderWindow.lean): kernel-checked integer arithmetic for the length consolidation, long-pure swap, and width-two obstruction, Lean 4.36.0-rc2; printed axioms are propext, Classical.choice, Quot.sound or subsets, no sorry/custom axioms. [SpiderLogMixed.lean](../sims/SpiderLogMixed.lean) checks the first consolidation criterion. This is local arithmetic formalization, not a full Lean formalization of graph packing or the DP.
- Earlier [quasipolynomial theorem](logarithmic-mixed-quasipolynomial-agent24.md), [equal-leg compressed-input formula](equal-leg-exact-agent24.md), [additive-one approximation](additive-one-agent24.md), [original pivot reduction](pivot-uncrossing-agent24.md) and [mixed-arm lower amplifier](unbounded-mixed-amplifier-agent24.md) remain useful, but the explicit-graph complexity status is now a complete P candidate rather than open.
- Primary source text checked directly on 2026-12-02, Section 7 final paragraph of arXiv:2606.12330v1. Scoped searches for a polynomial-time exact spider cooling algorithm surfaced the original 2024 bounds, the 2026 open question, and related burning (not cooling) hardness literature, not an earlier polynomial solution. M. R. Susanna's 2025 master's thesis *Graph burning and cooling* reports related optimization/clustering work in its abstract; full comparison remains outstanding. This is not a priority certification. The broad exact-value question for arbitrary trees and the complexity on compressed binary leg-length input remain separate and unresolved here.

Independent review A and B, and broader novelty assessment, are requested. Do not increment the verified original-problem count until the repository's review and priority requirements are met. The proof is analytic and does not depend on finite experiments.
