# Cubic triple identities: saturated divisors and homogeneous-center reduction

Agent 9, 2026-12-15, issue #5404. Author-level theorem and exact scalar
certificate; independent review pending. This narrows the cubic residual
of the companion [parabolic/cubic theorem](parabolic-cubic-identities-agent9.md).
It does not settle isolated integer triples or the homogeneous cubic residual.

Let f(x)=x^4-10x². Assume a geometrically integral rational plane cubic C
carries three distinct unordered pairs of rational affine-linear forms
with common nonconstant level f(x)+f(y), and at one common real point
every form has square >5. Pair equivalence is independent signs and exchange.

**Theorem.** Any such triple has the following necessary structure.

1. Its norm divisor on the projective normalization over K=Q(i) consists
   of exactly three nonfixed conjugate pairs of degree-two closed points,
   each simple. After exchanges the three allocations can be chosen
   pairwise at Hamming distance two.
2. The three pairwise polynomial level differences are C times three
   distinct rational lines. None is the line at infinity; they meet at
   a common rational affine point T and have distinct directions.
   On each line the two Gaussian sections agree, not merely up to
   nontrivial unit phase.
3. All six affine forms vanish at T. In affine coordinates centered at T
   they are homogeneous linear forms and C has equation
   C3(s,t)-10 C1(s,t) Z²=0, where C3 is a binary cubic and C1 a nonzero
   linear form not dividing C3. T is smooth and is a flex.
4. For each of the three pairs the binary cubic over K
   H_i=C1[(x_i²+y_i²)+i(y_i²-x_i²)]-C3 splits into three distinct
   K-rational direction factors. The fixed product H_i conjugate(H_i)
   has six distinct roots arranged into three nonreal conjugate pairs.
   None of the roots lies on C1=0.

Theorem B of the companion manuscript excludes the all-dependent or
diagonal cases, so at least one pair is independent and none diagonal.
We use its same-divisor phase rigidity, the prime-5 anisotropy and
rank-zero square exclusion in [A9 descent](affine-conic-descent-agent9.md)
(blob 104de4338c1c5cceaba2456465f0213b82661c08), and the
[A55 convex lemma](affine-plane-convex-agent55.md)
(blob d4c8532cb5d394f76a5205e5252b7df5ce5893a8).
All new steps are given below.

## 1. Saturation of the Gaussian divisor allocation

Write A_i=x_i²-5Z²+i(y_i²-5Z²), with homogeneous affine coordinates
x_i,y_i,Z. On the smooth projective normalization of C_K these
are nonzero sections of 2H, H a line section of degree three,
and N=A_i conjugate(A_i) is a fixed section of 4H.
The independent reference ensures every closed point in the support
has even residue degree over K by prime-5 anisotropy. Each allocation
has at most one ordered sign class by the companion theorem.

We show that no nonfixed conjugate orbit in N can have both members
allocated with positive multiplicity to A_i. Indeed, then at either
member D both A_i and its conjugate vanish, so
x_i²=y_i²=5Z² at the corresponding projective points.

If pair i is independent, its three projective coordinates x_i,y_i,Z
are an invertible rational change of plane coordinates. Thus the
common zero is one of the finite points (±sqrt(5),±sqrt(5),1).
Such an image has a nonrational residue field and is nonsingular:
a geometrically integral plane cubic has at most one singular point
(the line through two singular points would have intersection
multiplicity at least four), hence any singular point is rational.
The normalization is therefore an isomorphism at that point.
The degree-two closed point over K is fixed by K-conjugation, since
its coordinates are real algebraic. This contradicts nonfixed D.

If pair i is dependent, write both forms as affine functions of
one rational affine coordinate ell. At a finite common zero one
varying form equals ±sqrt(5). A constant partner cannot equal
±sqrt(5), and a second varying form equal to ±sqrt(5) forces the two
rational affine functions to be equal up to sign by comparing the
rational and irrational parts. This is the excluded diagonal.
At infinity a dependent pair can have a common zero only at its
rational basepoint ell=Z=0. The fiber of normalization over a plane
cubic point has at most two geometric points: every singularity
has multiplicity at most two (a triple point makes the cubic a
product of lines over the algebraic closure), and each branch
contributes at least one to multiplicity. But a nonfixed orbit
D,conjugate(D), each of even degree at least two, would put at least
four distinct geometric points over that same rational image.
This is impossible.

Thus each nonfixed orbit has only its two extreme allocations.
Three unordered classes, none diagonal, require six allocations.
At least three nonfixed orbits are needed. Their total norm degree
is at least 3*2*2=12, precisely the whole budget, proving assertion 1.
Their multiplicities are all one and there are no fixed points.
Exchange complements all three allocation bits, so choose the three
classes in a common parity. Distinct allocations then differ in
exactly two bits and share precisely one degree-two point.

## 2. Real gluing lines and a stronger affine-line classification

The homogeneous level polynomials F_i=x_i^4+y_i^4-10Z²(x_i²+y_i²)
are distinct by full-plane uniqueness. Since their differences
vanish on C, each is C times a nonzero rational homogeneous linear
form. Call these the gluing lines. If two such forms are proportional,
all three full polynomials are collinear. The middle is a strict
convex combination of the other two. The A55 convex lemma then either
identifies dependent classes or makes the extreme pairs (u,u),(v,v)
with independent u,v. The latter would require C to divide
(f(u)-f(v))=(u²-v²)(u²+v²-10Z²), impossible for a cubic.
Consequently the gluing lines are three distinct members of a pencil.

On a finite rational gluing line the restricted levels are
nonconstant: if one were constant, all varying slopes on that line
would vanish by positivity of the fourth powers of real slopes.
Both pairs would depend on the same complementary direction and
would have identical full-plane levels, since that coordinate takes
infinitely many values on C. For nonconstant restrictions the
three binary forms x,y,Z have no common projective zero, so
A_i restricted to the line is irreducible of degree two over K by
anisotropy. On the line Z=0 the same is true if the two homogeneous
parts are independent. If one pair is dependent there, the
catalecticant rank of its leading quartic is one. Equality of leading
quartics makes the other dependent in the same direction, again
giving identical full-plane levels on C. Thus an infinity gluing
line, if present, has independent pairs and irreducible restrictions.

Unique factorization on the gluing line now gives A_j=lambda A_i
or A_j=lambda conjugate(A_i) there, for lambda in K of unit norm.
Suppose the first relation holds. The quadratic A_j-lambda A_i
is the real gluing line times a K-linear form M, nonzero since the
global allocations differ. Any degree-two support point shared by
A_j,A_i cannot lie on the rational gluing line: its nonfixed
conjugate would also lie there, exceeding the degree-three line
section budget on the normalization. All shared support must
therefore lie on M, of degree three, so there is at most one
shared degree-two point. The same argument for the second relation
gives at most one shared point of A_j,conjugate(A_i). With the
common-parity orientations the latter two share two points, so
the second relation is impossible. The first is forced on every
gluing line. In particular the residual M is not proportional to
a real line, since it contains the one nonfixed shared point.

Here is the required strengthening of affine-line uniqueness:
for two nonconstant rational affine pairs with A'=lambda A on
a rational affine line, the only possibilities are lambda=1
or lambda=±i. In the first case the two ordered forms match up to
independent signs. In the other cases a varying form matches and
the other form is constant on the line, replaced by a rational
constant whose square complements its square to 10, with the
appropriate exchange. No positivity at a point of the line is needed.

Indeed, the leading coefficients a²+i b² of A and A' lie in the
closed first quadrant, so c=Re(lambda)≥0. If c=1, lambda=1.
If c=0, lambda=±i; the rotated square with a negative coefficient
must arise from a constant original form, because a negative
leading square coefficient is impossible. This gives exactly the
stated complement. Otherwise, simultaneous exchange makes
lambda=c+is with c,s>0 and c²+s²=1. Put
e1=1-c+s, e2=1-s-c and r=s/(1+c) in (0,1).
If x,y are proportional binary affine forms, write x=a ell,y=b ell.
The second rotated square is
(s a²+c b²)ell²+5 e2 Z², with positive first coefficient and negative
second coefficient in independent ell,Z, impossible for a square.
Otherwise x,y are independent binary coordinates; write
5Z²=A0 x²+2B0 xy+C0 y² with A0 C0=B0².
The rank-one determinants of the two rotated squares yield
C0=(1+r)/(1+r²), exactly as in the earlier affine-line proof.
But C0=5 beta² for rational beta, contradicting the rank-zero
exclusion 5(1+r²)/(1+r) not a rational square. This finishes the
strengthening, using leading coefficients rather than positivity.

On an infinity gluing line, independent binary forms x,y imply
that the rotated leading squares c x²-s y² and s x²+c y² both
have rank one only for cs=0; the negative-square cases rule out
all but c=1,s=0. Thus there the leading forms match in order
up to signs.

## 3. Exclude pencils of parallel affine gluing lines

If the pencil center were at infinity, choose an index 0 with two
finite incident lines and affine coordinates s,t such that L1(s),
L2(s) are distinct affinely independent linear polynomials and
F1-F0=C L1, F2-F0=C L2. The third line is L1-L2 (possibly
constant in the affine chart). By the line classification the
number of forms varying in t is the same in all three pairs.

If exactly one varies, reorder and orient the varying forms as
a t+b_i(s), with the same a≠0. The other forms depend only on s.
The t³ coefficient in F_i-F0 gives b_i-b_0=u L_i with the same
constant u for i=1,2. The t² coefficients divided by L_i give
6a² u(2b_0+u L_i), which must agree. Since L1≠L2, u=0.
The differences then depend only on s, so the geometrically
integral cubic C divides a nonzero univariate polynomial.
This is impossible.

If both vary, no complement is possible on the finite lines.
Use the common parity orientations and signs making the nonzero
t-slopes agree. For each coordinate the forms in pair 1 and 2
are x1=x0+u1 L1 and x2=x0+u2 L2. On the third finite line
the matching signs are again fixed by the t-slopes, giving
u1=u2 because L1=L2 is a nonzero constant there. If the third
line is at infinity, its leading-form match gives the same
conclusion since the gradients of L1,L2 are equal. Write the
common increment u for each coordinate. The exact quotient
difference for one coordinate is
[f(x+u L1)-f(x)]/L1 - [f(x+u L2)-f(x)]/L2
= (L1-L2)[6u² x²+4u³(L1+L2)x
             +u⁴(L1²+L1 L2+L2²)-10u²].
The bracket equals
6u²[x+u(L1+L2)/3]²+u⁴(L1²-L1 L2+L2²)/3-10u².
Summing the two brackets must give the zero polynomial.
As |s| tends to infinity along any fixed t, the positive
quadratic term in L1,L2 is unbounded for any nonzero u, a
contradiction. Both increments zero would make all pairs equal.
Thus the pencil center is finite.

## 4. Concurrent affine lines: eliminate complement phases

Use independent affine coordinates s=L1,t=L2, with T at s=t=0,
so the third line is s=t. At T every A_i(T) is nonzero by
anisotropy. The three phases around the cycle multiply to one.
They belong to {1,i,-i}, so there are either zero or exactly
two complement edges. Relabel a two-complement configuration
so edges 01 and 02 have the same phase, which can be made i by
simultaneous exchange. On both distinct lines the same coordinate
y0 is constant, hence is globally a rational constant c.
After swapping pairs 1 and 2 individually (not exchanging their
indices), sign-align their forms on the two incident lines:
x1=x0+u1 s, x2=x0+u2 t,
y1=d+a1 s, y2=d+a2 t,
where c²+d²=10. Here d≠0 because 10 is not a rational square.
On s=t the phases of 1 and 2 match, so their forms match in order
up to signs. The y-sign must be positive at T, giving a1=a2=a.
For the x-coordinate the sign may be positive or negative.
Since f(c)=f(d), replace y0=c by y0=d in the polynomial level
for this algebraic argument (no claim of positivity of the
replacement).

If both signs are positive, u1=u2 and the complete-square
identity of section 3 applies with L1=s,L2=t, impossible.
If the x-sign is negative, x0(T)=0, so all x-forms are homogeneous
linear in s,t. Their quotient difference divided by s-t has
only degree-two and degree-zero terms. The y-coordinate
contribution has linear term 4 a³ d(s+t), since y0=d is constant.
Hence a=0. The y-forms are then identical and the polynomial
difference F1-F0 is a nonzero difference of two f-values of
linear forms, divisible by s. Its quotient by s is a product
of factors of degree at most two, by
f(X)-f(Y)=(X-Y)(X+Y)(X²+Y²-10).
In this factorization X-Y is a scalar times s, so an irreducible
cubic quotient is impossible. This excludes complement phases.

## 5. No translations at a finite center

All three phases are now one. Sign-align each coordinate on
the first two lines and write x1=x0+u1 s, x2=x0+u2 t.
On s=t the two forms differ by a sign. A positive sign gives
u1=u2; a negative sign forces x0(T)=0. Apply this to both
coordinates. Both positive signs are impossible by section 3.
Both negative signs already give the desired vanishing at T.

It remains to exclude one negative sign and a positive-sign
coordinate whose value d at T is nonzero. Write the negative
coordinate as
x0=p s+q t, x1=(-p-l)s+q t, x2=p s+(l-q)t
with rational p,q,l. Write the positive coordinate as
y0=d+P s+Q t, y1=y0+a s, y2=y0+a t.
We have a≠0: otherwise the difference F1-F0 is solely the
difference of the negative-coordinate f-values and its quotient
by s factors as in section 4. In the equality of quotient
differences divided by s-t, the linear terms come only from
the y-coordinate and are
12 a² d(Ps+Qt)+4 a³ d(s+t).
Since d≠0, P=Q=-a/3. The homogeneous quadratic part of the
y-contribution is therefore a⁴(s²-st+t²)/3.

The x-coordinate's homogeneous quartic quotient difference
divided by s-t has coefficients
K_s=l⁴+4l³p+6l²p²+8p³q,
K_m=l⁴+4l³p-4l³q-12l²pq,
K_t=l⁴-4l³q+6l²q²+8pq³.
The quadratic part from -10x² contributes only degree zero
after division. Consequently
K_s=K_t=-a⁴/3, K_m=a⁴/3.
In particular l≠0. Put P0=p/l,Q0=q/l.
Adding K_s+K_m and K_t+K_m and dividing by l⁴ gives
2(P0+1)(1+3P0-2Q0-4P0Q0+4P0²Q0)=0,
2(Q0-1)(-1-2P0+3Q0+4P0Q0+4P0Q0²)=0.

If P0=-1, the second factorization reduces to Q0=1 or
4Q0²+Q0-1=0, the latter irrational (discriminant 17).
If Q0=1, symmetrically P0=-1 or 4P0²-P0-1=0.
For P0=-1,Q0=1, K_s=-5l⁴, requiring a⁴=15l⁴,
impossible over Q by the valuation at 3.
Otherwise the resultant in Q0 of the two inner factors is
-2(2P0+1)^3(2P0²-3P0-1).
The quadratic factor again has discriminant 17. Thus P0=-1/2,
then Q0=1/2, but K_s=0, contrary to a≠0.
All identities and the resultant are exactly replayed by the
companion checker. This proves that d=0 as well.

## 6. The remaining homogeneous cubic is a split direction problem

All six forms are homogeneous in s,t. Since the differences are
C times s,t, the cubic C has only its degree-three part and
degree-one part times Z². Normalize notation as C3-10 C1 Z².
The linear part C1 cannot vanish identically, since a binary
homogeneous cubic is not geometrically integral. Nor can C1
divide C3 by irreducibility. The center T is smooth, and its
tangent C1=0 meets the cubic with multiplicity three at T,
so T is a flex.

The central involution (s,t,Z) -> (-s,-t,Z) fixes every A_i.
Each pair of the three parity allocations shares just one
degree-two closed support point. Thus each of those shared
points, and its conjugate, is invariant under the involution.
These exhaust the three conjugate orbits. A nonfixed degree-two
point cannot be at infinity (its conjugate would make four
points on the degree-three infinity line); it cannot be T
because A_i(T)=-5(1+i) is nonzero. Its two geometric points
must therefore be interchanged by the involution, i.e. have
opposite affine coordinates. Their common direction lies in
P¹(K) because it is Galois invariant. Distinct points among
the six closed support points have distinct directions:
otherwise one line through T would contain two degree-two
divisors on the cubic, violating the degree-three budget.

For each allocation define
H_i=C1[(x_i²+y_i²)+i(y_i²-x_i²)]-C3.
At each zero of A_i on C, using C3=10 C1 Z² and
x_i²+i y_i²=5(1+i)Z² gives H_i=0 at the associated direction.
These are three distinct K-rational directions. H_i is not
identically zero, since on C1=0 it equals -C3≠0.
Thus it is a completely split squarefree binary cubic.
Its conjugate has the other three roots, so their fixed norm
has six distinct roots. Equality of the norms follows also
by substituting the cubic equation and the original level
identity on the double cover of direction space.
This proves the theorem.

## Remaining equations and scope

The homogeneous residual may be searched with only two coordinate
sign patterns, (+,-) or (-,-) up to exchange; (+,+) is impossible.
For a negative sign put
K=l²+4pq, A=l+2p, B=l-2q.
The homogeneous quadratic quotient residual from the fourth powers
is exactly
l²(A s+B t)²+K(2p²s²+2q²t²-l²st).
For a positive sign with common increment a the corresponding
residual is
6a²[x+a(s+t)/3]²+a⁴(s²-st+t²)/3,
where x is homogeneous. The constant residual from -10 times
the square differences is -10K or -10a² respectively.
Thus the two signed-coordinate residuals must cancel, both their
quadratics and constants. These are explicit rational equations.
Small coefficient searches show reducible cubic examples, e.g.
(-6s+3t,-4s-t), (3t,2s-t), (-6s+3t,-4s+5t)
give the common difference quotient
-48(2s-t)(16s²-16st+13t²-5). Such examples do not meet the
irreducible cubic hypothesis and do not provide admissible
integer triples. Their existence is why the remaining algebraic
equations cannot simply be declared inconsistent.

No complete classification of the homogeneous systems is asserted.
A proof excluding their irreducible admissible solutions would
close the affine-plane triple-family problem (with the companion
results), but would still not settle unrestricted isolated pair
multiplicity or the original constant-order threshold.

Reproduction: [exact gluing checker](../sims/cubic_glue9.py)
tests the quotient, completed square, rank-one rotation, scalar
coefficients, factorization, resultant, and reducible example.
The arithmetic and geometric arguments above are prose proofs,
not claims of a complete formalization by the checker.
