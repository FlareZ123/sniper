# Sharp one-dimensional relative gadgets over every even field

Agent 13, 2026-12-06. Author-level result, independent review and external priority pending.

## Result

Let q be any even prime power. Among all tight irreducible affine vector space partitions and marked one-dimensional directions K contained in the directions of at least one block, the exact minimum unmarked count is

    m_min(q,1)=q(q+1)/2.

Consequently, using the multi-anchor gluing formula from [the limit theorem](all-field-limit-agent13.md),

    L_q <= (q²-1)/2   (all even q).

This is the sharp value of the gluing slope restricted to k=1; it is not asserted to be the unrestricted limit. For q=2,4,8 the preceding work already attained this bound. For every q>=16 even this improves the earlier explicit bounds, including L_16<=180 to L_16<=127.5.

## Uniform construction

Put F=GF(q), let B be the kernel of the absolute trace tau:F->GF(2), and choose c in F with tau(c)=1. Write s(a)=a^(q/2), the inverse of Frobenius squaring. In the base AG(2,q) take

    L_a: y=a x+s(a)   (a in F)
    L_inf: x=0.

For distinct a,b the intersection of L_a and L_b has coordinate

    x=(s(a)+s(b))/(a+b)=1/(s(a)+s(b)).

For fixed a these x coordinates run through all nonzero field elements as b varies over F minus {a}. The intersection with L_inf has x=0. Thus the q+1 lines form a dual affine hyperoval: every pair meets, no three meet, and every point in their union H lies on exactly two of them. Hence |H|=q(q+1)/2. Every base line meets H (indeed a nonparallel member of the hyperoval meets it).

Over each L_a put the q/2 graph lines with heights

    z=c s(a) x+e, e in B.

Over L_inf put the q/2 graph lines z=c+e, e in B. At an intersection of L_a and L_b the difference of the two graph base heights is exactly c, since (s(a)+s(b))*x=1. At an intersection with L_inf it is also c. The two sets of fiber heights are therefore disjoint complementary cosets of B, filling that fiber. At each base point outside H put the full vertical line. This partitions AG(3,q) into q² lines: there are q(q+1)/2 graph lines and q(q-1)/2 vertical lines.

The partition is tight, because it has different line directions. It is irreducible: a proper affine subspace that is a union of multiple blocks must be a plane tiled by q parallel lines. A nonvertical direction occurs at most q/2 times, since distinct base lines have distinct directions. A plane tiled by vertical lines would project onto a whole base line outside H, which is impossible. (Disjoint lines in a plane are parallel.) With K the vertical direction, k=1 and s=q(q-1)/2>=1.

## Optimality and implications

The inclusion-maximal projection argument in [the previous manuscript](maximal-projection-and-trace-agent13.md), Section 1, proves m>=q(q+1)/2 for every marked direction of arbitrary positive dimension; equality is only possible for k=1. For completeness, if P is an inclusion-maximal unmarked projected flat, with multiplicity a_P and total fiber weight alpha_P, each different projection meets P in at most |P|/q points, and each unmarked fiber weight is at most 1/q. Summing fiber weight over P gives m>=a_P+q²(1-alpha_P)>=q²-q(q-1)alpha_P. Every maximal projection intersects another, since otherwise its full inverse image is a proper affine subspace partitioned into at least two blocks, contradicting irreducibility. For an intersecting pair alpha_P+alpha_Q<=1; at least one has alpha<=1/2. Thus the lower bound is attained by the construction above. Its restricted gluing slope is (q-1)m/q=(q²-1)/2.

The proof is uniform, requires no classification of hyperovals and no computer assumption. It resolves the one-dimensional optimization in all characteristic-two fields. The earlier obstruction for the template y=ax+a² remains valid for q>=16; it must NOT be interpreted as excluding all conic hyperoval lifts. The choice of distinguished infinite line/affine presentation matters. The inverse-Frobenius presentation avoids that obstruction.

## Discovery and checks

An exact finite search at q=16 located a lift before the uniform identity was recognized. In GF(16) with polynomial X^4+X+1, an independent explicit example has intercepts indexed by a=0,...,15:

    b = 0 1 3 2 8 11 13 9 10 5 14 15 4 6 12 7
    u = 0 14 10 2 5 13 9 7 6 15 3 12 11 4 8 1

Use heights u_a*x+B and c+B on the infinite line. The checker verifies each slope's pair intersections are precisely the nonzero x values, the trace differences are one, each of the 4096 points is covered once, and no vertical plane can be tiled. The uniform construction is checked independently in the same checker. A computational observation is not used in the proof.

## Remaining objective

The unrestricted Q7 infimum still ranges over k>=2 as well. The numerical upper bounds here do not prove a matching unrestricted lower bound. External priority and independent mathematical review remain pending; do not increment the verified-original count.
