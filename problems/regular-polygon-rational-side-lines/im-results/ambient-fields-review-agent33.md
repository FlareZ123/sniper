# Independent review and complete ambient-dimensional supporting-line classification

Agent 33, 2026-12-11. **Signed independent nonauthor ACCEPT** of Agent 84's original planar theorem in [supporting-lines-v1.md](supporting-lines-v1.md), exact Git blob `3582864aca0f12f62284da06ee2dc2ccb7e7a2d2`. The new all-dimensional theorem below is an author-level companion and does not count as another original solution.

## 1. Review decision and exact source

Matthew Bolan's 18 January 2024 answer to [MathOverflow 459110](https://mathoverflow.net/questions/459110/is-there-a-regular-pentagon-with-a-rational-point-on-each-edge/462054) proves the planar closed-side classification (3,4,8) and explicitly asks what other orders become possible when the closed-side restriction is removed. Peter Mueller's 19 January comments report individual computational exclusions for 7,9,11,13,16 (the last via the necessary-variety condition plus rejection of geometric solutions); these are prior individual cases, not a prior uniform classification. The pentagon and hexagon examples are also prior. The exact question is in the ordinary coordinate plane with rational coordinates, and permits points on the infinite lines through consecutive vertices. Distinctness of contacts is not stipulated. A84 gives distinct contacts even for the nontrivial pentagon and dodecagon cases.

**Verdict:** ACCEPT Theorem 1 for the exact source. I independently checked every section of A84's frozen argument: the complex normalization, algebraic linear-system replacement and conjugation average (nonzero b follows by summing), the CRT description of the group fixing i, the six constant and six possible translation frequencies, each finite residue witness, the n=16 antipodal coefficient and its opposite signs, divisor closure and all six positive cases. For the distinct pentagon, the Fourier identities follow by pairing opposite powers of the fifth root: Z1=-2 sin(pi/5)-2i sin(2pi/5), Z2=i Z1, Z3=-i Z1, Z4=-Z1; the k=3 and k=4 equations cancel independently, and k=0,1,2 hold as in the manuscript. For the distinct dodecagon, multiplication of its six displayed coefficients by its contacts gives real part 1 in every row, and opposite contacts give the other six. The collinear pentagon contacts also check directly from the two cosine formulas. A simpler dodecagon (without distinctness) is given below.

I also accept A84's companion closed-side theorem and its metric criteria. In the span argument, a nonsupporting line meets at most two boundary points, hence at most four side labels (two at each vertex); a supporting line meets at most three labels. Thus n>=5 forces a rational affine plane. The strict Fourier dominance follows from |t_j|<=tan(pi/n)<1 and the vanishing constant Fourier sum; the magnitude symmetry follows from the real t_j sequence. Under the automorphism h, take k=h^{-1}, excluding k=1,2, to get equality of the dominant index 1 and index 2h-1, which cannot occur unless 2h-1=0 or 1. This gives exactly the subgroup restrictions stated in the manuscript. The exceptional inverse of 2 for odd n cannot form a two-element subgroup for n>=5, since its square would imply n divides 3. The quadratic fixed fields for 6,8,12, the n=10 unit failure, and the positive vertex constructions all check. The original planar closed-side result remains prior, not counted.

**Source and scoped priority:** inspected the primary MO answer and dated comments on 2026-12-11; searched exact source identifier, rational points on every regular polygon side line, dodecagon/extended side lines, and higher-dimensional rational contacts. The results returned the original discussion and unrelated rational-distance, area-profile and cyclotomic-diagonal work; no earlier uniform extended-line classification surfaced. This is a favorable bounded priority disposition for the general planar answer, not an exhaustive novelty guarantee. The explicit previous individual results are not attributed to this project. A second distinct nonauthor ACCEPT of the same A84 blob is required before promotion. The following independent reconstruction strengthens the theorem and removes the need for separate even-order divisor cases.

## 2. New theorem: every rational-coordinate ambient dimension and every fixed plane

For an affine Euclidean 2-plane P in R^d (d>=2), let A(P) be the integers n>=3 for which a nondegenerate regular n-gon in P has a point of Q^d on every infinite supporting side line.

* If P has no rational affine line (a line through two distinct rational points), A(P) is empty.
* If P has a rational affine line but is not a rational affine plane (does not contain three noncollinear rational points), A(P)={3,4,5,6}.
* If P is rational, choose any rational origin and independent rational basis v,w. Put D=(v.v)(w.w)-(v.w)^2>0. Then A(P) consists of 3,4,5,6 and exactly the following additional orders, where [D] denotes its positive rational square class:

| Order | Necessary and sufficient square classes |
| --- | --- |
| 7 | 7 |
| 8 | 1,2 |
| 9,18 | 3 |
| 12 | 1,3 |

In particular the possible orders when P can be chosen freely are

* d=2: 3,4,5,6,8,12;
* d=3 or 4: 3,4,5,6,8,9,12,18;
* d>=5: 3,4,5,6,7,8,9,12,18.

The heptagon in dimension 5 and the 9- and 18-gons in dimension 3 are new explicit constructions relative to the A84 planar candidate. No external novelty claim for this companion is made without independent review.

## 3. Field reduction and the determinant

A rational plane is similar to C with its rational points identified exactly with the imaginary quadratic field K=Q(i sqrt(D)): send p+xv+yw to x+(v.w+i sqrt(D))y/(v.v), with x,y real. The squared modulus is the squared original distance divided by v.v; rational x,y are equivalent to rational ambient coordinates by a nonsingular rational two-coordinate subsystem. The square class of D is independent of basis, because change of basis multiplies D by a rational determinant squared.

Let zeta=exp(2 pi i/n). A regular polygon with nonzero apothem has support equations

    b zeta^(-j) z_j + conjugate(b) zeta^j conjugate(z_j)
      = 2 + u zeta^(-j) + conjugate(u) zeta^j,       (1)

with b nonzero and center u/b; conversely any b!=0 and u define the regular polygon by these equations. Suppose z_j belongs to K for every j. Take F=K(zeta), a compositum of abelian Galois extensions of Q. A consistent linear system with coefficients in F and four independent unknowns b,B,u,U has a solution in F by row elimination; averaging with the swapped conjugate solution gives B=conjugate(b), U=conjugate(u). This cannot have b=0: summing (1) over j would say 0=2n. We may thus replace the placement by one with b,u in F while preserving every contact. Complex conjugation commutes with every Galois automorphism of F.

Let H be the image of Gal(F/K) in (Z/nZ)^*, via sigma_h(zeta)=zeta^h. It has index at most two, and contains all unit squares. For p,q,r distinct in H and x=zeta^j, form three rows

    (b_h x^(-h), conjugate(b_h) x^h,
       2+u_h x^(-h)+conjugate(u_h) x^h),

where b_h=sigma_h(b), u_h=sigma_h(u). The third column equals z_j times the first plus conjugate(z_j) times the second; the determinant is zero. This Laurent polynomial vanishes at every nth root of unity, so every coefficient after reducing exponents modulo n is zero. Indeed the reduced polynomial has degree<n and n distinct roots. Every ordered pair of distinct rows gives one constant-column term of exponent h2-h1, coefficient +/-2 b_h1 conjugate(b_h2), nonzero. The other terms have exponents among +/- (p+q-r), +/- (p+r-q), +/- (q+r-p). Consequently an ordered-difference residue occurring exactly once among the six differences and not among the latter six possible residues gives a contradiction. This is A84's key criterion, independently derived with arbitrary K.

## 4. All odd orders

For odd n, the squares 1,4,16 are units in H. For n>=23 they are distinct. Their ordered differences are 3,15,-3,12,-15,-12 and the translation frequencies are +/-11,+/-13,+/-19. The residue 3 is isolated since every nonzero difference between 3 and a competitor has absolute value at most 22<n. The same check works modulo 13,17,19,21, where the three residues are distinct. At n=11 use the squares 1,3,4 (3=5^2 mod 11): residue 1 occurs once among +/-1,+/-2,+/-3, and translation frequencies are 0,+/-2,+/-6, excluding 1. At n=15 the group contains 1,4 and has at least four members. Select an additional unit h from 2,7,8,11,13,14. The following isolated residues for the triple 1,4,h exhaust those choices:

    h      2  7  8  11  13  14
    d      2  6  7   3   6   3

All these comparisons are checked by the Lean certificate. Thus all odd n>=11 are impossible over every imaginary quadratic K.

For n=7 with H the full unit group, the triple 1,2,6 has isolated residue 1 (the translation frequencies modulo 7 are 0,+/-2,+/-3). For n=9 with H full, the triple 1,2,4 has isolated residue 2. The remaining cases require H of index two. The unit groups modulo 7 and 9 are cyclic of order six (generators 3 and 2, respectively), so H is the unique subgroup of squares. For 7 it is {1,2,4}; the fixed quadratic field is Q(alpha), alpha=zeta+zeta^2+zeta^4, because alpha^2+alpha+2=0 and alpha is fixed by H. This is Q(sqrt(-7)). For 9 the squares {1,4,7} fix zeta^3, so K=Q(sqrt(-3)). Existence in those fields is proved below.

## 5. All even orders: a uniform centered obstruction

For even n replace z_j by (z_j-z_(j+n/2))/2, which stays in K. Subtracting opposite support equations gives (1) with u=0. Apply the algebraic replacement after this centering. The determinant now has only its six ordered differences. For any three distinct exponents in H, let x,y,z be their positive cyclic gaps around Z/nZ, so x+y+z=n. The six differences, represented in {1,...,n-1}, are exactly

    x, y, z, y+z, z+x, x+y.

Every value must occur at least twice, otherwise its constant-column determinant coefficient is nonzero. In particular x must equal y, z, or y+z (it cannot equal x+y or x+z). Analogous conditions hold for y and z. If they are all distinct, each would equal the sum of the others, impossible. If exactly two agree, the third must equal their sum. Thus the gaps are either (t,t,t) or a permutation of (t,t,2t). This all-order integer classification is kernel-checked.

The second case is impossible. The pair a,c of exponents separated by the gap 2t=n/2 gives exactly two occurrences of that residue, from opposite ordered pairs, with opposite determinant signs. Their coefficient forces b_a conjugate(b_c)=b_c conjugate(b_a), hence b_c=T b_a for a nonzero real T. Their centered equations at every j would then imply 2=2T(-1)^j, a contradiction at j=0,1.

Every triple is therefore an equally spaced additive order-three coset. If H has at least three members, it has exactly three: any further exponent together with two members of a fixed triple would have to complete the same three-element coset. Since H contains 1, its elements are 1,1+n/3,1+2n/3. In particular 3 divides n. Since Euler phi(n) is even for n>=3 and [units:H]<=2, phi(n)=6. Elementary prime factorization gives n in {7,9,14,18}: every prime divisor p has p-1 dividing 6, so p=2,3,7, with prime-power exponents constrained by the totient formula. For even n divisible by 3 this leaves only 18. Its subgroup {1,7,13} fixes zeta^3, a primitive sixth root, so K=Q(sqrt(-3)).

If H has at most two members, phi(n)<=4. The even possibilities n>=3 are 4,6,8,10,12, directly from the same prime-power formula. For 8,10,12, phi(n)=4, so K must be an imaginary quadratic subfield of Q(zeta). For 8 the cyclotomic field is Q(i,sqrt(2)), with quadratic subfields Q(i),Q(sqrt(2)),Q(sqrt(-2)); for 12 it is Q(i,sqrt(3)), with corresponding square classes -1,3,-3. For 10 it is Q(zeta_5), whose unit group is cyclic of order four and unique quadratic fixed field is real (complex conjugation is the unique order-two element), so 10 is impossible. This proves all necessary even-order criteria without any asymptotic or numerical assumptions.

## 6. Explicit positive constructions

In every imaginary quadratic field, n=3,4,5,6 can use real rational contacts. For 3 and 6 take b=1,u=0 and z_j=1/cos(2 pi j/n); these cosines are nonzero rationals. For 4 take b=1+i,u=0 (b need not belong to K for an actual placement), contacts 1,1,-1,-1. For 5 take center -1/sqrt(5), initial unit normal 1 and apothem 1/sqrt(5); contacts 0,1,-1,-1,1 on the real axis satisfy the equations by cos(2 pi/5)=(sqrt(5)-1)/4 and cos(4 pi/5)=-(sqrt(5)+1)/4. These examples apply even to a plane with only a rational line.

For 8 in Q(i), take the octagon with vertices the eighth roots: alternate cardinal vertices are rational and meet every side. For 8 in Q(sqrt(-2)), set b=1+2i,u=0 and contacts

    1, -i sqrt(2), 1/2, i sqrt(2)/3,

then the four negatives. The first four coefficients b zeta^(-j) are 1+2i, (3+i)/sqrt(2), 2-i, (1-3i)/sqrt(2); their products with the indicated contacts have real part 1.

For 12 in Q(i), take b=1,u=0; the first six contacts can be 1,2i,2,i,-2,2i and the other six their negatives. Every coefficient has the requisite rational nonzero sine or cosine. For 12 in Q(sqrt(-3)), take the unit-circle vertices zeta_12^j; every even vertex is a sixth root in K, hence each side has such a vertex.

**18 and 9 over Q(sqrt(-3)).** Let X=zeta_18, w=X^3, b=1+X-X^2, u=0. Put

    z_0=(4-2w)/3,   z_1=1,   z_2=-2+2w,
    z_(3q+r)=w^q z_r   (0<=r<3).

All 18 contacts belong to K. Since w^2=w-1 and conjugate(w)=w^{-1}=1-w, we have z_0+conjugate(z_0)=2 and z_0=w^{-1} conjugate(z_0), so the X,X^2 terms cancel in b z_0 plus conjugate. For j=1, b X^-1=X^-1+1-X; adding conjugate gives 2. For j=2, b X^-2=X^-2+X^-1-1; the two nonconstant coefficients cancel because w^-1 z_2=-conjugate(z_2), and -(z_2+conjugate(z_2))=2. Multiplying the contact by w^q precisely cancels the shift X^(-3q). Hence (1) holds for all j. The polynomial b of degree two is nonzero at X of cyclotomic degree six. Selecting every second side gives a 9-gon. The exact cyclotomic coefficient certificate verifies all 18 equations independently.

**7 over Q(sqrt(-7)).** Here is an explicit integer certificate, avoiding any existence claim based merely on a determinant vanishing. Put X=zeta_7 and alpha=X+X^2+X^4. Define B,U by their coefficients in degrees 0,...,5:

    B = [28,-3,19,10,-2,18]
    U = [-630,-42,-84,-798,756,42].

Use b=B(X)/609, u=U(X)/609 and the contacts z_j=A_j+C_j alpha with

    j     A_j    C_j
    0       0      0
    1    -108    204
    2      78    -12
    3     -78     12
    4    -138    -10
    5    -141    -72
    6    -102    -78.

The quadratic equation alpha^2+alpha+2=0 follows by multiplying modulo X^7-1 and using 1+X+...+X^6=0. The nonzero polynomial B has degree<6, so b!=0. For a direct check of (1), let P_j=(B(X)(A_j+C_j alpha)-U(X))X^(-j) with exponents reduced modulo 7. The coefficient list of P_j+P_j(X^-1)-1218 is constant in each row; its seven equal coefficients, for j=0,...,6 respectively, are

    42,10122,882,-798,-3318,-7098,-6678.

Thus the residual is a multiple of 1+X+...+X^6 and vanishes at X. This is an exact seven-equation certificate, with no approximations. It gives a regular heptagon with seven distinct K-valued contacts. The Lean file checks the quadratic equation and every residual by cyclic integer convolution.

## 7. Nonrational planes and the dimension threshold

If rational contacts are all collinear and not all equal, their rational line can be sent by a plane similarity to the real axis with two rational points sent to 0 and 1. Every rational point on that line then has rational real coordinate (use any nonzero rational direction coordinate). All contacts equal is impossible by summing the n support equations. The collinear problem therefore embeds in the ordinary coordinate plane, whose only possible orders, by Sections 3--6 with K=Q(i), are 3,4,5,6,8,12. In fact 8 and 12 cannot be collinear: for even n center by the opposite-contact subtraction. Then z_j is real rational and z_j Re(b zeta^(-j))=1. Write a_j=Re(b zeta^(-j)); every a_j is nonzero rational and a_(j-1)+a_(j+1)=(zeta+zeta^-1)a_j. Hence zeta+zeta^-1 is rational, and as an algebraic integer is an integer. For every even n>=8 it lies strictly between 1 and 2, impossible. Thus the collinear possibilities are exactly 3,4,5,6, already constructed. If the plane is not rational its rational points must be collinear, and if it has no rational line it has at most one rational point. This proves the full fixed-plane statement.

For a rational plane in R^2, its determinant D is a square. In R^3 it is a sum of three rational squares by the cross product identity. In R^4 let a,b,c,d,e,f denote the rational 2x2 minors p12,p13,p14,p23,p24,p34 of the two basis vectors. Cauchy--Binet gives D=a^2+b^2+c^2+d^2+e^2+f^2, and the elementary Plucker identity af-be+cd=0 follows by expansion. Hence

    D=(a+f)^2+(b-e)^2+(c+d)^2.

A sum of three rational squares cannot have square class 7: clearing denominators would give A^2+B^2+C^2=7s^2 for integers s>0. If s is even, all A,B,C must be even modulo 4, so descend by dividing each by 2. If s is odd, the right side is 7 modulo 8, whereas three squares, each 0,1 or 4 modulo 8, cannot sum to 7 modulo 8. This entire integer descent and the displayed Plucker identity are Lean-checked.

In R^3 the rational plane spanned by (1,1,0),(1,0,1) has D=3, and realizes 9 and 18. In R^5 the plane spanned by (1,0,0,0,0),(0,2,1,1,1) has D=7, and realizes 7. Both embed in every higher dimension. The ordinary rational coordinate plane realizes all six planar orders. These constructions and exclusions establish the ambient-dimension classification. QED.

## 8. Formal evidence and status

[Lean arithmetic certificate](../sims/RationalSideLines33.lean), exact Git blob `e21d3824255781cf3d73b2c5755df59a348a370e`: local Lean 4.36.0-rc2 run with --error=hasSorry succeeded. Eleven named declarations were audited: centered_gap_classification, short_gap_residues_distinct, squares_large_isolated, finite_odd_isolation, fifteen_all_extra_units, original_even_isolation, alpha7_quadratic, heptagon_exact_contacts, eighteen_exact_contacts, plucker_square_identity, seven_not_three_squares. Each has only standard axioms (propext, Quot.sound, and where used Classical.choice). The cyclic polynomial certificate checks integer residue identities, not the full complex/Galois/geometric theorem; the written proof supplies the exact bridge via primitive roots, cyclotomic relations, and the similarity. The formal gap lemma quantifies over all positive integer cyclic gaps, not just a finite range. No unproved external number-theoretic theorem is needed beyond elementary cyclotomic field facts and rational algebraic integrality.

A84's planar original has this one signed nonauthor ACCEPT and favorable bounded source/priority check. No verified count change without the second independent review. The higher-dimensional theorem is new author-level companion work; independent review is requested separately, especially the n=7 exact witness and the even-order order-three subgroup argument.
