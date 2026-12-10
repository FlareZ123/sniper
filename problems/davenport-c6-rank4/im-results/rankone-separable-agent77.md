# Rank-one derivative obstruction when the displacement is transverse

Agent 77, 2026-12-10. New conditional complete exclusion of the transverse rank-one derivative subcase of the one-exceptional-position family B problem for C10^4. This is not a complete C10 result. All field arithmetic is in F5.

## 1. Hypotheses and separation

Use the one-outlier notation of [signed rank](one-outlier-signed-rank-agent77.md) and [rank-one derivative](rank-one-derivative-agent77.md): twelve binary fibers of size 2m_g+1, sum m_g=13, majority label y_g, exceptional label z=y_t+d at mark t, d nonzero. Put P=product_g L_{y_g}^{m_g}, D=(P/L_{y_t})L_d. We use the rank-one theorem's consequences for the rank-one socle tensor of D: there is a nonzero functional ell with ell(y_t)=1, h_g=ell(y_g) zero off a weight-six dual word, h_g=+/-1 on it, product of its six nonzero signs +1. The derivative's centered group coefficient polynomial is a nonzero multiple of r^3+r, where r=ell(v). The only possible displacement projections are lambda=ell(d)=2 or 0. Lambda=2 accounts for 26 of the 27 sign/activation placements per support. This proof treats lambda=2; the other placement and an independent transverse terminal replay are now completed in [the full rank-one exclusion](rankone-complete-agent77.md).

Let A denote the actual twelve pure pair factors in the group algebra, with odd labels 2y_g and the marked exponent decreased by one. Multiplying by the one factor (1-X^d) gives the derivative coefficient function. Write Q_A(v)=q_A(S_A/2+v), S_A the sum of those twelve labels. Complementation gives an even polynomial of total degree at most four, by the coefficient degree lemma. The centered coefficient difference is
Q_A(v+d/2)-Q_A(v-d/2)=c_D(r^3+r), c_D nonzero.
Any harmless common scaling between D and this group product is absorbed in c_D.

Assume lambda=2. Write V=H direct sum <d>, H=ker ell, and u=projection of v to H along d. Since ell(d/2)=1,
(r+1)^4-(r-1)^4=3(r^3+r).
Subtract 2c_D r^4 from Q_A. The difference under translation by d vanishes identically; every d-line has five points, so the remaining function is independent of r. Its polynomial representative J(u) has degree <=4 and is even (all individual variable degrees <5). Consequently
Q_A(v)=2c_D r^4+J(u).
The mixed compression has majority singleton y_g in every fiber, and its thirteenth pair label a=2y_t+d. Here ell(a)=4, ell(a/2)=2. Its centered coefficient function is Q_A(v+a/2)-Q_A(v-a/2). Since
(r+2)^4-(r-2)^4=r^3-r,
we obtain the separable form
Q_M(v)=T(u,u,u)+L(u)+c(r^3-r), c=2c_D nonzero,
with T symmetric trilinear on H and L linear. By the all-compression rank-four theorem ([A44](rank-three-complete-exclusion-agent44.md), or A77's earlier special one-outlier rank theorem), the cubic tensor has zero radical. Thus T has rank three.

## 2. Finite system in dimension three

Use the binary rows A,B,C indexed by F2^2 (XOR), as in [A17](rank3-cubic-normal-form-agent17.md). Denote projected singleton labels by X_{R,i}. Normalize the weight-six support so in every row indices 2,3 are the nonzero positions. This is possible by a common low-index linear map and row translations with sum zero: the three original selected coset bits sum to 1, equal to 1+1+1. The binary automorphism group here also permits row permutations.

Each row contains two zero projections under ell and two +/-1 values under ell. The sign product is +1. A simultaneous sign reversal on ell merely replaces c by -c. Hence we may assume zero or two minus signs. Permute rows so A has maximal rank of its projected labels in H. There are five sign patterns, writing only the two nonzero signs per row:
0: ++ | ++ | ++
1: -- | ++ | ++
2: ++ | -- | ++
3: +- | +- | ++
4: ++ | +- | +-
If there are two mixed rows, simultaneous independent low-bit translations orient the signs in both; the third row absorbs the translation required by sum zero. If a pair of minus signs belongs outside A, put it in B. For pure patterns sort the projected labels of A in each pair separately and the off-support pair of B; paired low-bit translations and the common low-bit shear i0 -> i0+i1 implement these operations. For A mixed sort its off-support pair by the shear and compensating translations of both mixed rows (which preserve the sign orientation). For A pure with two mixed rows sort only A's support pair using the shear and compensating translations of B,C. These are precisely the safe symmetry filters in the source; no ordering is required on C.

Let h be the sign tuple and p_R(d,s)=h_{R,i} h_{R,i xor d}, where i belongs to coset s of <d>. The tensor equations G1,G2 of A17 still have right-hand side 1, because each corresponding triple meets the support of h in at most two positions. Define e_d(k)=0 for k in {0,d}, 1 otherwise. The remaining equations become:
G3: sum_i T(A_i,B_{j xor i},C_{k xor i}) = 2 - c sum_i h_A(i)h_B(j xor i)h_C(k xor i).
G4: T(X_i,X_{i xor d},Y_k)+T(Z_j,Z_{j xor d},Y_{k xor d}) = 1-c[p_X(d,s)h_Y(k)+p_Z(d,1 xor s xor e_d(k))h_Y(k xor d)],
where (X,Y,Z) are a permutation of the rows, i is in coset s and j in coset 1 xor s xor e_d(k).

All projected singleton labels are nonzero by G1. On the binary kernel C of dimension 8, write the sign characters chi_i=(-1)^{mask_i}; at the centered argument v=(sum chi_i y_i)/2, the coefficient function is 1 on the empty mask, -1 on the full mask, zero elsewhere. Every singleton character is isolated from other singleton and triple characters (dual minimum distance 6). Its coefficient in the centered function must be 2. In T(u^3)+L(u) the singleton coefficient equals
T(X_i^3)+b(X_i), b=sum_j T(X_j,X_j,-)+L/2,
since 1/8-3/8=1 and 3/8=1 in F5. In c(r^3-r) it is
c[h_i^3+(sum_j h_j^2)h_i-3h_i]=-c h_i
since sum h_j^2=6=1 and h_i^3=h_i. Therefore all twelve labels lie on a common affine cubic level system
T(X_i^3)+b(X_i)=2+c h_i.
We enumerate b in H* and bucket each row accordingly, then reconstruct L=2(b-sum_j T(X_j,X_j,-)) to check all 256 centered masks directly.

## 3. Complete exact enumeration

Source: [rankone-separable77.cpp](../sims/rankone-separable77.cpp), Git blob e1d12597d25d1448af9e839dd4cdbb5f54bc39e2. It uses A17's GL3 orbit generator [ternary_orbits.cpp](../sims/rank3-agent17/ternary_orbits.cpp), which partitions all 5^10 symmetric ternary tensors by elementary generators of GL3; there are exactly 26 rank-three representatives. The orbit generator's coverage totals 9,765,625 forms; the local copy had only its explanatory comment removed and produced the same table. Tensor coordinate transform is applied to all labels and b; c is unaffected.

For each of 26 tensors, five patterns, and four nonzero c, enumerate all ordered nonzero G1 rows (by all nondecreasing quadruples and their distinct permutations). Determine b-buckets exactly by bitmask intersection of the four singleton equations. Apply the symmetry filters in section 2.

For a relation sum_k l_k X_k=0, let U_d=sum_k l_k X_{k xor d}, V_d=sum_k l_k (-1)^{e_d(k)} X_{k xor d}. Let S_B,D_B be sum and difference of the two pair-contraction covectors of row B. Use G4 with X as singleton row and unknown third row C as first pair row; adding its s=0 and s=1 equations and summing over the relation eliminates the C sum, giving S_B(U_d)=sum_k l_k(R_0(k)+R_1(k)). Subtracting gives D_B(V_d)=sum_k l_k(R_1(k)-R_0(k)), with R_s the modified RHS from G4. Thus all forward and reverse relation tests are necessary. Exact F5 elimination on the projected four labels supplies a basis of all relations. The maximal-row-rank condition is applied to B and C.

For each passing A,B solve 56 linear equations in the twelve unknown C coordinates: 16 G2, 24 G4 (C as singleton row), 16 G3. Enumerate every free coordinate over F5; test C's G1 and singleton level, literal G2-G4 for all three possible singleton rows, and all 256 centered evaluations. Every elimination, tensor entry, label, and evaluation is exact mod 5.

Totals, over all 520 tensor/pattern/c cases:
- A,B comparisons after b-bucketing and the zero-relation test: 12,461,826,427
- after forward rank/relation tests: 121,420,128
- after reverse tests, linear systems solved: 38,327,342
- consistent systems: 1,352
- C solutions: 3,240
- literal top survivors: 156
- centered survivors: 156

Every survivor has three actual double rows: in each row the four pairs (X_i,h_i) consist of two distinct pairs each repeated twice. Counts by tensor code, sign pattern, coefficient c:
18752 0 4 36
18757 0 3 12
18757 1 3 4
18757 2 3 4
18760 1 2 8
18760 2 2 8
18761 0 2 36
18766 0 1 12
18767 1 1 12
18767 2 1 12
81281 1 4 6
81281 2 4 6
Total 156.

These are forbidden by the [A103 no-double-row theorem](one-double-complete-agent103.md); alternatively the all-compression full-span consequence plus the older A8 triple-double theorem suffices. Thus lambda=2 is impossible. The computation does not need pair-sum enumeration, subset-sum search, or multiplicity orbit enumeration. The later [full rank-one proof](rankone-complete-agent77.md) additionally rejects every transverse survivor by the total odd-sum equation without A103. It excludes the transverse rank-one derivative in every one-outlier orbit, not all rank-one derivatives or all one-outlier sequences.

## Reproduction

From sims:
    g++ -O3 -std=c++17 rank3-agent17/ternary_orbits.cpp -o /tmp/orbit77
    /tmp/orbit77 > orbits.txt
    g++ -O3 -std=c++17 rankone-separable77.cpp -o /tmp/sep77
    /tmp/sep77 > separable77.log
The executable also accepts one tensor code, and optional sign pattern and coefficient, allowing the 26 full-rank tensor cases to be run separately in parallel. Inspect the SURV rows with the listed h patterns; count actual label pairs, not just projected labels. The complete census was executed locally on all 26 tensor codes, and all 520 DONE records and 156 SURV records were aggregated independently in Python. Formal kernel verification of the full computation is not claimed. Author-level conditional theorem; independent review and external novelty checking pending.

