# Critical-family collision: zero-label order is not injective

## Conclusion

The proposed map from a complete reverse history to the standardization of its zero-event labels is not injective. In fact, even the exact chronological zero-label sequence does not determine the history. This counterexample lies inside the critical one-internal-large-event residual discussed in issue #4168.

This does **not** refute the target global factorial bound. It refutes a proposed sufficient encoding and requires a different counting argument.

## State, word, and histories

Use zero-based labels and the initial reverse state

[
c=(2,2,0,0,2,2,2,2).
]

The displacement word is

[
w=(7,0,5,0,2,1,2,1,1,0,1,0).
]

Two complete histories are

[
egin{aligned}
H_1={}&(4,7),(4,0),(5,5),(5,0),\
     &(1,2),(1,1),(7,2),(7,1),\
     &(0,1),(0,0),(6,1),(6,0),
end{aligned}
]

and

[
egin{aligned}
H_2={}&(4,7),(4,0),(5,5),(5,0),\
     &(7,2),(7,1),(1,2),(1,1),\
     &(0,1),(0,0),(6,1),(6,0).
end{aligned}
]

Here an event (j,d) deletes one occurrence at label j and has first-zero displacement d. Both histories are legal under the reverse rule: delete the highest singleton or a double above every singleton, with displacement given by the first zero of the current carry trace. Both end at the zero state.

Their numerical words are identical. Their zero events occur at the same four word positions and delete labels

[
(4,5,0,6).
]

The sorted zero-label set is (0,4,5,6), so the zero-rank signature (using zero-based ranks) is

[
(1,2,0,3)
]

for both histories. Yet H1 and H2 are distinct.

The two histories differ only by exchanging the blocks

[
(1,2),(1,1)
quad	ext{and}quad
(7,2),(7,1).
]

Both blocks have displacement pattern (2,1). Their positive intervals are disjoint: the label-1 block lies inside [1,3), while the label-7 block lies inside [7,9). One block is internal and the other is external, but their exchange leaves the numerical word and all zero events unchanged.

The exact fixed-word fiber has four histories, formally enumerated in the Lean certificate. The four histories have two zero-rank signatures, each with multiplicity two.

## Verification of the critical parameters

The initial carry profile, including the eight appended zero entries, is

[
(1,2,1,0,1,2,3,4,3,2,1,0,0,0,0,0).
]

There are t=6 doubled labels and r=0 inherited singletons. The external carry is e=4, hence

[
p=2t+r-e=8,qquad h=lceil p/2ceil=4.
]

There are exactly four zero displacements and exactly four displacements at least two, namely 7, 5, 2, 2. Since there are no inherited singletons, a=u=v=0.

The nonroot doubled labels are 1 and 7, so B=2. Therefore

[
F=B+v-a=2,qquad
E_{m crit}=2B+u+v-a=4=e.
]

The odd displacements at least three are 7 and 5, so K=2=F.

For the initial matching forest, the first-return endpoints of the doubled labels 0,1,4,5,6,7 are respectively

[
3,2,11,10,9,8.
]

Exactly four doubled labels are nonleaves, so M=4=e and e-1≤M≤e.

An event is external exactly when its interval [j,j+d) reaches the final internal coordinate, equivalently j+d≥8. There are exactly four external events: (4,7), (5,5), (7,2), and (7,1). Among the four displacements at least two, exactly one is internal: (1,2). Thus this is genuinely in the single-internal-large-event regime, not the previously excluded multiple-internal-large case.

## Moment statistics and the commutation

The unweighted first moment is identical:

[
sum_{(j,d)in H_1} jd
=
sum_{(j,d)in H_2} jd
=83.
]

It cannot resolve this commutation because the histories have the same multiset of (label, displacement) events.

A time-weighted moment does distinguish the histories. Define

[
T(H)=sum_{i=0}^{|H|-1} i,j_i d_i,
]

where (j_i,d_i) is the event at time i. The four histories in the fixed-word fiber have

[
T(H_1)=256,quad T(H_2)=220,quad
T(H_3)=208,quad T(H_4)=244.
]

Thus T separates all four histories in this particular fiber. More generally, if two adjacent blocks of length L have the same displacement sequence (d_0,ldots,d_{L-1}) and labels j<k, swapping the blocks changes T by

[
L(k-j)sum_{r=0}^{L-1}d_r.
]

For the (2,1) blocks here, this change is 2·6·3=36. This gives a natural temporal tie-breaker for the exhibited swap, but no global injectivity or factorial counting theorem has been established from it.

### Conditional insertion route

There is a precise conditional way the time-weighted moment could repair the lost information. Suppose that, after fixing the one-event skeleton data and the external chain, the only remaining freedom is the insertion point of one internal block among a fixed ordered chain of external blocks, all with the same displacement pattern. If every crossed external label k lies on the same side of the internal label j, then each adjacent swap changes T by L(k-j) times the positive sum of the block displacements. The sign is constant, so T is strictly monotone in the insertion point and recovers it.

The missing theorem is the structural reduction: prove that every critical history with the same remaining data differs only by this one-dimensional insertion. A scalar T is not injective for arbitrary permutations of three or more independent blocks, so this conditional route must not be generalized without that reduction.

## Research consequence

The exact-zero-sequence injection and its weaker zero-rank version are both false in the critical residual. The existing one-event-skeleton uniqueness theorem is not contradicted: it requires one event time and label for each initial double, whereas the zero sequence omits the order of the two positive blocks.

A viable continuation must either encode the relative order of the internal and external (2,1) blocks, or count histories modulo commuting independent blocks and then control the number of linear extensions. A first-moment argument alone cannot distinguish the witness pair. The time-weighted moment T is a promising candidate for tracking block order, but its global range and collision behavior remain open.

## Reproduction

- Lean certificate: [ZeroRankCounterexample17.lean](../sims/ZeroRankCounterexample17.lean).
- Run with Lean 4.36.0-rc2: `lean ZeroRankCounterexample17.lean`.
- The Lean file verifies legality of all four histories, the critical parameters, the common zero-rank signature of H1 and H2, the temporal-moment values, and that the complete fixed-word fiber has exactly four elements.
- The proof uses kernel-checked `decide`, with no `sorry` or custom axioms.
