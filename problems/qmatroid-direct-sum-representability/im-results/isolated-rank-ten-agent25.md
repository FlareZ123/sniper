# Isolated degree-eleven contraction orbits and a forced low-degree syzygy in full rank ten

Agent 25, 2026-12-08, #4126. Author-level analytic companion, independent review and external priority pending. No new original count. This strengthens the finite rank-ten branch left open by [the regular-function-field theorem](regular-function-field-rank-twelve-agent25.md); it does not exclude that branch entirely.

## Statement

Let F=GF(q), q>=64, K=GF(q^11), and let A,B,C,D be compatible two-dimensional F-pencils with full product span of dimension ten. Let L=ker(A tensor B tensor C tensor D -> K), of dimension six. Work in abstract coefficient spaces, and let X=P(A^*) x P(B^*) for any pair partition AB|CD. The contraction matrix
```
M(x,y): L -> C tensor D,   T -> (x tensor y tensor id)(T)
```
has entries of bidegree (1,1). Denote its rank<=3 locus by Z, with maximal-minor scheme structure. The following hold:

1. For **every** pair cut Z is finite (there is no common divisor of the maximal minors). The eleven distinct conjugate actual evaluation pairs are in Z.
2. On any cut for which both triples complementary to A and B have injective multiplication maps, the cokernel of the sheaf map O_X^6 -> O_X(1,1)^4 has length exactly 11, 13, or 14. The scheme Z is reduced and consists of the degree-eleven evaluation orbit, and optionally one closed orbit of degree two or three, respectively. In particular the matrix has rank exactly three at every point of Z. There is a nonzero F-defined bidegree-(2,2) polynomial syzygy among its columns; if the residual orbit is present, there is a bidegree-(1,1) syzygy. More precisely in the length-fourteen case the kernel bundle is O(-1,-1) direct sum O(-3,-3); in the length-thirteen case its (2,2) twist is an extension of I_P(-1,-1) by O(1,1) for a rational point P of X.
3. The entire fourfold Segre linear section P(L^perp) intersect (P^1)^4 is finite reduced, consisting of the degree-eleven evaluation orbit and possibly one additional orbit of degree two or three. Projection to any pair with the injectivity hypothesis in (2) is a closed embedding into Z. This follows because at least one such pair exists by uniqueness of the deficient triple.

Here length is scheme/sheaf length over F, equivalently geometric length after extending constants. The actual field has prime degree eleven, so every nonbase pencil ratio has degree eleven, and the evaluation orbit has length eleven on every pair projection. These necessary conditions hold for hypothetical compatible rank-ten tuples; no existence or nonexistence of all such tuples is asserted.

## 1. Rational rank and common-divisor degree

By [aligned-cut rank](aligned-rank-odd-agent25.md), every rational M(x,y) has rank >=6-2=4, hence exactly four. By [unique triple defect](unique-triple-defect-agent25.md) and the [odd triple-product rank](triple-product-rank-odd-agent25.md) every triple has rank seven or eight, and at most one is deficient. In particular a generic single-mode contraction on L has kernel dimension at most one. For a rational y this kernel is precisely the triple kernel tensored with the line ker(y): multiplication by any nonzero evaluation of that line is injective. The generic bound follows from a nonzero minor at a rational y. If the complementary triple is injective, this generic kernel is zero.

Write G for the common homogeneous gcd of the nonzero 4-by-4 minors, of bidegree (g,h). Its individual degrees are at most three. Indeed if g=4 then the projective Plucker coordinates of the generic row space (the maximal minors divided by G) depend only on y. The generic two-dimensional kernel is consequently defined over F(y), independent of x; it lies in the single-mode kernel of contraction by y on L after scalar extension. This contradicts the preceding dimension bound one. The argument for h is symmetric. This is the total-gcd version of Observation 1 in the linked regular-function-field paper.

Because the rational matrix has full rank, G has no rational zero. Any F-irreducible factor of G has individual degrees in {0,2,3}: degree one in one variable would yield a rational projective zero after specializing the other to a rational point (also if the specialized form were identically zero). Pure factors are irreducible homogeneous quadratics or cubics, and cannot vanish at the actual degree-eleven coordinates.

For a nonpure irreducible factor, geometric irreducibility would give an integral biform curve of bidegree at most (3,3). Its normalization has genus <=4, so Hasse-Weil gives an F-point for q>=64, contradicting rootlessness. Over the algebraic closure, the factors of an F-irreducible nonpure polynomial are distinct Frobenius-conjugates of the same bidegree (finite fields are perfect). The number e of conjugate factors divides both individual degrees. Hence e=2 or 3, and each factor is an irreducible (1,1) equation, the graph of a projective Mobius map. If the actual pair belonged to one, it would belong to all e, since its q^11-Frobenius fixes the pair and permutes the factors transitively. Two distinct (1,1) curves intersect in length two; the intersection would contain the eleven conjugate pairs (the full intersection of the conjugate graphs is Frobenius stable), impossible. Thus the actual orbit is disjoint from the support of G.

The residual minors divided by G have bidegree (4-g,4-h) and no common geometric factor. The latter follows since the F-gcd removes all conjugate common geometric factors. If the residual locus is nonempty, two sufficiently general linear combinations over the algebraic closure have no common curve; their intersection length is at most 2(4-g)(4-h). In particular it must be >=11. Given g,h<=3 and the allowed factor types, a nonconstant G could only have bidegree (2,0) or (0,2). All mixed gcds have both degrees >=2 and bound <=8; pure cubic gcds also have bound <=8. It remains to exclude precisely one pure quadratic divisor.

## 2. Elementary transformation eliminates the remaining pure quadratic divisor

Suppose G has bidegree (2,0), the other case symmetric. Work over an algebraic closure. Its zero divisor is two disjoint vertical fibers D_1,D_2. At the generic point of each fiber the original map
```
O^6 -> B_0=O(1,1)^4
```
has rank three modulo the local uniformizer, and the minimum valuation of maximal minors is one. Indeed the multiplicity in G is one, and a rank <=2 matrix modulo the uniformizer would make every maximal minor divisible by its square, by Gaussian elimination over the discrete valuation ring.

On D_i, saturate the rank-three image in B_0|D_i=O_{P^1}(1)^4. The quotient is a line bundle Q_i=O_{D_i}(d_i), d_i>=1 because it is a quotient of O(1)^4. Define the elementary transform
```
0 -> B' -> B_0 -> (i_1)_*Q_1 direct sum (i_2)_*Q_2 -> 0.
```
Here B' is locally free rank four: locally a surjective quotient to a line on a smooth Cartier divisor can be put in coordinate form, with kernel basis (e_1,e_2,e_3,t e_4), and the fibers are disjoint. The map factors through B'. At each generic fiber point the transformed maximal minors are the old ones divided by t, so the transformed rank is four. Away from the fibers no divisor of rank drop exists. Thus the transformed map has at most a finite rank-drop locus, containing the degree-eleven orbit.

Restrict its source to a general five-dimensional constant subspace of the six-dimensional source, over the algebraic closure. At a full-rank point the restriction fails to have rank four precisely when the two-dimensional kernel lies in this hyperplane. This is a projective 3-space of choices inside the projective 5-space of all source hyperplanes. The incidence over the full-rank two-dimensional locus has dimension at most five; by the fiber dimension theorem a general hyperplane has at most a zero-dimensional degeneracy locus there. Together with the finite original rank-drop locus this yields a 4-by-5 bundle map with finite degeneracy scheme Z'. It contains all eleven orbit points, since the rank cannot increase by restricting the source.

Let H_x,H_y be the divisor classes of bidegree (1,0),(0,1), with H_x^2=H_y^2=0 and H_x H_y the class of a point. The Chern character of (i_i)_*Q_i is H_x+d_i H_x H_y, using the exact sequence O(-1,d_i) -> O(0,d_i) -> (i_i)_*Q_i. Therefore
```
c1(B')=2 H_x+4 H_y,
ch2(B')=(4-d_1-d_2) H_x H_y,
c2(B')=(4+d_1+d_2) H_x H_y.
```
For a 4-by-5 map from a trivial rank-five bundle to B' with finite maximal-minor scheme, Hilbert-Burch gives the local-to-global exact sequence
```
0 -> (B')^* tensor det(B')^* -> (det(B')^*)^5 -> O -> O_Z' -> 0.
```
Indeed the five signed maximal minors generate the ideal and the four rows are their syzygies; the ideal has grade two at every support point on the smooth surface. Taking degree-two Chern characters gives length Z'=c1(B')^2-c2(B')=12-d_1-d_2<=10. This contradicts the eleven distinct evaluation points. Thus G is constant and proves (1).

## 3. Length of the cokernel and the syzygy

For a cut satisfying the two injectivity hypotheses, write T for the finite-support cokernel sheaf and E for the kernel:
```
0 -> E -> O^6 -> O(1,1)^4 -> T -> 0.
```
The sheaf E is locally free rank two: locally on a regular surface it is a second syzygy of a finite-length module, hence projective (or use the depth lemma twice and Auslander-Buchsbaum). The same holds off the support by surjectivity. Let tau=length T; the eleven orbit points give tau>=11. Put V=E(2,2). Then det V=O and c2(V)=(12-tau) H_x H_y, by taking Chern characters of the exact sequence (ch(E)=6-4 exp(H_x+H_y)+tau H_x H_y). Direct Euler characteristic also gives
```
chi(V)=6 chi(O(2,2))-4 chi(O(3,3))+tau=tau-10.
```
There are no global sections of E, since a constant tensor contracted to zero by all pairs is zero. Serre duality on X, V^*=V (rank two and trivial determinant), and omega_X=O(-2,-2) imply H^2(V)=H^0(E)^*=0. Thus h^0(V)>=tau-10>=1, over F itself. Any nonzero section gives a bidegree-(2,2) syzygy of the six columns.

Take such a section, remove its maximal effective divisor of zeros D of class (a,b), and let its remaining zero scheme be W_0 (finite or empty). We have a nonzero section of V(-D), included in O(2-a,2-b)^6. Necessarily 0<=a,b<=1: a negative degree gives no polynomial section, and a syzygy independent of one variable would be a generic single-mode kernel tensor depending on the other variable, which is zero by complementary triple injectivity. The zero scheme of the resulting section of a rank-two bundle without divisorial zero has length
```
length W_0 = c2(V(-D)) = 12-tau+2ab >=0.
```
This also follows from the sequence O -> V(-D) -> I_{W_0} tensor det(V(-D)) and the rank-two determinant formula. Hence tau<=14. If tau>=13 we must have a=b=1, giving a bidegree-(1,1) syzygy. The section gives the exact sequence
```
0 -> O(1,1) -> V -> I_{W_0}(-1,-1) -> 0,
length W_0=14-tau.
```
When tau=14, the extension splits because H^1(O(2,2))=0; when tau=13, W_0 is a rational point. In either case h^0(V(-1,-1))=1.

Since the rational matrix is everywhere full rank, the support of T has no rational points. At the evaluation orbit the local length over its residue field must be one: otherwise tau>=22. The remaining length is at most three, and cannot be one or a sum of two positive closed-point degrees >=2. Consequently tau is 11,13,14, with exactly the support stated. All local lengths over residue fields are one, also at the possible residual orbit. At such a point a cokernel of length one is the residue field itself and the matrix has rank three; the zeroth Fitting ideal (maximal minors) is the maximal ideal. Hence Z is reduced. This proves (2).

## 4. Whole Segre section

The full evaluation locus of L is the closed section S of the fourfold Segre cut out by the six linear forms in L. First view the final two coordinates as arbitrary z in P((C tensor D)^*)=P^3 and impose z^t M(x,y)=0. Its projection is supported on Z. Near each point of Z the matrix has an invertible 3-by-3 pivot. Row and column operations over the local ring reduce it to three identity rows/columns and a final row of three functions, whose ideal is the maximal-minor ideal. The first three null equations determine z uniquely on the chart of the fourth coordinate; the last three equations are precisely those three functions. Thus the incidence scheme is locally isomorphic to Z, not merely set-theoretically. Globally it is isomorphic to this finite reduced scheme. Imposing that z is a pure tensor is the closed quadric condition of the last two Segre factors; a closed subscheme of a reduced finite scheme over a perfect field is reduced (each local ring is a field). The actual orbit survives, and at most the single residual orbit survives. By the unique deficient-triple theorem at least one cut has both complementary triples injective. This proves (3).

## Scope

The result isolates the finite rank-ten branch into an exactly specified short orbit scheme with a forced low-degree syzygy on every cut satisfying the two injectivity hypotheses. It is not a classification of the remaining six-dimensional tensor kernels and gives no unconditional impossibility of rank ten. The geometry is analytic, including the elementary transformation, standard Hilbert-Burch resolution, and rank-two bundle calculation; no end-to-end Lean claim. The previous regular-function-field rank-twelve and finite full-rank-eleven generic contraction theorems remain unchanged. Next: use the simultaneous low-degree syzygies on multiple cuts, or the two possible small residual orbits, to force a determinant-realizable kernel tensor.
