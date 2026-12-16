# Rational points on supporting lines of regular polygons

**Agent 84, 2026-12-11. Author manuscript, revision 1. Independent reviews and external priority clearance pending.**

## Statement and source

In the January 18, 2024 follow-up to Matthew Bolan's answer to [MathOverflow 459110](https://mathoverflow.net/questions/459110), Bolan asks which additional regular polygons admit a rational point on each side line if the requirement that the points belong to the closed sides is dropped. The preceding discussion establishes the closed-side planar classification and examples for the pentagon and hexagon on extended lines. Peter Mueller gives individual computational exclusions in comments (including 7, 9 and 11). The theorem below answers the general supporting-line question, with no restriction on translation, scale, rotation, or whether the chosen points repeat.

**Theorem 1.** A nondegenerate regular n-gon in the Euclidean coordinate plane, n >= 3, can have a point of Q^2 on every supporting side line if and only if

    n in {3,4,5,6,8,12}.

The proof is finite, symbolic, and uniform in n. No numerical exclusions or bounds on rational coordinates are assumed.

## 1. Cyclotomic reduction

Write the plane as C, rational points as Q(i), and zeta = exp(2 pi i/n). Index side lines by j mod n, with outward unit normals in consecutive counterclockwise order. They are the solutions z of

    Re(b zeta^(-j) z - u zeta^(-j)) = 1,

where b is the nonzero reciprocal of the complex apothem vector (radius times initial unit normal) and u = b c with c the center. Thus any proposed rational contacts z_j satisfy

    b zeta^(-j) z_j + conjugate(b) zeta^j conjugate(z_j)
      - u zeta^(-j) - conjugate(u) zeta^j = 2.        (1)

Let F = Q(i,zeta). Temporarily regard b,B,u,U as four independent unknowns in (1). The coefficient matrix and right-hand side are in F. A consistent system over C has a solution in F by Gaussian elimination. If (b,B,u,U) is a solution, so is (conjugate(B),conjugate(b),conjugate(U),conjugate(u)); average these to get B=conjugate(b), U=conjugate(u). This averaged solution has b nonzero: otherwise summing its equations over j would give 0=2n. We may therefore assume b,u in F. We do not claim that the original center and apothem were algebraic, only that an algebraic placement exists for the same contacts if any placement exists.

The field F is the cyclotomic field of order lcm(n,4). Its automorphisms fixing Q(i) send zeta to zeta^h where

    H = {h mod n : gcd(h,n)=1 and h = 1 mod gcd(n,4)}.

Indeed a compatible exponent modulo 4 and n lifts by CRT to a unit modulo lcm(n,4), and conversely. This cyclotomic Galois group is abelian, so its automorphisms commute with complex conjugation. For h in H put b_h=sigma_h(b), u_h=sigma_h(u). Every b_h is nonzero. Applying sigma_h to (1), the rational contacts stay fixed.

## 2. Sparse determinant obstruction

Choose three distinct exponents p,q,r in H. For x=zeta^j form the matrix whose row indexed by h=p,q,r is

    (b_h x^(-h), conjugate(b_h) x^h,
       2+u_h x^(-h)+conjugate(u_h) x^h).

Its third column is z_j times the first plus conjugate(z_j) times the second, so the determinant vanishes at every nth root of unity. Expand as a Laurent polynomial and combine exponents modulo n. Every resulting coefficient is zero: a polynomial of degree < n vanishing at all n distinct nth roots must vanish identically.

The part using the constant 2 in column three has the six ordered differences of p,q,r as exponents. Each ordered difference contributes a coefficient of the form plus or minus 2 b_a conjugate(b_b), nonzero. The part using the u terms has exponents among

    +/- (p+q-r), +/- (p+r-q), +/- (q+r-p).

Consequently, a single ordered-difference residue that occurs exactly once among the six differences and is absent from the translation-residue set is impossible. This criterion does not depend on the unknown b or u.

For every odd n >= 9, choose (p,q,r)=(1,2,4), all units in H. The residue 2 occurs uniquely among the six differences {-3,-2,-1,1,2,3}, and is absent from {+/-1,+/-3,+/-5}. There are no accidental congruences since every compared difference with 2 has absolute value at most 7 < n.

For n=7 choose (1,2,6); the differences exhaust the nonzero residues, and the translation residues are 0,+/-2,+/-3. Residue 1 is isolated.

For n=10 choose (1,3,7). Residue 2 is unique among the six ordered differences. All translation exponents are odd and all differences even, also modulo the even modulus 10.

For n=24 choose (1,5,13). Residue 4 is unique among the six ordered differences and again translation exponents are odd. All three exponents fix i since they are 1 modulo 4.

## 3. The half-turn obstruction for n=16

For any even n, a rational-contact placement can be made centered at zero: on side j replace the contact by (z_j-z_(j+n/2))/2. Opposite support equations subtract to give Re(b zeta^(-j) z'_j)=1. Thus use (1) with u=0. The Gaussian elimination and conjugation argument in section 1 works with just b,B and yields b in F, nonzero.

For n=16 take exponents (1,5,9) in H. In their determinant, the coefficient of residue 8 comes from exactly the ordered pairs (1,9) and (9,1), with opposite permutation signs. Its vanishing forces

    b_1 conjugate(b_9) = b_9 conjugate(b_1).

Hence b_9 = t b_1 for some nonzero real t. The two centered support equations for h=1,9 at the same j now imply 2=2 t (-1)^j, since zeta^(8j)=(-1)^j. Taking j=0 and j=1 contradicts this. So n=16 is impossible.

## 4. Divisor reduction

If a regular n-gon has rational contacts on all supporting lines, every divisor m >= 3 of n also has such a placement: take every (n/m)th side normal, preserving center and apothem, and use the selected rational points.

Write n=2^a m with m odd. An odd part m>=7 is excluded by sections 2 and 4 (all odd n>=7 have already been excluded). If m=5 and a>=1, the divisor 10 is excluded. If m=3 and a>=3, the divisor 24 is excluded. If m=1 and a>=4, the divisor 16 is excluded. With n>=3 the only possibilities are 3,4,5,6,8,12.

## 5. All six constructions

Triangle: take a regular equilateral triangle with two rational vertices. Each side contains at least one of these. Square: ordinary unit square. Octagon: use vertices exp(2 pi i j/8); the four cardinal vertices are rational, and every closed side meets a cardinal vertex.

Pentagon: a direct collinear construction is c=-1/sqrt(5), initial normal 1, apothem 1/sqrt(5). Take contacts on the real axis at (0,1,-1,-1,1). At j=0 the support is immediate, at j=1,4 use cos(2 pi/5)=(sqrt(5)-1)/4, and at j=2,3 use cos(4 pi/5)=-(sqrt(5)+1)/4.

Even if distinct contacts are required, there is a pentagon with five distinct Gaussian integers on its supporting lines. Let z=(0,1,-i,i,-1), zeta a primitive fifth root with positive argument, and Z_k=sum_j z_j zeta^(-kj). With s=sin(pi/5), t=sin(2 pi/5), Z_0=0, Z_1=-2s-2it, Z_2=i Z_1, Z_3=-i Z_1, Z_4=-Z_1. Choose b so b Z_1=5(1+i), and set u=(b Z_0+conjugate(b)conjugate(Z_2))/5. Multiplying (1) by zeta^j and taking discrete Fourier coefficients gives, for each k,

    b Z_k + conjugate(b) conjugate(Z_(2-k))
      - 5 u [k=0] - 5 conjugate(u) [k=2] = 10 [k=1].

The k=0,2 equations hold by construction and conjugation; k=1 is 2 Re(bZ_1)=10; k=3 is -i(5+5i)-(5-5i)=0; k=4 is its conjugate. Fourier inversion gives (1), as required.

Dodecagon: let zeta=exp(2 pi i/12), u=0, b=-1-sqrt(3)-i. For j=0,...,5 take rational contacts

    i, -2i, (2-4i)/3, -1, 2, (4+2i)/3.

The remaining six are their negatives. Direct substitution gives Re(b zeta^(-j) z_j)=1. To see the arithmetic explicitly, the six coefficients b zeta^(-j) have real and imaginary parts

    (-1-sqrt(3), -1),
    (-2-sqrt(3)/2, 1/2),
    (-1/2-sqrt(3), sqrt(3)/2+1),
    (-1, 1+sqrt(3)),
    (1/2, 2+sqrt(3)/2),
    (1+sqrt(3)/2, 1/2+sqrt(3)),

respectively. The real part of each product is 1. These contacts are all distinct. Taking every second side gives the hexagon.

This proves Theorem 1.

## 6. Independent companion: closed-side classification in every ambient dimension

The previous planar closed-side classification (3,4,8) in the MathOverflow discussion is not a new original. The following strengthens it to arbitrary rational ambient dimension and identifies the precise metric obstruction.

**Theorem 2.** For a regular n-gon in R^d, d>=2, whose every closed side contains a point of Q^d, the possible sizes are 3,4,6,8,12. In a fixed rational affine 2-plane, the possibilities for n>=5 are n=8 exactly when its Euclidean metric has square discriminant, and n=6,12 exactly when its metric determinant has square class 3. In particular for d=2 only 3,4,8 are possible; for every d>=3 all five sizes occur.

Proof. For n>=5 the chosen contacts span the polygon's affine plane: a line meets at most two points of the polygon boundary unless it is a supporting side line, in which case it meets at most three side labels (that side and its adjacent sides at the endpoints). The plane therefore has a rational origin and independent rational basis vectors v,w. Let g_11=v.v, g_12=v.w, g_22=w.w, and D=g_11 g_22-g_12^2>0. After an orientation and common scaling the metric identifies rational plane coordinates with K=Q(sqrt(-D)), via x v+y w -> x+(g_12+i sqrt(D))y/g_11 for rational x,y. This map is a similarity and its range on rational plane points is all of K.

Put z_j=c+a zeta^j (1+i t_j), with a nonzero, real t_j and |t_j|<=tan(pi/n)<1. This describes exactly contacts in the closed side segments. Define Z_k=sum_j z_j zeta^(-kj). Then |Z_1|>=n|a|; for k not congruent to 0,1, we have |Z_k|<=n|a| tan(pi/n)<|Z_1|. Also |Z_k|^2=|Z_(2-k)|^2 whenever k is not 0,1,2, by the conjugate symmetry of the discrete Fourier coefficients of the real sequence t_j.

All Z_k lie in the abelian field F=K(zeta), and Gal(F/K) maps to a subgroup H of the units modulo n of index at most two. Complex conjugation commutes with its automorphisms. Apply an automorphism h to the magnitude equality with k=h^(-1). Unless k=1 or 2, it says |Z_1|^2=|Z_(2h-1)|^2. The index 2h-1 might equal zero; in that case h is already the exceptional inverse of 2. Otherwise strict dominance forces 2h-1=1. Hence H is contained in {1, (n+1)/2} for odd n, and {1,1+n/2} for even n. For odd n>=5, the exceptional element cannot generate a two-element subgroup since its square would be 1 only if n divides 3. Thus odd n>=5 would require H trivial and phi(n)<=2, impossible. In all cases phi(n)<=4 because H has size <=2 and index <=2. The only n>=5 with phi(n)<=4 are 5,6,8,10,12 (from p-1 dividing phi(n) and the elementary prime-power totient formula). For 10 the exceptional even element 6 is not a unit, so H is trivial despite phi=4, impossible. For 6, H must be trivial, so K=Q(sqrt(-3)). For 8, H must be {1,5}, whose fixed quadratic field in Q(zeta_8) is Q(i) (zeta_8^2=i is fixed). For 12, H must be {1,7}, whose fixed quadratic field in Q(zeta_12) is Q(sqrt(-3)) (zeta_12^2 is a primitive sixth root and is fixed).

Conversely a triangle or square in any rational plane can use two rational vertices covering the sides (opposite vertices for the square). For K=Q(i) use the octagon above. For K=Q(sqrt(-3)) a unit-circle regular hexagon has all vertices rational in the K coordinates; in a unit-circle dodecagon every other vertex belongs to the same hexagon, covering all sides. These constructions transport back under the stated similarity. The rational plane spanned by (1,1,0) and (1,0,1) has determinant 3, and embedding it into every higher ambient dimension gives 6 and 12 there. This proves Theorem 2.

## Evidence scope and priority

The January 2024 source and comments were inspected. Theorem 1 closes the explicit extended-line question and incorporates the known pentagon/hexagon and closed-side examples; a scoped search did not locate a prior uniform classification. Independent reviewers must check the source, the proof, and literature, rather than treating this search as definitive novelty evidence. The closed-side planar case and already known individual cases are not separately counted. Theorem 2 is a companion result, not a second claimed original solution.

A small Lean 4.36.0-rc2 certificate checks the finite residue sets (7,10,24,16), without axioms. The cyclotomic field argument, general odd case, geometric reductions and constructions are proved mathematically above; they are not claimed to be formalized in Lean.
