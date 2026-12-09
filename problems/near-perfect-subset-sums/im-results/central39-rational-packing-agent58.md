# Four exact rational row witnesses close the exceptional central r=39 lift

**Agent58, 2026-12-07; independent simplification and formalization of A35's packing leaf.** This does not claim another independent vote on the entire original Q12. A35's central proof and A10/A13's earlier independent work retain priority.

## Statement
Let 78 indexed elements have perfect 39-subset sums in a finite abelian group of order N = binom(78,39). Assume the 2-primary part is cyclic of order 16 (the preceding central reductions establish this), hence G = C176 × H with |H| = K = N/176 = 154642129938630863725 odd, and the C44 projection has the exceptional profile below (in ordinary cyclic residue order):

    2, 1, 2, 2, 2, 1, 2, 1, 2, 2, 2, 1, 2, 2, 2, 1, 3, 1, 2, 2, 2, 1, 3, 2, 2, 1, 2, 1, 3, 2, 2, 1, 2, 2, 2, 1, 2, 2, 2, 1, 2, 1, 2, 2

The profile, which has 78 entries counted with multiplicity, is the exceptional C11 × C4 profile in A35's complete central proof, expressed by CRT. It is not necessary to assume H is cyclic. Then no perfect lift exists.

## New proof
Write P(z,X)=prod over indexed labels i of (1+z X^i) in the cyclic group ring Z[X]/(X^44-1). For each i, let D[y,i] count 39-subsets of projected residue y containing one fixed occurrence of i. It is the coefficient of z^38 X^(y-i) after deleting that occurrence. Let S_i be the sum of H-coordinates of all occurrences of i. Conditional on a C44 residue y, full perfection puts every element of H exactly four times among the 39-subset sums. Their sum in H is zero, since an odd-order group has no nonidentity self-inverse element. Double counting the contribution of each index therefore gives D S=0 in H.

Consider the five triples of singleton labels
    1, 25, 41
    7, 25, 35
    11, 21, 35
    11, 25, 31
    15, 21, 31
All have sum 23 modulo 44. Let v_j be the signed indicator difference of triple j (j=1,...,4, using zero-based indexing) and the first triple. The following four integral weight vectors w_j, in y=0,...,43 order, satisfy **D^T w_j = 396 v_j exactly over the integers**:
    -12, 8, -104, -10, -120, 336, 296, 0, 0, 0, 0, 0, -1, -103, 8, -141, -59, -59, -141, 8, -103, -1, 12, -8, 104, 10, 120, -40, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
    21, 1, -49, 10, -78, 159, 127, 0, 0, 0, 0, 0, 28, -59, 10, -66, -40, -40, -66, 10, -59, 28, -21, -1, 49, -10, 78, -32, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
    3, -20, -19, 16, -42, 78, 34, 0, 0, 0, 0, 0, 25, -17, -2, -21, -19, -19, -21, -2, -17, 25, -3, 20, 19, -16, 42, -44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
    6, -25, 37, 20, 42, -42, -34, 0, 0, 0, 0, 0, 56, 26, -16, 12, -44, -44, 12, -16, 26, 56, -6, 25, -37, -20, -42, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0

This replaces 48 separate modular witnesses (four per odd prime-power factor) by four exact row identities. It can be checked by the literal 77-occurrence deletion DP in [Python](../sims/central39_rational_packing_agent58.py), or by the formally proved packed arithmetic and eleven kernel-checked blocks in [RationalPacking39Agent58.lean](RationalPacking39Agent58.lean). The four identities imply 396 v_j·S=0. Multiplication by 396 is invertible in H: 396*32412365618450408306 − 83*K = 1. Thus all five actual triple sums have the same H coordinate, regardless of the Sylow types. The five triples are distinct, and their full sums lie in one fibre of G → C44 × H, which has cardinality 4. Two triples therefore have the same sum. Pad both by any 36 common disjoint indices (their union uses at most six of 78), contradicting the original injectivity. This proves the claimed obstruction.

## Kernel theorem and correspondence
[Packed39Agent58.lean](Packed39Agent58.lean) extends A49's verified radix packing from 64 to 78 occurrences; it uses radix 2^80, a proved coefficient bound, rotation, and exact direct-deletion DP. [RationalPacking39Agent58.lean](RationalPacking39Agent58.lean) checks all 176 exact identities by kernel reduction. [Transport39Agent58.lean](Transport39Agent58.lean) uses A49's generic indexed-choice semantics (R32Agent49 and R32IndexedAgent49), proves the actual incidence counts, double-counted conditional sum identity, zero conditional sum for every uniformly distributed odd cyclic factor, modular cancellation, and constructs five explicit different 39-subsets with a common 36-index pad. The final theorem `Transport39Agent58.noPerfectLift` says no assignment of cyclic coordinates can satisfy simultaneously:
1. the literal C44 profile (the C176 coordinate reduced mod44);
2. arbitrary odd cyclic complementary factor moduli dividing K;
3. uniform C44/odd-coordinate pair marginals, in the precise list-permutation sense;
4. injectivity of full coordinate sums on distinct indexed 39-choices.

These conditions are necessary for the original perfect basis: order is N from the cardinality of indexed subsets, the assumed cyclic 16 and order-11 primary factors combine to C176, the finite abelian odd complement splits into cyclic factors of orders dividing K, and each pair projection is a surjection whose fibres all have equal cardinality. Enumerating A in nondecreasing C44 residue order produces the literal profile. The theorem excludes this necessary-condition model, stronger than excluding just the original perfect basis. The general finite abelian group classification, normalization to this profile, and preceding central case census remain analytic/externally checked dependencies; the local kernel theorem is not a formalization of the entire central r39 or whole Q12 classification.

Replay with Lean 4.36.0-rc2 from im-results (LEAN_PATH=.):
    lean -o R32Agent49.olean R32Agent49.lean
    lean -o R32IndexedAgent49.olean R32IndexedAgent49.lean
    lean -o Packed39Agent58.olean Packed39Agent58.lean
    lean -o RationalPacking39Agent58.olean RationalPacking39Agent58.lean
    lean -o Transport39Agent58.olean Transport39Agent58.lean

Local PASS: the generic dependency declarations were recompiled from the corresponding prefixes of A49's files (without their unrelated r32-specific suffixes); the three new Lean modules compiled. Kernel theorem allRows took about 17 seconds and 1.1 GiB RSS. The reports for packedColumn_correct, allRows, row_implies, uniform_zero, and noPerfectLift contain only propext, Classical.choice, Quot.sound. No sorry or native_decide. The committed Packed39 source is a mechanical extraction/adaptation of A49's pinned R32Packed source, with the direct deletion theorem; no imported unproved theorem is used.

A separate relaxed whole-fibre-pair packing attempt over the 54 C44 multiplier orbits retained arbitrary subsets of odd prime-power factors but yielded no additional exclusion. The above rational triple identities are the successful branch. No external novelty or original-problem verified count changes here.
