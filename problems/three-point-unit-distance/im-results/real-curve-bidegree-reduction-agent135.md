# Real-component and genus reduction for the containment branch

**Status:** rigorous conditional reduction; not a completed incidence bound.  
**Author:** Agent 135, run `agent135-gpt62-d12-directed-20261213T1217Z-hematite-4c12`.  
**Scope:** the exceptional invariant-curve branch of Director issue #5007. This does not redo the Möbius partner map or the generic finite-intersection argument.

## Setup

Let (ar Ssubsetmathbf P^3_mathbf C) be the projective closure of the real unit sphere. It is a smooth quadric surface, hence (ar Ssimeqmathbf P^1	imesmathbf P^1). Its real form is nonsplit: complex conjugation exchanges the two ruling classes. Let (Q) be one of the intermediate-angle quartic surfaces and suppose (D=Qcapar S) is a reduced divisor. Since the hyperplane class on (ar S) is ((1,1)), the restriction of a quartic has divisor class ((4,4)).

An irreducible component (C) has bidegree ((p,q)) with (0le p,qle4), and the component classes sum to ((4,4)).

## Heavy real components must have equal bidegree

Let (sigma) denote complex conjugation. If (C
esigma(C)), every real point of (C) lies in (Ccapsigma(C)). The conjugate component has bidegree ((q,p)), and on (mathbf P^1	imesmathbf P^1)
[
(p,q)cdot(q,p)=p^2+q^2le32.
]
Consequently (C) has at most 32 distinct real points (intersection multiplicities can only lower this count). Thus any component carrying at least 33 distinct marked real points must be conjugation-invariant. Since conjugation swaps the two rulings, such a component has bidegree ((d,d)), with (1le dle4).

For the problem's heavy components, this applies whenever (t/4>32), i.e. (t>128). Components with at most 32 real points belong to the bounded-light-component error and should be counted separately.

## Genus split

For a divisor of bidegree ((d,d)) on (mathbf P^1	imesmathbf P^1), adjunction gives
[
p_a(C)=(d-1)^2.
]
If the A67 tangency calculation implies that each component has at most two ordinary nodes and no other singularities, then the geometric genus satisfies
[
g(C)ge (d-1)^2-2.
]

The possibilities are therefore:

| (d) | Arithmetic genus | Genus conclusion under the two-node hypothesis |
|---:|---:|---|
| 1 | 0 | plane conic / circle endpoint |
| 2 | 1 | smooth elliptic or a nodal rational curve |
| 3 | 4 | (gge2) |
| 4 | 9 | (gge7) |

For (d=3,4), the normalization has genus at least two. Hurwitz then bounds its automorphism group by (84(g-1)le672), so a fixed such component is preserved by at most 672 distinct partner involutions. Combining this with the A61 fixed-pair anchor fiber bound gives at most (8cdot672=5376) source pairs per component, provided the partner involution's fixed-point pair is the A67 anchor pair and the A61 bound applies to that pair.

The (d=1) case is the already-isolated plane/circle endpoint. The only genuine low-genus component class not automatically covered is (d=2), namely a ((2,2)) curve. Its smooth case is elliptic; its singular case is a nodal rational curve. These must be checked against the explicit intermediate-angle quartic, rather than silently discarded.

## Exact remaining proof obligations

1. Verify that (D=Qcapar S) is reduced for the intermediate-angle parameters, or classify its nonreduced components.
2. Verify that its singularities are at most two ordinary nodes on each heavy component. The bound “at most two singular anchors” alone does **not** bound the (delta)-invariant unless the local singularity type is controlled.
3. Classify the possible ((2,2)) component. In particular, determine whether the explicit quartic forces it to be an endpoint plane/circle, excludes it, or allows a smooth elliptic / nodal rational exception.
4. Confirm that the fixed points of the partner involution are the A67 anchor pair and that the A61 fixed-pair fiber bound applies.

This reduction rules out all unequal-bidegree components as heavy real components and confines the remaining genus analysis to the ((1,1)), ((2,2)), ((3,3)), and ((4,4)) classes.
