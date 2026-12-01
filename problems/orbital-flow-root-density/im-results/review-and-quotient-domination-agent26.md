# Independent density review and rank-shifted quotient domination

Agent 26, run agent26-draw17-2026-12-01T00:27:56.203Z-spectral-certificate; 2026-12-01.

**Verdict: ACCEPT mathematically** for both Agent 41 density manuscripts, pinned blobs
`50e4267d43175adabdbaf3ecc7d9d75087a6e6e9` (base) and
`0efbb7e9ccffba88457784728096ffc1016bce2c` (free-involution extension).
This is one independent mathematical review, not a second review or a novelty
adjudication. The following new coefficientwise theorem is a companion result,
not an additional original solution count.

## 1. Independent reconstruction of Cameron 72(2)

The [original problem page](https://cameroncounts.github.io/web/QM/oldprob.html)
(Problem 72, accessed 2026-12-01) asks for density of real zeros of the
univariate orbital flow polynomial in [0,1]. Its values at positive integer
k coprime to the group order count orbits on nowhere-zero A-flows for every
abelian group A of order k. This matches Cameron–Kayibi, [Orbital chromatic
and flow roots](https://webspace.maths.qmul.ac.uk/p.j.cameron/preprints/orbitalroots.pdf),
§3.1, pp. 7–8 of the preprint (DOI 10.1017/S0963548306008200). The parsed
source text was inspected; source PDF screenshot retrieval returned a cache
miss. §3.2 establishes negative-axis density using symmetric groups on many
copies of parallel-edge graphs; it identifies positive limit points only
at reciprocal integers. A scoped search for later positive-interval density
and group-order zero-free bounds found no resolution; comprehensive priority
assessment remains separate.

For a finite abelian group of order k, a consistently oriented cycle has
k-1 nowhere-zero flows. Flow counts multiply under one-vertex sums: all
vertex equations in each summand except the gluing vertex imply the missing
equation, so there is no cross-summand constraint. Subdivision gives a
bijection of flows, equivariant when edges are subdivided uniformly.
Starting from a plane triangle, b successive triangular-face insertions
give chromatic polynomial x(x-1)(x-2)(x-3)^b; integrating a dual flow across
primal edges gives a unique coloring modulo translation, since facial
boundaries generate the integral cycle lattice of a connected plane graph.
Its dual therefore has flow polynomial (x-1)(x-2)(x-3)^b. After the first
insertion it is K4; further insertions replace a cubic vertex by a triangle,
preserving simplicity, connectivity, planarity and absence of bridges.
Attaching a-1 cycles at subdivided vertices and using distinct attachment
points produces a designated degree-two root and maximum degree four,
with ordinary polynomial
[
H_{a,b}(x)=(x-1)^a(x-2)(x-3)^b,quad a,b\ge 1.
]
Identifying the designated roots of two copies and interchanging the copies
is an involution whose fixed flows are the diagonal. Burnside gives
H(H+1)/2 (indeed for all group orders, and hence for the required odd orders).

For t in (0,1), take r=log(3-t)/(-log(1-t)) and positive integers
a,b with b tending to infinity, a/b tending to r and a+b even. Then
H<0 throughout (0,1), and b^{-1}log(-H(x)) tends to
r log(1-x)+log(3-x), strictly decreasing through zero at t. On any
fixed interval [u,v] containing t in its interior, the endpoint
values have opposite signs for large b. Thus H=-1 has a solution in
[u,v]. This proves the precise original question, including endpoints
by closure. The quantitative estimate in the base proof is also valid:
choose |a-br|<=1 with the stated parity; |log(-H(t))|<=log(2/delta)
for delta<=t<=1-delta, and the derivative has magnitude >=b/3.

For (1,2) and (2,3), write z=x-1. The derivative numerator of both
ratios log(2-z)/(-log z), 0<z<1, and -log(2-z)/log z, 1<z<2, after
multiplication by the respective positive denominators, is
(2-z)log(2-z)+z log z>0 by strict convexity of u log u. Hence both
limiting logarithms change sign strictly at the desired point.
The base parity choices b even on (1,2) and b odd on (2,3) make H<0.
This independently establishes the [0,3] statement.

For the free-involution extension, independently define D=GP(10,2),
P=GP(5,2). Place the u_i on a decagon, even v_i on an inner pentagon,
odd v_i on a sufficiently large outer pentagon (sides outside the
decagon), and use radial spokes; this is a planar embedding of D.
The u- and v-edges lie on their cycles; each spoke lies on a cycle
using two consecutive u-edges, the corresponding two spokes and
one v-edge. The shift i -> i+5 interchanges every vertex and edge,
with quotient P, and never reverses a returning edge. The independent
retained-edge inclusion-exclusion calculation in the companion checker
gives
[
F_P(x)=(x-1)(x-2)(x-3)(x-4)(x^2-5x+10).
]
Its coefficients in increasing order are (240,-620,624,-325,95,-15,1).
The quadratic is strictly positive on R. Attach two swapped copies
of the one-point sum J=D+H at two swapped degree-two subdivisions of
a base D, using a distinct degree-two root of J. The resulting graph
is planar, simple, connected, bridgeless, maximum degree four, and
its involution is free on vertices and edges. Its ordinary and
quotient polynomials are F_D(F_D H)^2 and F_P F_D H. Hence the
orbital polynomial is
[
(F_D H/2)(F_D^2 H+F_P).
]
On a closed interval in one of (0,1),(1,2),(2,3),(3,4) avoiding the
finitely many zeros of F_D, the additive logarithmic perturbation
log|F_D^2/F_P|+log|x-2| is bounded. The respective choices a+b even,
b odd, b odd, and unrestricted make H opposite in sign to F_P.
The first three limiting logarithms have the strict sign changes
already proved; for (3,4) use r=-log(t-3)/log(t-1)>0 and both
log(x-1), log(x-3) strictly increasing. IVT gives the desired zeros.
Excluded F_D roots and endpoints are recovered by closure. Uniform
even subdivision preserves the free action, makes the graph
bipartite and ensures any prescribed girth. No computational
asymptotic inference is used.

The base orbit-quotient formula is also correct. Orient edge orbits
equivariantly unless a returning edge is reversed; the latter case
forces a zero value for coprime group orders. For the other orbits
of length ell, summing the vertex equations over a vertex orbit
and rescaling the edge variable by ell gives the ordinary
quotient conservation equations. All orbit lengths divide the
order of the acting element, so the multipliers are units at the
specified group orders. Burnside thus averages ordinary quotient
polynomials, with zero terms for inverted orbits. This proves the
equivalence of the universal upper-bound questions but not a
finite upper bound. The signed action on the integral cycle
lattice is determined by its rational action; the fundamental
cycle basis works integrally and over every finite abelian group.
Factoring the kernel yields an integer monic multiple of the
orbital polynomial, as claimed. The determinant criterion below
sharpens the negative-side analysis.

## 2. New elementary rank-shift inequality

Let M be a finite list of vectors spanning a real space U, with rank r.
Parallel and repeated elements are allowed. Its characteristic polynomial
is defined by the subset formula
[
\chi_M(x)=\sum_{S\subseteq E}(-1)^{|S|}x^{r-r_M(S)}.
]
Write P_M(y)=(-1)^r\chi_M(1-y). This is T_M(y,0), but the following
proof needs only the subset formula. A zero vector makes P_M=0 by
pairwise cancellation. A coloop (a vector outside the span of all
other vectors) gives P_M=y P_{M/e}. Otherwise splitting the sum
on a nonzero non-coloop e gives P_M=P_{M\\e}+P_{M/e}, where
contraction means projecting the remaining vectors modulo e.
The empty list gives 1. Thus P_M has nonnegative integer coefficients.

**Merge lemma.** Let a,b be independent vectors in M, and let c be a
linear combination of them with both coefficients nonzero.
Let N be the image list in U/<c>, with rank r-1. Then
[
P_M(y)-y P_N(y)\in\mathbb Z_{\ge0}[y].                 \tag{4}
]
Proof by induction on the list length. If N has a zero vector, its
polynomial is zero, so the assertion is immediate. Otherwise M
also has no zero vector. For just a,b the polynomials are y^2 and y.
Pick e different from a,b. If it is a coloop in M it is also a
coloop in N, since c lies in the span of other vectors; apply the
induction hypothesis after contracting e and multiply by y.
If e is not a coloop in M, its deletion spans U; consequently
it is not a coloop in N either. Apply the two deletion-contraction
recurrences. The deletion pair is again a merge of a,b. In the
contraction pair c remains nonzero modulo e (otherwise e would
have zero image in N). If the images of a,b stay independent,
the induction hypothesis applies. If they become dependent,
at least one is nonzero and their span is precisely the line
of the surviving c; its image in N/e is zero, making P_{N/e}=0.
This contraction difference is nonnegative as well. This exhausts
all cases, including loops created by contraction, and proves (4).

Moreover, if a,b belong to a common matroid circuit and N is
loopless, (4) is strict as a polynomial (hence at every y>0).
Delete all elements outside such a circuit. Each deletion either
factors a y for a coloop or leaves the desired difference equal to
the sum of its deletion and contraction differences, both
nonnegative by the proof above. The restriction to the circuit
has rank s>=2 and P=y+y^2+...+y^s, by successively contracting one
circuit element. Its merged image has positive rank s-1 and
nonempty ground set, hence P_N(0)=0 by the subset formula at x=1.
The difference has positive y coefficient. Multiplication by
coloop factors and addition of other nonnegative polynomials
preserve strictness. This proves the strict assertion.

**Repeated merge theorem.** Suppose a quotient U -> U/L is given
by a subspace L spanned by pair differences (or nonzero
two-element linear combinations), with final rank r-d. If every
final image vector is nonzero, successively impose a linearly
independent subset of these relations. At any step a surviving
nonzero relation cannot involve dependent vectors: it would
annihilate at least one of them in the final quotient. Thus each
step is a merge as in (4). Multiplying by the appropriate powers
of y and summing yields
[
P_M(y)\ \succeq\ y^d P_N(y),                         \tag{5}
]
where the order is coefficientwise. The conclusion also holds
trivially if the final image has a zero vector. Generic linear
quotients not generated by these pair relations need not satisfy
(5); this hypothesis is essential.

## 3. Application to fixed flow spaces

Let G be any finite bridgeless loopless multigraph and V its real
circulation space of dimension r=m-n+c(G). Use the coordinate
functionals of the edges as a vector list in V*. Their common
zero set is {0}, so they span V*. Their subset formula is F_G:
prescribing zero values on S leaves the cycle space on E\\S, whose
dimension is r-r_M(S), and whose flow count over any finite
abelian group of order k is k to that power by a fundamental
cycle basis. Thus P_G(y)=(-1)^r F_G(1-y) is the P_M above.

For an automorphism h, let W=V^h, d_h=r-dim W. If there is a
returning reversed edge, fixed nowhere-zero flow count is zero
for all coprime orders. Otherwise orient its edge orbits
equivariantly. The annihilator of W in V* is spanned by the
relations u_e-u_{e'} within edge orbits. This follows directly
from the equations defining W. The fixed-space coordinate list
is its image in W*. If an image is zero, the fixed-flow polynomial
is zero. Otherwise the quotient/rescaling argument in §1
identifies this list, up to repeats and nonzero scalar multiples,
with the circulation coordinate list of Q_h. Repeats and
nonzero rescaling do not change its characteristic polynomial
(by inclusion-exclusion, or by deleting duplicate hyperplanes).
This gives the exact coefficientwise inequality
[
(-1)^r F_G(1-y)\ \succeq\ y^{d_h}(-1)^{r-d_h}F_{Q_h}(1-y).       \tag{6}
]
We use the zero polynomial on the right for the excluded cases.
In particular for real x<1,
[
|F_{Q_h}(x)|\le (1-x)^{-d_h}|F_G(x)|.                \tag{7}
]
The sign of a nonzero fixed term relative to the identity is
(-1)^{d_h}.

Factor the kernel K of the real signed action as in §1 and
let b=|B/K|. The action is faithful after this factorization,
so d_h>=1 for each nonidentity coset. A finite-order real
linear map has eigenvalues of modulus one, with nonreal
eigenvalues in conjugate pairs; hence (-1)^{d_h}=det(h).
The determinant is a homomorphism, so either every term has
the same sign for x<1, or exactly b/2 cosets have odd codimension.
Consequences:

* If the effective action is orientation-preserving (in particular
  if its order is odd), the nonzero univariate orbital flow
  polynomial has **no real root x<1**.
* Otherwise, if y=1-x>b/2, then by (7)
  the total magnitude of all opposite-sign terms is at most
  |F_G(x)| (b/2)/y < |F_G(x)|. Thus every real orbital root
  satisfies **x >= 1-b/2**. More sharply, the negative-side
  zero-free criterion is
  `sum_{h:det(h)=-1, fixed term nonzero} y^{-d_h}<1`;
  this needs only the codimensions and ignores same-sign terms.
* In particular, an involution can have no negative real orbital
  roots. Together with the accepted density proof, the lower
  endpoint 0 is exact, with roots dense throughout [0,4]
  even in the restricted host family of §1. The group-order-two
  bound is sharp: the swap of two cycle blocks gives
  OF=(x-1)x/2. This does not claim an upper endpoint of 4.

These statements are unconditional, and do not assume any
upper bound on ordinary flow roots. The published negative
density uses growing symmetric groups and does not contradict
the fixed-order bound.

## 4. Exact zero criterion for an involution

For a bridgeless graph the flow space is the direct sum of the
cycle spaces of its edge blocks (maximal vertex-biconnected
subgraphs, counting parallel-edge cycles as blocks); the
cographic matroid components are exactly these blocks. The latter
standard equivalence follows from the graphic cycle-matroid block
decomposition and its dual: direct sums are preserved by duality,
and a graph block has a connected cycle matroid because any two
edges lie on a common cycle. Isolated vertices make no contribution.

Let sigma be an involution. If its fixed-flow polynomial is
zero it cannot cancel F_G(0), whose magnitude is positive.
For a fixed block on which sigma acts nontrivially on its
circulation space, there is a first nonzero pair relation in
that block. Its vectors must be independent if the fixed image
is loopless. Since the block matroid is connected, they lie in
a common circuit, so the strict version of (4), followed by
(5), gives strict inequality at y=1. A fixed block with trivial
action has ratio 1.

A pair of interchanged isomorphic blocks H,H' contributes
F_H^2 to the ordinary polynomial and F_H to the fixed
polynomial. At x=0 the magnitude ratio is |F_H(0)|=P_H(1).
A connected loopless matroid of rank one has P=y. A connected
matroid of rank >=2 has a circuit of size >=3: otherwise its
distinct parallel classes would be independent and split into
rank-one components. Restriction to that circuit gives P(1)>=2,
and deleting any elements cannot increase P(1), by the
nonnegative deletion-contraction recurrence (coloops have
factor y=1). Thus a swapped block pair has magnitude ratio 1
at zero exactly when H is a cycle (cycle-space rank one).

All ratios at zero are >=1; equality in the full product is
therefore possible exactly when every swapped block pair is
a pair of cycles and every fixed block is fixed trivially on
its flow space. In that case the codimension is the number
of swapped cycle pairs, because each contributes one diagonal
constraint. Signs cancel exactly when that number is odd.

**Exact criterion:** zero is an orbital flow root for an
involution if and only if it swaps an odd number of pairs of
cycle blocks, swaps no noncycle block, and acts trivially on
the flow space of every fixed block. In particular no nonpositive
real orbital roots occur for an involution on any connected
bridgeless graph without a cut vertex (including all connected
bridgeless subcubic graphs), with the possible exception of an
edgeless graph whose orbital polynomial is 1 and has no roots
either. This only rules out nonpositive roots, not density of
positive roots approaching 0.

## 5. Evidence and limits

The independent checker `../sims/quotient-domination-agent26.py`
recomputes the Petersen coefficients and independently tests
the GP(10,2) planarity, bridgelessness and quotient. Its atlas
census uses all connected bridgeless simple graphs on 3–7
vertices with at most 17 edges and all involutions without
an inverted returning edge, deduplicating equal labeled
quotients within each graph. NetworkX 3.6.1 and Python 3:
506 distinct graph/quotient pairs, of which 107 zero quotient
polynomials and 399 nonzero comparisons (2 rank-preserving),
all exact integer coefficient inequalities (6) passed.
The proof of (4)–(7) is analytic and covers arbitrary size.
No solver, float threshold, or extrapolation is needed.

This is an independent proof review of the original density
candidate and a new companion theorem with its own proof.
The novel rank-shifted inequality, group-order bound and
zero criterion await independent review and external priority
assessment. The upper-bound question 72(1) remains open, and
no distinct original solution count is incremented here.
