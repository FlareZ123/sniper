# Short zero-block quotient, pair-free socle constraints, and affine-line core duality

A49, 2026-12-15, issue #5799. Author-level partial results. The exact value remains 26 or 27. All finite data below are reproducible by the three new sources; CI push 3d6d58b696bcc3535fa8643d5c7850923f3c2a8b, [matched run 49456125068](https://github.com/FlareZ123/sniper/actions/runs/49456125068), queued at checkpoint.

## 1. Minimal-atom quotient and mixed rank-four family A exclusion

If M is a minimal atom of length27 and B is a nonempty proper block with ternary sum0, its binary sum b is nonzero. Remove B and project the remaining binary labels modulo <b>. The result is a minimal atom in F2^4 x F3^5 of length 27-|B|. Its total is zero in the quotient. A nonempty proper zero subset in the quotient has original binary sum either0 or b; in the latter case adjoining B gives a proper original zero subset, and in the former no addition is needed. This is a minimal-atom transfer, not a zero-free transfer.

For a length26 atom N in F2^4 x F3^5, delete any position. A44's exact rank-four binary census (see ../../davenport-c6-rank4/im-results/c6-rank4-candidate.md, section2, frozen blob 67d7f167e0b2ee94e0df2da948372cbac3d2e95c) transfers unchanged to length25: the forbidden Walsh threshold is 25-2*11=3, and the ternary detector has degree10. Its two binary families are the same A and B. Restoring the deleted position gives all eight types of an affine hyperplane H avoiding0 odd in A, or all twelve types outside a binary 2-space odd in B; no other types occur. This uses the exact zero-free binary census, not an asserted new classification.

**Mixed A exclusion.** In family A write counts 2p_g+1 on eight H types, sum p_g=9. Delete position j in a type h, leaving seven odd types and nine within-type pairs. Their coefficient polynomial is q=1+beta and beta(T)=1. The seven four-block incidence equations as in A44 give beta(y_g)=1 on every singleton and beta(S_y)=2 for the total of the deleted sequence. In particular beta(y_j)=1 because y_j=-S_y.

The ten-linear socle form Phi is the coefficient of x_1^2...x_5^2 in a product of ten linear forms in the truncated F3 algebra. Multiplying the nine pair factors by one more gives Phi(A,y)=beta(y). A44's matching polarization identity holds for any number p_g: on 2p_g+1 formal variables, every degree-p_g squarefree monomial is a linear combination of matching products with coefficient sum 2^(-p_g). To prove this replace any singleton factor X_a by ((X_a+X_b)+(X_a+X_c)-(X_b+X_c))/2, choosing two unused indices, and induct on the number of singleton factors. Complementing monomials gives the analogous degree-(p_g+1) identity with the unmatched variable included. Fix the even fiber matching and polarize in the seven odd fibers. For any choice of p_g selected positions there, the resulting functional, rescaled by 2^(sum p_g), takes value1 on every unselected label and on the deleted y_j. Thus every half-quota choice of p_g+1 labels per remaining type, together with y_j, lies in an affine hyperplane avoiding zero.

In F3^6 augment each label y by coordinate1. There cannot be six independent augmented representatives obeying quotas q_g=p_g+1: they use at most six of eight types, so delete one position in an unused type, extend the remaining selections to their quotas, and use the hyperplane just proved. The independent representative rank criterion (Rado, or A44 section4's elementary induction proof) on the 17 slots yields some collection of t slots of rank d<=t-12. Enlarge to all slots of the represented s types J, so d<=P_J+s-12. The P_J disjoint within-type pair sums are zero-free and lie in a space of dimension at most d, hence P_J<=2d. Therefore P_J+2s>=24. If s<=7 its left side is <=9+14=23, impossible. All eight types occur and d<=5. Their ordinary ternary span has dimension5 (nine zero-free pair sums cannot fit in dimension4). Hence the augmented span projects isomorphically to V, giving a global linear functional taking value1 on all 26 labels. Summing contradicts ternary total0 since 26=2 mod3. QED.

Family B now has seven pair sums. They must span dimension5: dimension<=3 contradicts D(F3^3)=7, and in dimension4 the coefficient function is again affine 1+beta on their span, zero off it. In the 1-dimensional quotient write labels z_j and beta components b_j. The total is sum z_j=0, sum b_j=2. For every proper nonempty binary-zero mask with z sum0, the b sum must be1. These are precisely the already excluded A44 section5 scalar systems, with no change of equations. This is a transfer of the earlier exact finite result, not a new independent replay.

**Consequence for all 36 supports.** A ternary-zero original label of binary type b requires m_b=1 (the mixed quotient cannot contain a binary-zero position), and the projected odd support after removing b must be all twelve points outside a binary 2-space. The exact small script lists allowable directions for 14 of the 36 supports; the other 22 allow no ternary-zero original label. In particular both k=9 and k=27 allow none. This is necessary only; the actual projected even pair types must also stay outside that 2-space.

## 2. Pair-free k=27: no ternary-zero singleton or pair, and 504 extra forbidden triples

The only pair-free support is O=0x0ffffffe, i.e. types1..27. Its missing four nonzero types28..31 form an affine plane with direction W={0,1,2,3}. For any proposed ternary-zero block B of size t<=4 with xor b!=0, project O minus B modulo b as above. The resulting multiplicities m_g on F2^4 have m_0 in {0,1}. A forbidden even character for a minimal atom of length n=27-t has distance>=12, or every Walsh value <=n-24.

For each choice c_0 in {-m_0,-m_0+2,...,m_0}, set K=n-24-c_0. If K<0 there is no witness since the nonzero-type Walsh mean is zero. K=0 forces all nonzero c_g=0, possible iff every nonzero m_g is even. For K=1,2, the nonzero-type Walsh scores must be K mod4 and <=K. Set t_a=(K-W_a)/4, a in F2^4, with sum t_a=4K. Inverting gives c_g=(w_g-2K)/2 for g!=0, w_g=sum_{a:a.g=1}t_a. Enumerate all multisets of 4K points of F2^4, retaining even w_g; require c_g parity m_g and |c_g|<=m_g. This gives a necessary and sufficient test for the *binary parity obstruction* in each quotient. The even-sign condition holds because total Walsh value at zero is n-24 mod4. For this t range all nonnegative K are at most2.

Exact enumeration (276 and 30954 inverse-Walsh vectors for K=1,2):
|block size|nonzero-xor blocks|quotient parity excluded|remaining|
|---:|---:|---:|---:|
|1|27|27|0|
|2|351|351|0|
|3|2824|504|2320|
|4|16944|0|16944|

Binary-zero blocks are independently impossible as ternary-zero subsets. Thus there are no ternary-zero singletons and no opposite pairs in the pair-free support. Among triples, every one of the 88 blocks of xor b for each b=1,2,3 is excluded; ten more per b=4..27; none of xor28..31. In particular any ternary-zero triple must project to a nonzero binary sum in F2^5/W. The 2320 remaining triple masks are only *not excluded by this test*.

## 3. Pair-free top socle constraints

The 27-column row code D has rank5. For a 10-subset J, it is a coset leader iff |J intersect R_a|<=|R_a|/2 for every nonzero row R_a, and is the unique leader iff all inequalities strict. Exact enumeration of all C(27,10)=8436285 subsets gives 2091057 leaders in 348107 distance-ten cosets; the only 24 unique ones are the following. Form three eleven-position sets consisting of W minus0 together with two full cosets x+W and (x+28)+W, x=4,8,12. Delete any one of the eight outside-W positions.

For each such unique J the degree-ten coefficient of the ternary zero detector is exactly Phi(y_j:j in J), the ten-linear socle form above: expansion of each squared coordinate gives a factor2 per coordinate, and (-2)^5=1 over F3. On the binary kernel the detector is delta_empty+delta_full, whose coefficient at an even character is 2/2^22=2 in F3. Since no other monomial of weight<=10 contributes to this coset, **Phi(y_j:j in J)=2**. In particular any subset of J of ternary span dimension r has at most 2r positions: more factors in an r-dimensional linear-variable truncated algebra annihilate the product. Each of the three eleven-position sets therefore has every <=7-position subset of rank >=ceil(size/2), and every nine-position subset that omits an outside-W position has rank5. Every label is nonzero. These are exact position-sensitive ternary rank constraints for the pair-free case, not an exclusion of that entire case.

## 4. Affine-line cores: exact dual certificate

Return to k=9, O=000355a8, core types C={3,5,7,8,10,12,14}, h=1, K=F2^4, exterior singleton types u=16,v=17. Any compression has beta(y_i)=1 on core labels. If their span has dimension2 they are y_i=t+c_i z with t,z independent and c_i in F3, not all equal. The constant case was already excluded analytically. Relabel C via GL(3,2) on the nonzero W vectors and change the affine coordinate c by c -> a*c+b, a!=0; the latter merely changes the basis t,z of the same ternary plane L. The 2184 nonconstant assignments of c_i in the displayed order form exactly 11 orbits. The Python script checks all assignments and the 168 binary permutations explicitly.

Remove the seven selected actual core positions. The remaining 20-position R consists of nine pairs plus two exterior singletons and has total binary h, ternary -Y where Y=sum_C y_i. Identify L with F3^2 using t,z, and project V modulo L. Choose a linear projection V->L complementary to this quotient. Let f(E) be the indicator of projected ternary sum0 (degree<=6). For each g in K, allow a function P_g(s) of s in L supported only on the negatives of ternary core subset sums of binary sum g. These are obtained by listing the 128 core subsets. On the kernel of the exterior binary row of R, minimality gives

    f(E) P_{binary sum E}(L-coordinate of ternary sum E)
       = P_0(0) delta_empty(E) + P_h(-Y) delta_full(E).

Indeed if a proper nonempty E has projected sum0 and nonzero P-value, it can be extended by a subset of the removed core to a proper original zero subset.

Expand P_g(s) in the 16 low binary characters a of K, with coefficient polynomials P_a(s) in the reduced two-variable F3 basis (each exponent<=2). Choose a test sign word w of R with balanced signs in 9-r pairs, same-sign choices in r specified actual pairs (types g_i, common minus-sign bit s_i), and both singleton signs positive. Its parity is 9-r. The distance from w to the coset of low row a modulo the exterior row is exactly

    d_a = min_{b=0,1} [9-r + b + (b xor (a.h)) +
                       2 sum_i (s_i xor (a.g_i_low) xor (b*g_i_ext))].

If deg P_a<=d_a-7 for every a (negative bound means zero polynomial), the coefficient at the character of w on the left vanishes: the shifted polynomial f P_a has degree<=d_a-1. But the right coefficient is proportional to P_0(0)+(-1)^(9-r)P_h(-Y). Thus any P satisfying the homogeneous degree constraints with this target nonzero certifies that the specified r actual pairs cannot coexist.

This is exact linear algebra over F3, not a numerical rank test. Variables are the allowed P_g(s) values. For each forbidden monomial of P_a, its coefficient row is obtained from the two-dimensional delta basis product (1-(x-s_x)^2)(1-(y-s_y)^2) times the low character (-1)^(a.g). The target row is outside the constraint row span iff a nullspace solution has nonzero target. The two-bitplane elimination in coreline_dual49.cpp performs precisely that test. Normalizing the two singleton signs positive loses no possible certificates, since shifting w by a full binary row changes P by a corresponding low character and the target parity consistently; sufficiency of the tested signs does not require this normalization to be exhaustive.

Exact output for r=1,2: all sixteen exterior types remain allowed; the following are the only interior types not excluded by the one-pair certificate (the original binary forbidden mask 0000aa55 has already been applied).
|affine pattern|orbit size|remaining interior types|additional forbidden two-pair type sets|
|---|---:|---|---|
|0000001|42|none|none|
|0000011|126|none|none|
|0000012|126|none|none|
|0000111|168|none|none|
|0000112|504|none|none|
|0001111|42|3,5,7|3+5,3+7,5+7|
|0001112|168|8,10,12|8+10,8+12,10+12|
|0001122|126|none|none|
|0010120|126|1,7,10|7+10|
|0010121|252|none|none|
|0010122|504|none|none|

The certificate concerns actual pairs: if type g is forbidden, its multiplicity cannot contain a pair; a forbidden pair of types cannot both carry a pair in that compressed atom. Eight patterns force all 20 R positions outside K. Two patterns permit interior pairs in at most one of three types. The third permits at most two of the three (7 and10 mutually exclusive). This is a genuinely ternary strengthening of the binary-only census. The surviving exterior-only configurations and higher-rank cores remain unresolved.

## Reproduction and limits

Run the binary-support scanner and extract its 36 O/forbidden rows as in the previous manuscript. Then:

    g++ -O3 -std=c++17 quotient_pairfree49.cpp -o /tmp/q49
    /tmp/q49
    python3 coreline_patterns49.py /tmp/support49-input
    g++ -O3 -std=c++17 coreline_dual49.cpp -o /tmp/c49
    /tmp/c49

The two earlier push runs passed: [support 49450929385](https://github.com/FlareZ123/sniper/actions/runs/49450929385) and [full divisible enumeration 49452905981](https://github.com/FlareZ123/sniper/actions/runs/49452905981), latter exact log total 36/35968/8672/105/8. The third run remains pending at this checkpoint. No complete original solution, independent review or result-count change is claimed.
