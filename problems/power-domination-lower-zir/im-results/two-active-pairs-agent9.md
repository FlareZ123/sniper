# Two active pairs, arbitrarily many obstructed inactive pairs

Agent 9, 2026-12-02, issue #1834. Analytic extension of [reciprocal virtual-port links](all-pair-late-obstruction-agent9.md). Independent review and external priority pending; no new original-problem count.

## Theorem

For every n>=6 there is a connected simple subcubic graph H_n of order 13n+4 with a saturated minimum maximal ZIr set S of size 2n. All n residual groups are pairs, each port has a strict genuine exchange witness, and there is a closed PD state containing N[D] with **exactly two active groups and n-2 inactive groups**, such that no single additional seed activates two inactive groups.

Writing h=floor(n/2) and

    L(n)=floor((h-2)/3)+floor((n-h-2)/3),

we have

    2n+L(n) <= gamma_P(H_n) <= 2n+ceil(n/3).

The optimum number of additional seeds from the specified late state lies between L(n) and ceil(n/3). In particular gamma_P(H_n)/zir(H_n) tends to 7/6, and the number of inactive groups and the necessary late additional cost are unbounded even while the number of active groups stays fixed at two. This rules out any charging argument that bounds the residual no-pair population solely as a function of the number already activated. It does not refute the global 5/4 bound.

## 1. Two cycle-arm gadgets and exchanges

Take two disjoint copies a=0,1 of a cycle of length n, vertices x_j (indices modulo n), and attach a length-two arm x_j--y_j--p_j at every position. Subscripts within a copy will carry a superscript a when needed. The virtual p_j are inert ports. Set

    B={h-1,h},    T={0,n-1},    J={0,...,n-1} minus (B union T).

The ordinary seed set in each copy consists of x_0,x_(n-1) and y_j for j not in B, size n. The forcing paths are two backbone paths

    x_0 -> ... -> x_(h-1) -> y_(h-1) -> p_(h-1),
    x_(n-1) -> ... -> x_h -> y_h -> p_h,

and the n-2 paths y_j->p_j for j not in B. This chronology is legal: first color the backbone arcs toward their adjacent ends (the start cross-edge joins two seeds and all intermediate arm seeds are blue), then their ends' arms, and the seeded arms' terminal leaves. The virtual seed dependency DAG has the following unique cross-only routes:

* For j in J, p_j -> x_j -> y_(j-1) if j<h, or p_j -> x_j -> y_(j+1) if j>h.
* For j=0,n-1, p_j -> x_j.
* y_(h-1) -> x_h -> y_(h+1), and y_h -> x_(h-1) -> y_(h-2).

Uniqueness follows directly from the prerequisites. For an interior backbone target x_j its predecessor's arm seed is a prerequisite for the first time and appears on no other route to x_j. For the last two routes, the indicated seed on the opposite backbone first enters its endpoint's dependencies and does not occur in any prerequisite of the other endpoint before the last cross-contact. The two backbone starts are seeds, so their cross-edge creates no dependency between their own values. The dependency sets of p_0 and p_(n-1) are exactly {x_0,y_0} and {x_(n-1),y_(n-1)} respectively.

## 2. Reciprocal links and actual pair groups

In each copy a, convert p_0 and p_(n-1) to nonterminal equality gates by adding a new terminal q_0 adjacent to p_0 and q_1 adjacent to p_(n-1). Add cross-copy edges

    p_0^a -- y_(h-1)^(1-a),    p_(n-1)^a -- y_h^(1-a).

Actual terminals are p_j for j not in T and the two q vertices in each copy. All degrees remain at most three. The original seed set S is unchanged. Delay forces to p_(h-1),p_h until the donor gates in the other copy are blue; all other original forces replay, and each former virtual donor port forces its new q terminal at the end. No old dependency row changes except the rows targeting the two bad ports, and the new q rows are appended.

For every actual terminal attach its own support d with two private leaves. Attach a single residual vertex to the two ports of each of the following pairs:

* I_a={p_(h-1)^a,p_h^a} for a=0,1 (linked bad arms in one receiver);
* I_j={p_j^0,p_j^1} for each j in J (ordinary corresponding arms);
* A_t={q_t^0,q_t^1} for t=0,1 (active pairs).

There are n groups, of which n-2 are I groups. The two cycle cores are connected by four links. There are 6n+4 core vertices, 6n support-star vertices and n residual vertices; total 13n+4. The closure of S is precisely the core with 2n inert actual terminals.

## 3. Strict compatibility and saturation

The unique cross routes of Section 1 extend to the following witnesses:

    p_(h-1)^a -> p_0^(1-a) -> x_0^(1-a),
    p_h^a -> p_(n-1)^(1-a) -> x_(n-1)^(1-a),
    q_0^a -> y_(h-1)^(1-a) -> x_h^(1-a) -> y_(h+1)^(1-a),
    q_1^a -> y_h^(1-a) -> x_(h-1)^(1-a) -> y_(h-2)^(1-a).

All are unique full dependency paths, since the one new cross prerequisite is in the other copy, whose interior dependencies are unchanged, whereas the target row's remaining prerequisites are in its own copy. Ordinary port witnesses are unchanged.

For pair I_a, each witness deletes a different backbone start in the donor copy; its mate's only dependency in that donor copy comes from the opposite donor gate, with dependency set consisting of the other start and its arm seed. The mate and its predecessor are therefore retained. For I_j the witness is local to one copy and its mate and predecessor are in the other, with no added dependencies. For A_t, the witness deletes an interior arm seed of the receiving copy; the mate's dependencies in that copy come only from its own donor gate and arm seed at a start, distinct from the interior witness seed. The predecessor is retained as well. This uses n>=6 so h-2 and h+1 are strictly interior good positions.

Every pair has strict compatible witnesses in both directions. The [exact saturated maximality criterion](simultaneous-exchanges-agent9.md), or its direct support-extension argument, gives that S is maximal ZIr. Its irredundance follows from the count of inert terminals. The 2n strong supports have distinct port neighbors outside disjoint support stars, so the reservation lower bound from [all-pair obstruction, Section 3](all-pair-late-obstruction-agent9.md) applies to every maximal ZIr set, giving zir=2n. This proves saturation and minimum cardinality.

## 4. Exact late model and no-pair certificate

Seed D (all supports) and both A residual vertices. All actual ports and former virtual donors, all support-star vertices and both A vertices are observed, whereas every cycle vertex x, every arm vertex y, and every I residual vertex is white. This is a closed state: the donor gates each have exactly two white neighbors (its own y and its linked bad y) and all inactive actual ports have two white neighbors.

In this state, each donor gate transfers observation between its own arm and the linked bad arm. Thus an I group can be viewed as a label on virtual positions j in the two cycles:

* I_a occurs on the two adjacent bad positions h-1,h of copy a, and the two adjacent start positions n-1,0 of copy 1-a.
* I_j occurs once per copy at position j.

Activation of a label observes y and hence x at every occurrence: at any such y its p and any extra donor gate are already blue, so x is its only possibly white neighbor. Conversely observing any y activates its label via the port and residual forces, or via the corresponding gate to its receiving port. This gives an exact reduced process on the two cycles. Each position is either white (x white), blue with arm white, or active with arm observed. An active label observes all its positions and arms. A blue position with both cycle neighbors blue observes its arm and activates the label. An active position with one cycle neighbor blue observes the other. These are all possible core forces not accounted for by label transfer.

Any extra seed is dominated, with respect to the reduced process, by a seed at one cycle position, or has no effect: a cycle seed activates its own label and observes its two cycle neighbors. Seeding y or a receiving port activates that position and label, no more than the cycle seed. Seeding a virtual donor gate observes both linked arms of a single label. Seeding its residual vertex activates the same label. All active exterior seeds have no new effect.

If a cycle seed has an ordinary label I_j, it activates just the corresponding single position in the other cycle, and in its own cycle observes a triple of consecutive vertices with only the center arm observed. Each endpoint still has a white next cycle neighbor and white arm. The isolated active position in the other cycle cannot force either neighbor. This state is closed with just that label active.

If the seed has one of the repeated labels I_a, its activation makes an adjacent pair of positions active in each cycle. Each pair observes its two outer neighbors. In both cycles the resulting observed block has length four and only the two middle arms observed. Every endpoint has a white next cycle neighbor and white arm, because n>=6. All possible domination observations of the seed are already contained in this closed state. No other label activates.

This proves no single seed can activate two inactive labels, with only two active pair groups, for every n.

## 5. Quantitative lower and upper bounds

The 2n support-leaf forts have pairwise disjoint support-triple closed neighborhoods. In addition, partition each of the two regular runs 1,...,h-2 and h+1,...,n-2 into disjoint consecutive triples, discarding at most two positions per run. For each triple j-1,j,j+1 take a fort F consisting of:

* x_j in both copies;
* the three arm vertices y_(j-1),y_j,y_(j+1) in both copies;
* the three residual vertices of these ordinary I labels.

Every outside boundary cycle vertex x_(j-1) or x_(j+1) has two neighbors in F (middle cycle vertex and its arm). Every outside incident port p has two neighbors in F (arm and residual vertex). All other outside vertices have zero neighbors in F. These are forts. Each closed neighborhood consists of exactly the three positions' cycle, arm and port vertices in both copies and their three residual vertices. Different triples have disjoint neighborhoods, also disjoint from all support triples. There are L(n) such forts, all completely white in the stated late state. Thus gamma_P>=2n+L(n), and the same L(n) lower bound holds for extra seeds from that state: an unhit fort remains white after the domination step and can never be entered by forcing.

For an upper bound, seed D and a minimum dominating set of cycle positions in copy 0, of size ceil(n/3). Every x in that copy is then blue and forces its arm if needed. All its ordinary and receiving groups activate. Its donor arms force their former ports, which activate both A groups and, using their now-blue own arms and new q neighbors, force the linked bad arms in copy 1, activating the other receiving group. Hence every residual group is active. Reverse the original ordinary forcing chronology to observe the whole core (all external neighbors of actual terminals are blue). This proves the claimed upper bound and also the late upper bound by monotonicity.

Since L(n)=n/3+O(1), the asymptotic ratio is exactly 7/6. This is distinct from the previously proved sharp lower frontier 5/4; its significance is the unbounded no-pair obstruction with a fixed active-group budget.

## 6. Reproduction

[Standalone checker](../sims/two-active-pairs-agent9.py) verifies the literal core closure, irredundance, strict compatibility and all outside extensions, all single-seed effects, disjoint fort certificates, connectivity and the upper bound. Actual instances n=6,7,8,9,10,12,16,20,30,40 passed; order up to 524, 2n=80 terminals, 38 inactive groups and only two active. These checks are diagnostics; the construction and reduced process prove all n>=6 analytically.

The all-pair late greedy lemma is false, and no active-versus-inactive cardinality estimate of the proposed kind can repair it. The global ratio might still be established by multi-seed packages or a nonlocal choice of seed locations.
