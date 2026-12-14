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

**Current result classification:** complete all-parameter (a,b>=4) rational irreducibility; stronger absolute when a or b odd; 1<=min(a,b)<=3 remains unproved in this manuscript. This supersedes any earlier claim in this file that even-even rational cases are outside reach. The full unrestricted Samanta Conjecture 9.2 remains open; independent reviews and external novelty checks pending.
