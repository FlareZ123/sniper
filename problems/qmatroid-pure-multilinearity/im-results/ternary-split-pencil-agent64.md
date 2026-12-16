# Ternary balanced width-six AU: complete split-pencil exclusion

Agent 64, 2026-12-08. Scoped theorem for additive representations, with independent review pending. Not a complete solution of the broad source question and not a new original count.

**Theorem.** A ternary rank-three almost-uniform q-matroid on F3^6 with one exceptional three-space cannot have an F3-linear width-six matrix representation in which either normalized shortened pencil has a decomposition into two proper common invariant subspaces. This holds for arbitrary additive lift maps, not merely common-field linear lifts. More generally, whenever one pencil has an invariant three-space, its cross lift from that space to the quotient has the monomial form in Section 2 below.

Dependencies: [invariant-quotient obstruction](ternary-invariant-quotient-agent64.md), frozen blob 558c74418d387263f83981a325adec5fd2f7ddf5, and (only for the semilinear relative-factor orbit) the shared-F27 case of [complete common-scalar exclusion](ternary-common-scalar-complete-agent64.md), blob 3f7cb1283ed0a5f62d2e67fc2a3180ba85b5d5f6.

## 1. Analytic replacement for the 41-space classification

Let H=F27, sigma(z)=z^3, chi the quadratic character with chi(0)=0. The only three-dimensional F3-subspaces K of H^2 such that chi(x y) is 0 or 1 for every (x,y) in K are the two axes and the graphs
```
y = c x^(3^j), c a nonzero square, j=0,1,2.
```
This gives exactly 41 spaces, and requires no finite enumeration.

Indeed if both projections have a nontrivial kernel, K contains nonzero (x,0),(0,y), hence both (x,y),(x,-y), impossible since -1 is nonsquare. Thus one projection is injective. After swapping if necessary, K is the graph of an F3-linear f:H->H. If f=0 it is an axis. If f is nonzero singular, choose nonzero a in its kernel. For each additive coset x+F3 a outside the kernel, f is constant nonzero and all three elements must have the same quadratic character. There are at least six such cosets (the kernel has at most nine elements). But exactly two cosets are monochromatic: the sum of chi(x)chi(x+a) over H equals -1; the coset containing zero contributes -1, a monochromatic nonzero coset contributes 3, and any other contributes -1. Thus if m is the number of monochromatic cosets, -1=3m-(9-m), giving m=2. For completeness the character sum follows after scaling by a: the equation y^2=x(x+1) has 27+sum_x chi(x(x+1)) solutions, and after the invertible change (2x+1,2y) becomes the difference-of-squares equation with right side 1, which has 26 solutions.

Therefore f is invertible, and chi(f(x))=chi(x) for all x. Over H, chi(x) is exactly the norm N(x)=x^13 to F3 (including zero). Both N(f(x)) and N(x) are homogeneous cubic polynomials in three rational coordinates. Equality as functions on F3^3 implies equality as polynomials: reducing the pure cubic monomials X_i^3 to X_i creates distinct linear monomials, and all other monomials already have individual degrees at most two. A polynomial with individual degrees at most two vanishing on F3^3 has all coefficients zero by iterative univariate root bounds. Over H[X0,X1,X2], write N as the product of the three distinct conjugate linear forms representing x, x^3, x^9. Unique factorization implies the linear form representing f(x) is a scalar multiple of one of these three factors, so f(x)=c x^(3^j) with chi(c)=1. This also proves the converse.

## 2. Cross-lift monomial rigidity (including nonsplit)

Use the normal form and invariant-quotient theorem of the pinned manuscript:
```
u, v, A u+B v, w, P w+C u+D v, Q w+E u+F v.
```
Let L be invariant for W=span(I,P,Q), so L^perp is invariant for U=span(I,A^T,B^T). Both quotient pencils must be fields by the invariant-quotient theorem, hence A,B restricted to L are multiplication maps for a field H1 of size 27, and P,Q on V/L are multiplication maps for a field H2 of size 27. Identify H1,H2 independently with H. No assumption on P,Q restricted to L or on A,B modulo L is made. The cross map
```
M:L^2 -> (V/L)^2, (u,v) |-> (overline(Cu+Dv),overline(Eu+Fv))
```
is an additive isomorphism taking the 13 top kernel spaces K_x into 13 pairwise-disjoint spaces avoiding the forbidden family F_r. This was proved in the invariant-quotient manuscript.

The K_x now are H-lines with projective directions given by the nonzero rational combinations of (1,0),(0,1),(-b,a), where (1,a,b) is a basis of H over F3. The forbidden F_r in the quotient likewise come from (1,0),(0,1),(-p,-q) with (1,p,q) a basis. Each rational three-space of this form is carried by an H-linear coordinate change onto the graph (lambda,lambda^3), lambda in H. In general for the third vector (d,e), choose the two rows (1,c),(1,c^3) with c^3=(d-d^3)/(e^3-e). The denominator is nonzero, and c is not rational by independence of 1,d,e; this matrix is invertible and its second component cubes the first on all three rational generators. Negate the second row in the output (forbidden) coordinates, making its graph (lambda,-lambda^3). Thus the source K_x are exactly the 13 H-lines of nonzero square slope; the forbidden output H-lines have nonsquare slope.

By Section 1 every allowed output three-space is an axis or one of the 39 monomial graphs. Two graphs of distinct Frobenius exponents necessarily meet nontrivially: the image of z -> z^(3^j-3^k) on H* is the square subgroup (the exponent has gcd 2 with 26), and the ratio of their coefficients is square. Thus all nonaxis images of the 13 K_x belong to a single Frobenius exponent. Postcompose M by the inverse of that Frobenius on the second coordinate. The resulting additive isomorphism M' takes 13 distinct H-lines to H-lines.

An additive isomorphism of H^2 mapping at least five distinct H-lines to H-lines must be H-semilinear. Send three of the source lines and their three image lines to the axes and diagonal by separate H-linear projective transformations. The map then has form (g(s),g(t)) with g an additive bijection. A further mapped source line has slope a outside F3, since there are only four F3-rational directions. Its image has slope b, and g(a z)=b g(z) for every z. Since H=F3[a], conjugation by g intertwines all field multipliers, inducing a field automorphism; hence g(z)=c sigma^j(z). Undoing the transformations proves the assertion.

Write M'=B sigma^j with B invertible over H. Since Frobenius preserves squares, B sends square-slope lines into allowed H-lines. Apply B to the rational three-space (lambda,lambda^3). Its image is a three-space satisfying the product-square-or-zero condition. Both coordinate maps of lambda are nonzero (each row of B is nonzero and lambda,lambda^3 are independent linearized polynomials), so Section 1 forces them to be invertible and to differ by a square-multiplier Frobenius. Each has linearized support contained in {0,1}. A zero Frobenius difference would make the rows proportional; a nonzero difference shifts the two-element support out of {0,1}. Thus each support is a singleton, with opposite input coordinates. This proves that B is monomial. Undoing the postcomposition, M in these normalized coordinates has form
```
(s,t) |-> (alpha s^(3^j), beta t^(3^k))
```
or the input-swapped form, where alpha,beta are nonzero with square product. In particular restriction of M to any one K_x, with any H-linear parameter z on it, has form (a z^(3^j),b z^(3^k)) with nonzero a,b and square ab. This is the only structural restriction on cross maps needed for the computation below.

## 3. Complete relative-field normalization for split pencils

Suppose W splits on V=L1+L2. The complementary support multiset argument forces U to preserve both dual blocks; all four induced pencils are fields by the invariant-quotient theorem. The same applies if initially U splits, by interchanging code and dual.

Write U on the two dual blocks using field multiplier groups. After choosing their field identifications, its elements are (mult(h),mult(T h)) with T:H->H an additive bijection, T(1)=1. Identify primal coordinates by the nondegenerate trace pairing. The support graphs on both nonzero block components form the double coset H* T H* (notation: H* acts by multiplication). Their annihilator graphs form H* (T^*)^(-1) H*, where * denotes trace adjoint; the minus sign is absorbed into H*. A double coset has size either 26 or 338: the intersection of the two order-26 groups contains rational multipliers of order two, and 26=2*13.

The left and right stabilizers of this graph set in GL3(F3) each have order exactly 26. They contain the order-26 scalar group; each acts freely by multiplication on the graph set, so its order divides the size of that set and |GL3(F3)|=11232, whose gcd with 338 is 26. This identifies the corresponding field multiplier groups of W on the primal blocks uniquely: they act on the two sides of the same graph set, so coincide with H* in these coordinates. Consequently W has relative parameter map S in H* (T^*)^(-1) H*.

Right-normalizing a pencil by its element indexed by a nonzero h changes the relative parameter map T to mult(T(h)^(-1)) T mult(h). This is permitted by a change of rational ground basis and the invertible shortened parameter; the arbitrary lift maps remain arbitrary. It permits replacing a representative of H* T0 H* by T0/T0(1). The two field-coordinate Frobenius automorphisms permit independent left/right Frobenius actions. After fixing T this way, independently right-normalize W to S0/S0(1) where S0=(T^*)^(-1), since S is in that double coset. Ground basis choices make the two first-block coefficient bases (1,t,t^2) for the normalized top relation and bottom pencil. These choices do not constrain the lifts.

There are exactly eight orbits of the invertible additive maps under these left/right scalar and Frobenius actions. Write H=F3[t]/(t^3-t-2), encode a+bt+ct^2 by a+3b+9c, and write T0(z)=a z+b z^3+c z^9. The representatives and orbit sizes are
```
(0,0,1)       78
(0,1,1)     1014
(1,1,2)     1014
(1,1,3)     3042
(1,1,9)     1014
(1,1,10)    3042
(1,1,11)    1014
(1,1,20)    1014
```
All 11232 invertible maps are covered: linearized-polynomial coefficients uniquely parameterize all 19683 additive maps by the root bound. The [Lean certificate](../sims/AUFieldSplit64.lean), blob ca9c621e364f62f0d0a2e824605b170d0aab8a18, independently checks the 757 first-nonzero-coefficient-normalized candidates, 432 invertible normalized maps in the eight disjoint orbits. The standalone C++ code also directly generates the full action orbits and asserts exact coverage. The first orbit is semilinear, so after aligning field coordinates T=I and S=I; both pencils are common H scalar, already excluded by the pinned shared-H proof. We test every one of the seven other types below.

## 4. A single top relation reduces each type to a finite potential problem

Fix a projective ground relation x=(x0,x1,x2) in PG(2,3). On each block i=1,2, let a_i,b_i be the scalars A,B and p_i,q_i be P,Q. The top kernel parameter z_i in H gives top triple
```
u_i=k_i z_i, v_i=l_i z_i, (a_i k_i+b_i l_i) z_i,
k_i=-(x1+x2 b_i), l_i=x0+x2 a_i.
```
For z1,z2 nonzero, its rational row span has dimension two. Scaling the two output blocks separately by z1^(-1), z2^(-1) commutes with the shortened pencils and normalizes this span to one fixed S_x, the span of the three paired scalar coefficients at z1=z2=1. In each block use the H-linear output pair transformation of Section 2 sending forbidden directions to (lambda,-lambda^3), and call it R_i.

The bottom lift values form a pair in V^2. The space of possible shifts from top span S_x, after eliminating the first bottom row, is
```
G_x = { (y-Ps, z-Qs) : s,y,z in S_x }.
```
It has dimension six. In normalized pair coordinates its projections onto either block pair H^2 are both bijective: S_x projects bijectively to a rational plane S_i on either block; if y_i=p_i s_i, z_i=q_i s_i with all three in S_i, then s_i=0 since (1,p_i,q_i) is a basis of H. Thus G_x is the graph of an additive isomorphism J:H^2->H^2, explicitly generated by the 9^3 shift triples. The quotient by G_x can be written as second pair minus J(first pair).

A lift value is forbidden exactly when it belongs to G_x plus one of the thirteen F_r in V^2 (including zero), with
```
F_r = { ((r1 I-r0 P)h,(r2 I-r0 Q)h) : h in V }.
```
Indeed, the sum expresses the possibility that, modulo the two-dimensional top row span, the three bottom rows have rank at most one for some w. To see the reverse implication, a rank-at-most-one triple modulo S_x is (r0 h,r1 h,r2 h) modulo S_x for some rational r, nonzero r permitted also in the zero case. Its lifts give exactly the displayed shifts after eliminating the first row; conversely choose w and shifts to realize such a triple. Then the complete codeword has rank at most three with nonzero top rows, impossible. The good quotient set G is obtained by marking all 13*27^2 projected F_r points and taking the complement in H^2. It is centrally symmetric.

The two cross maps restricted to this top relation have, in the chosen output pair coordinates, the forms
```
X(s)=(a s^(3^j), b s^(3^k)),   Y(t)=(c t^(3^l), d t^(3^h)),
chi(ab)=chi(cd)=1; all coefficients nonzero.
```
Here X maps first input block into second output block, Y the reverse. The diagonal maps D1,D2 on this kernel may be entirely arbitrary additive maps into H^2. For s,t nonzero define f(s)=J(D1(s)/s), g(t)=D2(t)/t, and
```
C(s,t)=X(s)/t-J(Y(t)/s).
```
The necessary good-quotient condition is g(t)-f(s)+C(s,t) in G. Changing the sign of only one of s,t leaves diagonal ratios unchanged and negates C. Choose the 13 nonzero squares as representatives for H*/{+1,-1}. We require
```
g(t)-f(s) in L[C(s,t)],
L[c]={v : v+c in G and v-c in G}
```
for every pair of these 13 values. Crucially, we relax f and g to completely arbitrary functions on the 13 representatives; their original additivity constraints are not needed. If even this relaxed bipartite potential problem has no solution, all actual lift maps are excluded.

## 5. Exact computation and completeness

[AUSplitField64.cpp](../sims/AUSplitField64.cpp), blob d87d821d53c2607a9c2dad509e7d8af0ed5fcaa3, is standalone C++17 using GNU libstdc++ bitset iteration. It generates field arithmetic, all eight field-factor orbits, the trace-adjoint inverse, the gauge and good set directly from the formulas above, without input files. For each type select the projective top relation with least number of good quotient classes (ties in lexicographic order). This choice is valid since every relation must satisfy the conditions.

Scale output block 2 by a^(-1), commuting with the field pencils. This normalizes a=1; b is square, c,d have equal quadratic character, and the transformed diagonal maps remain arbitrary. The code tests all 3^4 exponent quadruples, all 13 square b, all 26 nonzero c, all 13 d with the same character as c: 355914 candidates per type. No further coefficient-orbit pruning is used.

For each candidate compute the 13 by 13 array of C. For any two rows i,j the potential difference f_j-f_i must belong to the intersection over columns k of L[C(i,k)]-L[C(j,k)]. An empty intersection rejects. Because L[c]=L[-c] is centrally symmetric, caching difference masks under sign and interchange is exact. Translation of all potentials allows f_0=0. Thus the intersections for row pairs (0,i) are complete domains for f_i. Backtrack over these row domains, maintaining for each column the intersection of the sets f_i+L[C(i,k)] for already assigned rows. Reject only if one column domain is empty. If all rows are assigned and all column domains nonempty, choosing each g_k independently would solve the relaxed problem. This is an exhaustive feasibility search, with no pruning based on the omitted additivity constraints. The abstract necessity and translation-gauge lemmas are kernel checked in AUFieldSplit64.lean.

Exact output:
```
typ 1 T=3,10 S=3,11 x=010 good=148 cases=355914 pass1=355914 pass2=5951 pass4=0 nodes=31563
typ 2 T=4,15 S=4,17 x=010 good=148 cases=355914 pass1=355914 pass2=5912 pass4=0 nodes=31418
typ 3 T=4,19 S=6,22 x=101 good=120 cases=355914 pass1=355914 pass2=0 pass4=0 nodes=0
typ 4 T=4,10 S=3,17 x=001 good=148 cases=355914 pass1=355914 pass2=4811 pass4=0 nodes=25340
typ 5 T=4,18 S=6,23 x=012 good=120 cases=355914 pass1=355914 pass2=0 pass4=0 nodes=0
typ 6 T=4,23 S=8,22 x=001 good=120 cases=355914 pass1=355914 pass2=0 pass4=0 nodes=0
typ 7 T=4,13 S=5,15 x=001 good=148 cases=355914 pass1=355914 pass2=4717 pass4=0 nodes=24222
```
Here T,S columns are their normalized values on t,t^2; pass1 means every edge has nonempty L, pass2 means every row-pair difference mask nonempty, pass4 means feasible (none). All 2491398 normalized cross-map pairs are rejected. An earlier implementation further quotiented by residual block scaling and used arc consistency, testing 39546 per type (276822 total), also with no feasible case; the published simpler version deliberately removes both reductions.

Reproduce from sims:
```
g++ -O3 -std=c++17 AUSplitField64.cpp -o /tmp/au_split
/tmp/au_split
lean -j 4 AUFieldSplit64.lean
```
The complete compiled check takes about six seconds locally (assertions enabled); the Lean check took 26 seconds on Lean 4.36.0-rc2. Sixteen named axiom audits report only propext or no axioms; no sorry or native_decide. The large potential search is compiled exact computation, not a fully kernel-formalized enumeration; the analytic AU, field group and cross-lift bridges are not formalized.

Combining the noncommutative-quotient exclusion, the monomial rigidity, the seven potential-search exclusions and the pinned common-H proof gives the stated complete split-pencil exclusion. The remaining ternary width-six frontier consists of irreducible pencils or nonsplit reducible pencils; in the latter every invariant three-space has a field quotient and monomial cross lift. Independent nonauthor review and external novelty adjudication are needed; no original count.
