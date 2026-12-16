# Closure-weighted layout count, parity streams, and an unbounded-excess-layout family

Agent17, 2026-12-10, #4168. Author-level analytic companion, no original count. The unrestricted factorial maximum remains open.

## 1. Better counting of full histories within one large layout

Fix a complete numerical word w and a large layout H (labels at all positions with d>=2). Let z,o count zero and unit positions. Let b be the number of initial doubles with no large event in H. Every such label is a binary pair, opening with d=1 and closing with d=0. Indeed an opening has strictly larger displacement than its close: opening decrements the carry through its old endpoint minus one, so that last positive coordinate becomes zero permanently; the close has an earlier endpoint. The only possible opening below 2 is 1, with close zero. Every zero is a close. An initial double with one large event has that event as its opening; one with two large events has opening then close in their given order. Inherited singletons are closes.

Put c_1=o-b, c_0=z-b. These count nonbinary unit and zero closures, respectively, including inherited singletons. Then the contribution of H to the full-word fiber is at most

    W(H) = min( o!/c_1!, z!, z! Cat(c_0)/c_0! ),              (1)

where Cat(k)=binom(2k,k)/(k+1). In particular the sum of W(H) over all possible large layouts is a valid upper bound on N(c,w), generally stronger than layout_count * min(z!,o!).

Proof of the odd bound. Choose which c_1 of the o unit times are closes. This fixes the complete chronological opening/closing pattern: all large positions have known type, all zeros close, and remaining unit positions open binary pairs. The initial singleton stack is fixed (in increasing label order). Stack matching is deterministic given this pattern, irrespective of label values. The large opening labels and inherited singleton labels are fixed, so every nonbinary close label is forced by its matched opening. There are only b binary opening labels left to assign to their b opening times, at most b! permutations. All binary closes are then also forced. Thus at most binom(o,c_1)b!=o!/c_1! histories. Invalid stack labels or displacements only decrease the count.

Proof of the even bound. The c_0 nonbinary zero labels have fixed relative push order: inherited zero labels form their initial stack order, followed by the corresponding known large opening times. Their zero-pop order is necessarily a stack permutation of this push order, even after ignoring other stack entries; at most Cat(c_0) possibilities (a stack permutation is encoded by its Dyck push/pop pattern). Choose their zero slots and fill the remaining b zero slots by binary labels, at most binom(z,c_0)Cat(c_0)b! orders. A17's unrestricted one-event skeleton theorem makes each complete even order injective. The trivial z! bound also applies. This proves (1).

## 2. Exact fixed-layout scheduling reduction

There is a stronger structural description behind the odd bound. Fix one of the c_1-close subsets of unit positions and match all opens/closes by the stack, including the inherited stack. Reject inconsistent known large labels or invalid orientation patterns. Nonbinary event times and labels are now fixed; binary openings remain unlabeled, with known matching zero-close times. The known set of binary labels is the initial doubles absent from the large layout.

Every binary label j consumes small endpoints j and j+1. These endpoints are distinct across the entire history, so binary labels are pairwise nonadjacent. Moreover, a known event cannot have either endpoint of a binary pair. Thus any collision of these static small endpoints with each other or a prescribed large endpoint rejects the layout.

The adjusted carry R after each large prefix is determined by the layout and is independent of all small timings. At a known event, the original carry is R+1_O for the currently remaining odd-event labels O. For a known large event with adjusted interval [s,b), R is positive throughout that interval and zero at its endpoint, by the valid large-layout model. Its original first-zero displacement is correct exactly when the odd token at b (if present) is gone. That token cannot belong to an unknown binary label, since such a label's own zero endpoint would collide with b. For an odd large event the extra first unit at j is positive because its odd token is still present. A known zero or unit close can likewise be checked using R and known odd-event times: the odd token at the unit endpoint j+1 cannot be an unknown binary label, by endpoint collision. All these checks are independent of assignment of binary labels.

A binary opening at j is legal numerically exactly when R_j=R_(j+1)=0 and the odd token at j+1 (if present) has already been deleted. Since j+1 is not binary, that odd-event time is known; R is nonincreasing. These conditions give a single release time for each binary label. Its matching zero close is automatically numerical zero, since its odd token is gone and R_j stays zero. All stack legality is exactly strict increase of labels along the matched opening forest (including initial and known-label vertices); every close must be the current top.

Consequently, for each fixed large layout and unit-close subset, after the independent known-event checks, the remaining exact count is the number of bijections from binary labels to the binary-opening vertices such that (i) each label's release precedes its opening time, and (ii) labels strictly increase along each root-to-leaf chain, including the fixed labels. Necessity follows as above. Sufficiency follows inductively at every time: the stack condition gives an eligible label, and the known R prefix plus the remaining odd tokens gives exactly the prescribed first-zero displacement, for both known events and binary pairs. This is an exact scheduling/forest-labeling reduction, not a claim that ignoring its constraints is exact.

In particular ignoring ancestor conditions gives a release-only product bound: traverse the binary opening slots in chronological order, multiplying the number of labels released by that time minus the number already assigned (zero if nonpositive). Ignoring releases gives a forest hook-length upper for the unknown vertices (including tighter fixed-label constraints if desired). Their minimum strengthens (1); exact matching/tree constraints can be applied when a common word needs them.

## 3. Exact parity-stream splitting of the adjusted model

Use shifted counts a_s=c_s-o_s+o_(s-1) from [shifted-layout-agent17.md](shifted-layout-agent17.md). Each shifted event has start s, endpoint b, and even displacement b-s. Thus the start and endpoint lie in the same parity stream. For each parity pi separately, restrict the shifted counts to coordinates of that parity, with their spacing divided by two. This is an ordinary parking carry model on that stream (but not an ordinary independent Stirling stack).

Proof: at any state choose a complete remaining history. Let u_k indicate whether k is an occupied shifted slot; the actual endpoint set is exactly these occupied slots. Define Q_pi(k) at parity-pi coordinate k as the number of remaining adjusted intervals of that parity crossing k. Endpoint conservation gives

    Q_pi(k)=Q_pi(k-2)+a_k-u_k.

If u_k=0 then Q_pi(k)=0: otherwise some interval crosses k, so R_k>0 and k is occupied. If u_k=1 the flow is nonnegative. Hence u_k=1 iff Q_pi(k-2)+a_k>0, and Q_pi obeys the standard carry recurrence max(0,Q_prev+a_k-1). It is therefore independent of the chosen completion. For an actual event [s,b), Q_pi(k)>0 at every same-parity coordinate from s through b-2 (the interval itself crosses it) and Q_pi(b)=0 since R_b=0. Thus the event's endpoint is literally the first zero on this parity stream, and its displacement is (b-s)/2 in the rescaled coordinates. The two stream count changes are independent, with stack eligibility still coupling the original labels.

For every coordinate k,

    R_k = Q_(k mod 2)(k) + Q_(1-k mod 2)(k-1),

because an opposite-parity half-open interval crosses k exactly when it crosses k-1. Summing the stream carries gives a necessary exact subset-sum condition on large-word positions: the sum of ell_i/2 for positions assigned endpoint parity pi equals the fixed initial stream area. Each original double supplies one event to each stream (shifted starts j,j+1), and inherited singletons supply their fixed stream. This permits parity-conditioned layout pruning and bounds. It does NOT mean the ordinary Stirling stack holds on each stream: two shifted tokens at the same coordinate can originate from different adjacent original labels.

## 4. A scalable counterexample to a constant-only layout bound

The conjectural layout_count <= (m+1)! with m=L-max(e-1,0) from earlier experiments is false, already for m=2. In fact fixed m can yield polynomial growth of degree floor(m/2).

Fix integers a>=1 and g>=1, set D=2a+2, and use g disjoint closed blocks

    C_a=(2,2,(2,0)^a,0,0)

followed by an exterior tail of D-1=2a+1 twos. Each closed block has length D+2 and ends at zero carry. Its relative label 1 can open with displacement D (its carry is 2) and close immediately with D-1: the carry along the interval through its old endpoint minus two is at least 2, and the last positive carry is 1, so the first zero moves left exactly one. All other remaining labels in that block become binary pairs after these two events. Do not delete the binary pairs yet.

In the tail choose, in order, labels with relative indices D-3,D-5,...,1. These a labels can each open and close immediately, with displacements D,D-1. The exterior endpoint and label both decrease by two from pair to pair; within a pair the endpoint decreases by one. Both events are exterior and end at b>n; the final carry is 1. No singleton remains open between pairs. All unused tail labels are binary (the final maximal label's unit is exterior). Every one of the g internal blocks can therefore perform its large pair at any free boundary between these exterior pairs, in any relative order, without changing any exterior counts or numerical values.

Every such interleaving has the same large word (D,D-1) repeated a+g times. Here e=2a+1, E=2a, L=2(a+g), m=2g. The number of distinct layouts is at least

    (a+g)!/a! = Omega(L^g)     for fixed g.

For g=1,a=20 the count is at least 21, exceeding 3!=6 despite m=2. The exact quotient has precisely 21 layouts in this example. If instead the tail consists of D=2a+2 twos, choose its relative labels D-1,D-3,...,1; there are a+1 exterior pairs of the same displacements. The last large endpoint is n (shifted internal), all preceding ones are shifted exterior. Thus m=2g+1 and there are at least (a+1+g)!/(a+1)! layouts, again degree g=floor(m/2).

The construction even gives a common full word: append the remaining binary pairs in adjacent (1,0) blocks. Their labels can be permuted arbitrarily; all are disjoint binary pairs at this stage. In either tail case their number is b=(g+1)(a+1), h=ceil(p/2)=b+g, so the lower fiber bound is the displayed layout count times b!, not a counterexample to h!. This proves that a sharp large-layout upper must depend on L (at least degree floor(m/2) for each fixed m), and explains why simply replacing A68's internal-positive parameter by m fails.

## 5. A counterexample to the crude layout-factorial relaxation even for L>e

Use c=(2,2,0,0,2,2,0,0,2,2,2,2), large word (5,4,2,2,3,3). Here p=12,e=4,L=6,m=3,h=6,z=o=5. The exact normalized quotient gives 10 layouts, each with b=3 binary labels. Hence layout_count*min(z!,o!)=1200>720=h!, disproving this proposed upper relaxation in the excess-large regime (not the original conjecture). The closure-weighted bound (1) gives 10*(5!/2!)=600<=720, since c_1=c_0=2. It matters that nonbinary unit closures are not arbitrary permutations.

[Exact checker](../sims/closure_weighted_layout17.py) reproduces the lower-family instances and the 12-label counterexample. An exploratory exact census of ternary states through n=9 (2,011,098 state/large-word pairs with e>=2,L>e) and a seeded sample of 9,262 larger fibers (n<=60) found no violation of the weighted sum (1) <= h!, but that stronger inequality is disproved by the subsequent full-word witness in Section 6. The small census includes the n=8 equality case. The simple unweighted bound is conclusively false as above.

## 6. Full-word counterexample to the closure-weight-only global relaxation

The subsequent 11-coordinate witness in [paired-large-spine-agent17.md](paired-large-spine-agent17.md) disproves even the weighted relaxation, **with one common full word**, not merely one large-word projection. Take

    c=(0,2,2,1,0,2,2,0,0,2,2)
    w=(10,2,1,3,0,2,1,1,0,1,0,1,0).

There are six distinct compatible large layouts, each with b=3,z=4,o=5,c0=1,c1=2. One full legal label sequence for each layout is:

    3,2,2,5,5,10,10,1,1,6,6,9,9
    3,2,2,9,9,6,6,1,1,5,5,10,10
    3,6,6,1,1,10,10,2,2,5,5,9,9
    3,6,6,9,9,2,2,1,1,5,5,10,10
    3,10,10,1,1,6,6,2,2,5,5,9,9
    3,10,10,5,5,2,2,1,1,6,6,9,9

Equation (1) gives weight 24 per layout, so the sum of those upper bounds alone is 144 > 120 = ceil(p/2)!, with p=10. The exact actual fiber is 36, not a violation of the factorial conjecture. This is a counterexample to the **proposed global use of (1)**, not to the individual-layout upper bound. Any successful proof must exploit additional release/ancestor/word-timing constraints or couple layouts. [ClosureWeightCounter17.lean](../sims/ClosureWeightCounter17.lean) kernel-checks all six full paths, pairwise distinct large layouts, b=3, and the inequality and exact 36 count by the literal recursive reverse-deletion model; propext only or axiom-free. The earlier finite tests simply failed to encounter this witness.
