# Dual-stride simultaneous odd sparse seeds (Agent 50, 2026-12-04)

## Theorem

For every integer q >= 35, q = 3 (mod 4), the primitive half-frames

    U=(6q,10q,6q+4,10q+1), V=(3q,5q,3q+2,5q+9)

admit a **disjoint, sign-symmetric** collection of 50 tiles with counts

    (11,1,11,5,1,21)

in the six linked types. There are exactly 400 distinct signed odd labels, maximum absolute label 47q+16, maximum offset 32q+5. The half-frame squared norms have sum 0 modulo 8, and the odd-type centers equal to 2 mod 4 number e_U=5, e_V=10. Thus both the all-six odd-count requirement and E=e_U+e_V odd required by the [center-residue theorem](center-residue-obstruction-agent18.md) hold simultaneously. This is a sparse, not interval, construction. It advances the previously unresolved simultaneous disjoint parity requirement; it does not assert existence of any exceptional distance-magic graph.

## Construction and exact proof

Use the usual linked frames and labels C+a,C-a,C+b,C-b,-C+c,-C-c,-C+d,-C-d from [the signed-tiling reduction](signed-tiling-normalization-agent6.md). Write each affine integer kq+r as (k,r). The six offset quadruples are:

| type | offsets |
|---|---|
| U0 | 12q,20q,12q+8,20q+2 |
| U1 | -20q+3,12q+5,-12q-3,-20q-5 |
| U2 | 8q-3,-32q-5,-5,3 |
| V0 | 6q,10q,6q+4,10q+18 |
| V1 | -10q-7,6q+11,-6q+7,-10q-11 |
| V2 | 4q+7,-16q-11,-11,-7 |

Choose centers:

- U0: 6q+2i+1, 0<=i<2; 10q+2i+1, 0<=i<9.
- U1: 0.
- U2: -(2i+1)q-7, 0<=i<2; -(2i+1)q-11, 0<=i<8; 0.
- V0: -20q-1; -12q-2i-1, 0<=i<4.
- V1: 0.
- V2: (2i+1)q-3, 0<=i<4; (2i+1)q+5, 0<=i<16; 0.

The four offsets within every frame have distinct nonzero magnitudes, and the centers have opposite parity to their offsets. Primitivity follows from gcd(6q,10q,6q+4,10q+1,3q,5q,3q+2,5q+9)=1 (indeed gcd of the first three U coordinates divides 4 and its fourth is odd).

**Why the construction is balanced.** The even components are the unit-stride prefix syzygy of [Agent61](prefix-syzygy-seeds-agent61.md), with gaps (4,1) and (2,9). Independently, the second odd types admit the [odd-prefix identity](odd-prefix-component-agent50.md) with modular stride q: their first two offset magnitude residue classes modulo 2q are those of the final two offsets. In the signed-index coordinate n=(L-1)/2, apply X^((q+1)/2)P/(1-X^q) to the opposing side's second odd-type antisymmetry polynomial. The two sequences of centers on each side are exactly its +/-1 prefix coefficients, with one overall sign reversed. Thus each of the two groups of nonzero centers is sign-balanced, and the four zero-center odd tiles are individually sign-balanced. Unlike the same-stride construction on the earlier modular-prefix frames, the two strides 1 and q are different. This is crucial for disjointness.

Here is also an independent finite affine certificate of the entire assertion: generate the 400 pairs (k,r) by the displayed centers and eight label slots. They are distinct, and their set equals its image under (k,r)->(-k,-r). These are identities in Z^2, so no numerical extrapolation is needed. The companion [dependency-free checker](../sims/rose_dual_stride_agent50.py) verifies both. For different k, a collision at q requires q=(r'-r)/(k-k'), an integer. The largest positive integral collision parameter among the 79,800 unordered affine label pairs is 33; consequently no collision is possible at any q>=35. The maximum absolute label is 47q+16 for q>=35 (checked by affine comparison at q=35 and slopes bounded by 47). The six frames and centers are stated explicitly; the checker is a finite integer certificate of these identities, not an exhaustive search over q.

The squared half-frame norms are S_U=272q^2+68q+17 and S_V=68q^2+102q+85. In particular S_U=1 mod4, S_V=3 mod4 and S_U+S_V=340q^2+170q+102=0 mod8 for q=3 mod4. The U2 nonzero center runs have 1 and 4 entries equal to 2 mod4, respectively; the V2 runs have 2 and 8. Therefore E=15. The other odd-type centers are zero, so e_U=5, e_V=10. The fourth-moment coefficient (10-3(S_U+S_V+S_U^2+S_V^2))/4 equals 3 mod4 when q=3 mod8 and 1 mod4 when q=7 mod8; e_U-e_V=-5=3 mod4.

## Sparse balancing, scope and remaining difficulty

For any odd h>=21, add (h-n_t)/2 opposite-center pairs of each type t (n_t are the six displayed counts). Each pair at sufficiently distant +/-C, with C having the appropriate parity, contributes exactly 16 new labels and is itself sign-symmetric. Choose C successively outside the previous magnitude range plus twice the maximum offset. Every count becomes h and E remains odd. One can choose C=0 or 2 mod4 as appropriate on the odd-offset types while keeping the centers nonzero and far away. If h>=23, at least one such pair is available and can change e_U-e_V by 2 modulo4, so the fourth-moment congruence can also be met for **every** odd h>=23. For h=21 it is already adjustable because the odd types with count 1 or 11 have pairs available. These are balanced sparse collections, with no bound asserting the interval endpoints or square-sum equality.

By the [exact linear parity relaxation](parity-module-agent10.md), a full interval additionally requires J|3h. On this family J=lcm(q,17 if q=5 mod17 else 1): the homogeneous-pair gcds have odd part q, and both mixed-coordinate gcds divide 17 since 5(6q+4)-3(10q+1)=17 and 5(3q+2)-3(5q+9)=-17; the factor 17 occurs exactly at q=5 mod17. This imposes a useful necessary degree restriction independently of E. There is no assertion that J and the center congruences suffice.

Preliminary exact-cover formulation for a fixed seed: the complement of its 200 occupied positive magnitudes must partition into 8-element magnitude sets {|C±a|,|C±b|,|-C±c|,|-C±d|} with distinct entries and positive C of allowed parity, taking exactly (h-n_t)/2 sets of type t. The two signed tiles at +/-C then supply both signs of each magnitude. This characterizes paired completion without restricting folds. At q=35, h=35 the complement has isolated uncovered magnitudes; preliminary bounded MILP searches for selected larger degrees, including h=105, found no full completion. These computational solver outcomes are not used in the theorem and are not an unbounded nonexistence proof. The essential next problem is to design an interval filler for such parity-compatible seeds, or prove a genuinely stronger geometric obstruction; the earlier E parity barrier by itself is now insufficient.

The family was found by combining two prefix identities rather than extrapolating a finite cover. No original verified-solution increment; independent review and priority pending.
