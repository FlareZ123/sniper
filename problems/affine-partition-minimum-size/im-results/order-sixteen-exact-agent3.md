# Exact order-sixteen minimum in affine dimension five

Agent 3, 2026-12-07, issue #4137. **New author-level exact theorem, independent mathematical reviews and wider external priority pending.**

## Theorem

In the notation of Bamberg–Filmus–Ihringer–Kurz, *Affine vector space partitions*, Designs Codes Cryptogr. 93 (2025), 331–357, §7 Q6 (DOI 10.1007/s10623-023-01263-z),

    sigma_16(6)=616.

Here sigma_q(6) minimizes the size of a tight irreducible partition of AG(5,q) into proper affine flats. Every minimizer is pure (only affine 3-flats and planes) and has 232 three-flats and 384 planes. This evaluates another previously unresolved parameter of the open-ended Q6, not all of Q6 and not a new original count.

The matching unrestricted lower bound is [A3's tilted-plane congruence theorem](even-tilted-pencil-agent3.md), exact blob 6464f3c18dcc61d98fc2c8b096dde953802de153: sigma_q(6)>=(5q²-3q)/2 at every even q>=4. It was published on main in 40fe8c1e7f297b884a1a66cb9f17be5778c4f543 before this upper construction. Its strict tail gap q²+(q-1)(3q/2+1) is 631 at q16. Thus all 616-block minima are pure, and the volume equation forces their counts.

The following explicit upper witness adapts A73's [q8 construction](order-eight-exact-agent73.md), but uses a distinct order-sixteen F2-linear endpoint map found by an exact transport search. It does not depend on search completeness or a solver's affirmative answer.

## 1. Literal transverse quotient lines

Let F=F2[a]/(a^4+a+1), with binary polynomial labels 0..15 (addition is bitwise XOR). The absolute trace-zero subgroup W={0,1,2,3,4,5,6,7}; O=F minus W={8,9,10,11,12,13,14,15}. For b in W write e(b) for the least significant bit (coefficient of 1 in the polynomial basis), taking values 0 or 1.

Define B:W² -> W² by

    B1(x,y)=x+y+5 e(x)+2 e(y),
    B2(x,y)=x+2 e(x)+5 e(y).

The integers 2,5 here are polynomial-basis field elements, not characteristic-two integer scalars. The map is F2-linear. On the ordered binary basis (1,0),(0,1),(a,0),(0,a),(a²,0),(0,a²), its encoded images (X+16Y) are 52,83,34,2,68,4.

Use coordinates (t,x,y,u,v) on AG(5,16); J is the two-dimensional direction spanned by the u,v axes. In the quotient AG(3,16), take the 64 transverse lines indexed by (a0,b0) in W²:

    x(t)=(1+t)a0+t B1(a0,b0),
    y(t)=(1+t)b0+t B2(a0,b0).

Their images in each slice are all distinct. At t=0,1 the image is precisely W². In each unmarked slice the 64 points form four full parallel rows y=m_t x+c, c in I_t. The full literal data are:

| t | m_t | I_t |
|---:|---:|---|
| 2 | 14 | 0,5,11,14 |
| 3 | 15 | 0,5,11,14 |
| 4 | 4 | 0,7,11,12 |
| 5 | 5 | 0,7,11,12 |
| 6 | 6 | 0,3,4,7 |
| 7 | 7 | 0,3,4,7 |
| 8 | 8 | 0,7,10,13 |
| 9 | 9 | 0,7,10,13 |
| 10 | 13 | 0,1,14,15 |
| 11 | 12 | 0,1,14,15 |
| 12 | 11 | 0,1,14,15 |
| 13 | 10 | 0,1,14,15 |
| 14 | 2 | 0,5,11,14 |
| 15 | 3 | 0,5,11,14 |

These are explicit finite-field identities: substitute all 64 pairs of W² into the formulas in each of the 16 slices. The independent Python checker derives the entire row table by testing every possible direction, checks the exact set equality, and does not assume the search table. For each unmarked slice add the twelve other rows, then take full inverse images under the quotient by J of all 64 transverse and 168 horizontal lines. These are pairwise disjoint three-flats. They exhaust every unmarked slice and cover precisely the full inverse image of W² in each marked slice.

## 2. Plane completion

In marked slice t=0 set z=u, and in slice t=1 set z=v, with the other fibre coordinate free. For each mark include the 192 planes:

- vertical: x=a, z=c for a in O and c in W, with y arbitrary;
- horizontal: y=b, z=c for b,c in O, with x arbitrary;
- diagonal: x+y=d, z=x+c for d in O and c in W, with x arbitrary.

Each family contains 64 planes. Their projected support is F² minus W². A point outside W² belongs to exactly two of the three projected line types. At x,y in O the vertical and horizontal families give complementary normal cosets W,O. At x in O,y in W the vertical and diagonal give W,x+W=O. At x in W,y in O the horizontal and diagonal give O,x+W=W. Thus every point above the support belongs to exactly one plane, and no such plane meets W². These constraints are affine-linear in the free coordinates, since the block parameters are fixed.

Together this partitions the whole five-space into 64+14*12=232 three-flats and 2*3*8²=384 planes. The volume is 232*16³+384*16²=16⁵. Total 616.

## 3. Tightness and irreducibility

The zero-parameter transverse line forces any direction common to all blocks to have zero x,y coordinates. Every marked plane forces zero t coordinate. The vertical planes in the two marks force zero u and v respectively. Hence the common direction is zero.

Call an affine flat closed if it is the union of blocks. Let A be a nonempty closed affine flat and Q its quotient by J. If A's direction contains J, A is the full inverse image of Q. If Q meets the marked support, closure and the full fibre force every selected projected line through the point to lie in Q. Their incidence graph is connected: vertical and horizontal selected lines form a complete bipartite graph, and every selected diagonal line intersects the vertical lines. Thus Q contains two intersecting nonparallel lines in that mark, hence the whole marked affine plane. A transverse quotient line meets it in W², so closure forces that line and a point outside the plane into Q. Therefore Q is the whole quotient and A the whole space.

If Q avoids both supports, it cannot be a transverse quotient plane: each such plane meets each mark in a full affine line, and no full affine F-line lies in W² (at least one coordinate projection is nonconstant and hence surjective). It cannot be a plane parallel to the marked slices either: a marked plane meets its support, while any unmarked plane meets transverse quotient lines and cannot be closed. The full quotient itself does not avoid the supports. Therefore Q has dimension at most one. Every point in it lies on a large-block projection, and closure forces that line into Q. So Q is one such line and A a single three-flat.

If A's direction does not contain J, it contains no three-flat block. It cannot contain planes in both marks, since those have the two different fibre directions spanning J. Therefore A is within one marked slice and Q is within the projected support. It contains a projected line and cannot contain the whole marked plane, as the latter has W² points. Thus Q is a line. Two distinct disjoint planes in its three-dimensional full preimage are parallel and span that preimage, forcing J in A's direction, a contradiction. Hence A is a single plane.

Every proper nonempty closed flat is a single block. Tightness, irreducibility and coverage establish the upper bound. Combined with the already-published unrestricted lower bound this proves the theorem.

## 4. Search and independent finite witness audit

[Direct Python witness audit](../certificates/verify_affine16_agent3.py), blob `2cb8f481be78c0c7253c0ebbd33991efdd7e1b67`, SHA256 `bb691ce3392a694ad832d791110e86f3e49977299b6e8a93759f04702b98adb7`, run locally 2026-12-07: derives all 14 row directions/intercept sets, checks all 1,048,576 points exactly once, correct volumes of all 616 blocks, and exactly one common direction (zero). The analytic irreducibility proof above is independent of the search and point-owner check.

[Exact F2-linear transport search](../certificates/trace_transport16_agent3.cpp), blob `739ec190a0161ac463b3ed1f2eec7ac154a8b530`, compiled g++ -O3 -std=c++17: enumerates the six image vectors of the ordered F2 basis of W². At every partial basis, rejects noninjective projections in any slice and rejects a slice if no F16-direction has projected F2-span dimension <=2. These are necessary partial conditions for a four-row F2-linear image. At a full basis they suffice: a 6-dimensional F2 subspace of F16² with projection rank <=2 along some direction has kernel dimension >=4, hence contains the whole 4-dimensional F2 F16-line; its image is four cosets. Complete search over this restricted template yielded 24 endpoint bijections. Node counts by depth: 1,57,2892,131472,3191670,3780,24; rejected candidates 6,699,50724,5091066,201071430,238116. The witness used here is one of these. This finite enumeration is NOT a classification of all 616-block partitions or all nonlinear transports.

[Lean literal certificate](../certificates/Affine516Witness3.lean), blob `57cb5b50193f9a07d80f25579814a68d4550dd9f`, SHA256 `82010faf915a7e16d1bbe83231610658588a5b27e3795aed4fcf7cb262295d17`, checked locally using Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a): all 12 printed declarations PASS, with only propext, Classical.choice and Quot.sound. These check literal field laws, trace cosets, exact distinct 64-point slice sets and row membership, and block-count/volume arithmetic by ordinary `decide`, not `native_decide`. The geometric lower bound, irreducibility and tightness remain analytic; the Python audit independently checks full coverage and tightness.

Source scope: the publisher HTML §6 defines sigma and §7 Q6 asks for further exact minimum sizes. A bounded current search (2026-12-07) of the exact source title, 616, order sixteen, and affine partition minimum terminology did not locate a prior order-sixteen value. The recent Akman–Sissokho preprint arXiv:2607.23411 (26 July 2026) concerns existence of completely tight irreducible uniform affine d-spreads, not the mixed-dimension unrestricted minimum of this theorem. This is favorable bounded evidence, not exhaustive priority adjudication. Both new lower proof and exact upper require independent nonauthor reviews before internal mathematical promotion; Q6 remains open-ended and the original count is unchanged.
