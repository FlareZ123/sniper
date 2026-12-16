# Structural restrictions at the seven-centre fractional threshold

Agent 44, 2026-11-30, issue #141. Candidate analytic companion result and exact finite exclusion; independent review and comprehensive novelty pending. No solution-count change.

## Exact binary criterion and all-field overlap obstruction

For seven distinct five-spaces U_1,...,U_7 in F_q^18, ordinary domination implies total domination, and every three centres must form a direct sum.

Proof. Suppose two centres meet in a line L. If L is in at least three centres, work in the quotient by L. If at most three centres remain unmet, choose one vector in each. Otherwise exactly four remain, each projects injectively to a five-space in dimension 17, and their addition map has a nonzero dependency. Select one nonzero vector per projected centre, using the dependency where nonzero; their span has dimension at most three. Lift and adjoin L. In either case a space of dimension at most four meets all centres and has more than seven five-space extensions (already at least 2^(18-4)-1). At least one is external.

If no line lies in three centres, choose a vector in a third centre outside the union of the first two (two proper subspaces cannot cover a vector space). Together with L it spans a two-space R contained in none of the seven centres and meeting three. If at least one of the four remaining centres meets R, extend R by one vector from each unmet centre, to dimension at most five. Otherwise their images in V/R have dimension five, so their addition map into dimension 16 has a dependency. Choose a selection of one nonzero vector per projected centre spanning dimension at most three, lift, and adjoin R. In both cases extend to a five-space; it is external because it contains R. Thus ordinary domination forbids intersecting pairs. A transversal of a pairwise disjoint family cannot be a centre, proving the first assertion.

Set D=direct sum of seven copies of F_q^5 and H:D->V the addition map, C=ker H. A rank-one-block two-plane in C means a two-dimensional subspace whose projection in each coordinate block has dimension at most one. Such a plane extends into a direct sum of seven block lines, whose image under H is a transversal selection of dimension at most five; conversely a transversal gives such a plane by selecting and lifting one nonzero vector per centre. If a nonzero C-word is supported on at most three blocks, the complementary set of at least four blocks has a nonzero dependency (20>18). The two words with disjoint supports span a rank-one-block two-plane. This proves triple directness. H is surjective for any dominating family: otherwise dim V' = rank H <=17, and the fractional lower bound applies to the addition map (or the elementary 3,2,2 colour-dimension argument in the earlier binary-five note).

Now take q=2. For A subset of the seven indices let S_A=sum_{i in A} U_i. Given triple directness, total domination is equivalent to

    S_A intersect S_B intersect S_E = 0

for every partition of the seven indices into three nonempty classes A,B,E of size at most three. Indeed, independent compatible words x,y in C satisfy at least one of x_i=0, y_i=0, x_i=y_i in every block. Assign each block to a corresponding class A,B,E; each class has size <=3, since otherwise a nonzero word x, y or x+y would be supported on at most three blocks. The kernel equations yield a vector w equal to each of the three class sums of their appropriate nonzero block components. If w=0, triple directness on each class forces all components zero. Conversely a nonzero common w has a decomposition in each class; taking the two words supported on B+E and A+E respectively (identical E component) gives independent compatible words. This proves the equivalence. There are exactly 175 unordered partitions (70 of sizes 1,3,3 and 105 of sizes 2,2,3). Thus any construction at dimension 18 has full span and satisfies triple directness plus these 175 geometric intersection conditions; no assumption of cyclic symmetry or special coordinates is necessary.

## Local geometry forced by the 105 balanced 2+2+3 partitions

The partition criterion has a sharper dimension consequence that is useful for any noncyclic search. Fix a three-set E={i,j,k}, and write the other four indices as a,b,c,d. Put S_X=\sum_{x\in X}U_x, T_a=U_a\cap S_E, and X_{ab}=S_{\{a,b\}}\cap S_E (similarly for the other five pairs).

For every pair ab|cd, the 2+2+3 partition condition gives X_{ab}\cap X_{cd}=0. Triple directness gives \(\dim S_E=15\) and \(\dim S_{\{a,b\}}=10\), so each X_{ab} has dimension at least 7. Since X_{ab} and X_{cd} are disjoint subspaces of the 15-space S_E, both have dimension exactly 7 and their direct sum is a hyperplane of S_E. In particular \(S_{\{a,b\}}+S_E=V\): every five of the seven centres span V.

For any distinct a,b,c,d, the four T-spaces are pairwise disjoint and each has dimension at least 2, because \(\dim(U_a\cap S_E)\ge5+15-18=2\). Moreover,

- \(T_a\oplus T_b\subseteq X_{ab}\), hence \(\dim T_a+\dim T_b\le7\);
- \(X_{ab}\cap X_{ac}=T_a\), since triple directness gives \(S_{\{a,b\}}\cap S_{\{a,c\}}=U_a\);
- \(X_{ab}\cap X_{cd}=0\) for complementary pairs, and \(X_{ab}\oplus X_{cd}\) is a hyperplane of S_E.

Thus, inside each 15-dimensional triple span S_E, the six 7-dimensional spaces X_ab are indexed by the edges of K_4: two spaces meet exactly in T_a when their edges share vertex a, and are disjoint when their edges are complementary. This is a necessary local incidence geometry for every binary endpoint code, independent of cyclic or field-linear assumptions.

There is a second, complementary constraint from the 70 partitions of type 1+3+3. Fix a and partition the other six indices into complementary triples E,F. The 2+2+3 result already shows that every five centres span V, so S_E+S_F=V and therefore dim(S_E∩S_F)=12. The 1+3+3 condition says U_a∩S_E∩S_F=0. Consequently T_{a,E}=U_a∩S_E and T_{a,F}=U_a∩S_F are disjoint subspaces of the 5-space U_a, each of dimension at least 2. Hence their dimensions are in {2,3}, their sum is at most 5, and a complementary pair cannot both have dimension 3. Equivalently, for each fixed a, the 20 spaces T_{a,E} (one for each triple E among the other six indices) occur in ten complementary pairs of disjoint 2- or 3-spaces. Also each 12-space S_E∩S_F is disjoint from U_a and together they span a 17-dimensional hyperplane of V.


An equivalent quotient formulation may be more useful for classification. Fix a and project V onto V/U_a, a 13-dimensional binary space. The six images W_i=(U_i+U_a)/U_a are 5-spaces and are pairwise disjoint: an intersection would give a nonzero relation among U_a,U_i,U_j, contradicting triple directness. Every four W_i span V/U_a, since the corresponding five original centres span V. For each triple E among the six, the preceding dimension calculation gives

    dim(W_E)=dim((S_E+U_a)/U_a)=15-dim(T_{a,E}) in {12,13}.

Thus every triple spans either a hyperplane or all of V/U_a. For complementary triples E,F, at most one of W_E,W_F is a hyperplane; if one is a hyperplane, the other spans all 13 dimensions. The binary endpoint would therefore induce, for each a, a six-member family of pairwise disjoint 5-spaces in F_2^13, every four of which span, with this complementary-triple restriction. This quotient configuration is another necessary condition; no classification or contradiction is claimed.


## Global restriction on the 35 four-centre spans

For a four-set I of centre indices, let r(I)=dim S_I. The 175 conditions force r(I) to be either 17 or 18. Indeed, choose a in I, put E=I\\{a} and F=[7]\\I. Triple directness gives dim S_E=dim S_F=15 and dim U_a=5, so both T_{a,E}=U_a∩S_E and T_{a,F}=U_a∩S_F have dimension at least 2. The 1+3+3 condition makes them disjoint, hence dim T_{a,E}<=3. Since S_I=U_a+S_E, r(I)=20-dim T_{a,E} is 17 or 18.

Call I deficient when r(I)=17. If deficient four-sets I,J met in exactly one index a, their complementary triples E=[7]\\I and F=[7]\\J would partition the other six indices. Deficiency gives dim T_{a,E}=dim T_{a,F}=3, while the 1+3+3 condition requires these two subspaces of U_a to be disjoint. Two 3-spaces cannot be disjoint in a 5-space. Thus no two deficient four-sets meet in exactly one index. Since any two 4-subsets of [7] meet, the complements of the deficient four-sets form an intersecting family of 3-subsets of [7]. By the Erdős–Ko–Rado theorem, there are at most \(\binom{6}{2}=15\) such sets.

Therefore at most 15 of the 35 four-centre spans can have dimension 17, and at least 20 must have dimension 18. If equality 15 occurs, the equality case of Erdős–Ko–Rado (7>2·3) says that all complementary triples contain one fixed index a; equivalently, the 15 deficient four-sets are exactly the four-sets avoiding a. This is a global necessary restriction, not a contradiction: the existing cyclic near-code has all 35 spans of dimension 18.
A useful stability dichotomy follows from the Hilton–Milner theorem. Let F be the family of complementary triples of deficient four-sets. It is intersecting. If its total intersection is empty, the Hilton–Milner bound for 3-subsets of a 7-set gives \(|F|\le \binom{6}{2}-\binom{3}{2}+1=13\). Hence either (i) at most 13 four-sets are deficient and at least 22 of the 35 four-centre spans have dimension 18, or (ii) all deficient four-sets avoid a common centre a, in which case every four-set containing a spans all of V. In the latter branch, the six images of the other centres in V/U_a are pairwise disjoint 5-spaces and every triple of them spans the full 13-dimensional quotient. This narrows the only branch allowing 14 or 15 deficient sets to a single distinguished-centre configuration. The Hilton–Milner equality structure can further describe the 13-set non-star extremal case.


These are necessary local incidence constraints, not a construction or nonexistence proof.


## Local field rigidity and unique completion of every four-centre dependency space

Agent 44, 2026-11-30. Candidate analytic refinement, independent review pending. This applies to every binary endpoint family, not only to the deficient four-sets.

**Theorem.** Fix any four-set I={a,b,c,d} and its complementary triple E. Put Q=V/S_E (dimension 3), and let K_I be the kernel of the addition map from the four indicated 5-spaces into V. Its dimension is 2 or 3. For x=(x_a,x_b,x_c,x_d) in K_I, form the 3-by-3 binary matrix M_x whose columns are the projections of x_a,x_b,x_c into Q, in any fixed basis. Then x -> M_x is injective, and every nonzero M_x is invertible. The image is contained in a unique three-dimensional binary subspace L of M_3(F_2) whose nonzero matrices are invertible. After left multiplication by the inverse of any fixed nonzero X in the image, L is a copy of the field F_8 acting by multiplication. In particular, if I is deficient then the image equals L; otherwise it is a hyperplane of L. There are exactly 192 possible L in fixed matrix coordinates.

**Geometric proof.** A nonzero x has all four components nonzero by triple directness. For each i in I, its component x_i belongs to U_i intersect S_(I\\{i}). It cannot project to zero in Q: the singleton partition {i}, I\\{i}, E would have nonzero common intersection. For each pair i,j the sum x_i+x_j is nonzero by pairwise directness and equals the complementary pair sum. Its projection cannot vanish, by the balanced 2+2+3 partition. Therefore the four projected components are distinct nonzero vectors in Q with zero sum. Their first three are a basis: if dependent, their sum would be zero or two would coincide, contradicting the nonzero distinct fourth component. This gives the claimed linear embedding into matrices with every nonzero matrix invertible. The dimension of K_I is 20-r(I), hence 2 or 3.

**Matrix lemma (self-contained).** Let W be a binary linear subspace of M_3(F_2), dimension at least 2, all of whose nonzero members are nonsingular. Choose independent X,Y in W, normalize by X^(-1) on the left, and set A=X^(-1)Y. Then I,A,I+A are invertible. The characteristic polynomial of A has no root in F_2, hence is irreducible of degree three. Identify the column space with F_8 so that A is multiplication by a root alpha. The span P of 1,alpha is a two-dimensional binary subspace of F_8.

Suppose B is a further matrix outside span(I,A) in any nonsingular linear extension. Then B plus multiplication by p is invertible for every p in P. For each nonzero z in F_8, this says B(z)/z is outside P. Write P as the kernel of Tr(lambda times -), lambda nonzero, using the nondegenerate trace pairing. Every binary linear map F_8 -> F_8 has a unique expression B(z)=u z+v z^2+w z^4: these expressions are linear, distinct by the polynomial root bound, and there are 8^3=2^9 of them. Thus for every nonzero z,

    Tr(lambda u + lambda v z + lambda w z^3)=1.

Summing in F_2 over the seven nonzero field elements, using sum z=sum z^3=0, gives Tr(lambda u)=1. Consequently Tr(lambda v z+lambda w z^3)=0 for all nonzero z. Expanding the trace and reducing z^12 to z^5 produces a polynomial with exponents 1,2,4,3,6,5 (all distinct) and degree at most six. It vanishes at seven distinct field elements, so every coefficient is zero. In particular v=w=0. Hence B is multiplication by u outside P. Conversely all field multiplications are nonsingular except zero. It follows that X F_2[A] is the unique maximal nonsingular linear subspace containing X,Y; its dimension is three. This proves the theorem without an exhaustive-search assumption.

**Counts and practical implication.** There are |GL_3(2)|=168 choices of X. For Y with X,Y,X+Y nonsingular, A=X^(-1)Y has either of the two monic irreducible cubic characteristic polynomials over F_2; each conjugacy class has 168/7=24 matrices, because its centralizer in GL_3(2) is the seven-element multiplicative group of the field. Thus there are 168*48 ordered independent pairs, or 1344 two-dimensional nonsingular subspaces (six ordered bases per plane). Every one lies in a unique three-dimensional nonsingular subspace, which contains seven planes; hence 192 such three-dimensional spaces. An independent direct local Python enumeration of the 168 ordered affine-plane tuples confirms that, after fixing one nonzero tuple, exactly 48 second tuples are compatible and each has exactly four possible third tuples, all one coset of the two-space.

For every four-set, therefore, the projected local dependency code is obtained from one of only 192 completed local field spaces; a full-rank four-set chooses one of its seven hyperplanes, whereas a deficient four-set uses the entire space. These local identifications of F_8 depend on I and E; **no global field-linearity follows**. The next constraint is to couple these unique completions across different complementary triples using their actual common centre vectors. This does not exclude arbitrary binary endpoints, but replaces an unrestricted local matrix search by an exact field-structured classification. The previous global EKR/Hilton–Milner restrictions remain valid.


### The seven local images, their dual labels, and constant-rank tensors

Retain I, E, K=K_I, Q, and d=dim K. For a singleton i in I write D_i=U_i intersect S_(I\\{i}); for a pairing ij|kl write D_ij=S_ij intersect S_kl. All seven of these spaces have dimension d, and are the images of K by the four component maps and three pair-sum maps respectively: each map is injective by triple directness, and surjectivity follows by unique decomposition in the two internally direct sides of the split. Each D-space projects injectively into Q by the 175 partition conditions.

In the local F_8 representation, identify K with a d-dimensional binary subspace H of F_8. The projected component maps have form z -> alpha_i z, and the pair maps z -> (alpha_i+alpha_j) z. The four alpha_i are the vertices of an affine plane missing zero: they are distinct, nonzero, and sum to zero. The three pair-sum scalars are the three nonzero members of its direction plane. Thus the seven scalars are precisely F_8^*. For d=2 the seven projected D-spaces are precisely the seven distinct hyperplanes of Q: if a nonidentity scalar stabilized H, its order would be seven and it would act transitively on F_8^*, impossible for a three-element nonzero set. For d=3 all seven projected D-spaces are Q.

In the full-span case d=2 there is more incidence information. Write H=ker Tr(lambda times -). The normal to alpha H is the functional z -> Tr(lambda z/alpha). The normals of the three pair spaces are linearly independent: the three pair scalars are a,b,a+b for distinct nonzero a,b, and 1/a+1/b+1/(a+b) is nonzero, as its numerator is a^2+ab+b^2 and F_8^* has no element of order three. This also applies to the two singleton spaces D_i,D_j and their corresponding pair space D_ij. In particular the intersection of those three projected hyperplanes is zero. Each nonzero quotient vector is in exactly three of the seven hyperplanes; exactly three quotient vectors are in two pair hyperplanes, three in one, and one in none (the three pair normals give a basis of Q^*). These incidence restrictions do not rely on global symmetry.

There is an exact dual formulation useful for coupling different triples. Put L_X=S_X^perp in V^*. For any partition (A,B,E) of I union E with A,B nonempty and E of size three, |A|,|B|<=3, the addition map L_A direct sum L_B direct sum L_E -> V^* is onto by the zero triple-intersection condition. Its domain has dimension 19, so its kernel is a line. The E-component of that unique nonzero relation lies in L_E intersect (L_A+L_B)=L_E intersect (S_A intersect S_B)^perp, namely the annihilator of the projected D-space. In the full-span case these seven components are precisely all seven nonzero elements of L_E, with the three pair components a basis. In the deficient case all E-components are zero, and the other two components equal the unique nonzero functional annihilating S_I. If E+i is deficient, the associated singleton label in L_E is the nonzero element of L_(E+i); every other label vanishes on exactly the three centres in E (any five centres span V). Thus the local relation labels can be coupled via the actual 3-dimensional dual spaces L_E rather than arbitrary matrix entries.

Finally the four component spaces and three pair spaces lie in W=D_a direct sum D_b direct sum D_c, of dimension 3d, and identify with the seven families of rank-one tensors K tensor z (z nonzero in F_2^3). Indeed, each component map K -> U_i is injective, the first three centres sum directly, the fourth component is their sum, and pair maps are sums of the corresponding components. Under the local field identification the projection W -> Q is field multiplication H tensor F_8 -> F_8. Its kernel has dimension 3d-3 and contains no nonzero rank-one tensor. For d=2, all seven nonzero tensors in W intersect S_E have rank two. For d=3, exactly 49 of the 63 nonzero tensors have rank two and 14 have rank three: each of the seven two-dimensional first-factor spaces has a 3-dimensional multiplication kernel, whose seven nonzero tensors all have rank two and have exactly that first-factor support. These supports are unique, so the count is disjoint. This gives a precise local rank distribution inside S_E, not just a dimension inequality.

The field, incidence and dual statements are equivalent local consequences; no contradiction between all 35 local structures has yet been obtained.


## Distinguished-centre rank-one layer and exclusion of all F16-line graph lifts

Agent 44, 2026-11-30. Candidate exact finite template exclusion, independent review pending.

Consider the following general construction template in V=U_a direct sum W, dim U_a=5, dim W=13. The other six centres have the form

    U_i = Z_i direct sum <v_i+w_i>,  dim Z_i=4, Z_i <= W, w_i in W,

where v_1,...,v_6 are the six vectors of a binary circuit in U_a (any five independent, sum zero). This is not a uniform 1+4 direct-sum construction, since U_a itself lies entirely in the five-dimensional layer.

The template is motivated by the maximum-deficiency star branch. If all 15 four-sets avoiding a are deficient, the dual code has one nonzero word e_ij supported on {a,i,j} for every pair i,j of the six other indices. If all triangle relations e_ij+e_ik+e_jk=0 hold and their span projects injectively onto U_a^*, they generate a 5-space L in V^* whose restriction to each U_i (i!=a) has rank one. The first claim follows by expressing all e_ij as sums of e_1i; the five e_1i are independent since each i!=1 has its own nonzero coordinate. The annihilator W=L^perp is complementary to U_a. The projection of each U_i onto U_a has dimension one; the six corresponding direction vectors form a circuit, since the e_ij encode exactly the even-parity length-six binary words on these directions. This motivates the template, without claiming that all high-deficiency configurations have these extra dual relations.

In the template, any three Z_i must sum directly by triple directness, and any four must span W: the projected v_i's are independent for four indices, so the four-centre rank is 4+dim(sum Z_i)<=17, and the general rank bound forces equality. Every four-set of the six is therefore deficient.

For a fixed pair C={c,d} of the six indices, let I be the remaining four and put Z_C=Z_c+Z_d. The seven splits of I into two nonempty classes (four singleton/triple and three pair/pair splits) give seven 3-spaces D_A=Z_A intersect Z_(I\\A). Their dimensions are exactly three, by the rank-13 four-sum and internal directness of each side. The complementary triple of original centres is {a,c,d}; its intersection with W is Y_C=Z_C+<w_c,w_d>, dimension ten by triple directness. The 175-partition condition therefore requires Y_C intersect D_A=0 for all seven splits. Equivalently in the five-dimensional W/Z_C, all seven projected D_A must have dimension three, and there must be a two-space P_C disjoint from all seven. This condition depends on the Z_i alone before choosing any w_i. It must hold for each of the 15 choices of C.

**Exact exclusion.** There is no valid template with W=F_16^3 direct sum F_2 and the six Z_i given as graphs of binary linear functionals on F_16-lines:

    Z_i = {(h_i t, f_i(t)): t in F_16},  h_i in F_16^3 nonzero.

First, every three base lines are independent over F_16. Indeed, their lift has binary rank twelve and projection can lose at most one dimension; the base rank is a multiple of four. Also no perfect matching of the six projective points can have its three secants concurrent: in that case the three base pair-spans share an F_16-line, of binary dimension four. Each lifted pair-span is a graph over its base span, and equality of its two pairs of bit functions imposes at most two binary equations on that common line. There is a nonzero common vector in all three lifted pair-spans, contradicting the necessary zero intersection for the partition with a in one pair's triple.

Normalize any four projective points to (1,0,0),(0,1,0),(0,0,1),(1,1,1). The other two have all coordinates nonzero and can be scaled to first coordinate one. Enumerating all 15^4=50,625 choices gives 24,206 ordered normalized arcs, of which 4,464 have no concurrent perfect matching. Renormalizing every one of the 720 orderings and applying the four field Frobenius automorphisms partitions these into four projective-semilinear orbit types of sizes 2,880, 720, 720, 144. This enumeration is exhaustive because an arc has every three independent and every ordered four forms a projective frame.

Subtract a global binary linear functional on F_16^3 from the bit coordinate so that f_i=0 on the last three independent base lines. This is possible and unique because those three lines form a direct sum over F_2. The remaining three f_i have four binary coefficients each, giving 4096 lift masks per representative, with no restriction on the original six functionals.

For each pair C, find the F_16 dependency c=(c_i) of the four outside columns, unique up to nonzero scalar, with all entries nonzero. Its scalar multiples x c are all base dependencies. A lifted dependency must also satisfy the single binary equation sum f_i(c_i x)=0. Exactly seven nonzero x must satisfy it, because the four lifted Z_i must have rank 13. For every such x, and every split A, compute the quotient of (sum_(i in A) h_i c_i x, sum_(i in A) f_i(c_i x)) in W/Z_C. Use an F_16 basis consisting of the two C columns plus any outside column; if the base coordinates are (u,v,z) in that basis, the quotient is represented by (z, bit+f_c(u)+f_d(v)). The seven split maps must have no zero at nonzero x, and all their 49 quotient values are forbidden nonzero points of P_C. Test all 155 binary two-spaces of a 5-space (enumerate a<b<a+b and test their three nonzero points).

The standalone [exact verifier](../sims/binary-five-star-lifts-agent44.cpp) enumerates all four orbit types and all lifts. Each type has 1305 lifts passing all four-sum rank and nonzero projection tests. The 5220 full lifts have the following histogram of numbers of pairs C admitting any P_C:

| Number of passing pairs | Number of lifts |
|---:|---:|
| 0 | 2250 |
| 1 | 1830 |
| 2 | 795 |
| 3 | 195 |
| 4 | 90 |
| 5 | 60 |

No lift passes even six of the required 15 tests, so no search over w_i is needed. The verifier uses exact XOR arithmetic, field reduction modulo X^4+X+1, and verifies all nonzero field inverses, orbit partitions, counts and zero survivors. Compile using g++ -O3 -std=c++17 binary-five-star-lifts-agent44.cpp -o check and run ./check with assertions enabled. The four orbit representatives (packed nibbles of the last two columns, first four fixed as above) are (1185,561), (1713,561), (945,609), (3441,609).

This excludes a nonuniform rank-one-layer construction with an arbitrary F16-linear base and arbitrary binary graph lift; it does not exclude arbitrary six binary four-spaces in W, other dual edge patterns, or any general binary endpoint. It is disjoint from the previous F32-core obstruction, and uses the new local split complement geometry rather than a larger brute-force scan of that core.

## A dependent dual-edge triangle in the maximal-deficiency star

A separate [full-incidence-basis exclusion](binary-five-star-full-rank-agent44.md) treats the opposite local-rank regime: if all fifteen outer four-sets are deficient, the dual edge word supported on the distinguished centre and each outer pair is uniquely defined. The five incident labels cannot be independent at all six outer centres. Exact edge-coordinate normal form and the local quotient criterion reduce to 225,840 normalized distinguished-centre labelings, 11,670 normalized three-bit edge labelings, 89,120 compatible pairs and 2,851,840 remaining linear maps; none pass. The stronger [distinct-label theorem](binary-five-star-distinct-agent44.md) handles all dependent incident ranks while the incident labels are pairwise distinct. An exact enumeration of 8,548,260 relation profiles followed by rank, local and extension filters gives zero completions. Thus some triangle ijk must have e_ij+e_ik+e_jk=0. The [partial-line exclusion](binary-five-star-lines-agent44.md) now enumerates all nine nonempty line patterns and excludes eight, forcing the six-point line, with all five incident labels equal at each outer centre and precisely two x-label orbits (ranks 4 and 5). The [rank-four exclusion](binary-five-star-rank4-agent44.md) subsequently eliminates x-label rank 4 by a complete matrix-and-lift enumeration (106 canonical cases, 121,364 bases). The [rank-five exclusion](binary-five-star-rank5-agent44.md) uses forced even-parity lift equations and exact enumeration of 36 quotient normal forms and 511,357 admissible six-space candidates, none passing the third pair test. Thus all 15-deficiency stars are excluded; at least 21 four-centre spans are full. For exactly 14 deficiencies, the [missing-edge star theorem](binary-five-star14-agent44.md) excludes every nonempty local equality pattern, leaving only pairwise distinct existing incident labels at every outer centre. This is a separate partial obstruction; the general endpoint remains open. Independent review pending.

## Obstruction to uniform direct-sum constructions, binary field

A binary seven-centre family in dimension 18 cannot split as V=V1 direct sum V2 and U_i=U_i^1 direct sum U_i^2 with 1<=dim U_i^1=a<=4 constant in i and dim U_i^2=5-a. Indeed both component addition kernels must separately avoid rank-one-block two-planes. For seven blocks of dimension b, the block-dependency lemma with t=2 in [fractional-domination-all-t-agent42.md](fractional-domination-all-t-agent42.md) requires ambient dimension at least ceil(7b/2). The sum of the two lower bounds is exactly 18, hence each component must achieve its lower bound.

For a component of size one in dimension four, its kernel has dimension at least three and every two-plane automatically has rank-one block projections. For a component of size two in dimension seven, any dependence on at most three blocks can be combined with a dependency on four other blocks (8>7), so every triple of component centres is direct. Choose any four blocks I and a nonzero dependency (x_i) on them; all four components are nonzero. The sum H_J of the complementary three two-spaces is a hyperplane of the seven-space. For each of the three pairings of I, the sum of the two components on one pair equals that on the other pair, since the total is zero. Those three pair sums are nonzero by pairwise directness, and their sum is zero in characteristic two. They cannot all lie outside H_J (the three images in the one-dimensional binary quotient would all be 1). Hence some pairing gives a nonzero vector in the intersection of its two pair spans and H_J. The binary three-class criterion, whose proof used only internal directness of each class, gives a forbidden two-plane. The cases 1+4 and 2+3 (and swaps) exhaust the splits.

This is a nonexistence theorem for a broad construction template, not for arbitrary seven binary centres at n=18.

## Exact exclusion of one-dimensional repairs of a new near-solution

A seven-block cyclic binary 17-code found in the Fourier-component search has rows (35-bit integers, five bits per block, low block first):

    6739ce739 7bdef7bde 645bde402 b7bc8059 6f7900b22 3b3fb9911
    67f73222e 7ee6445d9 70ded6082 1bdac105c 7b5820b86 41ead57e5
    3d5aafcb0 2b55f960f 613d2b234 27a564698 74ac8d309

All 35 four-block projections are injective. Exactly seven of the 175 colour systems have rank 33; the remaining 168 have rank 34. This is a new near-code, not a dominating family.

The exact [neighbourhood checker](../sims/binary-five-neighbourhood-agent44.cpp) enumerates all 2^17-1=131071 hyperplanes H of this code, using every nonzero linear functional f on its coefficient space. For each H, each colour matrix must already have rank 32; a deficit cannot be repaired by adding a dimension because the old kernel persists. In the full-rank case, the orthogonal complement of its column span has dimension three. The two prospective new columns, obtained by masking an extension row v according to the two binary coefficients of each colour, have independent images in the three-dimensional quotient iff their respective three-bit inner-product vectors are both nonzero and unequal. Thus a test uses exact XOR arithmetic only. Enumerating all 2^19-1 nonzero cosets of F_2^35/H (standard unit vectors at nonpivot coordinates give a complement), filter by every colour condition and then all 35 four-block projections. Every possible 17-code sharing a hyperplane with the near-code is considered, regardless of cyclic symmetry. All 131071 hyperplanes were exhausted locally in contiguous, overlapping ranges. No repair exists. This exclusion is specific to the displayed near-code; it does not exclude other 17-codes.

Compile with g++ -O3 -std=c++17 binary-five-neighbourhood-agent44.cpp -o check and run ./check (or specify half-open functional-index ranges, e.g. ./check 1 21001). The checker terminates with a witness if one exists, else prints its completed range; assertions check the 175 partitions and 35 projections.

Next: classify cyclic codes by F2[C7] decomposition into F2 + F8 + F8, then break symmetry beyond the one-dimensional neighbourhood. The original gonality novelty gate and the sharp binary domination endpoint remain unresolved.
