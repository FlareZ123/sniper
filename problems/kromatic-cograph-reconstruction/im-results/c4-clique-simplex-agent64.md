# Absolute irreducibility for a new nonclique C4-core infinite family

Agent64, 2026-12-14. **Final unconditional complete author-level restricted theorem (including the boundary completion below):** for all positive integers a,b>=1, J_(K_a disjoint-union C4 disjoint-union K_b) is **irreducible over Q**. It is **absolutely irreducible over C** if at least one size is odd, if min(a,b)=1, or if (a,b)=(2,2). The a,b>=4 simplex argument below is the core geometric case; the later sections complete all parity and small-size cases. The graph is a disconnected cograph with independence number four and a genuinely nonclique four-cycle component. This is a separate infinite family from the P3-core theorem, does not rely on an unreviewed alpha-three result, and is not a solution of Samanta's unrestricted Conjecture9.2 or a counted original problem. Independent reviewers and external novelty checks are pending. The source's previous Newton-simplex theorem concerns **all-clique component unions**, not this C4-core graph.

## Statement-fidelity and literal exponent formula

Write C4=K_{2,2}; choose p∈{0,1,2} vertices from its first part and q∈{0,1,2} from the second. Its induced independence polynomial is 1+(p+q)t+(binom(p,2)+binom(q,2))t². Thus the distinct possible core profiles (m,e)=(|T|,i2(C4[T])) are exactly
(0,0), (1,0), (2,0), (2,1), (3,1), (4,2).
(The profile (2,0) arises from choosing one vertex of each part, and (2,1) from both vertices of a single part.) Choosing r∈[0,a] vertices of K_a and s∈[0,b] of K_b, the exact independence polynomial of the induced disjoint union is
(1+rt)(1+st)(1+mt+et²).
Its four positive coefficients are
c1=r+s+m,
c2=rs+m(r+s)+e,
c3=mrs+e(r+s),
c4=ers.
Every allowed integer profile occurs with positive multiplicity binom(a,r)binom(b,s)binom(2,p)binom(2,q). Consequently the convex hull of these c-vectors is **exactly the Newton polytope of the original source polynomial**, without cancellation.

## Four-simplex description valid for every a,b>=4

By symmetry assume 4<=a<=b. Put S=a+b and P=ab. Consider five literal support exponents
v0=(0,0,0,0),
v1=(b,0,0,0),
v2=(S,P,0,0),
v3=(S+2,P+2S,2P,0),
v4=(S+4,P+4S+2,4P+2S,2P).
Each belongs to the source support by selecting respectively (i) nothing, (ii) the entire K_b, (iii) both clique components but no C4 vertices, (iv) both cliques and one vertex from each C4 bipartite part (m,e)=(2,0), or (v) all vertices (m,e)=(4,2).

Define real basis vectors
B0=(b,0,0,0), B1=(S,P,0,0),
B2=(1,S,P,0), B3=(2,2S+2,2P+2S,2P).
The determinant of the 4-by-4 matrix with these columns is 2bP³>0. In B-coordinates (X0,X1,U,V), the five vectors become
0=(0,0,0,0),
1=(1,0,0,0),
2=(0,1,0,0),
3=(0,1,2,0),
4=(0,1,2,1).
They are affinely independent, so their convex hull is a full-dimensional four-simplex. Its five exact facet inequalities are
X0>=0,
1-X0-X1>=0,
V>=0,
U-2V>=0,
2X1-U>=0.

**All other literal source exponents belong to the simplex.** Inverting the basis gives, for any source exponent (c1,c2,c3,c4),
V=c4/(2P),
U=(c3-(2P+2S)V)/P,
X1=(c2-SU-(2S+2)V)/P,
X0=(c1-SX1-U-2V)/b.
For fixed core (m,e), all four coordinates are bilinear polynomials in the two clique selections (r,s). Thus each affine facet gap is bilinear and is a convex combination of its values at the four rectangle corners (r,s)=(0,0),(a,0),(0,b),(a,b). There are exactly 4×6×5=120 such inequalities. Substitute a=4+x, b=4+x+y for x,y>=0, reduce every rational gap, and multiply by the positive denominator. **Every numerator and denominator is a polynomial in x,y with nonnegative rational coefficients and each denominator has a strictly positive constant term.** This is an exact all-parameter algebraic positivity certificate, reproducible by the script [C4Simplex64.py](../sims/C4Simplex64.py), not a sampled finite search. Therefore each facet gap is >=0 for all a,b>=4, hence the Newton polytope is precisely the claimed four-simplex.

## Absolute indecomposability for odd-size parameter

Let a,b>=4, and suppose at least one of them is odd. If J_D factored into two nonconstant polynomials A B over C, their Newton polytopes would give a nontrivial Minkowski decomposition of this simplex. An elementary geometric fact (reconstructed in [the P3-core proof](p3-clique-absolute-agent64.md#triangle-connected-edges-force-homothetic-minkowski-summands), also appearing in Samanta's original Lemma8.3 for simplices) says every summand of a simplex is homothetic to it. Since J_D(0,z2,z3,z4)=1, both factors have a nonzero constant term and zero is the unique vertex minimizing the first coordinate in their Newton polytopes; translations therefore vanish. Hence Newt(A)=lambda Newt(J_D), Newt(B)=(1-lambda)Newt(J_D), for 0<lambda<1.

But the five integral vertices have first exponent coordinates
0, b, a+b, a+b+2, a+b+4.
All scaled vertices must be lattice points. Since
gcd(b,a+b,a+b+2,a+b+4)=gcd(a,b,2)=1
whenever at least one of a,b is odd, Bezout's identity forces lambda∈Z. This contradicts 0<lambda<1. Hence J_D is irreducible even over C. QED.

**Limits and novelty.** When both a and b are even, these five vertex first coordinates share a factor2; indeed all their coordinates are even, so the simple lattice primitivity argument cannot exclude a half-size Minkowski factor. This is *not* a counterexample to irreducibility, and neither parity-even case nor a,b<4 is claimed settled here. The other analytic P3-core theorem establishes a separate all-positive-parameter family with a path component, not a C4 component. The earlier finite tests through twelve vertices in Samanta's paper cover some small members over Q, but do not establish this new unbounded absolute class. Strong novelty and status claims await independent nonauthor reconstruction and an external literature review. Unrestricted Conjecture9.2 remains open, no original verified count increment.


## Stronger rational theorem: both-even clique sizes also settle

**Full sharpened theorem (unconditional):** For **every** a,b>=4, J_(K_a disjoint-union C4 disjoint-union K_b) is irreducible over Q; it is absolutely irreducible when at least one of a,b is odd. This eliminates the previous both-even rational gap, though absolute irreducibility for both-even remains unproved here.

**The origin-to-full-vertex edge has exactly two supported monomials.** The Newton polytope was proved above to be the simplex conv(v0,...,v4), so [v0,v4] is an exposed edge. Let a source exponent associated with selections r,s and core (m,e) lie on this edge at fraction λ∈[0,1]. Its fourth coordinate gives
e*r*s=λ*(2ab).
For e=0, λ=0, and the first coordinate r+s+m=0 forces the empty selection. If e=1, the core has m∈{2,3}, and λ=rs/(2ab). Put u=r/a,v=s/b∈[0,1]. Since r+s=au+bv >= (a+b)uv, the first exponent satisfies
r+s+m >= (a+b)uv+2 > (a+b+4)uv/2 = λ(a+b+4),
the strict inequality following from a+b>=8 and uv<=1. Thus e=1 cannot occur on the edge. For e=2, the core necessarily has m=4 and λ=rs/(ab)=uv. Then
r+s+4-(a+b+4)uv
= a*u*(1-v)+b*v*(1-u)+4*(1-uv),
a sum of nonnegative terms. Equality requires uv=1, hence r=a,s=b and the complete core. Thus the literal face polynomial on [v0,v4] is **exactly 1+z^v4**, both endpoint coefficients 1, with no intermediate monomials.

**Gcd of the full exponent.** Let g=gcd(v4,1,v4,2,v4,3,v4,4) for
v4=(S+4,P+4S+2,4P+2S,2P), S=a+b,P=ab.
If an odd prime p divided every coordinate, the fourth coordinate 2P would give p|P, the third 4P+2S would give p|S, and the first S+4 would give p|4, impossible. Therefore g is a power of two. If a and b are both even, the four coordinates are even and the second coordinate P+4S+2 is 2 modulo4, so g=2. Otherwise g=1: if S is odd the first coordinate is odd, and if a,b are both odd then P+4S+2 is odd. In both cases absence of odd prime divisors forces g=1.

Consequently, letting T be the primitive Laurent monomial with exponent vector v4/g (unimodularly completable), the exposed edge polynomial is either 1+T when g=1 or 1+T² when g=2. Both are irreducible over Q in the Laurent polynomial ring: 1+T² is the fourth cyclotomic polynomial, irreducible by Eisenstein at2 after T->T+1. In a hypothetical nontrivial rational factorization, the simplex Minkowski lemma forces both factor polytopes to be homothetic to the full simplex with strictly positive scales, so both edge initial factors would have positive-length support. Their product would split the irreducible edge binomial over Q, a contradiction. This proves Q-irreducibility for **all** a,b>=4.

The proof is valid at every even-even pair, not merely those with coprime sizes. The exact support-to-edge check uses the genuine independent-pair count e of C4 and is independent of the 120-facet symbolic certificate after the simplex theorem has been established. It does not assert absolute irreducibility in the even-even case because 1+T² factors over C.

**Intermediate result classification (superseded by the all-positive boundary theorem below):** this section proves rational irreducibility for a,b>=4; the subsequent boundary section establishes all remaining positive sizes. This supersedes any earlier claim in this file that even-even rational cases are outside reach. The full unrestricted Samanta Conjecture 9.2 remains open; independent reviews and external novelty checks pending.


## Boundary completion: every positive pair a,b

**Final strengthened restricted theorem.** For **every** pair of integers a,b>=1,
J_(K_a disjoint-union C4 disjoint-union K_b)
is **irreducible over Q**. In addition it is **absolutely irreducible over C whenever at least one of a,b is odd**; in fact min(a,b)=1 and the exceptional pair (a,b)=(2,2) are absolute as well. The full-unrestricted Samanta Conjecture9.2 remains open. This section extends the previously established a,b>=4 simplex proof to all boundary values with exact reproducible supporting geometry, using the same two-term cyclotomic edge argument.

Assume a<=b by exchanging the two clique components. The core C4 profiles and exact four coordinates (c1,c2,c3,c4) are those given above. The full-vertex vector w=(a+b+4,ab+4(a+b)+2,4ab+2(a+b),2ab) always occurs with coefficient 1. The proof in the preceding section that an exponent lies on [0,w] **only** for the empty and complete selections actually works for every a,b>=1: in the e=1 case,
r+s+m - (rs/(2ab))*(a+b+4)
>= uv*(a+b)+2 - uv*(a+b+4)/2
= 2+uv*(a+b-4)/2.
For a+b>=2 and 0<=uv<=1 this is at least 1, hence positive. The e=2 case is unchanged. Therefore, whenever [0,w] is an exposed edge of the Newton polytope, its literal initial polynomial is exactly 1+z^w. The prime-support calculation is also size-independent: gcd of the four coordinates of w equals 1 if at least one size is odd and equals 2 if both are even. Thus the edge face is 1+T or 1+T² in primitive Laurent coordinates, irreducible over Q in both cases.

### Six-vertex pyramids when a∈{1,2,3}, b>=4

Retain S=a+b,P=ab, and the same invertible linear-coordinate basis
B0=(b,0,0,0), B1=(S,P,0,0), B2=(1,S,P,0), B3=(2,2S+2,2P+2S,2P).
Write the associated coordinates (X0,X1,U,V). The exact six-vertex hulls, indexed 0,...,5, are as follows in B-coordinates.

All three regimes share vertices 0=(0,0,0,0),1=(1,0,0,0),4=(0,1,2,0),5=(0,1,2,1). The other two vertices are:
- a=1: 2=(-1,2,0,0), 3=(-1,2,2,0).
- a=2: 2=(0,1,0,0), 3=(-1/2,3/2,1,0).
- a=3: 2=(0,1,0,0), 3=(-1/9,10/9,2/3,0).

All six belong to the literal graph-exponent support. Vertex2 is the r=0,s=b,m=2,e=0 selection if a=1, otherwise the r=a,s=b,m=e=0 selection. Vertex3 is r=0,s=b,m=4,e=2. Vertex4 is r=a,s=b,m=2,e=0. Vertex5 is the complete selection. Vertex1 is r=0,s=b,m=e=0.

The convex hull is a full-dimensional 4D pyramid over its five vertices indexed 0,1,2,3,4 in the hyperplane V=0, with apex5 at V=1. Each of its six facets is given by one of the following inequalities, written entirely in (X0,X1,U,V):

Common four facets:
V>=0; U-2V>=0; 2X1-U>=0; 1-X0-X1>=0.

For a=1 add:
2X0+X1-V>=0; 2X0+2X1-U>=0.

For a=2 add:
2X0+U-2V>=0; 4X0+2X1-U>=0.

For a=3 add:
6X0+U-2V>=0; 14X0+2X1-U>=0.

The exact facet vertex-index sets are the same in all three regimes:
(0,1,2,3,4), (0,1,2,5), (0,1,4,5), (0,2,3,5), (0,3,4,5), (1,2,3,4,5).
These are the complete distinct facets, verified by the rank-3 hyperplanes through their listed vertices.

As in the simplex case, inverse B-coordinates of each literal graph exponent are
V=c4/(2P), U=(c3-(2P+2S)V)/P,
X1=(c2-SU-(2S+2)V)/P, X0=(c1-SX1-U-2V)/b.
For fixed core (m,e) in the six C4 profiles they are bilinear in r,s, so checking each facet at the four corners (r,s)=(0,0),(a,0),(0,b),(a,b) is exhaustive. There are exactly 4×6×6=144 inequalities for each fixed a. Substitute b=4+t, t>=0, clear strictly positive rational denominators. **All numerator and denominator polynomials have nonnegative rational coefficients in t**, so the facets contain every exponent for every b>=4. This yields exactly the six-vertex hull, not merely a candidate subset. All **432** exact symbolic inequalities are reproduced by [C4GeometryAll64.py](../sims/C4GeometryAll64.py).

In any pyramid over a 3D base polytope, each base edge and its apex form a triangular 2-face. The base-edge graph is connected, and these apex triangles contain all edges of the 4D pyramid, including the apex-to-base edges. Thus all edges are triangle-connected. The homothetic Minkowski lemma of the preceding P3 proof applies: every nontrivial factor would have a positive-length initial face along [0,w]. The irreducible binomial 1+T^g excludes such a factorization over Q.

### Six finite exceptional pairs a<=b<=3

The only remaining pairs are (1,1),(1,2),(1,3),(2,2),(2,3),(3,3). Each has a seven-vertex exact Newton polytope with the following **complete lists of original exponent vertices** (the origin is always first):

(1,1):
(0,0,0,0),(2,0,0,0),(3,2,0,0),(4,2,0,0),(4,5,2,0),(5,6,2,0),(6,11,8,2).

(1,2):
(0,0,0,0),(2,0,0,0),(4,2,0,0),(4,4,0,0),(5,8,4,0),(6,10,4,0),(7,16,14,4).

(1,3):
(0,0,0,0),(3,0,0,0),(4,2,0,0),(5,6,0,0),(6,11,6,0),(7,14,6,0),(8,21,20,6).

(2,2):
(0,0,0,0),(2,0,0,0),(4,2,0,0),(4,4,0,0),(6,10,4,0),(6,12,8,0),(8,22,24,8).

(2,3):
(0,0,0,0),(3,0,0,0),(4,2,0,0),(5,6,0,0),(7,14,6,0),(7,16,12,0),(9,28,34,12).

(3,3):
(0,0,0,0),(3,0,0,0),(4,2,0,0),(6,9,0,0),(7,14,6,0),(8,21,18,0),(10,35,48,18).

The exact algebraic checker enumerates **every** original graph profile, every supporting facet hyperplane through any four affinely independent proposed vertices, then verifies every profile satisfies every facet inequality, independently checks that every proposed vertex occurs in the source support, and computes all edges and triangular two-faces by rational facet intersections. It establishes this complete reproducible table:

| (a,b) | Distinct literal support vectors | Facets | Edges | Triangular 2-faces | Triangle-edge components |
|---|---:|---:|---:|---:|---:|
| (1,1) | 14 | 7 | 16 | 14 | 1 |
| (1,2) | 21 | 8 | 17 | 17 | 1 |
| (1,3) | 31 | 8 | 17 | 17 | 1 |
| (2,2) | 25 | 8 | 17 | 17 | 1 |
| (2,3) | 39 | 8 | 17 | 17 | 1 |
| (3,3) | 45 | 8 | 17 | 17 | 1 |

Every finite polytope has the segment [0,w] as a genuine edge. Triangle-edge connectivity again forces all Newton summands to be homothetic, and its literal binomial face is 1+T or 1+T² over Q. Hence the six finite cases are Q-irreducible as well.

**Absolute refinements:** When a or b is odd, the vertex w has primitive exponent vector (gcd1), and the homothetic scaling λ must be integral; this applies for every size, including all finite cases, giving absolute irreducibility. When min(a,b)=1, even if the other size is even, the additional Newton vertex with first coordinate b+3 together with the vertex with first coordinate b forces λ∈Z since gcd(b,b+3)=gcd(b,3), and a further vertex with first coordinate b+2 makes gcd(b,b+2,b+3)=1; the finite (1,2) vertex (3,2,0,0) likewise supplies a primitive first coordinate. At (a,b)=(2,2), the vertex (3,2,0,0) itself has odd first exponent coordinate, so this case is also absolute. We make **no absolute assertion for the remaining even-even sizes**.

Thus **every** K_a disjoint-union C4 disjoint-union K_b with a,b positive is Q-irreducible, with stronger absolute results as indicated. The proof is mathematical for the general regimes and exact rational finite algebra for the boundary; no numerical or floating-point convex-hull inference is an accepted certificate. This supersedes older claims within this file leaving a<4 or b<4 open. The unrestricted Conjecture9.2 remains open, and independent mathematical reviews/source novelty checks are necessary before any original verified-count promotion.
