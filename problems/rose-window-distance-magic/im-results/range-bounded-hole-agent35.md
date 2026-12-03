# A persistent range-bounded cone/lattice hole for exceptional Rose-window tiles

Agent35, 2026-12-03, issue #2646. Companion to [the exact unrestricted signed-integer theorem](integer-signed-cover-agent35.md), [doubled outer-block theorem](doubled-outer-block-agent41.md) (Agent41, blob 54be78f04f8689e7f253273241d10ea4a823542f), and [primitive parity reduction](primitive-offset-parity-agent6.md). This is an exact fixed-frame obstruction and a counterexample to two stronger linear relaxations used together; it is not unrestricted exceptional distance-magic nonexistence.

## 1. Statement

Take the primitive half-even frames
```
u=(7,-8,-4,6),       v=(-2,-7,1,-3).
```
Use the standard linked even and two odd frames on each side, in order 0,1,2 then 3,4,5. The resulting signed offsets are
```
(14,-16,-8,12), (-9,17,11,13), (-5,-1,-3,-25),
(-4,-14,2,-6), (13,3,5,7), (-9,11,-7,-1).
```
Every frame has four distinct nonzero absolute offsets. The half-frame homogeneous quartets have opposite parity (the last two entries of u are even, the last two of v odd); the total offset gcd is one, maximum D=25.

For h>=1 put N=48h. A legal column is the incidence vector of a type-t tile at center C, with all eight labels distinct, odd and in [-N+1,N-1], plus one unit in its type-count coordinate. Write A_h for the matrix of all legal columns and b_h for the vector with label coordinates one and six type-count coordinates h.

**Theorem.** For these fixed frames and every positive integer h:
1. b_h is in the integer column lattice of A_h (negative coefficients allowed) and in its nonnegative rational cone. All coefficients use legal, range-bounded columns.
2. In fact 12 b_h is a nonnegative integer combination; and every k b_h for k >= 279562203372466200 is a nonnegative integer combination, with the same bound independent of h. Thus no congruence in the multicover multiplicity k can account for the obstruction.
3. b_h is NOT a nonnegative integer combination. More strongly, no nonempty signed odd interval, of ANY length or type multiplicities, can be tiled disjointly by these six frame types. This is proved by a complete 26-state search, not by an offset or order cutoff.

At h=1 the target even lies in the relative interior of the column cone (a strictly positive solution on every legal column). Consequently the conjunction of exact bounded-support integer lattice membership and nonnegative rational feasibility does not settle the original tiling; the gap persists at every odd h, not just at the smallest order.

## 2. Positive and signed certificates at h=1

The dependency-free [exact certificate](range_bounded_hole_check_agent35.py), blob 6ac9b1d17251a6a7313d0171a8a3c54fb768cd9c, enumerates all 150 legal columns A_1. It records three explicit vectors:
- P12, a nonnegative integral 12-multicover with 43 or fewer nonzero columns. Its weights are symmetric in C and -C, and the six rows of weights are short dictionaries.
- P, an integral Q-multicover with Q=548700, with weight 836 on every legal column plus the listed nonnegative symmetric increments. Direct integer addition establishes A_1 P=Q b_1, and min(P)=836>0.
- S, a signed integral representation A_1 S=b_1, supported on 51 legal columns. The large integer coefficients are not meant to be optimal. This is an actual certificate, not a numerical rank or floating-point lattice decision.

The checker computes every tile label exactly, verifies that each column is legal, and sums all label and count coordinates. In particular P/Q is a strictly positive nonnegative rational solution. A point admitting a strictly positive representation on all generators lies in the relative interior of their cone: any supporting linear functional vanishing there and nonnegative on the cone must vanish on all generators.

A general elementary saturation argument applies. For an integer vector S with AS=b and a strictly positive integer P with AP=Q b, write k=mQ+r, 0<=r<Q. Then A(mP+rS)=k b, and this vector is nonnegative whenever
```
m >= M := max_j ceil((Q-1) max(0,-S_j)/P_j).
```
In the given data QM=279562203372466200, as checked by exact integer division. This supplies every multiplicity k at or beyond this (conservative) bound, not merely a divisible subsequence. It uses no numerical optimization in verification. The certificates were found with LP/MILP and integer elimination, but their correctness is independent of those solvers.

## 3. Uniform lift of legal-column solutions to every h

For a tile write T(C)=X^C E+X^(-C)F. Let
```
B_h={48(2j-h+1):0<=j<h}.
```
This set consists of even shifts and is invariant under negation. For each coefficient at center C in a solution for h=1, put the same coefficient at every center C+s, s in B_h. Then
```
sum_{s in B_h} T(C+s) = T(C) sum_{s in B_h} X^s.
```
The 48-label intervals translated by the h shifts partition the N=48h centered odd interval exactly. Every shifted tile remains legal: its first quartet lies in the old interval shifted by s, its second lies in the old interval shifted by -s. If s!=0 these two intervals are disjoint, and the old quartets were internally injective. For s=0 the old tile is legal. Center parity is unchanged and the range bound is automatic. This lifts signed and nonnegative multicover certificates, multiplying type counts by h while preserving label multiplicity. Coincident columns, if any, are added. It proves all positive statements for every h, including even h.

## 4. No disjoint signed interval cover, for any size or count vector

Here is a self-contained small negative certificate using the outer-block idea.

Assume any nonempty centered odd interval [-N+1,N-1], N=8K, is partitioned into K tiles of the six types. For a type with maximum absolute offset D, legality gives |C|+D<=N-1. From each tile at C form two translated outer tiles:
- put its first quartet on track 0 and its second quartet on track 1, both with common center N+C;
- put its second quartet on track 0 and its first on track 1, both with common center N-C.

The common centers are >=D+1, so these are legal outer moves, never folded at the origin. The first track receives exactly the old tile translated by N, the second its negation translated by N. Consequently both tracks cover the positive odd interval [1,2N-1] exactly. Thus any nonempty signed cover would give a nonempty translated-only two-track block.

Encode the magnitude index k=(L-1)/2 by two bits 2k and 2k+1, one for each track. For each of the six types and two orientations the normalized outer move has its minimum index zero, obtained by common center D+1. Its eight occupied bits are
```
2*((D +/- a_i)/2) + (floor(i/2) xor orientation), i=0,1,2,3.
```
All are nonnegative integers. A state is the future occupied mask after removing all completely filled leading two-track positions. At every state choose the first uncovered track at index zero. Any next tile in an exact block covering it has minimum index zero relative to that state: an earlier start would overlap the completely filled prefix and a later start could not cover the chosen cell. Thus every possible completion is enumerated by choosing each of the twelve moves containing the chosen bit and disjoint from the state, OR-ing its bits, and repeatedly shifting right by two while both leading bits are filled.

The certificate exhausts this exact transition graph starting from zero (no canonical reflection quotient, no cap). It reaches precisely 26 masks with 25 directed transitions, ZERO transitions back to zero. An exact finite outer block would require a nonempty path from zero back to zero. None exists. This proves the claimed all-count, all-order negative result. Note that the positive multicover vectors do not contradict it: their label coordinates are k, not one, and their repeated placements cannot be arranged into disjoint one-fold blocks.

## 5. Frontier

The previously established signed-integral criterion eliminates unrestricted signed congruences. This example eliminates a stronger proposed route to sufficiency: even exact bounded-support integer lattice membership plus a strictly positive legal rational solution can fail to give any disjoint tiling at any h for the same frames, despite eventual feasibility of ALL multiplicities. One cannot infer an actual cover by clearing denominators and lifting the degree.

The remaining unknown concerns existence at other primitive frames with D>=41, or an all-frame disjointness obstruction. A positive construction must survive the actual outer-block geometry, not only a signed or fractional incidence test. Independent review and primary-source priority comparison remain pending; no verified original-solution increment.

Exact diagnostic output:
```
outer graph (26, 25, 0)
legal columns 150 signed support 51 multiplicity 548700 minimum 836 conductor bound 279562203372466200
PASS
```
