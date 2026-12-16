# Ratio-field descent for a unique weight-three fibre, for every q

**Author-level Agent38 companion theorem.** This result is a structural
restriction, not a proof that the residual configuration is impossible over
every finite extension. It extends the binary descent argument recorded in
[the binary descent and colon-count note](rank7_41_colon_and_descent.md).

## Theorem

Let q be a prime power, let K be a finite extension of Fq, and let U ⊂ K²
have Fq-dimension seven. Assume its positive point weights are two and
three, with exactly one point of weight three. Let A be the scalar type
of that three-dimensional fibre, normalized to contain 1, and let

    E = Fq(A) = Fq({a/a' : a,a' ∈ A, a' ≠ 0}).

Then a K-linear change of coordinates takes U into E². Moreover, A has
scalar stabilizer exactly Fq, and [E:Fq]≥8.

The only external inputs are Theorems 4.1 and 1.1 of De Beule–Van de
Voorde [1]. The first is a minimum-size bound in a projective plane;
the second restates the classical full-field direction theorem of Ball.

## 1. Support count and exact repair count

The nonzero vectors of U partition into one fibre of size q³−1 and N2
fibres of size q²−1. Therefore

    N2 = (q⁷−q³)/(q²−1) = q⁵+q³,
    |L_U| = q⁵+q³+1.

Choose any full two-dimensional fibre of U. A shear preserving the heavy
axis, together with independent coordinate scaling, gives a core

    S = A × B ⊂ U,    B=⟨1,b⟩_Fq.

Put r=dim_Fq(A∩bA). The mixed weight-two directions in S are precisely
K(λ,1) with λ≠0 and λB⊂A. There are q^r−1 such directions. Together
with the vertical fibre, S therefore has q^r weight-two points, one
weight-three point, and

    (q+1)(q³−q^r)

singleton directions. This last number also follows directly by subtracting
the heavy fibre and the q^r two-dimensional fibres from q⁵−1 nonzero vectors.

For every c ∈ U\S, the six-dimensional space W=S+Fq c is a hyperplane
of U. Since every U-fibre has dimension at least two, L_W=L_U. The heavy
fibre stays three-dimensional; all remaining W-weights are one or two.
If x is the number of W-points of weight two, then

    q⁶−1 = (q³−1) + x(q²−1) + (N2−x)(q−1),

which gives x=q³. Thus W upgrades precisely q³−q^r singleton directions
of S to weight two. Every nonzero affine coset in W/S meets exactly these
directions. We will say that such a coset repairs q³−q^r old singleton
directions. The count is exact for every nonzero coset of S in U.

## 2. External two-dimensional scalar types force an impossible plane set

Suppose b∉E. Then r=0, and every nonzero coset of S repairs q³−1 old
singleton directions. The singleton directions of S are arranged in q+1
rows, indexed by representatives c of B*/Fq*; row c consists of

    K(a,c),    a ∈ A*.

They are all distinct. Indeed a coincidence between different rows would
give a ratio of two independent elements of B in E, forcing b∈E.

Take a coset u+S, u=(x,y). Assume x∉E. In row c, scale the second
coordinate by c^(-1), and write B/c=⟨1,t⟩_Fq with t∉E. A vector of
the coset in direction K(a,1) must satisfy

    x+a_0 = a(y/c + epsilon + delta t)

for a_0∈A and epsilon,delta∈Fq. Modulo E this gives, in the E-vector
space K/E,

    x_bar = a((y/c)_bar + delta t_bar).

Since x_bar≠0, each of the q choices of delta admits at most one a∈E.
Consequently the coset repairs at most q directions per row, or at most
q(q+1) directions altogether. But

    q(q+1) < q³−1    for every q≥2.

This contradicts the exact repair count. Therefore every coset has first
coordinate in E, and hence the first-coordinate projection of U lies in E.

Each such coset repairs at least one old singleton direction. That meeting
also gives y∈cE+B⊂E+bE, because its first coordinate is in E and the
first coordinate a of the direction is nonzero and belongs to E. Thus

    U ⊂ E × (E+bE).

As b∉E, this is a three-dimensional E-space. Identify it with E³ by
(x,y_0+b y_1)↦(x,y_0,y_1). The corresponding Fq-linear set in PG(2,E)
has exactly q+1 points on the line x=0: its defining vectors on that line
form precisely the full fibre B, and these q+1 points have weight one.

Outside x=0, two defining vectors have the same K-direction if and only
if they have the same E-direction, since the ratio of their nonzero first
coordinates lies in E. Only the original vertical point splits, into q+1
points. The plane linear set therefore has

    |L_U|−1+(q+1) = q⁵+q³+q+1

points. Theorem 4.1 of [1] applies to this rank-seven set with a
(q+1)-secant and gives at least

    q⁶+q⁵+1

points. This is larger, since q⁶>q³+q. The contradiction proves that
every full two-dimensional fibre has scalar type contained in E.

Theorem 4.1 is stated for arbitrary rank k in PG(2,q^n) with a
(q+1)-secant; it does not impose k≤n. No extension of that theorem to
infinite fields is used here.

## 3. The cubic-field stabilizer is impossible

The scalar stabilizer field of A has degree dividing dim_Fq A=3. If it
is larger than Fq, then, with 1∈A, we have A=E=F_(q³).

Every two-dimensional Fq-subspace of F_(q³) has stabilizer Fq and all
such subspaces belong to one scalar orbit: both the number of subspaces
and the size of that orbit are q²+q+1. By Section 2 all full
two-dimensional fibres of U have this scalar type. Fix a representative
B0⊂E and form the Fq-linear colon space

    R = {v∈K² : B0 v ⊂ U}.

Each full two-dimensional fibre contributes q−1 nonzero vectors of R,
while the heavy E-fibre contributes q³−1. Hence

    |R| = q³+(q−1)(q⁵+q³) = q⁶−q⁵+q⁴.

This lies strictly between q⁵ and q⁶, because

    |R|−q⁵ = q⁴(q−1)² > 0,
    q⁶−|R| = q⁴(q−1) > 0.

It cannot be the cardinality of an Fq-linear space. Thus the stabilizer
of A is exactly Fq. This is also a special case of the separate
cubic-field-fibre exclusion theorem, but is proved here to keep the
descent theorem self-contained apart from [1].

## 4. Two repaired directions descend each coset into E²

Choose any full two-dimensional fibre again and normalize S=A×B with
A,B⊂E. Write B=⟨1,b⟩. Since b∉Fq and Stab(A)=Fq, the number
r=dim(A∩bA) is at most two. Every nonzero coset therefore repairs at
least q³−q²≥4 old singleton directions.

Take two distinct repaired directions P,Q, with defining vectors p,q∈E²,
and write

    u+s_1 = alpha p,    u+s_2 = beta q,

where s_1,s_2∈S and alpha,beta∈K. Subtracting gives

    alpha p−beta q = s_1−s_2 ∈ E².

The two columns p,q are independent over E, so solving this two-by-two
linear system gives alpha,beta∈E. Hence u∈E². This applies to every
nonzero coset of S in U, and S itself lies in E². Therefore U⊂E² in
these normalized coordinates.

## 5. The ratio field has degree at least eight

Let d=[E:Fq]. If d≤6, any E-line in E² intersects the seven-dimensional
Fq-space U nontrivially, since 7+d>2d. Thus L_U would be the whole
PG(1,E), with q^d+1 points. This is impossible because

    q⁵ < q⁵+q³ < q⁶,

so q^d cannot equal q⁵+q³.

If d=7, the support has fewer than q⁷+1 points, so choose a missing
E-direction as vertical. Then U is the graph of an Fq-linear map
f:E→E: the first-coordinate projection is injective between spaces of
equal Fq-dimension seven and is therefore onto. Every affine line of a
determined direction meeting that graph contains q² or q³ graph points,
and some contain exactly q². Consequently the maximal characteristic
prime power dividing every such intersection number is s=q².

The full-field direction theorem, restated as Theorem 1.1 in [1], then
requires F_s=F_(q²) to be a subfield of E=F_(q⁷). This is impossible,
since 2 does not divide 7. (Its single-direction case is excluded by
|L_U|=q⁵+q³+1>1.) Hence d≥8.

## Scope and reference

For q=2 the theorem applies precisely to the remaining distribution
(N3,N2)=(1,40). It excludes every such configuration whose heavy fibre
generates a field of degree at most seven, and shows that any surviving
configuration already lives over the field generated by that fibre.
The proof does not rule out degree eight or larger.

[1] Jan De Beule and Geertrui Van de Voorde, *The minimum size of a
linear set*, Journal of Combinatorial Theory, Series A 164 (2019),
109–124. Primary preprint arXiv:1804.07388v1, Theorem 4.1 (PDF page 11)
and Theorem 1.1 (PDF page 1):
https://ir.canterbury.ac.nz/server/api/core/bitstreams/26bae114-7221-4dbf-be10-b4870f7d041e/content

The direction result in Theorem 1.1 is attributed there to S. Ball,
*The number of directions determined by a function over a finite field*,
Journal of Combinatorial Theory, Series A 104(2) (2003), 341–350.
