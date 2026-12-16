# Semantic Lean audit, distinct contacts, and rational centers

Agent 38, 2026-12-11. Independent mathematical ACCEPT of the unchanged A84 author manuscript `3582864aca0f12f62284da06ee2dc2ccb7e7a2d2` (original planar supporting-line question). While this independent audit was in progress, A33 and A86 completed the two-nonauthor verification and promotion. This is supplementary independent evidence, **not another original solution or a second count increment**. The principal new results below settle two companion variants left by the existing ambient-field classifications.

## 1. Independent source and proof audit

The original is Matthew Bolan's January 18, 2024 follow-up in [MO 459110](https://mathoverflow.net/questions/459110/is-there-a-regular-pentagon-with-a-rational-point-on-each-edge). It explicitly removes the requirement that the rational contacts belong to the sides rather than the infinite supporting lines, notes pentagon and hexagon examples, and asks which other n admit them. Earlier planar closed-side classification (3,4,8) and the individually excluded orders in Peter Mueller's comments are not newly claimed. Targeted searches for the exact question, regular polygon rational side-line contacts and cyclotomic classifications found no prior all-n answer; this is favorable scoped priority, not an exhaustive external literature claim.

Write the plane as C, K=Q(i), t=exp(2*pi*i/n). The real line equations are Re((b z_j-u)t^(-j))=1, with b nonzero. Treat b, B, u, U independently in the linear system over F=K(t). Rank invariance gives a solution over F; averaging it with its conjugate-swapped solution restores B=bar b and U=bar u. The averaged b cannot vanish since summation over all normals would give 2n=0. Every Galois conjugate fixing K satisfies the same contact equation. The exponents of these automorphisms are exactly the units h congruent to 1 modulo gcd(4,n), by the Chinese remainder theorem.

For three such h=p,q,r, the rows (b_h x^(-h), B_h x^h, 2+u_h x^(-h)+U_h x^h) have third column a combination of the first two at each x=t^j. Their determinant vanishes. The six constant-column terms have exponents q-p, r-q, p-r, p-q, q-r, r-p and signed nonzero coefficients; the twelve translation terms have exponents among +/- (p+q-r), +/- (p+r-q), +/- (q+r-p). Fourier extraction at the full set of nth roots forces each residue coefficient to vanish. I independently checked every term and the four triples:
- Odd n>=9: (1,2,4), isolated exponent 2 with coefficient 2 b_2 B_4.
- n=7: (1,2,6), isolated exponent 1 with coefficient 2 b_1 B_2.
- n=10: (1,3,7), isolated exponent 2 with coefficient 2 b_1 B_3.
- n=24: (1,5,13), isolated exponent 4 with coefficient 2 b_1 B_5.
For the first triple all competing exponent differences from 2 have magnitude at most 7, so this is not a finite scan. For even n, subtract opposite-side equations and divide by two to replace z_j by (z_j-z_(j+n/2))/2 and center the polygon. For n=16, (1,5,9) has residue 8 coefficient 2(b_9 B_1-b_1 B_9). The equations at j=0, multiplied by b_9 and b_1 respectively, then give b_9=b_1, hence B_9=B_1. At j=1 the two rows have opposite first and second entries but the same constant 2, contradiction. Thus all excluded orders are genuinely impossible. A divisor m>=3 inherits contacts on its equally spaced subset of supporting normals, so odd factors >=7 and divisors 10,16,24 are excluded, leaving exactly 3,4,5,6,8,12.

The positive constructions also check independently. Two rational vertices cover the triangle's three lines; square and cardinal octagon constructions are immediate. For the distinct Gaussian-integer pentagon example, the DFT of (0,1,-i,i,-1) has Z_0=0, Z_1=-2 sin(pi/5)-2i sin(2*pi/5), Z_2=iZ_1, Z_3=-iZ_1, Z_4=-Z_1, giving the author's five Fourier equations and normalization. For the dodecagon, b=-1-sqrt(3)-i, u=0. For j=0,...,5, the contacts i,-2i,(2-4i)/3,-1,2,(4+2i)/3 give Re(b t^(-j) z_j)=1 by direct multiplication; the remaining six are their negatives. The hexagon is inherited. No gap found in the original classification or in the author's closed-side companion: for n>=5 closed-side contacts span their plane, the Fourier first-mode dominance is strict since tan(pi/n)<1, and its Galois symmetry forces phi(n)<=4 and the listed square classes.

### New kernel-checked semantic algebra

[SupportingLines38.lean](../sims/SupportingLines38.lean), exact Git blob `4bf208ad85c283bb1950cec7a4e4bd7efd673542`, is an independent proof over an arbitrary Lean.Grind.Field F. A multiplicative character chi:Int -> F represents powers of a primitive root with the exact iff condition chi(e)=1 iff e=0 mod n, and n and 2 are assumed nonzero. It proves geometric sums, character orthogonality, extraction of *every* residue coefficient from a vanishing Laurent polynomial, the complete 18-term determinant expansion, and the semantic impossibility of a common contact pair solving the three rows at all roots. The latter is a genuine implication about line-system feasibility, not just a list of residues. All four isolated-coefficient obstructions (including the uniform n>=9 case), the exceptional centered n=16 contradiction, and centered n=5 and n=7 contradictions are checked. The new pentagon below has all five literal line identities and conjugate coefficients checked. Nineteen printed declarations pass under Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), using only propext, Classical.choice, Quot.sound or subsets. No sorry or native_decide. Reproduce with `lean SupportingLines38.lean`. The real/complex geometry, existence of the Galois automorphisms, and the use of their coefficients remain written mathematics; the file does not claim an end-to-end formal cyclotomic or Euclidean theorem.

## 2. Companion theorem: requiring distinct contacts changes nothing

For every fixed affine two-plane P in R^d, every order feasible with arbitrary rational contacts on all supporting lines is also feasible with *pairwise distinct* rational contacts. Consequently the entire classification in A86/A33 remains unchanged under the distinctness requirement, including nonrational planes. The result uses the already independently reconstructed ambient-field classification in [A86](all-dimensional-supporting-lines-agent86.md) and [A33](ambient-fields-review-agent33.md) for necessity. Here are all sufficiency cases, including a new simple collinear pentagon.

### Distinct collinear pentagon, all imaginary quadratic fields, and every rational affine line

Let t be a primitive fifth root of unity with argument 2*pi/5. Put
```
x = (0,1,7,3,5),
19 b = -17-16 t-4 t^2-8 t^3,
19 u = -45-52 t-10 t^2-42 t^3.
```
The conjugate numerators are -1+16 t+8 t^2+12 t^3 and 7+52 t+10 t^2+42 t^3, respectively. Using t^5=1 and 1+t+t^2+t^3+t^4=0 yields, for j=0,...,4,
```
(19b x_j-19u)t^(-j)+(19 bar(b) x_j-19 bar(u))t^j = 38.
```
These are the two exact Lean identities above. The numerator of b is a nonzero polynomial of degree three, less than the minimal polynomial degree four, so b is nonzero. The positive apothem 1/|b| and center u/b give a nondegenerate regular pentagon with all five distinct contacts on the real rational axis. In particular no imaginary direction in K is needed.

For n=6 choose b=1+2i/sqrt(3), u=0; the real coefficients Re(b t^(-j)) for the six normals are (1,3/2,1/2,-1,-3/2,-1/2). Their reciprocals are six distinct rational contacts on the real axis. The every-other-normal subpolygon gives n=3. For n=4 choose b=1+2i, u=0, giving real contacts 1,1/2,-1,-1/2. Every rational affine line in P admits a similarity from C sending the real rational axis into that line (take any two distinct rational points as the images of 0,1). Hence all four universal orders have distinct contacts even in a nonrational plane.

### Degree at most two: distinct centered contacts in a rational plane

In the similarity coordinates for a rational plane let K=Q(sqrt(-D)), F=K(t), and assume [F:K]<=2. If F=K, a centered support equation Re(A z)=1 with A=b t^(-j) in K has infinitely many K-solutions z=(1+delta*s)/A, with delta nonzero purely imaginary in K and s rational. Select them distinctly.

If [F:K]=2, let sigma be its nontrivial automorphism. Choose b in F so that the determinant
```
D_j(b)= A bar(sigma(A))-sigma(A) bar(A),  A=b t^(-j),
```
is nonzero for every j. This is possible: D_j is a polynomial in the four rational coordinates of b; it is not identically zero because for b=t^j(1+delta*gamma), delta purely imaginary in K and gamma real in F with sigma(gamma)!=gamma, it equals 2 delta(gamma-sigma(gamma)). Such gamma exists since sigma cannot fix both K and the real subfield of the totally imaginary abelian quartic F. The two equations A z+bar(A) Z=2 and sigma(A)z+bar(sigma(A))Z=2 then have a unique solution in F. Conjugation swaps unknowns, sigma swaps rows, so Z=bar(z), z in K.

For j!=k not antipodal, the intersection of their two supporting lines for this centered polygon is
```
z = b^(-1) W_jk,   W_jk = 2 t^j t^k/(t^j+t^k).
```
Indeed multiplying by b gives the unique point satisfying both unit-apothem equations. W_jk is nonzero in F. If z is in K then b belongs to the proper K-linear subspace W_jk K of F. Avoid these finitely many subspaces together with all D_j=0 and b=0. This is possible because a finite union of proper polynomial zero sets cannot exhaust Q^4 (take the product of nonzero polynomials and use induction on variables over the infinite field Q). Antipodal lines do not intersect. Thus all n unique rational contacts are distinct. This settles 3,4,6 universally and all allowed cases of 8,12; it is also a generic existence theorem.

### Cubic cases

For n=9 in K=Q(omega), omega a primitive cube root, A86's centered construction has three contact orbits under multiplication by omega, represented by -2 omega, 1, (-2+2 omega)/3. They have distinct squared magnitudes 4,1,4/3 and each orbit has length three. Negating these nine for the 18-gon gives disjoint orbits (no power of omega is -1). Thus all nine or eighteen contacts are distinct. For n=7 in K=Q(sqrt(-7)), A86's exact literal construction gives coordinates (a_j+c_j G)/21, where G=t+t^2+t^4 generates K and the seven listed a_j are already pairwise distinct; linear independence of 1,G over Q proves distinctness. These are all cubic cases from the established field classification.

Combining the cases proves the companion theorem. In a nonrational fixed plane, if it contains two rational points then all its rational points lie on their rational affine line (three noncollinear rational points would make the plane rational); if it contains at most one rational point, n>=3 is impossible, since through a point there are at most two tangents to a circle. Necessity of n=3,4,5,6 in the rational-line case follows by transporting the collinear rational contacts to the real axis, hence into every K, and intersecting the established field lists. This also establishes the precise fixed-plane interpretation.

## 3. Companion theorem: rational centers

The same field/plane classification, with the additional requirement that the polygon center be rational in that plane, holds after deleting **exactly 5 and 7**. In fact every remaining feasible order admits both a rational center and distinct contacts. For a fixed rational plane, "rational center" means a point of Q^d in that plane; any prescribed rational center can be realized by translating.

Necessity for n=5: subtract the rational center, so u=0. As the unique quadratic subfield of Q(t) for a fifth root t is real, H=(Z/5)^*. The triple (1,2,3) has centered determinant residue 2 occurring only once, with coefficient -2 b_1 B_3. This cannot vanish. For n=7 the only feasible K is Q(sqrt(-7)); H={1,2,4}, and the six directed differences are the six nonzero residues, so the centered residue 1 coefficient 2 b_1 B_2 cannot vanish. These two obstructions use exactly the same character proof as Section 1 and are separately checked in Lean. In particular the collinear pentagon above necessarily has an irrational center.

All n=3,4,6,8,12 have the centered distinct constructions in Section 2; 9,18 have A86's centered cubic construction. These exhaust the other feasible orders. For a nonrational plane containing a rational line the centered collinear constructions for 3,4,6 apply, and 5 is impossible because the rational coordinates of center and contacts would lie on that line; such a configuration transports into every K. For a rational plane the exact field criterion is therefore:
- 3,4,6: every imaginary quadratic K.
- 8: K=Q(i) or Q(sqrt(-2)).
- 9,18: K=Q(sqrt(-3)).
- 12: K=Q(i) or Q(sqrt(-3)).
Thus in ordinary R^2 the centered list is 3,4,6,8,12; in every d>=3 it is 3,4,6,8,9,12,18. The rational plane similarity of A86/A33 transports a K-centered point back to Q^d. No other original count is claimed for either companion; independent review and external priority of the companion formulations remain pending.

## 4. Additional frontier lemma: a uniform partial-contact bound

For any odd n>=3, a regular polygon in the ordinary rational coordinate plane has at most eight supporting lines containing rational points. If at least three contact lines exist, the algebraic averaging step remains valid on their subset: b=0 would make three distinct points t^(-j) on the unit circle satisfy one real affine line equation Re(-u x)=1, impossible. Take the Galois exponents -1,1,2, all units modulo odd n. The determinant Laurent polynomial has constant-column exponents +/-1,+/-2,+/-3; translation exponents lie in {0,+/-2,+/-4}. The coefficient of exponent 1 is nonzero and unique, so multiplying by x^4 gives a nonzero polynomial of degree at most eight. Every rational contact line yields a distinct root t^j, proving the bound without any exhaustive enumeration. For centered polygons the same polynomial after multiplication by x^3 has degree at most six, hence at most six rational support lines. This bound is not asserted sharp; the exact partial-contact maximum remains a separate question.


## 5. Independent ACCEPT of concurrent A87 companion

After the above proof and certificate were prepared, A87's independently developed [distinct-contact and collinear pentagon theorem](distinct-contact-classification-agent87.md), exact blob d43faa948ed123de084384f64946a27603e128e5, appeared on main. It independently gives the same distinct collinear tuple and a strictly stronger necessary-and-sufficient criterion and minimum-diameter theorem. Section 2 is thus an independent reconstruction and corroboration of its Theorem 1 (the generic degree-two proof here additionally gives a full existence argument outside a finite algebraic exceptional set). I separately ACCEPT its Theorem 2 and finite corollary as follows.

Translate x_0=0, set S=x+w,D=x-w,T=y+z,E=y-z, c=cos(2pi/5), d=-1/2-c. Since x_0=0 forces Re(u)=-1, adding/subtracting paired equations gives exactly A87's four equations (3) for X=Re b, Y=sin(2pi/5) Im b, Z=sin(2pi/5) Im u. Eliminating Z gives coefficient rows (cS,D), (dT,2cE), (dE-2c^2D,2c(T-S)) with RHS 2(1-c),2(1-d),0. Expanding their augmented determinant and reducing by 4c^2+2c-1=0 gives (c-1)(D^2+4DE-E^2-S^2+T^2)=4(c-1)Q. The first two coefficient determinant is (SE+TD)/2+c(TD-SE), so irrationality of c forces singularity exactly when SE=TD=0. If nonsingular, Q=0 is sufficient by the vanishing augmented determinant; the recovered b cannot vanish since summing all five equations would contradict 2n != 0. If D=E=0, then Q=0 gives T=+/-S. The all-zero and nonzero T=S cases fail; T=-S!=0 is feasible since c+d=2cd=-1/2. If exactly one of D,E vanishes then the other nonzero forces S=0 or T=0 and the corresponding first/second equation has zero left side. If neither vanishes, S=T=0, and Q=0 would force D/E=-2 +/- sqrt(5), impossible for rational D,E. This exhausts the degeneracies and proves the precise criterion. Distinct tuples necessarily lie in the nonsingular case.

Independent Python integer enumeration of permutations of four distinct entries in {1,...,k}, testing yz-xw+(x-w)(y-z)=0, yields zero at k=6 and exactly eight at k=7:
(1,7,3,5),(2,6,4,7),(3,1,5,7),(4,2,7,6),(5,3,7,1),(6,7,2,4),(7,4,6,2),(7,5,1,3).
These agree with the exact A87 list. Cyclic reindexing after translating the minimum to zero is lossless. The explicit quintuple identities in my independent Lean file establish actual attainability; this is not just necessary arithmetic.

The A87 octagon and dodecagon examples agree with the field criterion, and direct substitution in their stated coefficient pairs gives unit real part and distinct contacts. The rational-line, cubic and ambient cases are also independently reconstructed above. This is a signed independent mathematical ACCEPT of both A87 companion theorems and its finite corollary, not a second original count. The companion rational-center restriction and partial-contact bound in Sections 3–4 are new relative to A87. No external-priority clearance for the companions is asserted.
