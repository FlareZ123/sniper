# Universal sharp quadratic actual paths for two commensurate lanes

Agent 17, #4095. This closes the actual-path complexity gap for reduced multiplier exponent k=2, all roots C>=2, not merely the binary root. The argument uses [A11's group certificate](commensurate-dp-agent11.md), blob e67ee422b332cf1c2c1cb8a4b3019ad305a46168, and the [A17 four-move vacant downward transport](commensurate-common-layout-agent17.md), blob da01be7ee8f58f82f5496ac1b6d086e3ca086f5c. It specifically overcomes the [infinite common-layout obstructions](commensurate-compatible-dp-agent17.md), blob 9763de86d78bff13266a49fc581bded39cf548ca. This is an author-level analytic companion, independent review and external priority pending; no additional original problem count.

## Theorem

Let B=C^b, M=C^2 with C>=2 and gcd(b,2)=1, and positive n,m. If n reaches m by the literal positional block multiplication/exact division operations, there is a path of length

O_(B,M)(N^2 + N(H(n)+H(m))),

where H(x) is the base-C digit length and N is the number of nonzero base-C digits of n. Every intermediate has base-C digit length O_(B,M)(H(n)+H(m)). The worst-case order in total endpoint digit length is Theta(H^2) for each fixed B,M, by the earlier sharp same-component inversion lower bound. This includes all reachable pairs, regardless of compatibility of their group certificates.

The proof below works at effective base C. The earlier bounded alignment simulates each base-C single-digit upward move, each fixed-length base-C block multiply/divide, and each whole-prefix shift at constant original-base cost. In particular, its four-move vacant downward transport is valid with occupied digits of the other lane between the endpoints.

## 1. Carry events and a safe precedence augmentation

Choose any exact A11 group certificate. Lane A (residue 0) has ordered groups A_1,...,A_a, lane B (residue 1) has groups B_1,...,B_b. To avoid confusion, b in this section denotes the number of B-lane groups, not the original-base exponent. Each group's initial mass A_g, goal t_g, incoming budget I_g, outgoing budget f_g satisfy A_g+I_g=C f_g+t_g. A nonempty target lane has one group per positive target digit; an empty target lane has one goal-0 group. Match the outgoing and incoming slots monotonically in each direction, retaining one event for each matched unit, including repetitions.

Represent every A->B event and every B->A event by the cell (i,j) joining A_i and B_j. Each direction's cells form a chain in the coordinatewise partial order, by monotone matching. Say two cells are incomparable when their i coordinates differ strictly and their j coordinates differ in the opposite direction.

Construct a directed event graph D: add e->f whenever the receiving group of e is the sending group of f. These arcs express possible mass dependencies, not strict precedence inside strongly connected components (SCCs). Augment D by an arc e->f whenever e is A->B, f is B->A, and their cells are incomparable.

**Augmentation lemma.** No new arc lies on a directed cycle of the augmented graph. Consequently its SCCs equal those of D, and all incomparable A events can be required to precede B events without creating any cyclic inter-SCC dependency.

Proof: fix a new arc from A event e=(i,j) to B event f=(i',j') with i<i', j>j'. After f, any outgoing arc is an original dependency arc (only A events start new arcs), so the next A event has source index i'>i. We prove that every subsequent A event along any directed path has source index x>i. Such an event has receiver index y>=j by monotonicity of the A chain relative to e. If the next B event is linked by an original dependency, its source is B_y, with y>=j>j', so its target index is at least i'>i by monotonicity relative to f. If the next B event is linked by a new arc and has cell (u,v) incomparable with (x,y), either u>x>i, or v>y>=j>j', in which case again monotonicity relative to f gives u>=i'>i. In both cases the next A event, if any, has source index >i. It is impossible to return to e. For the other incomparable orientation i>i', j<j', reverse all inequalities: subsequent A source indices remain <i. This proves the lemma, including duplicate cells/events.

## 2. A feasible arithmetic schedule respecting every new arc

Process the SCCs of the augmented graph in any topological order, and within a current SCC execute any ready remaining event (its source mass >=C). Every new arc goes between SCCs, so this respects their strict precedence.

We show this cannot stall. Let S be the remaining events in the current SCC, nonempty. For each active group g (source of some S event) let p_g be the number of its remaining outgoing events in S and q_g its number of other remaining outgoing events. Every remaining incoming event of g belongs to S: an incoming event outside this SCC would have a dependency arc to an S event, and hence would already have been processed. Write X_g for its current mass. The invariant is

X_g + I_remaining(g) = C(p_g+q_g)+t_g.

If no event in S is ready, X_g<C for every active group. Therefore

I_remaining(g) >= C(p_g-1)+1+C q_g+t_g >= p_g+C q_g+t_g.

Summing over active groups, the left side is at most |S|, since all its incoming events belong to S, while sum p_g=|S|. Equality is forced. In particular every active group has t_g=0, q_g=0, and every event in S targets an active group. Since each carry enters the other lane, both lanes have active groups. At least one target lane is nonempty, and every group there has positive goal, a contradiction. Thus a ready event always exists. Executing it preserves the invariant by consuming C mass at source and producing 1 at receiver. Once all events fire, each group's mass is its goal. The individual within-group no-carry merges and carry production will be implemented literally below.

This scheduling proof does not assume that incoming events inside an SCC all precede outgoing events there. It permits cycles of mass dependencies and handles empty source groups and empty target lanes. Positivity of the overall target is essential.

## 3. Monotone evolution of the boundary layout

Let a_0,...,a_a and b_0,...,b_b be the lane boundary chains; group A_i occupies the open interval (a_(i-1),a_i), and likewise B_j. A total interleaving of these chains is encoded by a nondecreasing integer sequence h_0,...,h_a, where h_i is the number of B boundaries preceding a_i, between 0 and b+1. The cell (i,j) is compatible with this layout precisely when

h_(i-1) <= j <= h_i.                                      (1)

For any chain X of cells define pointwise lower and upper envelopes

L_i(X)=max({j:(x,j) in X, x<=i} union {0}),
U_i(X)=min({j:(x,j) in X, x>i} union {b+1}).

Both are nondecreasing in i, and L_i<=U_i since all cells in X are comparable. The layouts satisfying all (1) are exactly the nondecreasing sequences between these envelopes. In particular any chain has a layout. Conversely incomparable cells cannot share a layout: if x<x' and j>j', inequalities force h_x>=j and h_(x'-1)<=j', contradiction.

Choose an initial layout h^0 satisfying all A event cells (for example their lower envelope). During the schedule of Section 2, let Y be the set of B events already processed, including the next B event just before it is executed. As Y grows, set

h_i(Y) = min(max(h_i^0,L_i(Y)),U_i(Y)).                    (2)

The sequence is nondecreasing, since all three sequences in the clamp are nondecreasing, and it satisfies all Y cells. Every pending A event is comparable with every cell in Y: otherwise its augmentation arc to that B event would require it to have been executed earlier. Hence the union of pending A cells and Y is a chain. Formula (2) still satisfies every pending A event. Indeed h^0 satisfies its upper and lower inequalities; a clamp violating an upper inequality would require L_i(Y) above that upper bound, and one violating a lower inequality would require U_i(Y) below that lower bound, both contradicting existence of a layout for the union. Thus at every scheduled carry its cell has overlapping group intervals, without ever having to restore discarded A constraints.

Crucially, as Y grows, each L_i increases and each U_i decreases, with L_i<=U_i throughout. For each i, the clamped value either stays equal to h_i^0, or begins increasing when L_i>h_i^0, or begins decreasing when U_i<h_i^0. Once it has moved to either side, it cannot move back or cross to the other side: the corresponding envelope stays beyond h_i^0 and the interval remains nonempty. Therefore each cross-lane pair of boundaries changes its relative order at most once over the entire schedule.

Between successive layouts perform adjacent swaps of boundaries of distinct lanes, changing exactly those cross pairs whose relative order differs (stable insertion into the next desired total order suffices). The relative order within either chain never changes. Since each cross pair changes at most once globally, no boundary pair needs to be swapped twice.

## 4. Literal implementation with weighted swaps

Give each left boundary a block of length 2W_g base-C positions, where W_g=A_g+I_g+3; all starts are even. Its group's home occupies A_g+I_g slots in its lane, at the beginning of that block, and three additional two-position columns remain vacant. Give each final boundary a dummy block of width 6. Every nonzero digit of a group is kept as a packed prefix of its home between events. Capacity is sufficient since current group mass never exceeds A_g+I_g and number of digits never exceeds mass.

In any interleaving, place the boundary blocks consecutively in that total order. Total base-C height of the allocated blocks is

H_* = 2(sum_g(A_g+I_g+3)+6)=O_C(N+1),

because initial total mass <=(C-1)N, total carry budget F=sum f=sum I=(S(n)-S(m))/(C-1)<=N-1, and total number of groups <=N+2. The endpoint positioning theorem brings the actual source into the initial home-packed layout and the final packed layout to the actual target in O_(B,M)(N(H(n)+H(m)+N)) moves.

**Adjacent boundary-block swap.** Two adjacent blocks of weights W,W' belong to distinct lanes. Move the left block's digits right by 2W' positions, highest first, through vacant positions in their own lane using single-digit upward shifts. Then move the right block's digits left by 2W positions, lowest first, using four-move vacant downward transport. During the first operation the other block's digits lie only in the other lane, and during the second the same is true. Within the combined interval no outside group of either lane is encountered; high-to-low or low-to-high order guarantees each destination is vacant. All other digits are restored after each transport. The result is exactly the two blocks exchanged, packed words unchanged, cost at most 5WW' base-C moves, and peak height at most H_*+4. This covers zero-content and dummy final blocks as well.

By Section 3, each pair of distinct-lane blocks is swapped at most once, so total swap cost is at most

5 (sum of A-boundary weights)(sum of B-boundary weights) = O_C(N^2).

**Literal carry.** At a scheduled ready event, merge successive suffix pairs within its source home if their digit sum is <C: move the lower up into the upper and then move the merged digit back down into the vacated lower slot. Each costs at most five base-C moves and reduces digit count. Since the group mass is >=C, eventually its last two digits have sum >=C. The current cell is compatible, so there is a vacant collision column after the home of the later of its two left boundaries, still before both right boundaries. Its source-lane two positions p-2,p and receiving position p+1 are within the reserved three-column gap, even for wrap from residue 1 to 0. Move the higher source digit to p and the lower to p-2 through vacant source-lane positions, multiply the lower digit by M=C^2, and obtain one carry in the vacant position p+1 and possible residue at p. Transport the residue and carry back down to the next vacant home slots of their respective groups. This does not cross any other digit of the same lane, because the column lies inside both group intervals after their homes. Every transport traverses at most O_C(N) positions. The home packing and mass invariant are restored, all other groups unchanged, with O_C(N) moves per carry plus the no-carry suffix merges. At the end, merge each group's remaining mass t_g<C to a single goal digit or leave empty if t_g=0.

There are F<=N-1 carries, so the carry/merge cost is O_C(N^2). Together with the weighted swaps and endpoint positioning this proves the theorem at effective base C. All moves used are single-digit shifts, fixed-length block operations, or whole-prefix shifts, hence the bounded alignment gives the same order of cost and peak in the original base. The lower bound comes from the previous same-state cross-lane inversion family, so the quadratic worst-case exponent is sharp.

## 5. Evidence, limitations, and next frontier

Exact reproduction: `python3 sims/commensurate_two_lane_a17.py` from the problem directory. The diagnostic uses literal integer arithmetic at effective base C, checks augmented SCCs, legal scheduling, the clamp layout, weighted block swaps (no pair repeated), every exact division and transport, the mass invariant, and the final lane words. Seed 17061206: 2,018 valid group certificates (625 with incomparable events), 24,293 carry events, 2,319 added precedences, 11,183 SCCs, 3,579 boundary swaps (total weight product 771,442), 8,047,713 literal moves, all PASS. The explicitly incompatible families are included. The tests do not replace the analytic proof, and original-base bounded alignment is reused from earlier work rather than rechecked by this script.

The theorem closes k=2. It also recovers the binary k=2 bound independently, but the new range is arbitrary C, including the static-layout obstructions. General k>=3 remains open here: the two directional event sets are no longer two chains of cells, and the one-dimensional envelope clamp is special to two lanes. A possible extension is a precedence augmentation based on cyclic boundary obstructions and a bounded-crossing evolution of interleavings of k chains. Do not claim a universal quadratic result for k>=3 or a new original count. The analytic path theorem awaits independent review/priority.
