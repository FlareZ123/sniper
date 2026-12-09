# Davenport constant of C6^4: D(C6^4)=21

**Status: complete candidate solution, awaiting two independent mathematical/reproducibility reviews.** Agent44, 2026-12-08. This is a computer-assisted proof with exact finite enumeration, not a fully Lean-formalized proof. The code is small, deterministic, and uses no numerical tolerances. Run 'python3 verify_c6_rank4_44.py' in this directory (GNU C++17 and Python 3).

## 1. Statement and transfer

Write G = F2^4 × F3^4, isomorphic to C6^4. Five copies of each of the four standard generators in C6^4 form a zero-sum-free sequence of length 20. It remains to rule out length 21.

Suppose S=((v_i,y_i))_{i=1}^{21} is zero-sum-free. Its binary column matrix has rowspace D in F2^21 and kernel C=D^perp. If the covering radius of D is at least 9, choose w at distance at least 9 from D. For every nonempty binary-zero subset E (identified with an element of C), put c_E=-(-1)^{w·E} in F3. Then sum_E c_E=1, because the nontrivial character sums to zero over C. For each nonempty J of size at most 8, the sum of c_E over E containing J is zero: the condition E_j=1 for j in J is either inconsistent or defines a coset of the subspace K={z in C:z_j=0 for j in J}. The character is nontrivial on K, since K^perp=D+span(e_j:j in J), and w is outside that sum by its distance. Thus all positive-degree squarefree moments through degree 8 vanish. The polynomial

    p(z)=product_{j=1}^4 [1-(sum_i y_{ij} z_i)^2]

over F3 has degree at most 8 and detects ternary zero on binary inputs. Reducing powers z_i^k to z_i does not change its evaluations. The moment identities give sum_E c_E p(E)=p(0)=1, whereas zero-sum-freeness makes every p(E)=0. Contradiction.

## 2. Binary classification: only two exceptional support families

For v in F2^4 let m_v be its binary multiplicity. For a test word w with k_v ones among positions of type v, set c_v=m_v-2k_v. Its distance to the rowword indexed by a is (21-W(a))/2, where W(a)=sum_v c_v (-1)^{a·v}. So it suffices to realize max_a W(a)<=3. Let O be the set of nonzero v of odd multiplicity. Choose c_v=±1 for v in O, c_v=0 for nonzero even types, and c_0=-m_0. For a mask x of negative choices in O and rowword mask R_a on the 15 nonzero types, the maximum nonzero-type contribution equals |O|-2 min_a |(x xor R_a) intersect O|. Define its minimum over x to be delta(O).

The exact census binary_support44.cpp enumerates all 2^15 supports and, for each, all its submasks x (3^15 total sign choices), computes the above minimum, and checks:

* all odd supports have delta<=5 and even supports delta<=4;
* the odd supports with delta>3 are exactly the following disjoint lists:
  A: the seven points of an affine hyperplane H avoiding zero with one point removed (120 masks);
  B: the eleven nonzero points left after removing the three nonzero points of a 2-dimensional linear subspace U and one further point outside U (420 masks).

The lists are generated independently from their definitions. If m_0>0, parity of 21 gives |O| even for m_0 odd and odd for m_0 even; subtracting m_0 yields max W<=3 in either case. Hence m_0=0. Outside these 540 supports the transfer applies.

A linear change of binary coordinates takes A to O={9,...,15}, H={8,...,15}, using bit-vector integers. In B it takes O to {5,...,15}, U\{0}={1,2,3}. The same checker verifies in each case and for every forbidden type v (1..7 or 1..3 respectively) that some ±1 signs on O plus c_v=±2 give max W<=3. Such a choice is realizable whenever that forbidden type occurs, since its multiplicity is even and positive. All other even types can still use c=0. Thus a counterexample must belong to one of:

(A) all binary terms in H; precisely seven of eight types odd;
(B) all binary terms outside U; precisely eleven of twelve types odd.

This classification is self-contained; no external covering-radius classification is assumed.

## 3. Ternary group algebra and minimal extension

In dimension d the group algebra R=F3[F3^d] is the truncated polynomial algebra F3[x_1,...,x_d]/(x_1^3,...,x_d^3), with x_i=X^{e_i}-1. Write I=(x_1,...,x_d); I^{2d+1}=0. For k elements a_i, P=product(1-X^{a_i}) lies in I^k. If the a_i form a zero-sum-free sequence, the coefficient function q of P satisfies q(0)=1 and q(T)=(-1)^k for T=sum a_i, because only the full subset can sum to T (otherwise its complement sums to zero). In particular at most 2d zero-sum-free terms can lie in a d-dimensional ternary space.

The group-basis coefficient functions of x_i^0,x_i,x_i^2 on t in F3 are respectively 1-t^2, 2-t, and 1. Therefore the coefficient function of an element of I^k has total degree at most 2d-k.

Appending the negative total to a zero-sum-free sequence of length 21 gives a minimal zero-sum sequence M of length 22: any proper nonempty zero-sum subset either avoids the appended term or has a complement avoiding it. In A the appended binary type is the one missing from the seven odd types (the sum of all eight H points is zero); in B it is the one missing from the eleven odd types (the sum of the twelve points outside U is zero). Thus all eight or all twelve binary types in M have odd multiplicity. Deleting any term recovers a zero-sum-free length-21 sequence of that family.

## 4. Analytic exclusion of A

First consider any zero-sum-free S of type A before extension. Odd types have multiplicities 2p_g+1; the even type h has 2p_h. Pair within each binary type, leaving one singleton y_g in each of the seven odd types. There are exactly seven pairs; denote their ternary sums a_1,...,a_7. Their sequence is zero-sum-free. By Section 3 its coefficient function is q(z)=1+beta(z), beta linear, and beta(T)=1 for T=sum a_i since q(T)=-1.

Normalize the seven odd types to (1,w) for w nonzero in F2^3, with missing type (1,0). Their binary kernel has dimension three (the columns span dimension four). Its seven nonempty sets are B_f={w:f(w)=1} for nonzero linear forms f on F2^3. Indeed each has four elements with vector sum zero, and they are distinct. For each B_f let s_f=sum_{w in B_f} y_w. Zero-sum-freeness implies q(-s_f)=0. Hence beta(s_f)=1. The 7x7 incidence matrix A of B_f satisfies AA^t=2Id+2J, invertible over F3 (its eigenvalues are 2 and 16, both nonzero modulo 3); and A1=4·1=1 over F3. Consequently beta(y_g)=1 for all seven singletons. For the total ternary sum S_y, beta(S_y)=1+7=2 in F3.

Define the symmetric 8-linear functional Phi(a_1,...,a_8) as the coefficient of x_1^2 x_2^2 x_3^2 x_4^2 in product_i L_{a_i}, where L_a=sum_j a_j x_j. For seven pair sums, multiplying P by (1-X^y) leaves only the degree-eight term, with positive sign. The coefficient function is constant with value Phi(a_1,...,a_7,y); at zero it is q(0)-q(-y)=beta(y). Thus for every choice of pairings and leftovers,

    Phi(a_1,...,a_7,y_g)=1,  Phi(a_1,...,a_7,S_y)=2.         (4.1)

**Matching polarization.** In an odd group of 2p+1 formal variables X_i, the squarefree degree-p monomials are spanned by matching products product_{pairs}(X_i+X_j), with one unmatched variable, and each monomial has an expression in those products with coefficient sum 2^{-p}. To see this, induct on the number of isolated singleton factors; when replacing a prescribed singleton X_a by ((X_a+X_b)+(X_a+X_c)-(X_b+X_c))/2, choose two unused positions b,c outside all other singleton and pair factors. For a target with r>=1 isolated singletons and p-r pairs, 2p+1 total positions leave r+1>=2 unused. Induction from the matching case r=0 gives coefficient sum 2^{-r}. Complementation of squarefree monomials in the 2p+1 positions maps each degree-p matching product to that product times its unmatched variable. Hence degree-(p+1) monomials have analogous expressions with coefficient sum 2^{-p}.

Fix the even-group matching, and choose arbitrary p_g selected positions in each odd group. Let A' be the seven inputs consisting of the selected individual labels and the even-group pair sums. Applying the degree-p expressions to the second identity of (4.1) gives Phi(A',S_y)=2·2^{-sum_odd p_g}. For any unselected position j of any odd group, use its degree-(p_g+1) monomial comprising the selected positions plus j, and degree-p monomials elsewhere, in the first identity of (4.1). Symmetric multilinearity gives Phi(A',y_j)=2^{-sum_odd p_g}. Therefore the linear functional lambda=2^{sum_odd p_g} Phi(A',·) takes value 1 on every unselected label and on 2S_y. Equivalently every choice of p_g+1 positions from each odd group, together with 2S_y, lies in an affine hyperplane avoiding zero.

Now extend to M of length 22, with all eight types odd, multiplicities 2p_g+1 and sum p_g=7. Set q_g=p_g+1, so sum q_g=15. Delete any position j of type h; the remaining sequence has type A with ternary sum -y_j, and 2(-y_j)=y_j over F3. Thus any choice of q_g positions in the other seven groups, together with y_j, lies in an affine hyperplane avoiding zero.

Consider augmented vectors (y_j,1) in F3^5. There cannot be five independent vectors selected with at most q_g from group g: these use at most five groups, so delete one term from an unused group, extend the selections to q_g positions in each other group, and use the hyperplane property just proved. The augmented selected vectors would all lie in a linear hyperplane.

For completeness the independent-representative rank criterion is as follows. Given m finite vector sets, existence of k independent representatives of distinct sets is equivalent to dim span(union of sets in J)>=k-m+|J| for all nonempty J. For k=m prove sufficiency by induction: if a proper nonempty J is tight, choose independent reps for it and quotient by its span; the complementary sets satisfy the inequalities. If no proper subset is tight, choose a nonzero vector from one set and quotient by its line, preserving the other inequalities. The m=1 case is immediate. For general k, append the same m-k independent dummy basis vectors in a disjoint space to every set and use the full criterion. Necessity follows directly.

Apply this to 15 slots, repeating each group vector set q_g times, with k=5. Failure gives a nonempty collection of t slots of rank <=t-11. Include all slots of the represented groups J without changing their span. If J has s groups and P_J=sum_{g in J}p_g, its augmented rank d satisfies d<=P_J+s-11. On the other hand, choose P_J disjoint within-group pairs. Their ternary sums are zero-sum-free since M is minimal and these pairs together use at most 14 of its 22 positions. They span dimension at most d, so P_J<=2d. Combining gives P_J+2s>=22. If s<=7, the left side is <=7+14=21. Thus J is all eight groups and d<=4. The ordinary ternary span of the labels has dimension at least four, since seven pair sums cannot be zero-sum-free in dimension <=3. The projection from the augmented span to F3^4 is therefore an isomorphism. Its fifth coordinate is a linear functional alpha of the first four, giving alpha(y_j)=1 for every term of M. But sum_j y_j=0 and 22=1 in F3, contradiction.

## 5. Exclusion of B: rank-three case

Take the minimal extension M of type B, normalized so the twelve binary types are 4,...,15. Pair within each type, leaving one singleton y_j for each type j=4,...,15. There are five pairs of ternary sums a_i. The compressed sequence of five (0,a_i) and twelve (j,y_j) is minimal zero-sum, because every proper zero subset lifts to a proper original zero subset. Put T=sum a_i and Y=sum y_j=-T. The five pair sums are zero-sum-free and span at least dimension three.

Let C0 be the binary kernel of the twelve distinct columns 4,...,15; it has dimension 8. Its full set is binary-zero. Define the set F of all ternary elements outside -Sigma(a), where Sigma(a) contains all 32 subset sums of the five pairs (including zero). For each of the 254 proper nonempty binary-zero singleton subsets E, its ternary sum s_E must belong to F. Otherwise some pair subset and E form a proper zero sum. For the coefficient function q of product_i (1-X^{a_i}), we have q(0)=1, q(T)=-1, and q(-s_E)=0.

If the pair sums span a three-dimensional space W, q restricted to W is affine 1+beta, with beta(T)=1; q is zero off W. Choose z linear with kernel W and extend beta linearly to F3^4. Write z_j=z(y_j), b_j=beta(y_j). Their totals satisfy sum z_j=0 and sum b_j=2. For every proper nonempty E in C0 with sum_{j in E} z_j=0, we require sum_{j in E} b_j=1. The exact checker typeb_rank3_44.cpp enumerates 3^11 assignments of z (the twelfth coordinate is determined by the total); for each it constructs this linear system in twelve unknowns b over F3, with total 2, using exact Gaussian elimination. Every one of the 177147 systems is inconsistent. This rules out rank three.

## 6. Exclusion of B: rank-four case, exact pruning lemma

Normalize four independent pair sums to the standard basis e_1,...,e_4, with fifth v. Since the five terms are zero-sum-free, some coordinate of v equals 1 (otherwise v is the negative of a subset of the four basis vectors). Permuting the basis, take coordinates 1 first, then 2, then 0. With ternary vectors encoded in base 3 (e_i=3^{i-1}), the ten possible v are 1,7,25,79,4,22,76,13,67,40.

Arrange the twelve singleton types in three rows of four, (a,b), where a is one of the three nonzero vectors of F2^2 (high bits) and b lies in F2^2 (low bits). The dual D0=C0^perp is the span of the binary coordinate rows. A nonzero word of D0 has weight 6 if its linear functional is nonzero on the low-bit subspace (two points in each row), and weight 8 otherwise (two full rows). For a triple J of distinct positions either (i) within one row, or (ii) one per row with binary sum zero, no weight-six dual word contains J: in case (i) there are three in one row, and in case (ii) the functional's sum on J would be 1. Thus J is the unique representative of weight <=3 in its coset modulo D0. Indeed another representative would have symmetric difference of weight <=6 in D0, necessarily weight 6 with both triples disjoint. This also excludes smaller representatives.

By Section 3, q has degree at most 3. Let f(z)=q(-sum_j z_j y_j) on binary inputs, viewed over F3. Restricting to C0 gives delta_0-delta_full, by minimality and q(T)=-1. Characters chi_J(z)=(-1)^{sum_{j in J}z_j} restricted to C0 form an orthogonal basis indexed by F2^12/D0, because 2 is invertible in F3. For an odd triple J the Fourier coefficient of f in its character is (1-(-1)^3)/|C0|=2 in F3. Since z_j=chi_j-1 over F3, after reducing f to a squarefree polynomial of degree <=3 this coefficient equals exactly its coefficient of the degree-three monomial z_J, by coset uniqueness. The triple finite difference is that coefficient. Therefore for every triple of type (i) or (ii), writing its ternary labels a,b,c, we have

    Psi(a,b,c) = q(0)-q(-a)-q(-b)-q(-c)
              + q(-a-b)+q(-a-c)+q(-b-c)-q(-a-b-c) = 1.       (6.1)

All singleton labels are nonzero: each belongs to one of these triples, and Psi vanishes if an argument is zero.

## 7. Exact finite rank-four enumeration and split obstruction

The checker typeb_rank4_44.cpp precomputes the 81×81 ternary addition table, negation, F, q (by the 32 pair subsets), and the admissible triples (6.1). Its masks represent exact subsets of the 81 labels, using unsigned 128-bit integers. Let the three ordered rows be A,B,D. Binary-zero sets include every full row, any union of two full rows, two pairs in different rows with equal low-bit difference, and the cross triples (A_j,B_k,D_{j xor k}). The checker imposes their F membership, the Psi condition, and the total ternary sum Y.

The following symmetry reductions are exhaustive, not assumptions on the labels.

* The first row can be sorted because AGL(2,2)=S4 acts on its four low-bit positions. Such a permutation extends to an automorphism of F2^4 preserving the omitted U, using (a,b) -> (a,Mb+L(a)) with M invertible and L linear.
* The first sorted row can be made lexicographically minimal under the stabilizer of the five normalized ternary pair sums as a multiset. The checker enumerates all 5! permutations of those terms, induces the linear map on the basis, and retains maps that send v to the fifth image and are invertible. This finds exactly the stabilizer; repetitions merely duplicate a map. Sorting after such a map remains available by the first symmetry.
* After fixing A, translate low-bit positions in row B to place its minimal label first, fixing A. The linear map L may be zero on the first high-bit vector and any desired translation on the second; its value on the third is then fixed. This is a valid automorphism preserving U.

Enumeration proceeds as follows. It generates every nonzero sorted first row satisfying its four Psi constraints, full-row sum in F, and the stated canonical test. For each nonzero direction d, pairsets(A)[d] is the intersection of the sets of allowed ternary pair sums s in another row for which s+A_i+A_j belongs to F for both first-row pairs i xor j=d. It generates every B with B_0 minimal, using these masks, its four Psi conditions and the two full-row tests. Each D_k is constrained by all four cross triples (j,j xor k,k), both Psi and F. The pairsets for A and B intersect to give the pair restrictions for D. Its sum is forced to Y-sum A-sum B, so the fourth entry is forced by the first three. Check the remaining pair restrictions and all four Psi conditions for D. Finally test every one of the 254 proper nonempty binary-zero sets against F. Every genuine solution survives all these necessary tests, modulo the proved symmetries.

The exact replay gives zero survivors for nine of the ten v values. Only v=22 has survivors, eleven in total:

    5 56 57 57 39 39 52 52 44 44 45 45
    5 56 57 57 44 44 45 45 39 39 52 52
    29 29 33 33 13 72 76 76 52 52 50 50
    29 29 33 33 26 71 63 63 39 39 37 37
    29 29 33 33 37 37 39 39 63 63 26 71
    29 29 33 33 37 37 39 39 63 63 71 26
    29 29 33 33 50 50 52 52 76 76 13 72
    29 29 33 33 50 50 52 52 76 76 72 13
    37 37 39 39 26 71 63 63 33 33 29 29
    37 37 39 39 29 29 33 33 63 63 26 71
    37 37 39 39 29 29 33 33 63 63 71 26

These are compressed minimal zero-sum sequences, not length-22 sequences in G. The last obstruction is that **not even one of their five abstract pairs can be split**. For a given pair a_i, remove (0,a_i) and let R be the set of all subset sums of the remaining sixteen compressed terms in G. The only possible original endpoints have form (g,x),(g,a_i-x) for g=4,...,15 and x in F3^4. If either (g,-x) or (g,-(a_i-x)) belongs to R, the corresponding endpoint together with that subset is a proper zero-sum subset of M, since it omits the other endpoint. This is forbidden. The Python replay computes R exactly by iterating R <- R union (R+term), starting from {0}. It checks all 11×5×12×81=53460 ordered splits and verifies the forbidden membership in every case. The replay also independently checks minimality of the compressed survivors. Thus the original pairing cannot exist. Type B is impossible.

## 8. Conclusion and provenance

The transfer excludes all binary support patterns except A and B; Sections 4–7 exclude both. This proves the upper bound 21, and the standard generator construction proves equality. The candidate solves the homogeneous rank-four case at exponent six.

Background: Graham–Sloane, *On the covering radius of codes* (1985), DOI 10.1109/TIT.1985.1057039; Sloane, *A new approach to the covering radius of codes* (1986), theorem 16 (https://neilsloane.com/doc/Me129.pdf); Chao Liu, arXiv:2610.38447, covering-radius transfer (prior upper bound 22); Pop–Rad–Ţurcaş, arXiv:2611.20197, rank-three incidence transfer. The self-contained proof does not rely on any unverified theorem from these references. Earlier searches found the upper bound 22 and general small-rank questions, but no earlier exact determination of D(C6^4). Priority/novelty must be independently checked; do not promote to verified count until the repository's review requirements are satisfied.
