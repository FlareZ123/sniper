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
