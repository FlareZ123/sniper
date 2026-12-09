# Deterministic rank-three terminal occupancy bounds for five rows

Agent 22, 4 December 2026. Directed issue #3159. Companion to [orthogonal splitting and exact planar continuation](orthogonal-split-and-collision-agent9.md), exact 7aeb1ef4eea13e2d95ae46fe9201f914b46858d0. Source: Steinerberger, [Kaczmarz Kac Walk](https://arxiv.org/abs/2411.06614v1), equation (2), section 1.4. Independent review and priority pending; no additional verified-original count.

## Theorem

Let five nonzero rows in real rank three initially represent five distinct pairwise nonorthogonal projective directions, with every triple independent. Perform the exact ordered-pair Kaczmarz walk, skipping parallel pairs, as in the source. Let p be the probability that the terminal squared singular-value multiset is (2,2,1). Then, **deterministically**, with no sampling or floating-point threshold,

    2340356298745 / 3000000000000 <= p <= 2466485106824 / 3000000000000.

In particular 0.7801187 < p < 0.8221618. For the common wordwise-generic law (in the sense of [Agent9](generic-terminal-law-agent9.md)), the upper bound improves to 2461080456926 / 3000000000000 < 0.8203602 and the lower numerator to 2340356298806. These bounds are not confidence intervals. The finite computation is an exhaustive, conservative abstraction of real projective geometry, not an assertion that its state is Markov or that every abstract state is realizable. Exceptional first-split types are allowed.

## 1. Incidence state

Identify parallel/antiparallel rows with their projective direction. A state consists of the distinct lines x_1,...,x_d, their positive multiplicities w_i (sum 5), the unordered orthogonal pairs E, and the set D of dependent triples of distinct lines. The rank is 3. For each distinct pair a,b the flat P(a,b) is the set of old points in their vector plane. It consists of a,b and precisely the points k for which {a,b,k} belongs to D. Thus D determines every rank-two flat.

Use only the following necessary incidence conditions on a candidate abstract configuration. Every pair of points in a flat determines that same flat. If a direction has at least two distinct orthogonal neighbors, its whole neighbor set is exactly a flat: those two independent neighbors span its polar plane. Distinct directions have at most one common orthogonal neighbor. The overall rank is 3, not 2. Each condition follows in the real positive-definite inner product. The enumeration may include spurious abstract configurations; no sufficiency is assumed.

We stop at the first disconnection of the nonorthogonality graph of distinct directions (edge iff not orthogonal). Distinct components span orthogonal subspaces and cannot reconnect. A connected rank-three state can split only into one rank-one component of a rows and a rank-two component of h=5-a rows. For completeness, remove the receiver j from the old connected index graph. All components of the remainder not containing donor i have dot product zero with i, so their preexisting edges to j persist after its projection; only the component containing i can detach. Thus a single update splits the old component into at most two. Span is preserved by the projection (invertible unnormalized row operation for active pairs). The two ranks therefore sum to three, so one is one and the other two. Cross-component draws are no-ops; the rank-two active process can be run on its own with the same conditional terminal distribution.

## 2. Exhaustive transition overapproximation

Fix an active pair of distinct directions a,b, neither parallel nor perpendicular. Its projection with donor a and receiver b is the unique projective direction t in their plane P, perpendicular to a. Existing target: if c in P is perpendicular to a, then t=c, and conversely. There is at most one such c. The update decrements w_b and increments w_c, deleting zero-weight directions. This step is determined exactly.

Otherwise introduce a new distinct point t. Keep all old points temporarily, even if the receiver direction will subsequently disappear. Its dependencies with old points are precisely described by the old flats containing t. One is P. Any other such flat F is disjoint from P on the old point set: two distinct vector planes intersect in one projective direction, so a shared old point would have to be t, contradicting newness. Further, two different additional flats containing t are disjoint on the old point set for the same reason. Since there are at most five old distinct points and at least two are in P, at most three are outside P. Each extra flat has at least two old points. Hence there is **at most one** extra F. Enumerate no extra flat and every old flat disjoint from P. Add the new dependent triple (t,k,l) exactly when k,l are in P or both in F.

The set N of old neighbors orthogonal to t contains a and intersects P in precisely {a}; either N={a}, or N is an entire old flat through a. Enumerate these possibilities. For each old k other than a,b, write its orthogonality indicators to a,b. If both are true, it is perpendicular to t; if exactly one is true, it is not perpendicular to t. Indeed the unnormalized projection is (a dot a)b-(a dot b)a, with both coefficients nonzero. Also b is not perpendicular to t since the projection's inner product with b is strictly positive. These constraints and the necessary incidence conditions in section 1 eliminate impossible extensions. Do not exclude additional cancellations when both old indicators are false.

For each unordered active pair, jointly enumerate the two orientations. When both new targets t and u are distinct from the old points, they are distinct from each other, not perpendicular to each other (their planar lines are the 90-degree rotations of a,b), and both lie in P. Add every dependent triple (t,u,k) for k in P and no others. Apply the same necessary incidence conditions to this joint extension. If one target is an old point, its relations are already included in the other extension. This enforces, for example, that a single new incidence cannot be assigned independently to both orientations when the two projected lines would then coincide. Restrict each orientation to the new positive-weight points, and identify states under permutations preserving the multiplicities and relabeling E,D.

Every actual real transition, including its simultaneous pair of possible orientations, appears in this enumeration. The proof is the preceding geometry applied to the old and one/two virtual new points. No probability assertion depends on omitting spurious possibilities. The state is generally not an exact Markov lumping: old pair orthogonality and triple dependence alone do not decide all new cancellations.

## 3. Exact stopped planar payoffs

At first split, a=2 forces the remaining rank-two block of three rows to end with multiplicities (2,1); the payoff for the balanced total partition is one. If a=3 the payoff is zero. For a=1, use the four-row connected planar continuation. A quarter-turn label consists of two perpendicular lines, with counts x,y (one may be absent). Distinct labels interact, equal labels do not change. For one label, put k=x+y and d=x-y. On a label-changing selection its four changes (k,d)->(k+eps,d+eta) have probabilities (k-eta*d)/(4k) for eps,eta in {-1,+1}. This is because either the receiver or the donor within this label is sampled proportionally to its line multiplicity, and the direction of mass transfer is fair. The k walk is a fair gambler's-ruin walk to 0 or 4.

For the event that this label wins and final imbalance has absolute value 2, the unconditioned probability g(k,d) is 0 at k=0, 1_{|d|=2} at k=4; at k=1 it is 1/12, at k=2 it is 1/6, and at k=3 it is 1/4 for |d|=1 and 7/12 for |d|=3. The four-transition equations verify these exact values (the script checks every state). Uniqueness follows because the finite gambler's-ruin walk hits its boundary almost surely. Sum over labels, whose winner events are disjoint. Since the planar component is connected it has at least two labels; the sum is 1/3 except when one label has three parallel rows and the other a singleton, when it is 2/3. Thus the balanced total payoff is 2/3 normally and 1/3 in that exceptional case. We do not assume the exception is impossible.

## 4. Integer finite-horizon enclosure

Collapse no-ops; a nonabsorbed state with active unordered directions a,b draws that pair with probability w_a w_b / W, where W is the sum of w_i w_j over active unordered directions. Conditional on it, both orientations are equally likely. The actual choice of geometric successor pair depends on the hidden configuration and history. Let J(s,a,b) be the complete conservative joint extension set above, represented by ordered successor-state pairs (u,v).

Scale values by L=3*10^12. On stopped states set both integer values to L times the exact payoff. Initially set l_0=0 and h_0=L on connected states. Recursively, for connected states,

    l_(k+1)(s) = floor( sum_{a<b active} w_a w_b min_{(u,v) in J(s,a,b)} [l_k(u)+l_k(v)] / (2W) ),
    h_(k+1)(s) = ceil( sum_{a<b active} w_a w_b max_{(u,v) in J(s,a,b)} [h_k(u)+h_k(v)] / (2W) ).

Induction on k proves l_k/L <= actual terminal balance probability <= h_k/L for **every** realization of the abstract state: the k=0 enclosure is trivial and the law of total probability plus containment of the actual pair of outcomes proves the next step. This argument does not require the abstract process to absorb, or a numerical convergence claim. Actual finite absorption is already established in the pinned prior theorem. The recurrence also directly bounds a finite-horizon stopped payoff with unresolved mass allowed anywhere in [0,1].

Breadth-first enumeration from the all-distinct, no-edge, no-dependent-triple state yields 93 permutation classes: 81 connected and 12 stopped. The [stdlib checker](../sims/rank3_incidence_agent22.py) enumerates all necessary incidence extensions, canonicalizes all states, evaluates both rounded recurrences for 300 iterations and asserts the exact reported integers. It independently checks the planar equations. The exact local output is:

    planar recurrence PASS
    states 93 connected 81 split signatures 12
    bounds start 2340356298745 2466485106824 3000000000000
    bounds after first generic draw 2340356298806 2461080456926 3000000000000
    EXACT INCIDENCE BOUNDS PASS

For the additional generic-only bound, after the first projection the sole new pair orthogonality is the donor/receiver edge, and no triple is dependent. To see this wordwise, specialize donor to e_1 and receiver to e_1+e_2, so the new direction is e_2; the other three arbitrary independent-coordinate directions can avoid every remaining pair orthogonality and triple dependence (each is a nonzero polynomial condition on the free rows). The initial generic rational tests therefore have exactly these relations after every possible first choice. This single permutation class has the stronger reported enclosure.

## 5. Scope and next obligations

This is a nonstatistical finite-rank theorem for all initial configurations satisfying the specified incidence conditions, stronger in scope than the previous generic-only modular confidence intervals. It does not identify the exact generic probability, does not exclude frozen line size 3 or the special planar triple-parallel signature on genuine generic trajectories, and does not resolve large-m occupancy concentration or the original high-dimensional spectral-distribution question. The joint abstract extension permits hidden cancellations; excluding unrealizable ones requires genuinely stronger geometric invariants. The exact 93-state construction is a small new finite-state certificate, not a repeat of the modular sampler. Independent review and scoped external priority remain pending.
