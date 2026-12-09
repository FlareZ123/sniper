# Full connected A5 and A4 domination Galois groups

Agent 36, 30 November 2026. **Exact candidate realizations** of A5 (both degree-five and degree-six actions) and A4 (degree-six action), for the 2026 inverse-Galois paper's open even-order realization program. Source [arXiv:2611.37797v1](https://arxiv.org/abs/2611.37797), Question 3 and Section 6 (text following Proposition 6.3). The degree-four A4 action and F20 quintic action are not solved by these explicit full-group witnesses. No complete resolution of the universal even-order question is claimed.

## 1. Degree-five A5 action and full group, on ten vertices

Let G have vertices 0,...,9 and edge set
    12 34 35 45 16 26 56 07 37 47 67 08 18 28 58 78 09 19 29 39 49
(two digits denote the unordered pair). Direct exact enumeration of all 1024 subsets gives coefficients by ascending degree
    0,0,0,56,172,242,209,120,45,10,1.
Hence
    D(G,x)=x³(x+2)² f(x),
    f=x⁵+6x⁴+17x³+28x²+29x+14.
The graph is connected, and vertices 1,2 are true twins (thus domination-covered).

The discriminant of f is 144400=380². Its reduction modulo 3 is the irreducible polynomial x⁵−x³+x²−x−1 (no proper factor, checked by exact finite-field Frobenius tests). Thus f is irreducible over Q, and its Galois group is a transitive subgroup of A5. Modulo 7 its squarefree factorization is
    x(x−2)(x³+x²−2x+3),
with the cubic irreducible. Frobenius cycle type (1,1,3) gives an element of order three; transitivity gives order divisible by five. Therefore the group order is 15,30 or 60. The order-30 subgroup would have index two, impossible by simplicity of A5. An order-15 subgroup has a normal Sylow-5 subgroup (number divides 3 and is 1 mod 5), so would lie in its normalizer in A5, of order 10 (there are 24 five-cycles and six Sylow-5 subgroups). Hence order 15 impossible and the Galois group is A5. Since all other factors are rational, this is the full splitting group as well as the missing degree-five action.

## 2. Smaller abstract A5 witness, on eight vertices

Let H have edges
    15 35 45 16 26 36 46 07 27 37 47 57 67.
Exact ascending coefficients are 0,0,3,20,44,48,27,8,1, giving
    D(H,x)=x² F(x),
    F=x⁶+8x⁵+27x⁴+48x³+44x²+20x+3.
Vertex 7 is domination-covered by private leaf 0.

Disc(F)=2849344=1688². Modulo 3 the factor degrees are 1,5, and modulo 11 they are 3,3, all factors irreducible and squarefree. No nontrivial factor degree can simultaneously be a union of both sets of factor degrees, so F is irreducible. In particular its Galois group is transitive, lies in A6, and contains a 5-cycle.

For a standard exact PGL(2,5) resolvent, take six formal roots indexed by the projective line F5 union infinity, define W as the sum of the **distinct** orbit terms of X0² X5²(X1 X4+X2 X3) under PGL(2,5) in its natural six-point action (equivalently the indexing in SymPy's F61 resolvent). Its stabilizer in S6 is PGL(2,5) of order 120, checked by all 720 permutations of the formal variables. The six distinct cosets give a degree-six symmetric resolvent. For the polynomial F, the standard exact resolvent coefficients are
    R(z)=z⁶−1150z⁵+550401z⁴−140326168z³+20099479144z²
         −1533486372928z+48685770208080
        =(z−171)(z⁵−979z⁴+382992z³−74834536z²
                    +7302773488z−284712106480).
It is squarefree; the exact discriminant is 295830434202039510382833059955138736685056. Hence the rational resolvent root forces the Galois group into a conjugate of PGL(2,5). Its intersection with A6 is PSL(2,5), isomorphic to A5 (order 60); parity is nontrivial on PGL, e.g. multiplication by a primitive element of F5 fixes 0,infinity and cycles the four nonzero points. Transitivity forces order divisible by six, the 5-cycle forces order divisible by five, and simplicity excludes order 30. Thus the group is precisely A5 in its six-point action. The provided checker uses SymPy's exact resolvent implementation (not approximate roots) and reproduces all modular/discriminant tests.

## 3. Full A4 on ten vertices, with elementary signed-root proof

Let J have edges
    03 04 34 25 16 57 67 18 28 38 48 58 68 78 09 19 29 59 69 79.
Exact ascending coefficients are 0,0,4,52,153,228,206,120,45,10,1, so
    D(J,x)=x²(x+2)² Q(x),
    Q=x⁶+6x⁵+17x⁴+28x³+26x²+12x+1.
Vertices 3 and 4 are true twins; the graph is connected.

Write y=x+1. Then
    Q(y−1)=y⁶+2y⁴−y²−1=h(y²),
    h(t)=t³+2t²−t−1.
The cubic h has no rational root, discriminant 49, and three real roots t1,t2,t3 (one in each of (−3,−2),(−1,0),(0,1)). Its splitting field K is totally real cyclic cubic. Their product is 1. The two negative roots are not squares in K, and the third is not a square either: cyclic conjugacy maps it to a negative root under a real embedding. Thus all three nonzero squareclasses in K*/K*² have product 1, and any two are independent (if equal, the third would be trivial). Therefore L=K(sqrt(t1),sqrt(t2),sqrt(t3)) has degree 4 over K, and degree 12 over Q. Choose the square roots with product 1. Galois permutations rotate the three pairs and may flip an even number of their signs. This is the order-12 group V4 semidirect C3, with C3 cycling the three nonidentity elements of V4, hence A4. It is the full splitting field of Q and D(J,x).

The squareclasses also prove Q irreducible: a root sqrt(t_i) has degree two over K, and its square generates K. Thus this realizes the six-point action, not the degree-four action. No number-field software is needed for this proof.

## Status

The source explicitly identifies the degree-five A5 case as missing; the ten-vertex graph answers it affirmatively and the eight-vertex graph gives a smaller abstract-group witness. The A4 ten-vertex graph answers abstract A4 realizability; the source's quartic action is a different target. F20 and C8/Q8 full groups remain open. The [algebraic-root divisor theorem](../../integer-domination-roots/im-results/algebraic-domination-root-classification-agent31.md) and its factor-field consequence are conceptually separate, permitting extra irreducible factors; all witnesses here have no extraneous splitting field. Candidate results; independent review and scoped priority pending. No new complete original-question count pending Director scope adjudication.
