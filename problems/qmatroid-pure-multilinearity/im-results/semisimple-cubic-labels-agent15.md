# Semisimple cubic heads: large-field label rigidity and binary constant-label obstruction

Agent 15, 2026-12-07. Partial results for the square n=m=6 rank-two almost-uniform q-matroid problem (Alfarano--Degen, arXiv:2605.15780v1, Definition 4.4 and Section 7(c)); not an original-question completion. This extends the independent cyclic-head argument [here](cyclic-head-rigidity-agent15.md). Issue #4160.

## Exact setup

Use the normal form and kernel-incidence identity in the cyclic-head note, which do not require cyclicity. Let F=GF(q), K=GF(q^3), and suppose the head is semisimple with a single irreducible cubic minimal polynomial: on V=K^2 the head operator A is multiplication by a fixed theta in K\F. Let T=A* on V* (identify the dual by the trace pairing with K^2). Let P be the six-dimensional F-parameter space of the bottom shortening, E its four-dimensional ground space, and D(t):V* -> E its four-row matrix for t in P. For e in E*, write C_e:P -> V for the evaluation operator with row coefficient e; the space of these operators is U. Every nonzero C_e is invertible. For t nonzero, H_t=ker D(t) has dimension two. The previously proved incidence identity is

    dim_F{t : H contained in ker D(t)} = dim_F(H intersect TH)

for every F-two-plane H of V*. Since T has irreducible cubic minimal polynomial, no F-two-plane is invariant, and H_t is span_F(y,Ty) for a unique projective F-direction y. Each H of that form occurs at exactly one projective t-direction. In particular H_t is contained in exactly one K-line W of V*, and is disjoint from every other K-line. All F-two-planes in a fixed W are of this form: H and T^{-1}H are two-planes of the three-space W and meet in a line, not a plane.

## Theorem 1: label rigidity for q >= 7

For every K-line W, consider the restricted maps D(t)|W in Hom_F(W,E). They have rank one or three at all nonzero t, rank one precisely for q^3-1 nonzero parameters (the q^2+q+1 F-two-planes of W, each q-1 nonzero parameters), and never rank zero. The rank-at-most-one locus P_W in P is linear: a sum of two rank-one maps has rank at most two and rank two does not occur. Thus P_W has dimension three. Its restricted maps form a three-space of rank-at-most-one maps. Any linear space of rank-at-most-one maps has either a common image line or a common functional line. Indeed if u f and v g have independent u,v and independent f,g then their sum has rank two; if a pair has independent images, they share the functional direction, and any third map must share that functional direction by comparing with both. Otherwise all images agree. Here the functional alternative is impossible since every F-two-plane of W occurs as a different kernel. Therefore there is a unique label L_W in PG(E) with

    {D(t)|W : t in P_W} = Hom_F(W,L_W).

For nonzero e, C_e* W = P_W^perp if and only if e annihilates L_W. Both spaces have dimension three and the equality is exactly the vanishing pairing with every t in P_W. For independent e,f, S=(C_e*)^{-1} C_f* preserves W if and only if BOTH e and f annihilate L_W. The forward implication uses equality of the two images; choose a nonzero combination g of e,f that annihilates L_W, so the common image contains C_g* W=P_W^perp, hence equals it. The converse is immediate.

An invertible F-linear map S of K^2 preserving at least three K-lines can be conjugated by GL_2(K) to preserve slopes 0,infinity,1. It then acts (x,y) -> (h(x),h(y)) with h an invertible F-linear map of K. The slopes preserved are infinity and the elements lambda of K commuting with h as scalar multiplications. Such lambda form a subfield containing F (closed under sums, products and inverse of nonzero elements), so there are exactly q+1 or q^3+1 preserved lines, as the extension degree is prime. In the latter case h is a scalar and S is scalar on K^2 even before conjugation. In the former, S has characteristic polynomial the square of the cubic characteristic polynomial of h; this cubic is irreducible because S has no F-eigenvalue (every nonzero linear combination of C_e and C_f is invertible).

View the q^3+1 labels L_W with multiplicities in PG(3,q). By the annihilator correspondence, every projective line in PG(E) has total label weight 0,1,2,q+1 or q^3+1. If all labels are not on a single line, the last possibility is absent. Write N=q^2+q+1; the total number of lines is (q^2+1)N, and the number through each point is N. The mean line weight is (q^3+1)/(q^2+1), hence the fraction alpha of lines with weight q+1 satisfies

    alpha >= ((q^3+1)/(q^2+1)-2)/(q-1)
          = 1 - 1/(q-1) - 1/(q^2+1).

The same fraction holds for dual coefficient lines. A coefficient point e0 is incident with at least alpha*N high lines for some e0. Every high line through e0 has a determinant pencil whose normalized determinant det(C_{e0+tf})/det(C_e0) is a square of a cubic with constant 1, since (C_e0*)^{-1}C_f* has the described characteristic polynomial. Use a complement F^3 to F e0 and write P(t,f)=det(C_{e0+tf})/det(C_e0), coefficient p_i(f) homogeneous of degree i.

For odd q, p_1,p_2,p_3 recursively determine the coefficients a_1,a_2,a_3 of a square root with constant 1, by division by 2. They are homogeneous of respective degrees. The remaining three conditions for equality with (1+a_1t+a_2t^2+a_3t^3)^2 are homogeneous polynomials in f of degrees 4,5,6. A nonzero homogeneous polynomial of degree d <= 6 < q in three variables has at most dq+1 projective F-zeros: if no full line of zeros, count the q+1 lines through a zero; if there is a full line, its linear polynomial divides (degree < q+1), and outside the line the remaining factor has at most (d-1)q affine zeros by the polynomial grid bound. For q=7, alpha*N >= (1-1/6-1/50)*57 > 43=6q+1; for q>=8 the lower bound is >0.84*N > 6q+1. Consequently all three conditions vanish identically. Homogenizing the identity gives det(C_e) a nonzero constant times the square of a homogeneous cubic in the four coefficient variables.

For even q>=8, the same high lines imply the odd coefficients p_1,p_3,p_5 vanish. Call a point good if incident with >5q+1 high lines; then the three odd coefficients vanish identically for that basepoint, and the polynomial det(C_e) has zero directional derivative along e0. The good points span the four-space: if contained in a projective plane, the fraction good is at most N/(q^3+q^2+q+1)<1/q. The average fraction of high lines through a point would be at most (5q+1)/N+1/q <= 41/73+1/8 <0.687, whereas alpha>0.84. Here (5q+1)/N decreases for q>=8. Therefore all four partial derivatives vanish, and over the perfect field F the polynomial is a square of a homogeneous cubic.

Both cases contradict invertibility of each C_e for nonzero e: the Chevalley--Warning theorem applied to a homogeneous cubic in four variables gives a number of zeros divisible by the characteristic, so it cannot have only the zero vector. Thus all labels lie on a projective line.

Normalize one nonzero coefficient e0 annihilating the span of all labels by using C_e0* to identify the parameter dual with V*. At least two independent coefficients annihilate every label. Their ratios are scalars, by preservation of all K-lines. Let R be the intersection of the resulting four-dimensional dual operator space with the three-dimensional scalar multiplication algebra K I. It has dimension at least two, and every element of R annihilates every label (if independent of e0 use the ratio criterion). For every W its label annihilator is a three-space containing R. If dim R=2, choose the nonzero projective direction in the quotient by R of an additional annihilator coefficient for each W. There are q+1 such directions. A representative nonscalar operator of each direction must preserve every W assigned that direction: adding a scalar preserves the invariant-line condition. Each nonscalar preserves at most q+1 K-lines. Hence these directions cover at most (q+1)^2 < q^3+1 for q>=3, a contradiction. So dim R=3 and all labels are identical. Transposing under the trace pairing, the original shortened evaluation space can be normalized to

    U = K I + F g,

where g is an F-linear endomorphism of K^2 with g(t) not in Kt for every t != 0, because every nonzero operator in U is invertible.

This is a necessary structure, not a proof of nonexistence of such U or a full AU lift. It applies for q>=7. For smaller fields the same final argument applies when labels lie on one line and q>=3; binary constant-label configurations also imply U=K I+F_2 g by direct normalization.

## Theorem 2: binary constant-label configurations are impossible

Suppose q=2 and U has this scalar-plus-one structure. Fix any nonzero top parameter s0. Use a K-linear change of coordinates to put the head plane in the first K-coordinate. Any two-dimensional F-subspace of K is ker Tr(a x) for a != 0, so scale the first coordinate to make this head plane ker Tr. The four bottom ground directions have labels c in K and d in F_2, with shortened evaluations c t + d g(t). The fixed-s0 lift for scalar c is an arbitrary F-linear map (u(c),v(c)) into K^2, and the lift for d=1 is a fixed vector. In the quotient by the head plane, use coordinates (Tr(first),second).

Write the parameter t=(x,y). The scalar-label c!=0 gives a zero vector in the quotient exactly when

    y = v(c)/c,    Tr(c x+u(c))=0.

For distinct nonzero c,c', equal second slopes would give two affine hyperplanes of the 3-space K with independent linear equations (nondegenerate trace pairing), so some x would satisfy both. Then the four bottom rows would have quotient rank at most two and the full matrix with s=s0 would have rank at most four, contrary to required rank >=5. Thus v(c)/c takes seven distinct values. The finite normal-form check in the accompanying C++ source enumerates all 512 linear maps K->K and finds exactly 112 with this property, each of the form a c + b c^r, with b != 0 and r=2 or 4. Translate x to remove the linear functional Tr(u(c)), translate y to remove a c, and scale y and the second output coordinate by b^{-1}. This is consistent with scalar evaluation c t and conjugates g by a K-linear coordinate change, so the condition g(t) not in Kt is unchanged. The normalized scalar lift is

    (Tr(c x), c y+c^r).

Write the second component of g(x,y) as Gx+Hy with G,H F-linear K->K. G is invertible because g(x,0) cannot belong to K(x,0) for x !=0. The trace of its first component is ell_x(x)+ell_y(y), arbitrary linear functionals. Write the new fixed lift for d=1 as (b1,b) in F_2 x K.

For any c!=0 put y_c=c^{r-1}. At x satisfying Tr(c x)=0 the scalar map has exactly a one-dimensional kernel (the F_2-line generated by c), hence rank two. Its image contains the d=1 row exactly if some a in K satisfies

    a^r+y_c a = b+Gx+Hy_c,
    Tr(a x) = ell_x(x)+ell_y(y_c)+b1.

The solutions of the first equation are absent or a pair differing by c. Their trace in the second equation agrees. Therefore avoidance of the forbidden rank <=4 forces, for each solvable first equation,

    ell_x(x)+ell_y(y_c)+b1 = 1+Tr(a x).       (*)

The exhaustive local checker uses F_8=F_2[z]/(z^3+z+1) in polynomial basis 1,z,z^2. It enumerates all invertible G (168), all H (512) and all b (8), for each r=2,4. The equations (*) give a seven-bit affine linear system, solved by Gaussian elimination; all solutions are checked. The exact results for BOTH exponents are 688128 triples, 42112 consistent systems, 42112 linear solutions. For EVERY solution there is z0 in K such that on all basis elements Y=1,z,z^2,

    ell_x(z0 Y)+ell_y(Y) = Tr(z0 (G(z0 Y)+H(Y))).

Linearity extends this to all Y. Consequently the F-linear map
Y -> first(g(z0 Y,Y)) - z0 second(g(z0 Y,Y))
takes values in the two-dimensional trace-zero subspace. Its domain has dimension three, so it has a nonzero kernel. At such a Y, g(z0Y,Y) belongs to K(z0Y,Y), contradiction. This proves binary constant-label nonexistence without searching the remaining first-component coefficients. Independently the same C++ source exhaustively tries first-component completions with the given trace coefficients and confirms zero completions.

Reproduction: [C++ exact check](../sims/au-cubic-constant-local-tz-agent15.cpp), blob c6f022b50aed83c9c63942bd82242af13be5fc99. Compiled with g++ -std=c++17 -O3 -Wall -Wextra -fsanitize=undefined, exit 0. Output:

    scattered maps 112, normalized monomial 112
    GL3(F2) 168
    r=2 checked=688128 consistent=42112 linear solutions=42112 tracezero=42112 with no K-eigenvectors=0
    r=4 checked=688128 consistent=42112 linear solutions=42112 tracezero=42112 with no K-eigenvectors=0

An additional [Lean finite SAT formulation](../sims/AUCubic15SAT.lean), blob 12d69a1e1ff66d5a68d6d1fdef62e4a8a675e092, proves the trace-zero implication in the BitVec model for both r=2,4 with bv_decide on Lean 4.36.0-rc2. Important trust distinction: the axiom audit includes local2._native.bv_decide.ax_1_16 and local4._native.bv_decide.ax_1_16 respectively, in addition to the three standard axioms. The installed tactic uses native certificate checking; this is NOT a standard-axiom-only kernel certification of this finite result. A direct ordinary decide attempt on a symmetry-reduced 4096-case block was killed at ~3.65 GB RSS, so no standard-only claim is made for this enumeration. The C++ independent enumeration is exact and the above bridge is analytic, not Lean-formalized.

## Frontier and review status

Theorem 1 reduces the semisimple cubic case for q>=7 to a scalar-plus-one shortened pencil. Theorem 2 rules out that pencil for q=2. These are distinct partial conclusions: they do NOT close the semisimple cubic case at large q, nor do they close nonconstant binary labels. Small-field q=3,4,5 and other noncyclic heads remain open in this note. No count increment; independent mathematical review requested.
