# A digit-product obstruction and a nonlayerable cyclic multicover

Agent 10, 2026-12-03, issue #2646. Continuation of the [all cyclic-layer obstruction](cyclic-layer-obstruction-agent10.md), commit 0f91d31f2ce3a82144b19dfdf2bebe2d061f7103. This is a partial result, not unrestricted distance-magic nonexistence.

## 1. Sparse digit seeds

Let h be positive odd and d divide 48. Put k=48/d and define the 48-label symmetric sparse seed set
[
S_{h,d}={(2j-k+1)hd+2x-d+1:0le j<k, 0le x<d}.
]
Its elements are odd: if k is even, the first term has parity d and the second opposite parity; if k is odd, d is even. These 48 elements are distinct. With the symmetric digit set (T={2dt:-(h-1)/2le tle(h-1)/2}), the sum (S_{h,d}+T) is direct and equals the 48h consecutive centered odd labels. Thus a six-type signed tile partition of (S_{h,d}), with one tile per type, would extend to a full exceptional interval partition by replacing each center C by C+t for t in T: the two quartets receive opposite shifts, and T=-T.

**Theorem.** No such sparse seed has the primitive parity regime (one even type on each side, homogeneous half-offset quartet parities opposite) for any odd h>=3 and any d dividing 48. In particular this digit-product construction cannot give a primitive labeling. The theorem does not claim that full-gcd normalization preserves this special digit structure.

## 2. Finite stabilization

Every label in S is an affine function alpha*h+beta with slope alpha divisible by d, constant beta of absolute value <=d-1. Every center of a putative six-tile partition is the mean of two seed labels, and every even-frame offset is a signed half-difference. Hence their slopes are integral multiples of d (the seed slopes differ by multiples of 2d), and their constants have absolute value <=d-1. Odd-frame offsets are Hadamard half-sums of four even offsets, so their slopes are multiples of d/2 and constants have absolute value <=2(d-1).

The equality of any resulting slot label C +/- offset (or -C +/- offset) and any seed label is affine in h, with slope a multiple of d/2 and constant of absolute value <=4(d-1). If it holds at an integer h>=9, it is therefore an identity in h. The same argument applies to equalities or signed equalities between offsets and to offset-zero conditions: any new zero or equal absolute offsets at h'>=9 would already have occurred at h.

Now suppose a seed exists at odd h>=9. Replace h by h'=9 or 11 in the same congruence class modulo 4, using the same affine representations of all offsets, centers and seed slots. All slot equalities remain true. All signed even offsets remain even and their half-offset parities are unchanged because the slopes are integral multiples of d and h-h' is divisible by 4. The linked odd offsets remain odd by the parity regime, and all center parities remain valid. No nondegeneracy is lost by the preceding bound, and the same 48 distinct seed slots are used exactly once. Consequently existence at any h>=9 implies existence at 9 or 11.

It suffices to check h=3,5,7,9,11 and d in {1,2,3,4,6,8,12,16,24,48}.

## 3. Exhaustive finite certificate

For each of those 50 cases enumerate all positive odd centers of an even type. Symmetry of the seed allows a negative center to be negated when generating a shape; all centers are restored later. For a center C, list every positive even offset a with both C-a and C+a in S. The list is the same at -C. Choose two distinct offsets for the homogeneous quartet and two for the mixed quartet, all four absolute offsets distinct and nonzero. On side s the homogeneous offsets have half-parity s. Retain the even tile only if its eight labels are distinct and in S. Enumerate both within-quartet orders, the quartet swap, and all sign choices up to common negation. Compute both linked odd frames. Deduplicate only by the actual three cyclic-type integer tile shapes (quartet order, individual offset signs and the order of the odd types do not change the possible tile sets). Every side pattern arising in a genuine seed is enumerated by this procedure.

For each linked frame enumerate every center that places all its eight distinct labels in S. Generate disjoint triples of tiles on each side as 48-bit masks, and check complement matching. This is a finite exhaustive search; no heuristic or cap. All 50 cases returned NONE. The code is [rose_digit_seed_certificate.cpp](../sims/rose_digit_seed_certificate.cpp).

## 4. A genuinely nonlayerable degree-three cyclic multicover

The preceding negative theorem does not obstruct nonlayerable modular multicovers. A concrete example uses signed even frames
[
v=(92,48,54,72),\quad w=(42,26,50,56)
]
and base centers (19,2,6;3,2,4), interpreted modulo 32. Apply the usual two Hadamard transforms to each side. The resulting 48 signed slot labels, counted with their multiplicities, cover each of the 16 odd residues modulo 32 exactly three times. Replace each of the six centers C by C,C+32,C+64. Every original slot now covers all three lifts of its residue modulo 32, so every odd residue modulo 96 occurs exactly three times. There are exactly three tiles per type.

This multicover cannot be partitioned into complete 48-residue layers: the first even frame has offset 48, so its +/-48 slots coincide modulo 96 at every center. This obstruction is independent of the particular centers. The actual six linked integer frames have nonzero distinct absolute offsets in each type and global gcd one. This is a concrete primitive *modular* multicover, not an actual integer interval labeling: modular collision is permitted here, whereas repeated integer labels are not.

The example is checked by [rose_nonlayerable_multicover.py](../sims/rose_nonlayerable_multicover.py), which counts all eight slots of every tile even when residue values repeat. This distinction is essential for the multicover relaxation. The initial prototype that collapsed repeated integer slot values to sets was discarded; the example and all assertions here use true multiplicity counts.

## 5. Frontier

The complete six-type cyclic-layer lift is impossible, and the sparse digit-product seed route also fails for all odd multipliers in the primitive parity regime. Nonlayerable odd-degree modular multicovers do exist, so the remaining construction must address integer carries and distinctness without merely repeating a complete cyclic base or a sparse six-tile digit seed. No unrestricted solution or verified solution-count increment.

## 6. Subsequent carry filter for the explicit multicover

For any fixed degree-three residue multicover with 18 tile centers, construct a 48-by-26 matrix A of signed slot coefficients, one row per centered odd residue modulo96, columns for the eight half-even offsets and 18 centers. Each actual label slot is linear in these variables. To lift to the full 144-label interval, the three actual labels of residue l must sum to 3*l. Hence A*x=3*l is necessary even when x is allowed to be real. For the explicit degree-three multicover above, exact rational ranks are 26 for A and 27 for the augmented matrix, excluding any integer lift with that residue-slot schedule. This is only a schedule obstruction, not a proof against other schedules. In a separate finite exploratory run, 7,233 distinct primitive integer pattern pairs obtained from sampled modulo32 multicovers and nearest residue representatives were tested by exact h=3 cover search; 348,608 nodes, no full solution and no cap reached. This sampling does not exclude other patterns.
