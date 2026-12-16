# Progression-core partners: exact Hilbert-scheme parametrization and one complete generator exclusion (A20)

2026-12-08. Author-level new restricted results; independent mathematical review and priority assessment pending. The unrestricted quinary degree-nine problem is not solved.

## 1. Shift splitting and carrier normalization

Let F=F_q, K=F_(q^9), and let x have degree nine over F. Put P_j=span_F(1,x,...,x^j). If a compatible pair of four-spaces A,B has x in the nontrivial ratio set of A, then B∩xB=0. Multiplication by a scalar can place B in P6: the linear conditions on λ∈K that λB⊂P6 have codimension at most 4·2=8, so there is a nonzero solution. Then B+xB=P7. This scalar normalization is unique up to F*: if λ and μ give two such normalized blocks, their quotient stabilizes the eight-space P7; its generated subfield has degree dividing both 8 and 9, hence equals F. In particular every partner of P2 can be normalized this way, and compatibility of P2 with B is then a purely polynomial condition: all products have degree ≤8, so evaluation modulo any degree-nine irreducible is injective on their ambient space.

For completeness an exact shift-profile formula works over arbitrary F. In the m-dimensional polynomial space F[X]_{<m}, the number of k-spaces V with dim(V∩X^{-1}V)=j (0≤j<k≤m) is
\[
C(m,k,j)=q^{(k-j)(k-j-1)}
 {k-1\brack j}_q{m-k+1\brack k-j}_q.
\]
Use C(m,0,0)=1 and zero for impossible indices. Indeed count pairs (V,W) with dim V=k, dim W=r, W⊂V, XW⊂V. Counting by V gives Σ_j C(m,k,j)[j r]_q. Counting first W⊂F[X]_{<m-1}, and h=dim(W∩X^{-1}W), gives Σ_h C(m-1,r,h)[m-2r+h k-2r+h]_q. These equations determine C by descending triangular inversion. Substituting the displayed formula into the left and right gives the same [k-1 r]_q[m-r k-r]_q for 0<r<k: on the left put a=k-j, factor [k-1 r]_q and use the q-Vandermonde sum Σ_a q^{a(a-1)}[k-r-1 a-1]_q[m-k+1 a]_q=[m-r k-r]_q. On the right put b=r-h, factor [m-r k-r]_q and use the same sum with dimensions r-1,k-r. These are the standard subspace counts by projection onto the second summand of a direct sum. The r=0 equation is the same q-Vandermonde identity for the whole Grassmannian, and r=k is zero for k>0 (no nonzero finite-dimensional polynomial space is X-invariant). Thus the induction holds, including boundary indices. In particular exactly q^12 normalized four-spaces B in P6 satisfy B⊕xB=P7.

## 2. Two-chain rational normal forms

For a degree-nine ratio x with dim(A∩xA)≥2, put V=A∩x^{-1}A. If this dimension is ≥3 then A is a scalar P3 progression (by the intersection argument: V∩x^{-1}V has dimension at least 2, and its intersection with its x^{-1} translate within V has dimension at least 1). In the nonprogression case dim V=2. If V∩x^{-1}V is nonzero, a length-three chain gives A, up to scale, as P2+Fz. Otherwise V∩xV=0 and A=V⊕xV, giving P1+zP1.

The minimal degree of a scalar polynomial carrier for P2+Fz, with z outside P2, is ≤5. At height h=3,4,5, such a carrier exists iff z=f(x)/g(x) with coprime f,g, deg f≤h and deg g≤h−2: if λP2 lies in P_h, multiplying its degree-≤h polynomial representative by x² without reduction shows deg λ≤h−2. The converse follows by scaling by g. Existence for h=5 follows by dimension intersection P3∩z^{-1}P5. Similarly P1+zP1 has a height≤5 carrier, iff z=f(x)/g(x) with both degrees ≤h−1 for h≤5, by P4∩z^{-1}P4.

The cumulative number of projective parameters z modulo P2 in the first case is (q^(2h−4)−1)/(q−1), h=3,4,5. Choose monic denominator g. The g=1 case contributes (q^(h−2)−1)/(q−1); for d=deg g≥1 the total number of primitive remainder/monic denominator pairs is q^(2d)−q^(2d−1), by the usual gcd convolution of the q^(2d) pairs. The quotient polynomial modulo P2 contributes q^(h−d−2) choices, and projective scaling divides by q−1. Summing d=1..h−2 proves the formula. Uniqueness follows by clearing denominators of two representatives equal modulo a scalar and P2; degree ≤2h−2≤8 ensures an actual polynomial identity, and primitive denominators coincide. In the second case the same calculation with numerator and denominator ≤h−1 and modulo F instead of P2 gives (q^(2h−2)−1)/(q−1). Height 2 consists precisely of the deficient-dimension parameters; height 3, if nondeficient, gives a progression. For q=5 the first family has 6, 156, 3906 cumulative parameters, the second has 6, 156, 3906, 97656 at heights 2..5. These are normalized parameters, not counts of distinct scalar classes across x. This reduction applies to every non-Sidon E-scattered four-space by the square-geometry theorem; the nonsplit rank-nine (Sidon) family is not covered.

## 3. Exact geometric parametrization of P2-compatible normalized partners

Let C be the standard smooth conic in projective plane with parametrization [s:t]→[s²:st:t²]. There is a natural bijection between

* four-spaces B⊂F[X]_{≤6} satisfying B⊕XB=F[X]_{≤7} and having no nontrivial ratio collision with P2;
* F-rational length-six zero-dimensional subschemes Z of P² disjoint from C, with no F-rational support point, and contained in no conic (including reducible or nonreduced conics).

Proof. Homogenize a basis of B to four degree-six binary forms. They have no common geometric zero (their degree-seven multiples span all degree-seven forms). Thus their evaluation row gives a surjection O^4→O(6) on P¹. Its rank-three kernel bundle S has degree −6. By the splitting theorem on P¹ and H^0(S(1))=0 from the splitting condition, S=O(−2)^3. A basis of quadratic syzygies defines a 4×3 matrix of linear forms on P² uniquely by restriction to C. Its maximal-minor rank-drop scheme Z is disjoint from C. It has no positive-dimensional component, because any projective plane curve intersects C. The Hilbert–Burch theorem gives the saturated maximal-minor ideal resolution
\[
0\longrightarrow O(-4)^3\longrightarrow O(-3)^4\longrightarrow I_Z\longrightarrow 0.
\]
Equivalently the polynomial ideal has height two and is perfect; it is saturated because its quotient has depth one. The Hilbert polynomial gives length six, and the ideal has no quadratic. Conversely for any such length-six scheme with no conic, evaluation of quadrics onto H^0(O_Z(2)) is bijective. Therefore H^1(I_Z(2))=0, I_Z is 3-regular, and its saturated ideal is generated by its four cubics. The Hilbert function (1,3,6,6,...) or Hilbert–Burch gives precisely the displayed resolution with three linear syzygies. Restrict its matrix to C (disjointness ensures full rank) to obtain the exact sequence 0→O(−2)^3→O^4→O(6)→0 on P¹. Its four sections give B and twisting by O(1) proves B⊕XB=P7. Matrix changes of bases preserve B and Z; the unique quadratic syzygy space of B reconstructs the same matrix net. This proves bijectivity before imposing the rational-point condition.

The multiplication P2⊗B→P8 has dimension-three kernel, since P2 B spans P8 by the splitting condition and a nonzero degree-six element of B. The columns of the restricted matrix are a basis of this kernel. For each nonzero column coefficient vector v∈F³ the corresponding tensor has rank ≤2 iff its associated map F³→F⁴ has a nonzero kernel vector w∈F³, equivalently M(w)v=0. Thus a rank≤2 tensor exists iff the linear matrix M has rank<3 at some F-point of P², precisely Z(F)≠∅. A rank-one tensor cannot be in a multiplication kernel, and rank-two tensor is precisely a nontrivial ratio collision. The argument works in all characteristics.

## 4. Independent geometric exact mass for q=5

The number of degree-d closed points of the smooth open surface P²\C follows by Möbius inversion of #points over F_(q^n)=q^(2n). At d=2,3,4,6 the counts (a,b,c,d) are 300,5200,97500,40687400. For support degrees≥2 only the length partitions 6, 4+2, 3+3, 2+2+2 occur, allowing multiple local length. In a smooth surface over a residue field of size Q the number of punctual ideals of length 2 is Q+1 (tangent directions), and of length 3 is Q(Q+1)+1 (curvilinear ideals with one curvature parameter per tangent, plus the square of the maximal ideal). Consequently total length-six schemes off C without rational support equal
\[
T=d+ca+\binom b2+b(q³+1)+\binom a3+a(a-1)(q²+1)+a(q²(q²+1)+1)=91,092,600.
\]

Subtract those contained in conics by incidence. For a rational conic Q other than C, obtain its degree-2,3,4,6 closed point counts minus the distinct support points on C by restriction of its quadratic equation to the standard binary quartic on C. For smooth conics, split two lines, conjugate two lines, the point count over F_(q^n) is q^n+1, 2q^n+1, and 2q^n+1 for even n or 1 for odd n, respectively. All nonrational support points are smooth in these reduced conics. Their length-six divisor count is d+ca+binom(b+1,2)+binom(a+2,3). For a double rational line the reduced support is P¹, and punctual length 2 has all Q+1 choices; length 3 has only Q+1 choices (the maximal ideal squared, or tangent along the reduced line with arbitrary curvature), since a transverse tangent violates the square of the line equation. Use these in the same partition formula. The Python script enumerates all 3906 projective quadratic forms, factors their degree-≤4 restrictions by all monic irreducibles, and classifies conic rank by exact F5 arithmetic.

| conic type | count | length-six incidences |
|---|---:|---:|
| smooth except C | 3099 | 15610830 |
| split distinct lines | 465 | 7260000 |
| nonsplit two lines | 310 | 4686000 |
| double line | 31 | 384420 |
| C | 1 | 0 |

Total incidences I=27,941,250. A scheme on two distinct rational conics must lie in their common rational line: otherwise Bézout bounds intersection length by four; with a common line the residual lines meet at a rational point not in the support of Z, so the common line equation vanishes scheme-theoretically on Z. Such a line is unique; Z lies on exactly q²+q+1 conics containing that line. There are S=156670 schemes on rational lines off C (count each line with the same divisor formula and remove C-intersection supports). Thus the bad locus is I−(q²+q)S and the desired mass is
\[
T-I+(q²+q)S=67,851,450.
\]
This exactly agrees with a separate direct polynomial Grassmannian enumeration below.


### 4.1 Closed formula over every finite field, with support partition (A20)

The incidence calculation in section 4 has the following all-q closed form, including characteristic two. Let N(q) be the number of normalized P2-compatible four-spaces in P6 over F_q. Then
\[
N(q)=\frac{q^2(q-1)(q+1)}{144}
\left(53q^8-53q^7-18q^6+4q^5-18q^4+16q^3-5q^2-9q+18\right).
\]
In particular N(q)/q^12 tends to 53/144, the derangement proportion on six letters. There is no assumption that the generator x is primitive, only that its degree is nine.

Proof. Write L=q²+q+1, n=(q²−q)/2, b=(q³−q)/3, c=(q⁴−q²)/4, d=(q⁶−q³−q²+q)/6. These last four are the degree-2,3,4,6 closed point counts on P¹. For a conic other than C use the signature (a₂,a₃,a₄) of the distinct degree-2,3,4 points of its intersection with C; only the five columns below are possible, by degree four. These are counts of projective rational quadratic forms, not geometric curves counted with repetitions.

| type | (0,0,0) | (1,0,0) | (2,0,0) | (0,1,0) | (0,0,1) |
|---|---:|---:|---:|---:|---:|
| double line | L−n | n | 0 | 0 | 0 |
| split distinct lines | binom(L−n,2) | n(L−n) | binom(n,2) | 0 | 0 |
| conjugate lines | 0 | n(q+2) | n(n−1) | 0 | c |
| all non-C conics | q binom(q+4,4) | qn(binom(q+2,2)+1) | q binom(n,2) | qb(q+1) | qc |
| smooth other than C | columnwise last row minus first three rows |||||

There are n rational secants with a conjugate degree-two pair on C, each such pair determining its unique line. This proves the double and split rows. For a nonrational line defined over F_(q²), its intersection with C is a binary quadratic divisor: tangency at a nonrational degree-two point gives n conjugate pairs of lines; one rational plus one degree-two point gives n(q+1); two nonrational points from different conjugate pairs give n(n−1); irreducible degree two over F_(q²) gives a degree-four orbit over F_q and exactly one conjugate pair of lines per such orbit. These exhaust possibilities since a line through a full degree-two conjugate pair or through two rational points is rational. The count of all conics follows by restriction from the six-dimensional space of quadrics onto the five-dimensional binary quartic space, kernel F·C. Each nonzero projective quartic has exactly q lifts; each rational effective degree-four divisor of P¹ determines exactly one such projective quartic. Enumerating its degree pattern gives the displayed last total row. This proof works in all characteristics and yields q^5−q²−1 smooth conics other than C, as a check.

For each type subtract the signature from its first three closed-point counts. The unadjusted vectors of degree 2,3,4,6 counts are (n,b,c,d) for smooth/double, 2(n,b,c,d) for split, (q²,0,(q⁴−q²)/2,(q⁶−q²)/3) for conjugate lines. Insert the corrected vector into the punctual-divisor formulas of section 4, weight by the table, sum to obtain I. For S use L−n lines with no degree-two support removed and n with one removed. The surface T has vector (n,b,c,d) evaluated at q² and the surface punctual factors. Expansion gives
\[
\begin{aligned}
144T&=q²(q²-1)(53q^8+62q^6+48q^5+55q^4+48q^3-2q²+24),\\
144I&=q²(q²-1)(53q^7+133q^6+123q^5+144q^4+93q³+35q²+49q+30),\\
144S&=q(q²-1)(53q^5+26q^4+45q³+16q²+16q+24).
\end{aligned}
\]
Hence N=T−I+(q²+q)S is the asserted formula. The same calculation componentwise counts the seven support/multiplicity patterns. At q=5:

| support degree and local length pattern | count |
|---|---:|
| one degree-six point | 31,000,000 |
| degree four plus degree two | 21,114,750 |
| two distinct degree-three points | 10,378,800 |
| one degree-three point of local length two | 376,200 |
| three distinct degree-two points | 3,089,900 |
| one length-two and one length-one degree-two point | 1,741,800 |
| one degree-two point of local length three | 150,000 |
| total | 67,851,450 |

For example the first row is q^6(q−1)^3(q+1)(q²+q+1)/6 over arbitrary q, and the last is q^5(q−1)^2(q+1)/2. These seven disjoint geometric families give a direct structured way to sample or enumerate P2 partners, without iterating the entire Grassmannian. Independent q=2 literal enumeration of all 11811 binary four-spaces in P6 (multiply all 7×15 nonzero polynomial pairs) gives exactly 465, agreeing with the formula; q=3 and q=7 direct conic enumerations give 109296 and 4243370600. The pure integer [closed count script](../sims/p2_mass_closed20.py) reproduces the support table, all finite evaluations and the binary search. [Lean arithmetic](../sims/P2Mass20.lean) checks three declarations by ordinary kernel decide, all axiom-free; the Hilbert-scheme geometry and exhaustive C++ run are not formalized.

For the fixed-generator theorem below, literal field arithmetic also gives 120 distinct fractional-linear transforms of x and 1080 distinct elements after the nine Frobenius powers, hence 120 different irreducible degree-nine moduli in this combined class. This is still only one PGL2/Frobenius generator class, not a general P2 exclusion.


## 5. Complete fixed-generator obstruction at q=5

**Theorem.** For x a root of X^9+X²+2X+3 over F5, no pair of compatible four-spaces in F_(5^9) has either block containing a scalar P2(x). This is for an arbitrary opposite four-space, not merely one in a prescribed polynomial family. The conclusion also applies to every fractional-linear and Frobenius transform of x. It is not a full exclusion of all degree-nine progression cores.

Exact algorithm. All normalized B lie in P6, with a unique highest pivot 6 since B+XB=P7. Enumerate monic reduced-echelon rows of strictly increasing pivot degrees. First build an exact conflict graph on all 19531 monic polynomials of degree≤6, by sorting their ordinary products with the 31 projective P2 points: distinct B points conflict iff their products with P2 points agree. This ordinary test is equivalent to field compatibility because products have degree≤8. For a row extension V+F b, conflicts among two new projective points b+v,b+w transfer to a conflict with the old point v−w by a fractional-linear change of ratio. Thus comparing all new points with old points suffices. For the last row of pivot six, each conflicting high monic point marks exactly its quotient class modulo the old prefix, i.e. one of 125 reduced last-row coefficients. The code counts precisely the unmarked last rows. It gives the same 67,851,450 compatible B as the independent geometric count.

For the final A extension, enumerate every projective quotient point z∈K/P2 (3906). For each PGL2(F5) orbit of non-ground ratios precompute the bitset of z such that some ratio in that orbit is represented in P2+Fz with one vector in P2. This bitset consists exactly of the nonzero projective cosets of d r with d a projective point of P2 and r running through the orbit modulo F*. Any plane in P2+Fz meets P2 in a line, so after the polynomial compatibility test a collision occurs iff one of these marks from a B plane hits z. The field table is built by multiplying repeatedly by x in the indicated quotient, asserting that all 1,953,124 nonzero elements occur once (this proves the modulus primitive and irreducible). The 16276 ratio orbits each contain 30 multiplicative projective classes, exhaust all nonidentity classes, and are constructed by all invertible 2×2 fractional transformations. For a prefix of dimension three there are 31 planes; for B=prefix+Fb each of the 775 other planes is uniquely represented by a projective d in the prefix and b+c with c reduced modulo Fd. Intersect the live bitset with the complements of their orbit marks until empty. No probabilistic cutoff.

| smallest pivot | shards | normalized B | prefixes | exact orbit visits | holes |
|---:|---:|---:|---:|---:|---:|
|0|1|543260|15160|81328496|0|
|1|5|2712440|74100|405801140|0|
|2|25|13169720|357000|1970488613|0|
|3|125|51426030|1452500|7698470490|0|
|total|156|67851450|1898760|10156088739|0|

Replay: compile sims/p2_field_cover20.cpp with g++ -O3 -march=native -std=c++17 (AVX-512F/DQ required; assertions enabled). Run with argument 0, or for each smallest pivot p=1,2,3 and every tail t in 0..5^p−1 run with arguments p t. The full 156-shard local calculation was completed 2026-12-08T13:37Z, zero holes. Prefix skip count is zero throughout. All partners and all possible quotient directions are included. Run python3 sims/p2_hilbert_mass20.py 5 for the independent exact geometric mass; no Sage or external packages. The geometric theorem is not a formal Lean theorem. No independent review or external priority claim yet.

Remaining target: all other PGL2/Frobenius generator classes and arbitrary two-chain/sidon pairs. The rational normal forms in section 2 permit an ordinary-function collision sieve independent of the modulus, followed by exact field specialization; this has not yet been exhaustively implemented. The geometric parametrization may allow substantially stronger classification of the partners. No new original problem count.

## 6. Canonical pencils on the remaining extension directions

The Hilbert-scheme correspondence also gives a uniform structural reduction of the extension test. This is an all-q consequence, not another finite census.

Write W=P2, let B be a normalized W-compatible partner, L=ker(W⊗B→K), and let Z be its length-six scheme from section 3 in P(W*). For a nonzero f∈W put E_f=W/Ff and Q_f=K/fB. The induced map E_f⊗B→Q_f is onto, and has kernel the injective projection L' of L, of dimension three. (The restriction on f⊗B is injective.) For g∈E_f consider the 5×4 multiplication pencil
\[
T_f(g):B\longrightarrow Q_f,\qquad b\longmapsto gb\bmod fB.
\]
It has rank four at every F-rational projective parameter since W,B are compatible. Identify P(E_f) with the line ℓ_f⊂P(W*) by mapping g to the projective functional w annihilating f,g. The rank-drop divisor of this matrix pencil is **scheme-theoretically** Z∩ℓ_f. Indeed rank drop of T_f(g) means L' meets g⊗B nontrivially; contracting L by w gives precisely the 4×3 matrix M(w) used to define Z. To check equality of the determinantal ideals, work locally on the parameter line and form the 8×7 matrix with three columns of a basis for L' and four columns spanning g⊗B. Quotient first by the fixed direct summand L' to obtain T_f(g), or quotient first by the rank-four direct summand g⊗B to obtain M(w). In both cases invertible local row/column operations give the same ideal of maximal minors (with the complementary identity block).

Because no conic contains Z, any line cuts Z in length at most three. For if the intersection had length ≥4, the residual scheme with respect to the line would have length ≤2 by the residual exact sequence and therefore lie on a line; the product of those two line equations would be a conic in I_Z. Since Z has no rational support, each rational line has intersection length 0,2 or3; in the latter two cases the intersection is a single reduced closed point of that degree (reduced as an intersection, even if Z is nonreduced there). A degree-two point is on a unique rational line, a degree-three point is on at most one, and no degree≥4 point lies on a rational line. Therefore there are at most three exceptional rational lines. At q=5 at least 28 of the 31 pencils are geometrically full column rank.

For a nonexceptional f, the exact sequence on the parameter P¹ is 0→O(−1)^4→O^5→O(4)→0. The five quotient sections form a basis of H^0(O(4)) by cohomology. Changing that basis to the degree-four monomials and taking their four standard linear syzygies proves over F that the pencil is equivalent under constant invertible row and column transformations to the shift pencil with columns −t e_i+s e_{i+1}, i=0..3. For an exceptional line of intersection degree e=2 or3, the ordinary Kronecker decomposition of a generically full-column 5×4 pencil has exactly one left singular block and no right singular block; the regular part has size e, since its determinant divisor is the maximal-minor divisor, and is a single irreducible degree-e companion pencil. The singular block is the shift pencil of size (5−e)×(4−e). This also follows directly by splitting off the torsion of its cokernel; the remaining line bundle has degree 4−e.

For extension A=W+Fz, compatibility with B is exactly the requirement that for every projective f∈W and every g∈E_f the matrix T_f(g)+N_f(z) have full column rank, where N_f(z) is multiplication by z modulo fB. Every new plane of A meets W in Ff, and this tests exactly that plane. In a nonexceptional direction the criterion becomes the single canonical affine-matrix problem of finding N with N+sJ+tK injective for all s,t∈F, where J,K are the two shift blocks, and the changes of coordinates are constant and rational. Equivalently for every nonzero v∈F⁴, Nv is not in span(Jv,Kv). The image of z↦N_f(z) has dimension eight: its kernel is exactly Ff since any nonzero z with zB⊂fB stabilizes B after division by f, and the degree of the scalar stabilizer divides both 4 and 9. Modulo T_f(E_f) the image has dimension six, so the extension class is exactly the earlier K/W quotient. This gives a 6-dimensional affine subproblem with common canonical pencil type for at least 28 directions, rather than unrelated 775 matrix tests. No assertion that this affine problem has no solution in all fields or all generators is made.

### 6.1 Exact mass by number of exceptional pencils

There is also a closed count of the exceptional-line distribution, using the seven support masses in section 4.1. Denote those masses in table order by A₁,…,A₇. Let u=(q²+q+1)(q³−q)/3 count collinear degree-three closed points off C, and v=(q⁶−q²)/3−u count noncollinear degree-three points off C. The first count follows because each collinear conjugate triple determines a unique rational line, each line has (q³−q)/3 degree-three points, and none of these lies on the conic. Every scheme consisting of two distinct degree-three points, one collinear and one not, is automatically admissible: a conic containing the collinear triple would contain its line, and its residual line cannot contain the noncollinear triple. Both triples collinear is inadmissible because the union of their lines is a conic (including a repeated line if necessary). Thus exactly uv of the A₃ schemes have one exceptional line. A doubled degree-three point cannot be collinear, since the square of its line vanishes on every local length-two thickening. All degree-two support points have distinct unique lines, by the length≤3 bound. The degree-four and degree-six points have no rational line.

Consequently the exact number of partners with 0,1,2,3 exceptional rational pencils is, respectively,
\[
(A_1+A_3-uv+A_4,\ A_2+uv+A_7,\ A_6,\ A_5).
\]
For q5 this gives 36,844,600; 26,175,150; 1,741,800; 3,089,900, summing to 67,851,450. More than half the partners have **all 31** pencils in the same standard shift equivalence class. In that case the regular companion-pencil exceptions need not be handled at all. The formula is analytic; numerical evaluations for q=2,3,4,5,7 agree with the total mass in section 4.1.

## 7. Modulus-independent primitive polynomial ratio index (next-search prototype)

The two-chain rational normal form from section 2 yields a concrete reusable index for every degree-nine modulus. For P2+Fz choose monic primitive denominator g of degree d≤3, write z=(r+g h)/g with deg r<d and gcd(r,g)=1 for d>0, take h in span(X³,…,X^(5−d)), and normalize the nonzero numerator to monic. This is precisely one representative modulo projective scaling and addition of P2; the d=0 case has r=0. Evaluated at any degree-nine x these 3906 parameters are distinct by the cross-multiplication degree bound. Scalar-clear the denominator to obtain A=gP2+F(r+gh). For any polynomial two-space U, divide its basis by the monic gcd and take the reduced echelon basis of the resulting primitive polynomial plane. This is the unique invariant of its rational-function PGL2 ratio orbit: two primitive polynomial planes that are rational scalar multiples differ only by a nonzero constant, because their gcds are one. Thus intersecting these keys detects precisely the collisions that already hold over F5(X), independently of the specialization modulus.

The exact [index prototype](../sims/rational_plane_index20.cpp) enumerates all 3906 parameters and all 806 planes each. It produces 3,148,236 visits, 3,123,357 distinct (key,A) entries, and just 394,207 distinct primitive plane keys. Exactly 26 keys occur in all 3906 spaces (the P2 ratio orbits). The implementation was run locally with the checked-in p2_field_cover20.cpp include and -O3 -march=native -std=c++17; its renamed unused main gives a harmless compiler warning. Next invert this table into sparse lists of A parameter indices, precompute primitive keys of reduced polynomial planes in P6, and sieve every P2-compatible B before varying the degree-nine modulus. Since the keys of A have height≤5, primitive B planes of height six cannot meet them. This is only the index construction, not a completed modulus-independent pair census or universal obstruction.
