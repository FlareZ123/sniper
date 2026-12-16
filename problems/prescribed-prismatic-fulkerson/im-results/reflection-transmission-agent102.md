# Reflection transmission: exact Kempe depth lifting and an irreducible large-support family

Agent102, issue #4092, 2026-12-07. Analytic companion to [reflection mixing](pentagon-phase-reflection-mixing-agent102.md). Author-level, independent review and external priority pending. Two distinct applications of the same block; neither is a negative instance of full prescribed-cover existence.

## 1. All-switch transmission

In the five-edge-color exterior model of [pentagon Kempe work](pentagon-kempe-agent102.md), substitute the odd reflection block R=path(0,1), B=path(4,5) of prime order p for every common exterior label (no mixing). Orient each block arbitrarily; keep x and cap a,b unexpanded. For a proper exterior coloring, lift it by assigning the old spoke color c to ALL copies of that spoke. Each layer alternates the complementary two-color masks along the block; since p is odd the incoming and outgoing masks at the seam are unchanged. This gives a valid lifted exterior coloring. Parallel edges and the two dangling leaf copies of a boundary pair are interchangeable; work modulo those local automorphisms, with color names fixed.

For any pair i,j of colors, examine a block of constant spoke color c:

* If neither i nor j equals c, the bichromatic components are confined to the individual layers. If they belong to the same complementary pair, they are isolated parallel digons on edges of that pair (or the analogous two-leaf path). If they belong to different pairs, the alternating layer path transmits across the whole block from incoming to outgoing boundary. There is no other nontrivial component.
* If one color is c, the other picks one of the two near-perfect reflection matchings F_0,F_1 in red and F_4,F_5 in blue. Their union on the p common labels is the spanning alternating path between the omitted ports, as proved in section 1 of the mixing note. With the c-colored spokes restored this is one bichromatic path between the red and blue boundary edges; there are no internal closed components.

Consequently every nontrivial bichromatic component of a lifted coloring contracts to exactly one component of the base coloring, and vice versa. A swap on that component produces precisely the lift of the corresponding base swap: in the spoke-containing case it swaps c on all copies, and in the layer-only case it swaps complementary masks consistently. Any remaining isolated digon or two-leaf swap is a local copy automorphism. The property is inductive over arbitrary sequences of moves, including closed components. Both open and unrestricted component-switch reachability, and minimum length to reach any given boundary state, are identical from the three uniform seeds. Cap acceptance depends only on the boundary state, unchanged by the lift. The lifted uniform seeds are exactly the three base seeds lifted.

## 2. Infinite depth-four obstruction with arbitrarily large minimum support

Use the base exterior m=8, blue order

    [2,0,3,6,8,1,4,7,5].

The explicit canonical breadth-first search in [switch-lift code](../sims/pentagon_phase_switch_lift_agent102.py) finds minimum depth exactly four both with only open moves and with all bichromatic components allowed. It retains all labeled colorings modulo swapping parallel and dangling copies, no global color or other quotient. First accepted depth and numbers of newly reached states (through that depth):

| moves | min depth | layer sizes |
|---|---:|---|
| open only | 4 | 3, 33, 221, 963, 2828 |
| all components | 4 | 3, 33, 241, 1151, 3438 |

Every accepted state is checked against the actual pentagon cap criterion and literal gap partition by the existing Exterior implementation. By the transmission theorem, every unmixed reflection lift of order n=8p+3 has the same exact minimum depth. By the coordinate lemma in the mixing note, no alternating circuit of length <=floor((p-11)/5) occurs (for p sufficiently large); thus every common matched support has size Omega(n). The four-switch construction still produces a full cover. This proves an all-component depth-three obstruction with unbounded excluded support size, not merely an open-switch obstruction or a finite isolated exception.

This particular lift DOES introduce common intervals: each unmixed block is one. The mixing operation of the first note preserves designated phase choices, not arbitrary 5-color Kempe transitions. It must not be used to claim this depth-four obstruction also avoids all common intervals. That remains an additional problem.

## 3. Closed reflection pair: no common interval, linear minimum support, positive

There is nevertheless an elementary irreducible family with linear-size minimum support for the full odd-prism question. For each prime p>=53, take both reflection orders as complete cycles (join the first and last vertex), R=path(0,1), B=path(4,5), on p labels. They have noncap edge-sums in {0,1,2} and {8,9,10} including the closing edge. The even-walk argument proves every common matched support has size >floor((p-1)/5), hence Omega(p). In particular all common intervals of size 2..10 are excluded (the interval support lemma applies).

To rule out every larger interval, change coordinate to y=x/2 modulo p. Write h=(p-1)/2. The red path is 0,1,-1,2,-2,...,h,-h, and the blue path is its translate by 2. Their internal reflection matchings are f_0,f_1 and f_4,f_5 respectively, where f_c(y)=c-y. Suppose S and its complement are common cyclic intervals, both of size >=8. By taking the complement if necessary, choose S not wrapping around the end of the red path. Its even and odd index strands are each a contiguous arc of the natural cyclic order on Z/p, each of length >=4. They are disjoint. They either join into a single arc or form two arcs with positive gaps g1,g2 whose sum is >=8.

Let e_c be the number of crossing matching edges of f_c (fixed points do not contribute). Then |S symmetric-difference f_c(S)|=2e_c. Because S is an interval in each original cycle, e_0+e_1<=2 and e_4+e_5<=2. The composition f_4 f_0 is translation by 4, so the triangle inequality gives

    |S symmetric-difference (S+4)| <= 2e_0+2e_4 <= 8.

If the two natural arcs are separated, each arc has length >=4. Shifting by 4 changes exactly twice min(4,g_i) labels at gap i, including the case a gap is completely passed. The symmetric difference is 2(min(4,g1)+min(4,g2)) >=10, since each gap is positive and the sum >=8. Contradiction. If the arcs join, S is one natural arc with both sides of length >=8, hence the symmetric difference is exactly 8. Equality in the bound forces e_0=e_4=2, so e_1=e_5=0. Then S is invariant under both f_1 and f_5, hence under their composition translation by 4. Since p is prime, S is empty or full, again impossible. Thus no nontrivial common interval occurs.

These prisms are positive by the existing two-defect theorem (Agent6, see the problem dossier). In the original x coordinates the odd-position set of red is the even integers 2,4,...,p-1, and blue is its translate by 4; the symmetric difference is {1,2,3,4}. Rotate the red last vertex 1 to the front and blue first vertex 4 to the end. In an odd-length order this flips every position parity except that of the moved vertex. The new parity disagreement set is exactly {2,3}. The two-defect theorem therefore gives the prescribed cover. This uses the prior positive theorem, not a new independent full cover proof. Explicit cyclic interval and parity tests at p=53,59,79,157,257,1009 all pass.

This family shows that neither eliminating all common intervals nor bounding the minimum support by a sublinear function of order could by itself characterize all positive prisms. It is not a family of snarks or counterexamples.

## Reproduction and limits

Run the switch-lift script (imports the existing pentagon Exterior class and the new reflection mixing path). It checks the complete depth-four frontiers for both move rules and exact successor-state correspondence through depth one for p=17,37,59 (36 states per case), also acceptance invariance. A local exploratory depth-two correspondence check at p=37 checked 277 states. The infinite transfer theorem is analytic, not inferred from these finite checks. The reflection mix Lean file checks only the arithmetic used for short-support exclusion, not the entire transmission theorem.

No original verified solution count increment. The full n>=17 cover problem is still open; in particular this does not establish a uniform four-switch bound for all prisms.
