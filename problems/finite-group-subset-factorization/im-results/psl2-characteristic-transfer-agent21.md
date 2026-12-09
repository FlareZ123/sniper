# Moving characteristic-two factors across the split-torus grid

Status: candidate analytic partial theorems, with exact finite rank checks in the small-field part. Independent review and external priority pending.

Let q=2^s, G=SL(2,q)=PSL(2,q), T the diagonal torus, U(w)=[[1,w],[0,1]], D(r)=diag(r,r^-1), J=[[0,1],[1,0]], and g a primitive field element. A split means an exact ordered product. These statements extend [the multiplicative grid](psl2-multiplicative-grid-agent21.md).

## Theorems

1. If d is an odd divisor of q+1 with 3<=d<=s, e=(q+1)/d, then the split (2(q-1)d,(q/2)e) exists.
2. If s>=3 is odd, the split (12(q-1),q(q+1)/12) exists. This transfers two characteristic bits for d=3, with q=8 already covered by the known small-order CFS theorem.

In both theorems, A=T X with X explicitly built, and B is a disjoint union of right additive-coset slices of representatives Y. The point is to tile T\G, not merely T\G/U. Each first-column product/axis label has exactly q left T-cosets, with the second column a torsor for U(F_q).

## Coordinate calculation

For t nonzero, define M(t,z)=[[1,(z+1)/t],[t,z]]. Its determinant is 1. The first-column product is t; the second-column product is z(z+1)/t. For M(t,z)D(r), after left T normalization of the first column to (1,t r^2), the second-column top entry is (z+1)/(t r^2); this is the additive fiber coordinate. For M(t,z)J D(r) with z not 0,1, normalization of the first column to (1,u r^2), u=z(z+1)/t, gives second-column top entry z/(u r^2). At z=0 or 1 the first column lies respectively on the x or y axis and the normalized free coordinate is t/r^2 in either case (normalize the nonzero first-column entry to 1). Right U(w) adds w to this free coordinate. These formulas follow by direct multiplication and use no choice of transversal theorem.

## One-bit transfer

Write e=(q+1)/d. The case e=1 is impossible under d<=s; choose c!=0 with
- c^2/g in the image of z -> z^2+z;
- c^2 g^(d-2)(1+g) outside span_F2(g,g^2,...,g^(d-2)).

This is possible: the first condition cuts out a subspace of dimension s-1 in c^2, since the map has kernel {0,1}; the second forbids a subspace of dimension d-2<=s-2 after invertible scaling. Choose z with z^2+z=c^2/g. Define t_i=c g^i for i=0,...,d-1, and u_i=c g^(q-2-i) for i=0,...,d-3. Then t_i u_i=c^2/g. Take the two rows M(t_i,z),M(t_i,z+1) for i<d-2, and M(t_i,0),M(t_i,1) for i=d-2,d-1.

For j=0,...,e-2, take Y_j=D(r_j) with r_j^2=g^(jd). Each label t_i r_j^2 has two entries whose coordinates differ by 1/(t_i r_j^2). These d differences are independent over F2: they are a common nonzero multiple of 1,g^-1,...,g^-(d-1), and g has degree s. Choose a linear functional taking value 1 on each difference, and let W_j be its kernel. Then X Y_j U(W_j) covers each corresponding q-element fiber exactly once.

For the exceptional representative Y_(e-1)=J, every nonaxis u_i label has two entries differing by 1/u_i, and each axis has two entries differing by t_(d-2)+t_(d-1). Multiplying all these differences by c gives g,g^2,...,g^(d-2) and c^2 g^(d-2)(1+g), independent by choice. Take W_(e-1) the analogous kernel. The normal labels have exponents 0,...,q-d; the exceptional nonaxis labels have exponents q-d+1,...,q-2. Both axes occur. Hence all left T-cosets are covered exactly once. Set B=union_j Y_j U(W_j). Its size is e q/2, by the uniqueness just proved. The size of A is 2d(q-1). This proves theorem 1.

## Two-bit construction for d=3

Now e=(q+1)/3 and s odd, s>=5. Put lambda=c^2!=0, t_i=c g^i (i=0,1,2), u_0=c g^-4, u_1=c g^-3. Choose z0,z1,z3 with
z0^2+z0=lambda g^-4, z1^2+z1=lambda g^-2, z3^2+z3=lambda g^-1.
Use twelve X matrices M(t_i,z) with z in the following four-element sets:
i=0: {0,1,z0,z0+1}; i=1: {0,1,z1,z1+1}; i=2: {z1,z1+1,z3,z3+1}.
The right sides are nonzero and pairwise distinct, so each displayed set has size 4.

For e-2 normal columns use D(r_j), r_j^2=g^(3j), j=0,...,e-3. Each first-column label appears four times, with coordinates an affine translate of r_j^-2 times the two-dimensional space spanned by 1/t_i and respectively z0/t0,z1/t1,(z1+z3)/t2. Denote those three spaces by D_i. If a codimension-two common complement W exists (F_q=D_i direct sum W for all i), use W_j=r_j^-2 W. Then every normal fiber is covered exactly.

Use J and JD(g) for the exceptional columns. Each u0 and u1 label occurs four times in the first column J, with coordinates affine translates of the spaces E0=span(1/u0,(z0+z1)/u0), E1=span(1/u1,(z1+z3)/u1). For JD(g), the labels and coordinate spaces are respectively multiplied by g^2 and g^-2. Each exceptional column hits both axis labels twice, at coordinates t0,t1 for J, and g^-2 t0,g^-2 t1 for JD(g). Put Delta=t0+t1. Find a common nonzero linear functional l annihilating Delta and g^-2 Delta and nonzero on each of E0,E1,g^-2 E0,g^-2 E1. Choose f0 taking value 1 on Delta and on the unique nonzero vectors of E0 intersect ker(l), E1 intersect ker(l). Choose f1 analogously for g^-2 Delta and the scaled spaces. Then W0=ker(l) intersect ker(f0) and W1=ker(l) intersect ker(f1) are codimension-two common complements for their respective nonaxis spaces. On either axis the two translates of W0 fill one l-hyperplane, and two translates of W1 fill one l-hyperplane. Replace W1 by a translate W1+w, choosing l(w)=1+l(t0)+l(g^-2 t0), so these hyperplanes are complementary. This simultaneously tiles both axis fibers. Normal exponents are 0,...,q-6, exceptional exponents q-5,q-4,q-3,q-2. All q+1 fibers are now exactly tiled. B is the union of the normal and exceptional right U slices, each of size q/4. Thus (|A|,|B|)=(12(q-1), e q/4).

## Uniform existence of the linear complements

The following sufficient rank conditions are convenient. Multiply the normal and exceptional vectors by c to clear the denominators. Require each of the following two lists to be F2-linearly independent:
N = (1,g^-1,g^-2,z0,g^-1 z1,g^-2(z1+z3));
E = (g^4,g^3,g^2,g, g^4(z0+z1),g^3(z1+z3),g^2(z0+z1),g(z1+z3), lambda(1+g),lambda(g^-2+g^-1)).
For N, map the first three basis vectors to (1,0) and the last three to (0,1), and extend linearly to F_q, giving the common complement after undoing scaling. For E choose l value 1 on the first four, 0 on the last six. Then the required lines in ker(l) are the four displayed z-vectors, and f0,f1 exist by independence with the corresponding Delta vectors. Undo the scaling by c.

Here is a finite-field argument for existence when s>=17. Work temporarily over K=F_q(L), L an indeterminate. The three polynomials Z_i^2+Z_i=a_i L, a_i=g^-4,g^-2,g^-1, have joint splitting field of degree 8: the Galois group embeds in F2^3 by translation of the roots; if it were proper, a nonzero F2-linear combination of the Z_i would be fixed and in K. Its Artin-Schreier image would be a nonzero multiple of L (the a_i independent, since g has degree s). But a rational function squared plus itself has either no pole at infinity or a pole of positive even order there, never a simple pole. Hence all eight translations occur.

Regard the lists N,E as functions in that splitting field with lambda=L. No nonempty F2-linear combination of either list is identically zero. Indeed 1,L,Z0,Z1,Z3 are linearly independent over F_q: a relation involving some Z_i contradicts translation by its unit vector; the other two functions are independent. In N the coefficients of the three Z_i force all three z-vector coefficients to vanish, then the distinct powers are independent. In E the coefficients of Z0 and Z3 force all four z-vector coefficients to vanish (g^4,g^2 independent and g^3,g independent); the two L coefficients are distinct nonzero; and g,g^2,g^3,g^4 are independent because s>=5.

For each nonempty combination F, take the product of its eight translates under the Galois group. This norm is nonzero and is a polynomial in L: all roots are integral over F_q[L], and the invariant norm is in its fraction field; the polynomial ring is integrally closed. Its degree is <=8. To see the bound, extend the valuation at infinity, normalized with v(L)=-1. Each Z_i satisfies v(Z_i)=-1/2 by the equation; each translate F has v>=-1, so the norm has v>=-8. At any lambda for which all three root equations split in F_q, if a chosen combination vanishes then its norm polynomial vanishes at lambda (the invariant product specializes to the product over all eight root choices; equivalently use the resultant norm in the finite free algebra with the three quadratic relations).

The simultaneous trace-zero conditions Tr(a_i lambda)=0 cut out an F2-subspace of size >=q/8: the image of Z^2+Z equals the trace-zero subspace, since both have size q/2. There are at most (2^6-1)+(2^10-1)=1086 nonzero combinations to avoid, each excluding at most 8 values. For q>=2^17, q/8>8688. Therefore some lambda meets the trace conditions and both rank conditions, necessarily lambda!=0. Take its unique square root c. This proves uniform existence.

For odd s=11,13,15, the rank conditions hold for the following explicit parameters. Field elements are binary polynomial encodings modulo the listed monic polynomial encoded as an integer, g=2. In each row g is primitive and the three equations and ranks (6,10) are verified by the accompanying script.

| s | polynomial | lambda | z0 | z1 | z3 |
|---:|---:|---:|---:|---:|---:|
|11|2053|33|1405|1771|889|
|13|8219|43|6653|1679|5455|
|15|32771|35|25973|17449|27889|

For s=5,7,9 use direct common-complement masks instead of the sufficient full ranks. A mask m means linear functional parity(m bitwise_and x). Data (s, polynomial, c, (z0,z1,z3), (normal masks), (l,f0,f1)):
(5,37,1,(29,21,7),(3,8),(7,25,1));
(7,131,8,(23,19,65),(1,26),(6,9,3));
(9,529,1,(239,107,355),(3,13),(15,21,6)).
The exact rank/mask checker verifies the conditions above without searching. The q=8 split follows from the published small-order CFS result, completing theorem 2 for all odd s>=3.

## Relevance and limits

Theorem 1 handles the q=64 split 416 x 630 and the q=128 split 762 x 2752. Theorem 2 handles q=128 split 1376 x 1524. It does not settle mixed splits with no full torus or higher bit transfers. These are candidate partial results toward Hooshmand's PSL2(even) question and CFS, not a resolution of the original conjectures. Exact finite replay of the actual left-T cosets was performed for theorem 1 at q=8,32,64,128,512,1024 (seven d cases), and theorem 2 at q=32,128,512. The finite rank/mask script below provides a short independently runnable certificate for the finite cases in the uniform theorem. 
