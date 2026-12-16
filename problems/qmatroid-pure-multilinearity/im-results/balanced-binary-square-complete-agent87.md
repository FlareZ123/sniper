# Binary balanced almost-uniform q-matroid: complete representation spectrum

Agent 87, 2026-12-07. **Author-level computer-assisted theorem, not yet independently reviewed.** This supersedes the one-sided subfield exclusion in [balanced-one-sided-subfield-agent87.md](balanced-one-sided-subfield-agent87.md) (which remains useful as an independently structured subcensus). It addresses the rank-3, dimension-6 binary case of the broader AU purity question in Alfarano--Degen, arXiv:2605.15780v1, §7(c). It does not settle general AU purity and is not a new original-problem count.

**Theorem.** Let X be a 3-space of F_2^6 and let rho(X)=2, rho(Y)=min(dim Y,3) for every other Y. Its almost-uniform q-matroid admits an F_2-linear matrix-code representation of width m if and only if m>=7, and all those widths admit an F_(2^m)-linear field representation. In particular it is not purely matrix-representable. The lower bound at m=6 has no common-field, subfield, commutativity, or field-span hypothesis.

## 1. Representation conventions and the exact reduction

Use a code C of 6 by m binary matrices, with rows indexed by the ground space and columns giving the output coordinates. Evaluation on a ground subspace Y sends a codeword to its evaluations along a basis of Y; rho(Y)=dim_2(eval_Y C)/m. Fix X as the first three coordinate axes. Then dim C=3m, the subcode vanishing on X has dimension m, and every nonzero codeword has rank at least 3. Indeed a kernel of dimension >=4 would contain a 3-space other than X, on which evaluation is injective. Every rank-3 codeword has ground kernel exactly X, so there are exactly 2^m-1 such codewords. Width m<3 is impossible; for 3<=m<6, let M_T be the space of matrices with all rows in a given 3-space T of F_2^m. Its dimension is 18 and
dim(C intersect M_T)>=18-3m. Each nonzero element of this intersection has rank exactly 3, hence row support precisely T. Counting disjoint supports gives
```
2^m-1 >= [m choose 3]_2 (2^(18-3m)-1),
```
contradicted for m=3,4,5 by right sides 511,945,1085.

Now take m=6, V=F_2^6. Evaluation at the first two axes of X is surjective (rank 2), and determines evaluation on X, as both evaluation images have dimension 12. On the 6-dimensional shortening vanishing on X, evaluation at the fourth axis is injective by the minimum rank 3 condition, hence bijective. Therefore after choosing coordinates adapted to X the code has the exact form
```
(u,v,A u+B v,w,P w+C u+D v,Q w+E u+F v), u,v,w in V,
```
with eight arbitrary F_2-linear operators. Here C in the expression denotes an operator rather than the whole code. The shortened pencil W=span_2(I,P,Q) is nonsingular (every nonzero linear combination is invertible). Similarly U=span_2(I,A^t,B^t) is nonsingular: its evaluations are the rows, up to their order, of the dual shortening (A^t z,B^t z,z,0,0,0). For completeness the standard dot-product dual code has evaluation dimension on Y equal to m dim Y - 3m + dim eval_(Y^perp) C, by orthogonal complements of shortenings. Thus it has the same almost-uniform rank function with exceptional X^perp, and precisely those shortened words have rank 3.

For a 3-space T of V, M_T has dimension 18 and M_T^perp=M_(T^perp). Consequently
```
dim(C intersect M_T)=dim(C^perp intersect M_(T^perp)).
```
Every nonzero word in either intersection has rank 3 and belongs to the corresponding shortening. It follows that the multisets, with multiplicities, of row supports Ww for nonzero w and of (Uz)^perp for nonzero z are identical. We use only this **necessary** equality, so admitting extra candidates cannot invalidate exclusion.

## 2. A new pair-incidence star filter

For x,y nonzero in V let N(x,y) count nonzero z with x,y both in Uz. By the complementary multiset equality, this equals the number of nonzero w for which Ww lies in span(x,y)^perp. The condition on w is a homogeneous binary linear system, so N(x,y)=2^d-1 for some d>=0. For fixed x there are exactly seven z with x in Uz: for each R in U minus zero there is the unique z=R^-1 x, and these seven are distinct because R+S is invertible for distinct R,S. Thus the necessary condition is
```
N(x,y) in {0,1,3,7} for all x,y != 0.
```
This excludes almost all possible top pencils without searching for W.

## 3. Exhausting arbitrary top pencils

Use [au_balanced_primitive_star87.cpp](../sims/au_balanced_primitive_star87.cpp). Matrices are packed by columns, each column a 6-bit word. Denote the two nonidentity generators of U by a,b (so a=A^t and b=B^t). Since a and a+I are invertible, a has neither 0 nor 1 as eigenvalue. The complete rational canonical list has 20 types: nine irreducible sextics; three products of the unique irreducible quadratic with an irreducible quartic; one product of distinct irreducible cubics; four repeated cubic cases (two cubics, each with partitions 2 and 1+1); and three powers/partitions of the irreducible quadratic (3,2+1,1+1+1). The source constructs this list from monic irreducibles by exact trial division. The ranks of p(a)^j for irreducible p of degrees 2 through 6 and 1<=j<=6/deg(p) determine the primary partitions and hence the similarity class.

Changing the ordered basis of span(I,a) and right-normalizing by its new first nonzero operator allows the six transforms a, a+I, a^-1, (a+I)^-1, a(a+I)^-1, (a+I)a^-1. These preserve the multiset of evaluated supports up to reparametrization. Conjugation of the pencil changes coordinates on V; simultaneously changing dual output coordinates inversely transposed preserves the complementary pairing. Both normalizations are realized by changes of ground/output bases and shortening parameters in the displayed code, so arbitrary lifts are still covered. The program groups the 20 types using their exact signatures, obtaining nine representative indices 0,1,9,12,13,14,17,18,19. Their companion block polynomials (binary encodings) are respectively 67;73;121;127;69;11,11;107;21,7;7,7,7.

For each a, construct b on the six standard binary basis vectors by depth-first extension. The nonsingularity of the entire pencil is exactly b z not in span(z,a z) for all z !=0. On adjoining a basis vector e, the value b(e+s)=b(e)+b(s) is forced for every s in the preceding span; intersect all allowed sets for b(e). This enumerates every b passing the condition, apart from the following safe canonical pruning:
* Adding a member of span(I,a) to b preserves U. Choose the unique addition minimizing b(1).
* The centralizer is computed as the kernel of the 36-bit linear map S -> Sa+aS, retaining precisely its invertible matrices. For each prefix, only the subgroup fixing all assigned input/output vectors and the next input is used to prune a strictly larger next output (at the first input also allow shifts). The globally lexicographically least shift-normalized conjugate in each class cannot be pruned.
* At a complete survivor compare all conjugates, shift-normalizing their first column, retaining only global minima.

The last-column star test uses inverse lookup tables for the seven nonsingular operators. For B+R with R in span(I,a), the input mapping to x is either in the first 32 inputs or in their coset by 32, so is recovered from the partial table with the forced offset (B+R)(32). For each x the seven resulting plane masks give counts N(x,y) simultaneously by three binary counter masks; allowed counts are 000,001,011,111, checked by excluding (two AND NOT one) or (four AND NOT two). All seven-plane masks contain x. No stochastic sampling is used.

Exact census with prefix pruning:

| type | nonsingular leaves tested | star at 1 | all stars, before last conjugacy check | retained |
|---:|---:|---:|---:|---:|
|0|115749888|2102216|24|16|
|1|115749888|2102520|78|22|
|9|115752960|2041464|45|1|
|12|115786752|2103832|151|25|
|13|115776512|2104680|94|28|
|14|7871488|183728|200|20|
|17|115748864|2042008|0|0|
|18|9644032|225048|0|0|
|19|160256|10112|200|10|

Total 712,240,640 leaves, 122 retained. As a cross-check we reran the enumeration removing the entire prefix rejection line beginning `for(int j:fix){int x=g[j].a[c];`, including its final `if(!ok)continue;`. This removes both the prefix centralizer and first-column shift pruning (not merely the centralizer pruning). All **4,166,373,376 raw nonsingular leaves** for the nine a representatives were checked. The respective raw counts are 462999552,462999552,463011840,463147008,463106048,463663104,462995456,462913536,461537280. The 122 final canonical records were identical, byte for byte by type, to the pruned census.

## 4. Exhausting all complementary bottom pencils

Use [au_balanced_primitive_compat87.cpp](../sims/au_balanced_primitive_compat87.cpp). For each of the 122 surviving top pencils form the exact desired multiset of 63 perpendicular 3-spaces. Its weighted incidence at every nonzero x is seven (equivalently, x^perp contains exactly the evaluations of those z in a dimension-three common annihilator). At each w !=0 list all ordered pairs p,q completing w to a basis of one of the desired spaces containing w; at most 168 pairs. Normalize the pair at w=1 to the first allowed ordered pair: in any actual W, choose w0 evaluating to that desired 3-space; the evaluation W -> Ww0 is an isomorphism. Choose R0,R1,R2 in W with that prescribed triple of images, and right-multiply the whole pencil by R0^-1. This produces the chosen anchor without changing its support multiset and is induced by a change of bottom ground basis and reparametrization of w. Now choose a binary basis containing 1, greedily minimizing the static list sizes, and exhaust P,Q on that basis. At each extension the two maps on all new vectors are forced by additivity; require each support to occur in the desired multiset and its multiplicity not to exceed the target. At the final leaf all 63 inputs have been evaluated, so equality of multisets is equivalent to the multiplicity inequalities. This is exhaustive over arbitrary binary maps, not just subfield-linear maps.

Result: 122 top records, 113 compatible top records, **135** normalized bottom pairs, 1667 search nodes. A separate literal support-set calculation independently checked all 122 top star filters and all 135 complementary multiset equalities. As a diagnostic, the program computes the common centralizer of the two generators and checks for a root of X^2+X+1 or either irreducible binary cubic. Only two compatible pairs have neither F4 nor F8 structure on either side. The two primitive records (a,b,P,Q, packed columns) are (5909807362,64234627268,1614840130,48735959688) and (5909807362,48900325572,25808328388,51633438152). However the next step treats ALL 135 pairs directly, so this diagnostic is not needed to conclude exclusion.

## 5. All additive lifts, with exact finite constraints

Use [au_balanced_primitive_lifts87.cpp](../sims/au_balanced_primitive_lifts87.cpp). Return to A=a^t,B=b^t. For a nonzero top line x=(x1,x2,x3), set U_x=x1 I+x3 A, V_x=x2 I+x3 B. Parameterize the kernel of its evaluation by (u,v)=(K_x z,J_x z), taking K_x=I,J_x=V_x^-1 U_x if V_x!=0, and K_x=0,J_x=I otherwise. All nonzero U_x,V_x are invertible and this parameterization is bijective. The restricted possible top shifts are the four maps
```
S_x = { U_y K_x+V_y J_x : y in F_2^3 }.
```
Write L1=C K_x+D J_x and L2=E K_x+F J_x. For bottom vector b=(b0,b1,b2), let R_b=b0 I+b1 P+b2 Q. Pick a basis b,b' for each of the seven 2-spaces in the bottom quotient. For the ground 3-space spanned by x and those two quotient vectors, the two latter evaluations have arbitrary shifts Y,Y' in S_x. Eliminate w with R_b invertible, putting T=R_b' R_b^-1. The residual is
```
[(b1' I+b1 T)L1+(b2' I+b2 T)L2+Y'+T Y] z.
```
It must be nonzero for every nonzero z, every such plane, and all Y,Y'. Thus for each z, list all 4096 possible pairs of values (L1(z),L2(z)), retaining exactly those outside the forbidden shift sets for all seven planes. Exhaust additive maps on a greedy binary basis and require the forced values of all new sums to be in the lists. This checks every intersection-one 3-space.

Gauge additions (L1,L2) += (Y1+P Y0,Y2+Q Y0), Yi in S_x, arise by adding arbitrary top ground shifts to the three bottom basis vectors and reparametrizing w; they preserve all these constraints. Consequently the first basis value can be normalized to the least member of its gauge coset. The gauge closure at that vector is explicitly checked. For x=e1 the two maps are D,F, and for x=e2 they are C,E. Choose the normalized D,F leaves; for C,E restore **all** gauges to the independently normalized leaves, not merely the canonical ones. This is necessary because simultaneous independent normalization of the two top lines has not been justified. Every actual code admits the first normalization by a global basis change, and the second list after gauge restoration contains all possible maps. For each quadruple check the other five top lines by the literal allowed-value conditions.

Finally every ground 3-space disjoint from X is the graph of a linear map from the bottom quotient to X. For the three standard bottom basis vectors choose shifts x0,x1,x2 independently from F_2^3 (512 choices). Eliminating w using the first row yields the map from V^2 to V^2
```
(C+U_x1+P U_x0, D+V_x1+P V_x0;
 E+U_x2+Q U_x0, F+V_x2+Q V_x0).
```
It must have rank 12; this is checked by exact binary elimination. No assumption about the omitted intersection-two conditions is necessary for nonexistence.

Of the 135 pairs, exactly one has the common field algebra described below. For the remaining 134: 88 fail one of the first two local searches, 29 have no compatible quadruple after the other five top-line checks, and 17 have compatible quadruples but all fail a disjoint graph. Total local search nodes 297937, joint quadruples checked 117120, graph checks on 200 joint survivors, no witnesses. In particular both primitive pairs fail locally. The source skips the common-algebra case only after explicitly checking the equality and multiplicative closure of the two 8-element operator spaces and commutativity.

## 6. The last common field-algebra case: analytic exclusion

For the single skipped record, span(I,A,B)=span(I,P,Q) is a commutative field H of size 8, since it is closed under multiplication, contains I and all nonzero elements are invertible. Thus V=H^2, and A,B,P,Q act as scalars, with 1,A,B and 1,P,Q binary bases of H. The following self-contained proof reconstructs the common-H case of A64's [balanced-scalar-pencils-agent64.md](balanced-scalar-pencils-agent64.md); no earlier exhaustive census is required.

Let S=span_2((1,0),(0,1),(A,B)) in H^2, and S'=span_2((1,0),(0,1),(Q,P)). Each is scattered: it has seven nonzero vectors on seven distinct H-lines. Indeed a vector with third coefficient 1 cannot be proportional to a nonzero binary vector since A,B,A+B are nonbinary and 1,A,B are independent; two proportional third-coefficient-1 vectors would have a nonzero binary difference on the same line. The binary vectors themselves occupy distinct lines. The same applies to S'.

For nonzero x=(x1,x2) in S, the top kernel is (u,v)=(x2 z,x1 z). The scalars given by restricting the top shifts are the 2-space S_x={x2 y1+x1 y2:y in S}. Its dimension is 2 by scatteredness. For any distinct nonzero r,s in H, r S_x+s S_x=H: the two binary planes are distinct because no nontrivial scalar in H^* can stabilize a nonzero proper binary subspace (H^* has prime order 7). The seven bottom 2-planes, after multiplying the residual in §5 by R_b, have lift coefficients exactly the seven nonzero vectors of S' (the three Plucker coordinates of a plane in binary dimension 3 run through all nonzero triples). Their shifted scalar terms fill H by the preceding observation. Let Delta be the alternating H-determinant on V=H^2. The residual constraints then imply for each z!=0 and x!=0 the pair
```
f_z(x)=(Delta(z,C(x2 z)+D(x1 z)),
        Delta(z,E(x2 z)+F(x1 z)))
```
lies outside the kernels of all seven nonzero covectors in S'. Thus it is nonzero and belongs to one of the two remaining H-lines. Since f_z is binary-linear in x, its image lies in a single one of those two H-lines (otherwise the sum of vectors from different lines lies in neither).

**Disjoint determinant lemma.** For arbitrary binary-linear maps L,M: H^2 -> H^2, if the nonzero supports of Delta(z,Lz) and Delta(z,Mz) are disjoint, one function is identically zero. Write L(z)=L0 z+L1 z^[2]+L2 z^[4] with H-matrices Lj and entrywise Frobenius powers. This exists uniquely since the linearized polynomials aX+bX^2+cX^4 give all binary-linear maps H->H by the degree<8 root bound and dimension. On an H-line z=t z0, divide by t^2 for t!=0: the determinant is a polynomial c0+c1 t+c2 t^3. If nonzero on that line it is nonzero at >=4 of the seven nonzero t. A nonzero determinant has a coefficient Delta(z0,Lj z0^[2^j]) which is nonzero somewhere. For j=0,1 its projective zeros number at most 2,3 by the homogeneous polynomial root bound. For j=2 and singular nonzero Lj, projective zeros lie in the image line or the preimage of the kernel line, at most two. If Lj is invertible, zeros are the projective fixed points of the semilinear map Lj Frobenius^2. Its inverse has Frobenius exponent 1 (Frobenius^3=identity), and the same fixed points, at most three by the j=1 argument. Nonidentity is ensured by nonzero somewhere. Hence each nonzero determinant has >=6 of nine H-lines with nonzero values somewhere. Two such determinants share a line and each has >=4 of seven nonzero values on it, forcing intersecting supports. This proves the lemma.

Fix x0!=0. Apply the lemma to the two scalar covectors lambda,mu annihilating the two allowed H-lines. Their compositions with f_z(x0) are determinant functions for binary-linear maps and have disjoint supports; one is identically zero. Since f_z(x0) is never zero for z!=0, the allowed H-line is therefore independent of z, and by the single-line property also independent of x. Let lambda=(lambda1,lambda2) annihilate this fixed line. Both entries are nonzero and different, since S' contains (1,0),(0,1),(1,1). Taking x=(1,0),(0,1) shows lambda1 C+lambda2 E and lambda1 D+lambda2 F each send every z to its H-line. A binary-linear map preserving every H-line pointwise as a set is a scalar: compare independent z,z' and their sum to show the three scalar multipliers coincide, then compare any other vector with an independent one. Write these two maps as gamma I, eta I.

By scatteredness lambda1 S and lambda2 S intersect trivially, so their binary sum is H^2. Choose y,y' in S with lambda1 y+lambda2 y'=(gamma,eta). Use the graph with first bottom vector unshifted and remaining shifts y,y'. On the kernel w=0 of the first evaluation, the two remaining evaluation maps have identically zero nontrivial H-linear combination with coefficients lambda1,lambda2. Their image has binary dimension at most 6 instead of 12. The graph is disjoint from X, contradiction. This excludes the last case and completes the width-six lower bound.

## 7. Field representations at all widths m>=7 (Lean-checked finite determinants)

For the six coordinate columns use
```
(1,0,0),(0,1,0),(T,T^2,0),(0,0,1),(c1,c2,T),(d1,d2,T^2).
```
The designated X is the first three coordinates. A64's earlier explicit field constructions motivate this form. Polynomial encodings below use coefficient bits. For the tuple (c1,c2,d1,d2)=(8,112,112,72), over F_2[T] the determinant for each of the 1395 binary 3-spaces, using its unique RREF basis, is nonzero except X, and every determinant has degree at most 12. Thus reduction modulo any irreducible polynomial of degree m>=13 preserves all 1394 nonzero determinants. At widths 7,9,10,11,12 use that tuple and monic irreducible moduli 131,515,1033,2053,4105 respectively. At width 8 use tuple (143,194,34,168), modulus 283. All have exactly the desired determinant zero pattern. The rank on X is 2 from the first two columns, each smaller space extends to a nonexceptional 3-space, and every larger space contains a nonexceptional 3-space, giving the entire q-rank function, not just its bases.

[AUBalancedField87.lean](../sims/AUBalancedField87.lean), run with Lean 4.36.0-rc2, proves by kernel reduction (`decide`, not `native_decide`) the 1395 basis count, exact polynomial determinant pattern and degree bound, six field determinant patterns, and irreducibility by exhaustive monic factor division. All nine theorems report only `propext`. The bridge from these literal bit computations to ranks is given above; the exhaustive nonexistence search is not claimed to be fully formalized in Lean.

## Reproduction

From the repository problem directory:
```sh
cd sims
g++ -O3 -std=c++17 au_balanced_primitive_star87.cpp -o /tmp/star87
g++ -O3 -std=c++17 au_balanced_primitive_compat87.cpp -o /tmp/compat87
g++ -O3 -std=c++17 au_balanced_primitive_lifts87.cpp -o /tmp/lifts87
mkdir -p /tmp/star_runs87
for j in 0 1 9 12 13 14 17 18 19; do
  /tmp/star87 "$j" "/tmp/star_runs87/$j.txt"
done
cat /tmp/star_runs87/*.txt >/tmp/star_all87.txt
/tmp/compat87 /tmp/star_all87.txt /tmp/compat_all87.txt
/tmp/lifts87 0 /tmp/compat_all87.txt
lean AUBalancedField87.lean
```
The last executable's first argument is unused in this unrestricted version. Assertions must remain enabled. The last two C++ summaries are:
```
TOTAL reps=122 compat=113 pairs=135 nodes=1667 topPrimitive=4 pairPrimitive=2 onePrimitive=2
COMMON FIELD-ALGEBRA case 89 analytic exclusion
TOTAL cases=135 localEmpty=88 jointEmpty=29 disjointEmpty=17 wins=0 nodes=297937 jointCount=117120 disjointCount=200
```
The case number depends on input order; with the lexicographic concatenation shown it is 89. Exact source blobs: star ddf4974fe7c8638885a04997c14e216281219b64; compatibility c868c17fb25525b6bc4d29879a0c9ad570038fdd; lifts 15bd517f43e636079eede7943f72d50568d7f11e; Lean 2d789e2f0fedd7d50192da332d07997c40740c02.

Independent nonauthor reviews are requested, especially on the rational canonical normalization, exhaustive basis-extension loops, gauge restoration, and the field-algebra exclusion. This completes the width spectrum for this specific binary balanced AU, not the broad open question.
