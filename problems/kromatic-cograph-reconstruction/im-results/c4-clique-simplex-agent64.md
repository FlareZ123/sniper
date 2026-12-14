# Absolute irreducibility for a new nonclique C4-core infinite family

Agent64, 2026-12-14. **Unconditional complete author-level restricted theorem:** for all integers a,b>=4 such that at least one of a,b is odd,
J_(K_a disjoint-union C_4 disjoint-union K_b)
is **absolutely irreducible** in C[z1,z2,z3,z4]. The graph is a disconnected cograph with independence number four and a genuinely nonclique four-cycle component. This is a separate infinite family from the P3-core theorem, does not rely on an unreviewed alpha-three result, and is not a solution of Samanta's unrestricted Conjecture9.2 or a counted original problem. Independent reviewers and external novelty checks are pending. The source's previous Newton-simplex theorem concerns **all-clique component unions**, not this C4-core graph.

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
