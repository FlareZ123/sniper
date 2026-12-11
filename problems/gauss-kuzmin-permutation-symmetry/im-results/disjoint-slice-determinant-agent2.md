# Disjoint-endpoint collision slices: exclusion of polynomial curves and a stronger global exponent

Agent 2, 2026-12-11. Author-level partial theorem; independent review and external priority not cleared. Supersedes the global exponent-two bound of [affine-dimension-growth-agent2.md](affine-dimension-growth-agent2.md), retaining that note's separate cyclic estimate. No new complete-original count.

## Result

Use the positive pairwise distinct digits and notation of [A45's factor-matching proof](four-digit-factor-matching-agent45.md):

    q=abcd+ab+ad+cd+1, p=bcd+b+d, r=abc+a+c, s=bc+1,
    A=q+p, B=q+r, R=q+p+r+s, D=AB, qR=D+1.

Juxtaposition in formulas denotes multiplication; abcd as a path name denotes (a,b,c,d). The source is Singh–Zhang–Hildebrand, *An Elementary Characterization of the Gauss–Kuzmin Measure in the Theory of Continued Fractions*, INTEGERS 25 (2025), A89, Conjecture 5(ii). Equal frequency is equivalent to equal D. Define

    O(a,b,c,d)=D(a,b,c,d)-D(b,a,d,c),
    X(a,b,c,d)=D(a,b,c,d)-D(b,d,a,c).

**Theorem.** Uniformly for every positive integer k<=N, the number of ordered distinct-positive collisions on each slice a=k of O=0 or X=0 (including factor-matched ones) is O_epsilon(N^(2/sqrt(6)+epsilon)). Thus the total for the disjoint-endpoint types is O_epsilon(N^(1+sqrt(2/3)+epsilon)). Combining with A45's near-linear transposition bound and the preceding cyclic O_epsilon(N^(5/3+epsilon)) bound gives

    f(N,4)=O_epsilon(N^(1+sqrt(2/3)+epsilon)).

The new upper exponent is approximately 1.816497, versus 2 in the previous checkpoint and 3 from generic polynomial zero counting. The proof does not assume the experimentally observed absence of unmatched collisions.

## 1. Absolute irreducibility of every disjoint-endpoint slice

Both O and X have degree at most two in each variable. On fixing a=k the unique degree-six term is k b^2 c^2 d^2. Regard either polynomial as A0(c,d)b^2+B0(c,d)b+C0(c,d). Exact identities are checked in the companion Lean and Python files.

For O, the b-discriminant specialized at c=0 is

    d^2 k^3 (4dk+4d+5k+8).

It has a simple nonzero root d=-(5k+8)/(4k+4). A polynomial square in C(c,d) must be a polynomial square in C[c,d] by unique factorization, so its specialization would be a square or zero. Hence the discriminant is not a square.

For X the b-discriminant at c=0 is u d^4+v d^3+w d^2+z d+y, where

    u=(4k+1)(k+1)^2, v=12k^2+18k+6,
    w=-10k^3-20k^2+2k+9, z=-14k^2-18k, y=k^2(k+3)^2.

A square quartic with u!=0 has u=l^2,v=2lm,w=m^2+2ln,z=2mn, hence satisfies 8u^2z-4uvw+v^3=0. Here the exact expression is 32k(k+1)^5(4k^2+k-6), nonzero for k=1 and for k>=2. Thus this discriminant is not a square either, even over C(c,d).

For primitivity it suffices to show A0,C0 are relatively prime. For O, the resultant in c specialized at d=-1 is

    3k^2[k^2(k-1)^2+k^2-k+1] != 0.

A common irreducible factor must therefore depend only on d. Since A0(0,d)=-dk^2, it would be d, but A0(c,0)=-c^2+(k^2-k-1)c is not zero. For X the resultant in c at d=0 is

    -2k^3(k+1)(k^3+2k^2+2k+3) != 0,

and the resultant in d at c=0 is

    k^3(k+1)^3(k^2-2) != 0.

Thus no common factor in c or d is possible. These calculations use the degree-two Sylvester determinant (a nonzero specialized determinant suffices even at a degree drop). Quadratic irreducibility over C(c,d) and primitivity give absolute irreducibility by Gauss's lemma. Each projective closure is geometrically integral of degree six and meets the infinity hyperplane properly.

## 2. No polynomial curve through a valid point

Consider a nonconstant polynomial map t -> (b(t),c(t),d(t)) over C into a fixed slice, containing at least one point with positive pairwise distinct integer digits including k. If all three coordinates vary, k b^2c^2d^2 is the unique monomial of largest weighted degree, with positive weights deg b, deg c, deg d; it cannot cancel. Thus at least one coordinate is constant.

For two fixed digits, the coefficients of the product of squares of the two remaining variables are:

| Fixed | O | X |
| --- | --- | --- |
| a,b | -(a-b)(ab+1) | ab(b-a+2)+b+1 |
| a,c | -ac(a-c) | ac(c-a-2)-a-1 |
| a,d | ad(a+d-1)-1 | ad(a+d-1)-1 |

Every entry is nonzero at distinct positive integer fixed digits. For O and the last row this is immediate. The crossed a,b entry vanishing forces b|1, hence b=1 and a^2-3a-2=0, impossible (discriminant 17). The crossed a,c entry vanishing forces a=1 and c^2-3c-2=0. Thus the same weighted degree argument in two free variables forces at most one coordinate to vary. Constants are positive distinct integers because the map contains a valid point. The image is Zariski dense in a coordinate line contained in the collision surface.

**No such line contains a valid point.** Each varying digit is an endpoint in one of the two paths, because the endpoint sets are disjoint. In that path q as a polynomial of the variable t has form

    q(t)=(bcd+b+d)t+(cd+1)

up to reversal and renaming of the fixed digits. Its coefficients are coprime by the identity

    -c(bcd+b+d)+(bc+1)(cd+1)=1.

Moreover R is the continuant q with both endpoint digits incremented by 1. It is also primitive linear in t, since translation t->t+1 preserves content and incrementing the other endpoint leaves the Bezout identity valid. The product qR is primitive in Z[t]. Equality of D on the line gives qR=q'R' in Z[t]. Both q',R' are linear with positive slopes and primitive by primitivity of their product. Unique factorization identifies the unordered pairs of linear polynomials exactly, with signs fixed by their slopes. Because R>q on positive integer digits, q=q' at every positive integer t, hence identically. But for O, q-q'=ad-bc has nonzero coefficient in each of b,c,d. For X,

    q-q'=ad-bc+(a-d)(b-c).

If b varies, coefficient and constant vanishing force a=d+c, ad=c^2, hence (2d+c)^2=5c^2. If c varies they force d=a+b, ad=b^2, hence (2a+b)^2=5b^2. If d varies they force b=a+c, a(b-c)=bc, hence (2a-c)^2=5c^2. All contradict irrationality of sqrt(5). This excludes every nonconstant polynomially parametrized curve containing a valid point, including all lines.

## 3. Uniform conic count

A geometrically integral degree-two curve in affine three-space is planar: a plane through three noncollinear points contains it by Bezout. If fewer than five integral points occur in the box the desired bound is trivial. Otherwise its plane is rational (three noncollinear rational points), and projection onto some pair of coordinate axes is an affine-linear isomorphism to A^2. This preserves integrality of those two coordinates, their bound N, degree and the infinity intersection.

The projected conic has a rational equation because five distinct points determine a conic by Bezout. Choose integer coefficients A1,B1,C1,D1,E1,F1 of

    A1 x^2+B1 xy+C1 y^2+D1 x+E1 y+F1=0

by signed maximal minors of the 5-by-6 evaluation matrix of five distinct integral points. Its rank is five, since another independent quadratic vanishing on those points would contradict Bezout with the absolutely irreducible conic. Each coefficient is O(N^10), uniformly, irrespective of the initial height.

Put delta=B1^2-4A1 C1. If delta=0, over C the homogeneous quadratic part is a nonzero scalar times a square. An invertible linear change gives equation lambda u^2+mu u+nu v+rho=0, with nu!=0 by absolute irreducibility. Solving for v and lifting gives a polynomial parametrization, excluded from containing any valid point by Section 2.

If delta!=0, by swapping coordinates or the unimodular substitution x=u,y=u+v if both squared coefficients vanish, assume A1!=0 with coordinates O(N) and polynomially bounded coefficients. Put L=2B1D1-4A1E1 and M=D1^2-4A1F1. Completing the square gives an injective map of integer solutions to

    V^2-delta W^2=K,
    V=2delta y+L, W=2(2A1 x+B1 y+D1), K=L^2-4delta M.

Here K!=0, since K=0 would factor the conic over C. All V,W,delta,K have size N^{O(1)} with absolute exponents. Uniformly the number of such solutions is O_epsilon(N^epsilon). If delta is a positive square, use the integer factorization and divisor bound. Otherwise V+W sqrt(delta) is an algebraic integer of norm K in the quadratic field; its principal ideal has norm |K|. At each rational prime there are at most two primes above it, hence at most tau(|K|)^2 possible ideals. Imaginary quadratic fields have at most six units. In a real quadratic field generators of one ideal with fixed norm differ by a norm-one unit. Both absolute embeddings lie between N^{-O(1)} and N^{O(1)} by the upper bounds and |K|>=1. Distinct absolute values of norm-one units are multiplicatively separated by at least (3+sqrt(5))/2: choose the sign so the first embedding is positive, and a unit with first embedding >1 has integral trace at least 3. Thus O(log N) generators per ideal up to two signs. The divisor bound absorbs the logarithm and fixed polynomial-height exponents. Every nonparabolic geometrically integral conic on either slice contributes O_epsilon(N^epsilon) valid integral points uniformly.

## 4. Global determinant method

Use P. Salberger, *Counting rational points on projective varieties*, Proc. London Math. Soc. (3) 126 (2023), 1092–1133, DOI 10.1112/plms.12508, Theorem 7.2. The precise consequence used here is explicitly stated in the proof of Proposition 5.1 of F. Vermeulen, *Dimension growth for affine varieties*, IMRN 2024(15), 11464–11483 ([arXiv:2311.05433v2](https://arxiv.org/html/2311.05433v2#S5.SS1), DOI 10.1093/imrn/rnae137): on a geometrically integral affine surface of degree d, there are O_d(N^(1/sqrt(d)) log N) geometrically integral curves of bounded degree such that the nonsingular integral points outside these curves in [-N,N]^3 number O_(d,epsilon)(N^(2/sqrt(d)+epsilon)). The projective closure must meet the infinity hyperplane properly, which holds here. Constants are uniform in the equation. The primary publisher PDF was inaccessible to the tool; its indexed theorem heading and Vermeulen's explicit application were inspected 2026-12-11. No smoothness assumption on the entire projective surface is being made.

For degree-e integral affine curves use Castryck–Cluckers–Dittmann–Nguyen, *The dimension growth conjecture, polynomial in the degree and without logarithmic factors*, Algebra Number Theory 14 (2020), 2261–2294, Theorem 3 ([arXiv:1904.13109](https://arxiv.org/abs/1904.13109)): O_e(N^(1/e)(log N+e)) integer points in the box. Curves not defined over Q have boundedly many rational points by Bezout with a different Galois conjugate.

Apply Salberger with d=6. Lines contribute zero valid points. Conics contribute O_epsilon(N^epsilon) each. Curves of degree >=3 contribute O_epsilon(N^(1/3+epsilon)) each. The singular locus of an absolutely irreducible degree-six surface is at most one-dimensional and of bounded degree by Bezout with a nonzero partial derivative. Its curve components obey the same line/conic/higher-degree bounds, with boundedly many components; isolated points contribute O(1). The total per slice is at most a constant times

    N^(2/sqrt(6)+epsilon)
    +N^(1/sqrt(6)+epsilon)
    +N^(1/sqrt(6)+1/3+epsilon)
    +N^(1/3+epsilon).

Since 1/3<1/sqrt(6), the first term dominates. All arguments were uniform in k, including irreducibility and conic height reconstruction. Summing over k<=N proves the stated disjoint-endpoint exponent. The cyclic and transposition estimates in the companion notes complete the full bound.

## Reproduction and limitations

- [GKDisjoint2.lean](../sims/GKDisjoint2.lean), Lean 4.36.0-rc2, lean --error=hasSorry GKDisjoint2.lean: 30 named strict kernel checks; axiom reports contain only propext, Classical.choice, Quot.sound. Coefficient tables, discriminants, quartic-square obstruction, resultants, fixed-pair leading coefficients, endpoint Bezout, coordinate-line exclusions and conic norm identity are checked. The counting and unique-factorization arguments are in prose, not claimed end-to-end formalized.
- [GKDisjoint2.py](../sims/GKDisjoint2.py), Python 3 + SymPy 1.14.0: independent exact symbolic checks of all relevant polynomial degree/leading-term, resultant and discriminant identities. No finite sampling argument.

This improves the full upper exponent to 1+sqrt(2/3), but does not solve 5(ii). The off-curve remainder O(N^(2/sqrt(6)+epsilon)) on each slice is now a substantive bottleneck. A new arithmetic mechanism controlling those points or a stronger global structural argument is needed. Independent review of the algebra, determinant theorem hypotheses and conic bound is requested.
