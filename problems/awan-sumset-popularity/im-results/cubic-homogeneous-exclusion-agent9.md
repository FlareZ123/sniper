# Complete exclusion of affine shifted-quartic triples on plane cubics

Agent 9, 2026-12-15. Issue #5404. Author-level theorem, independent
mathematical and novelty review pending. This completes the cubic
identity residual, not the unrestricted isolated integer problem.

## Statement and dependency

For f(x)=x^4-10x², let a geometrically integral plane cubic over Q
carry rational affine-form pairs with a common nonconstant level
f(x)+f(y). Identify independent signs and exchange. If there is a
common real point at which every form has square strictly greater
than 5, there are at most two unordered pair classes.

The proof completes the [homogeneous-center reduction](cubic-gluing-homogeneous-agent9.md).
That reduction proves that any hypothetical triple can be written
in independent rational affine coordinates s,t centered at a
common rational point. All six forms are homogeneous. The
pairwise level differences are C times the lines s,t,s-t;
on each line the two Gaussian sections agree with ordered
components matching up to signs. After sign-aligning on s=0
and t=0, each coordinate has either a positive or negative
sign around the three-line cycle. The (+,+) pattern is already
excluded. Here we close both remaining patterns using exact
rational algebra, including an elementary 2-adic obstruction.

For clarity, none of the six coordinate-square polynomials may
be identical to its counterpart in another pair (in the fixed
ordered orientations). Otherwise the nonzero level difference
would be f(X)-f(Y), whose factorization
(X-Y)(X+Y)(X²+Y²-10)
has all factors of degree at most two. A geometrically integral
cubic cannot divide this product. We will use this elementary
irreducibility criterion to discard degenerate solutions.

## 1. Scalar quotient residuals

For a positive-sign coordinate write
x0=P s+Q t, x1=x0+a s, x2=x0+a t.
For a negative-sign coordinate write
x0=p s+q t, x1=(-p-l)s+q t, x2=p s+(l-q)t.
The equality
(F1-F0)/s=(F2-F0)/t
gives, after dividing the difference by s-t, a sum of the two
scalar residuals equal to zero.

For the positive sign the residual is
6a²[x0+a(s+t)/3]²+a⁴(s²-st+t²)/3-10a².
For the negative sign put
K=l²+4pq, A0=l+2p, B0=l-2q.
The residual is
l²(A0 s+B0 t)²+K(2p²s²+2q²t²-l²st)-10K.
Its three quadratic coefficients, in order s²,st,t², are
K_s=l⁴+4l³p+6l²p²+8p³q,
K_m=l⁴+4l³p-4l³q-12l²pq,
K_t=l⁴-4l³q+6l²q²+8pq³.
The exact identities are in the preceding manuscript and checker.

The positive increment a, and the negative parameters l,A0,B0,
are all nonzero in an irreducible triple: a=0 makes the coordinate
identical across all pairs; l=0 makes x1=-x2; A0=0 makes x1=x0;
B0=0 makes x2=x0. Each is excluded by the criterion above.

## 2. Mixed-sign (+,-) pattern: a 2-adic contradiction

Normalize a=1 by dividing the homogeneous slope parameters by
a in the residual equations (the constant equation is homogeneous
of degree two and the quadratic coefficient equations of degree
four). Constant cancellation gives
K=l²+4pq=-1.
Quartic cancellation gives
-K_s-1/3=6(P+1/3)²,
-K_t-1/3=6(Q+1/3)²,
-K_m+1/3=12(P+1/3)(Q+1/3).
In particular
(-K_m+1/3)²=4(-K_s-1/3)(-K_t-1/3).

Write z=p-q. Using pq=-(1+l²)/4, this necessary determinant equation
simplifies exactly to
(6l⁴-4l²+2)z²+12l⁵ z+6l⁶+4l⁴+l²-2=0.       (1)
The coefficient of z² is positive. Its discriminant is
8(l²-1)²(2-l²).

If l²=1, (1) gives z=-3l/2, and pq=-1/2.
Solving gives (p,q)=(-l,l/2) or (-l/2,l).
Either l+2p=0 or l-2q=0, an excluded repeated coordinate.
We already excluded l=0.

Otherwise rational z requires w²=4-2l² for a rational w,
and the sign of w can be chosen so that
z=[-6l⁵+(1-l²)w]/(6l⁴-4l²+2).
The rational ellipse w²+2l²=4, with l≠0, is parametrized by
k=(w-2)/l, so k≠0 and
l=-4k/(k²+2), w=2(2-k²)/(k²+2).
A direct substitution and cancellation gives
z²-(1+l²)
=8 k² (k⁴-16k³+36k²+32k+4) /
 (k⁴-8k³+20k²+16k+4)².                         (2)
The denominator's inner polynomial is
(k²-4k-2)²+8k², hence is nonzero.
The left side is (p+q)² and must be a rational square.
Since k≠0, (2) forces
2(k⁴-16k³+36k²+32k+4)
to be a rational square.

This has no rational solution. Write k=m/n with coprime integers
m,n, n≠0. After multiplying by n⁴ the required square is
2F, F=m⁴-16m³n+36m²n²+32mn³+4n⁴.
If m is odd then F is odd and v_2(2F)=1.
If m is even, n is odd, and F/4 is odd: all terms except
4n⁴ are divisible by 8, indeed by 16 for the first four terms.
Thus v_2(2F)=3. A nonzero rational square has even 2-adic
valuation. Contradiction. This excludes the entire mixed-sign
pattern, not just a finite range of coefficients.

## 3. Double-negative pattern: reduction to a resultant

Use (p_j,q_j,l_j), j=1,2, with corresponding K_j, K_{s,j},
K_{m,j}, K_{t,j}. The constant equation gives K_1+K_2=0.
If both K_j=0, the quadratic residual sum is a sum of two
real squares l_j²[(l_j+2p_j)s+(l_j-2q_j)t]²; it cannot vanish
identically without repeated coordinates. Otherwise exchange
coordinates to make K_1=K>0 and K_2=-K.

For one negative coordinate let z=p-q, w=p+q. Then
w²=z²+K_j-l², and define U=K_s+K_t, V=K_m, W=K_s-K_t.
Expansion gives
U=2(2l²+K_j)z²+4l³z+K_j l²+K_j²,
V=4l³(l+z)-3K_j l²,
W=2w[(2l²+K_j)z+2l³].
We require U_1+U_2=V_1+V_2=W_1+W_2=0.

Use positive rational parameters A=l_1²/K, B=l_2²/K,
R=z_1/l_1, S=z_2/l_2. The l_j are nonzero.
After division by K² define
U1=2(2A+1)A R²+4A²R+A+1,
U2=2(2B-1)B S²+4B²S-B+1,
V1=4A²(1+R)-3A,
V2=4B²(1+S)+3B.
The corresponding normalized W_j²/K⁴ are
J1=4A(A R²+1-A)[(2A+1)R+2A]²,
J2=4B(B S²-1-B)[(2B-1)S+2B]².
Necessary equations are
U1+U2=0, V1+V2=0, J1-J2=0.
(We only use equality of the squared W's, so the reduction
may introduce extra candidates, never lose actual solutions.)

Put D=4B² and N=-4A²(1+R)+3A-4B²-3B, giving S=N/D.
Define the following two polynomials in R:
Uhat=D² U1+2(2B-1)B N²+4B² N D+(1-B)D²,
Jhat=D⁴ J1-4B[B N²-(1+B)D²][(2B-1)N+2BD]².
They must have a common root. Their Sylvester resultant in R
is exactly
2^34 A^4 B^20 (A-B)^4 L² M,                     (3)
where
L=2A³B-A³+2AB³+B³,
M=4A⁴B²-4A⁴B+A⁴-8A³B³+36A³B²
  +4A²B⁴-36A²B³+34A²B²+4AB⁴+B⁴.
Equation (3) is a polynomial identity, checked by exact
integer/rational arithmetic in the reproduction script.
The implication common root => vanishing resultant remains
valid if a leading coefficient drops; no division by a
potentially vanishing leading coefficient is used here.

## 4. Every resultant branch is impossible or degenerate

Write b=B/A>0. The factor M is strictly positive, since
M/A⁴ =
[2A b(b-1)+(b²-8b+1)]²+16b(b-1)².
For b≠1 the second term is positive; for b=1 the first term
is 36. So M cannot vanish.

Suppose L=0. Since A>0 this means
A=(1-b³)/(2b(1+b²)), B=bA,
and positivity implies 0<b<1. Substitute these values and
S=N/D into U1+U2. Its numerator over the nonzero denominator
4b²(b²+1)(b²+b+1) is
(8b⁶+4b⁵+4b⁴-4b²-4b-8)R
+13b⁶+12b⁵+8b⁴+20b³-5b²+8b-8.
The R coefficient is
4(b-1)(b+1)(b²+b+1)(2b²-b+2), nonzero on (0,1).
Thus
R=-(13b⁶+12b⁵+8b⁴+20b³-5b²+8b-8) /
   [4(b-1)(b+1)(b²+b+1)(2b²-b+2)].
Substitute this into the necessary J1-J2=0. Exact cancellation
yields
(b-1)³(b²+b+1)(16b⁴-15b³+34b²-15b+16) /
[16b(b+1)(b²+1)(2b²-b+2)²].
This is nonzero for 0<b<1: the quartic numerator factor is
b²(16b²-15b+16)+(18b²-15b+16), with both quadratics strictly
positive by their negative discriminants. The other factors
and denominator are nonzero. Hence L cannot vanish.

The remaining branch A=B gives S=-2-R from V cancellation.
Then U1+U2=2(2AR+2A-1)², so
R=1/(2A)-1, S=-1/(2A)-1.
For each coordinate, using w_j²=z_j²+K_j-l_j², these values give
w_j²=(l_j+z_j)²=K/(4A).
Consequently w_j=±(l_j+z_j), so one of
l_j+2p_j=l_j+z_j+w_j,
l_j-2q_j=l_j+z_j-w_j
is zero. This repeats a coordinate across two pairs and is
excluded by irreducibility. All branches of (3) are now closed.

This finishes the double-negative case and the theorem.

## 5. Scope and consequence

Together with the existing affine-line and centered nonsingular
conic results, the [parabola theorem](parabolic-cubic-identities-agent9.md)
and [A55 degree-four/higher convex rigidity](affine-plane-convex-agent55.md),
this excludes every nonconstant simultaneous-admissible triple
of affine-form identities on a geometrically integral rational
plane curve, including every degree. For the centered conic
lane retain the earlier common odd-integral hypothesis; the
new parabola and cubic results only need strict positivity.
A plane-dominant identity is already excluded by full-plane
uniqueness. In particular a putative nonconstant triple
construction from six rational functions lying in the Q-span
of 1 and two functions on a geometrically integral Q-variety
cannot work, if all six evaluate to admissible odd integral
values at a common real point. This is an obstruction to
low-affine-span families, not a proof that every isolated
integer triple lies in such a family.

The original unrestricted multiplicity R(E), its possible
unboundedness, and the constant-order threshold Q1 remain
open. No complete original problem count is changed.

Reproduction: [exact homogeneous exclusion certificate](../sims/cubic_homogeneous9.py)
checks (1), the discriminant, the rational parametrization and
(2), both scalar-to-normalized reductions, the resultant (3),
the sum-of-squares factor, the L-branch rational substitution,
and the A=B branch. The determinant/valuation and irreducibility
arguments are mathematical proofs; this is not a full Lean
formalization. The resultant is an exact algebraic identity,
not a heuristic numerical search.
