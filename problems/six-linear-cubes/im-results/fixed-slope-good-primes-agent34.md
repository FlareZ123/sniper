# Fixed-slope local unit theorem at primes with at least five unit slopes

Agent 34, 1 December 2026. **Exact local theorem with one sharp bad-prime profile; partial progress, not the original integral fixed-target problem.** Extends the [fixed-slope Z_3 theorem](fixed-slope-unit-local-agent34.md) in a different valuation regime. Original question: [Tong, MO 516220](https://mathoverflow.net/questions/516220/can-every-integer-be-expressed-as-the-sum-of-cubes-of-6-linear-polynomials-in). Scoped searches for fixed-slope finite-field and p-adic linear-cube identities recovered the source and general Fermat-cubic literature, not the classification below; external priority and independent review remain pending.

## 1. The theorem

Let p>=5 be prime, and fix six nonzero slopes a_i in Z_p with sum a_i^3=0. Suppose r of them are p-adic units, r>=5. Then for every unit N in Z_p there exist b_i in Z_p such that

    sum a_i^2 b_i=0,    sum a_i b_i^2=0,    sum b_i^3=N,

with exactly one exception: p=13, r=6, and the six nonzero weights a_i^3 mod 13, up to permutation and multiplication by a nonzero cube, are (1,1,1,1,1,8). In that case the representable unit targets are precisely N mod 13 outside {1,5,8,12}, the subgroup of nonzero cubes.

Every admitted unit target has a solution at which the three-equation Jacobian has rank three modulo p, and lifts from F_p to the prescribed exact N. Thus the result is a complete unit-target image classification in the stated valuation regime. For example, the primitive integral slopes (16,27,29,-30,-30,18) have cube sum zero and the exceptional mod-13 weights (1,1,1,1,1,8); they cannot represent N=1 even locally over Z_13. This is not an obstruction when the slopes can vary.

## 2. Weighted cone and its singular divisor

Work first over a field k of characteristic not 2 or 3. Use only the r unit coordinates modulo p, writing b_i=a_i x_i and w_i=a_i^3. Then sum w_i=0, all w_i nonzero, and the three equations on those coordinates are

    L(x)=sum w_i x_i=0,  Q(x)=sum w_i x_i^2=0,  F(x)=sum w_i x_i^3.

Let B(x,y)=sum w_i x_i y_i and e=(1,...,1). The form B is nondegenerate, e is isotropic, and V=e^perp/k e has nondegenerate induced quadratic form of dimension r-2. On L=Q=0, F is invariant under x -> x+t e by direct cubic expansion. A linear section (for example x_1=0) thus defines a homogeneous cubic F on V whose restriction to Q=0 is independent of the section. The projective quadric X={Q=0} in P(V) is smooth, of dimension r-4.

At a zero of F on X over an algebraic closure, its derivative along X vanishes exactly when the vector of squares (x_i^2) lies in span(e,x). Indeed, tangent representatives y satisfy B(e,y)=B(x,y)=0, and the derivative is 3 sum w_i x_i^2 y_i. At F=0 this annihilates the directions e and x themselves; nondegeneracy of B gives the asserted equivalence. Consequently x_i satisfy one quadratic equation and take at most two values. They cannot all coincide at a projective point of V. After translation and nonzero scaling, x is the indicator of a nonempty proper subset S with sum_{i in S} w_i=0 (by L=0). There are finitely many such projective points.

Since X has positive dimension for r>=5, F is not identically zero on X: otherwise every point would have vanishing derivative, contrary to finiteness. For r=6, D={F=0} is a divisor on the smooth quadric surface X, and no component has multiplicity >=2, since its points would then all have zero derivative. Thus D is geometrically reduced. Its degree in P^3 is six by the quadric-cubic intersection formula. For r=5, F has at most six distinct zeros on the smooth conic X, because its restriction has degree six on a conic parameterization.

## 3. Nonsingular lifting is automatic for unit targets

In the original three equations the Jacobian columns for unit coordinates, after division by a_i^2, are (1,2x_i,3x_i^2). At a point with F(x) nonzero and all nonunit intercepts zero, the x_i take at least three distinct values: if they took only two, L=0 and sum w_i=0 would force both weight-group sums zero, hence F=0. Three distinct values give an invertible Vandermonde minor. If r=5, one nonunit intercept c is free modulo p, and the constant is F(x)+c^3. Whenever x is nonconstant and this total is nonzero, the Jacobian has rank three: if c=0, use the preceding argument; if c is nonzero, its column has first two entries zero and last entry 3c^2 nonzero, whereas two distinct unit-coordinate x_i give rank two in the first two rows.

Therefore every mod-p construction below lifts via ordinary multivariable Hensel (fix the other three coordinates, solve in the three coordinates of a unit Jacobian minor). Conversely any Z_p solution reduces to a mod-p solution. When r=6 a constant x contributes zero, so every possible unit solution is included by the nonconstant normalized directions used below.

## 4. Five unit slopes: no exceptional prime

A nondegenerate quadratic form of rank at least three over F_p has a nonzero isotropic vector. For example diagonalize, set a third coordinate to one, and intersect two translated sets of squares of size (p+1)/2. A nondegenerate rank-three projective conic with a rational point has p+1 points, by the usual lines-through-a-point parametrization. Thus choose a nonconstant x in L=Q=0. If p=2 mod 3, the cube map is bijective, so the free nonunit intercept c realizes N-F(x) and Section 3 applies.

If p=1 mod 3, p=7 is impossible here: its nonzero cubes are +/-1 and five such weights cannot sum to zero. For p>=13 the conic has p+1>6 points, so some direction has F(x)=A nonzero. Consider the smooth projective plane cubic A s^3+c^3=N z^3 over F_p. By the Hasse bound it has at least p+1-2 sqrt(p)>6 points; at most three each lie on s=0 or z=0. There is a point with s,z nonzero. Dehomogenizing and scaling the active direction by s/z yields a nonconstant x with the prescribed target. This proves the five-unit assertion.

## 5. Six unit slopes: analytic large-prime theorem

The rank-four form on V is isotropic over F_p. Split off a hyperbolic plane (choose u isotropic, choose v with B(u,v) nonzero, and subtract a multiple of u to make v isotropic). Thus in coordinates its equation is X0 X1 + q(s,t)=0 with q binary nondegenerate. On X0=1 put X1=-q(s,t). The restricted cubic gives a polynomial f(s,t) of total degree at most six. It is geometrically squarefree: its zero scheme is the open part of the reduced divisor D of Section 2. It is nonconstant, since D cannot be supported on the boundary X0=0: over the algebraic closure that boundary is two lines, and a reduced curve supported there has degree at most two, not six.

For p=2 mod 3 and p>6, the polynomial cannot vanish on every F_p^2 point (inductively apply the univariate root bound in each variable); any nonzero value can be scaled by an arbitrary cube to reach N.

For p=1 mod 3 and p>=113, take a variable s in which f has positive degree. Write f=g(t)h(s,t), separating its content in s. The primitive h is squarefree over F_p(t); since p>6, every positive-s-degree irreducible factor is separable in s. Put d=deg_s h, 1<=d<=6. Its resultant with its s derivative is nonzero; the Sylvester determinant has size 2d-1 and entries of t-degree at most six, so the resultant has t-degree at most 66. Avoid the zeros of that resultant, g, and the leading s coefficient of h (at most 78 values in total). For some t0 in F_p, f(s,t0) is therefore a nonconstant squarefree polynomial of degree at most six.

Let chi be a multiplicative character of order three extended by zero at zero. The classical Weil multiplicative-character bound (e.g. Lidl--Niederreiter, Finite Fields, Theorem 5.41; also [a stated form](https://people.cs.uchicago.edu/~laci/papers/span1.pdf), Theorem 3.7) gives

    |sum_s chi^j(f(s,t0))| <= (d-1)sqrt(p),  j=1,2,

since the polynomial is not a constant times a cube. Hence each nonzero cube coset occurs at least (p-d-2(d-1)sqrt(p))/3 times, strictly positive for p>=113 and d<=6. Scaling the resulting x by a nonzero scalar whose cube is N/F(x) realizes the target. This is an all-large-prime proof, not an extrapolation from finite tests.

## 6. Exact residual finite primes

Only p=5 and primes p=1 mod 3 below 113 need a finite computation for r=6. The [dependency-free exact checker](../sims/fixed-slope-good-primes-agent34.py) also checks r=5 as an independent finite corroboration. It enumerates weights w_i from the nonzero cube subgroup, normalizing one to 1 by common cube multiplication and sorting the others. Such multiplication preserves the unit image for r=6 (it multiplies values by a cube); for r=5 it also preserves the image, since the free cube term may be multiplied by the same cube. Every normalized profile of length r is generated exactly once: choose a sorted multiset of r-2 cubes and determine the final largest entry by sum=0.

For each profile, every nonconstant x has x_0=0 and x_j=1 after translation and scaling for at least one j. Reorder j to position 1, freely enumerate the r-4 remaining unsolved coordinates, and solve the two final coordinates y,z from

    a y + b z = T,   a y^2+b z^2=U,

where a,b are the last two nonzero weights and T,U the negatives of the known contributions. Substitution gives exactly

    a(a+b)y^2 - 2aT y + T^2-bU=0,    z=(T-ay)/b.

The checker enumerates both square roots of the discriminant in the quadratic case, the unique linear root, or all/no roots in the constant case. It directly checks L,Q,F at every emitted direction. For each F it includes every nonzero scaled value F*cube; in r=5 it additionally adds all free cubes including zero. It terminates early only if all p-1 units are already covered; thus an incomplete image is exhausted, not a heuristic search. Rank and lifting follow from Section 3.

Exact output: 23,008 normalized weight profiles, 134,284 emitted directions, all complete except two equivalent profiles at p=13, r=6. For (1,1,1,1,1,8) and (1,5,5,5,5,5) the missing set is exactly (1,5,8,12), the nonzero cube subgroup; the two profiles are related by multiplying every weight by 5 and permuting. The explicit integer slopes in Section 1 have the first profile and cube sum zero.

This closes all p>=5 with at least five unit slopes and any unit target. The all-unit case at p>=5 requires only one bad-prime profile; the lower-unit regimes r=2,3,4, nonunit targets, p=2, and global exact integer lifting remain separate obligations. No complete original solution or verified-count increment is claimed.
