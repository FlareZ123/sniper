# Exponent 16: short involution extraction and relative Boolean zero-count

Agent 53, 2026-12-12. **Partial theorem, extending the [nested Fourier sieve](exponent-sixteen-orbit-code-agent53.md)**. The 136 residual profiles shrink to eight, all in orders 128 and 256. Every collision-free profile and every exponent-16 group of order >=512 is excluded. Conditional on the same A11 saturation and corrected A87 rigidity inputs; independent review and external priority HOLD. No original-solution count change.

## Capacity-sensitive extraction

Use notation m,M,K,E,e,f_j,C_j of the preceding manuscript. Suppose B of at most l labels has subset sums containing a full affine coset of an elementary subgroup K0<=K of dimension r0>=1. Let R=S\\B and P be the preimage in G of the period of the projected subset sums of R in G/K0. If P=G, Sigma(S)=G. Otherwise write N=|P|, q=M/N, a0=|S intersect P|. At least c0=max(0,m-l-a0) labels of R lie outside P. Their images in G/P have aperiodic subset-sum support of size z (zero images have no effect). Every P-coset contains at most L=e N/|P intersect K| labels by the K-coset occupancy bound. Divide the projected sequence outside P into L layers of distinct nonzero values. Each layer has hereditary aperiodicity and the smaller-cardinality BGGH inequality; Kneser and discrete convexity of F(k)-1 give z>=Q(c0,L)=1+(L-s)(F(n)-1)+s(F(n+1)-1), where c0=Ln+s. Also z>=c0+1 since each nonzero added term grows the aperiodic support. If either bound reaches q the support is full, impossible.

The extracted affine coset plus R supplies z full P-cosets. Every P-coset has at least F(a0) points by saturation and the origin subcollection, and at least N-N/|P intersect K| by complement injectivity modulo K. Thus |Sigma(S)| >= Nz+(q-z)max(F(a0),N-N/|P intersect K|). Contradiction if this reaches min(F(m),M). The algorithm enumerates each N=2^j with r0<=j<log2 M. A lower bound k_n for |P intersect K| is 2 to the maximum of r0, j-log2(M/h), and the smallest k for which the k largest cyclic-factor orders of G have product >=N. The last bound is the invariant-factor constraint for a subgroup (also follows from ranks of its socle filtration). Use L=min(N,e N/k_n), a0<=min(C_log2(q),e(N/k_n-1)), baseline max(F(a0),N-N/k_n). This relaxes all possible subgroup types safely.

## Four-label projected involution extraction

Q0=G/K has involution subgroup of size h0=2^c. Doubling a lift gives an injective homomorphism delta:Q0[2]->K intersect 2G, independent of lift. Suppose two disjoint pairs of original labels have the same nonzero projected involution difference x in Q0. Their oriented differences d1,d2 project to x, so d1+d2 and d1-d2 are in K. If both are in E then 2d1=delta(x) is in E. If delta(x) is outside E, some difference outside E of two subset sums of these at most four distinct labels exists.

If e=1 then the projected set A has m points. Partition Q0 by cosets of Q0[2]. The number of unordered pairs of A within these cosets is at least m-|Q0|/h0. If this exceeds h0-1, two pairs have the same nonzero difference x; they are disjoint since x is an involution. This holds in all 72 collision-free Fourier profiles. The resulting order-two affine coset extracted from four labels contradicts Section 1 in every row. (Unused fallback in code: an antisymmetric subcollection of size l<=m/2 without K-collisions has all subcollections valid in the sense of published BGGH Theorem 1.2, hence |Sigma(B)|>=l(l-1)/2+3. If this exceeds |Q0| it forces a K-collision.)

For e>1, let H=delta^-1(E) within Q0[2], of dimension f_1. Choose basis so H is the first f_1 coordinates. Within one Q0[2]-coset, give each point j an occupancy n_j in 0,...,e. For x outside H, the number of disjoint original label pairs with projected difference x available in this coset is sum_{j<j+x} min(n_j,n_(j+x)). If it is >=2 in any coset, or 1 in two different cosets, the preceding argument gives a four-label affine coset in a direction outside E. To avoid it every outside x contributes at most one pair across all cosets. Also the sum of singleton defects v_t over t in E nonzero is exactly sum_j n_j(e-n_j): within a K-coset occupied points lie in a translate of E, and the number of (label,t) with absent partner equals n_j(e-n_j). It is <=(e-1)v_max by A87.

The noextra_dp routine enumerates every occupancy vector in one h0-point coset, rejecting those with any outside-x matching count >=2. Its state is bitmask of used outside differences and aggregate singleton defect, retaining largest occupancy total. The origin coset additionally requires n_0=0. Combine |Q0|/h0 cosets by disjoint bitmask union and addition of defects within the cap. This finite exact DP bounds m if there is no extraction. When exceeded, reserve four labels giving a direction outside E, then choose r=dim E disjoint pairs in independent E directions avoiding those labels. Each direction has at least p disjoint pairs and p>4+2(r-1), so greedily possible. The sum of the r+1 full two-point cosets is a full order-2^(r+1) affine coset from at most 4+2r labels. Section 1 excludes 31 paired profiles.

## Stronger relative paired zero-count bound

Fix a nonzero t in E. Let Q=G/<t>. At a missing x choose a representation of x mod <t>, using both or neither of each t-pair, as in the preceding manuscript. For each of the p_t pairs sign its projected label y_i according to whether the pair was unselected or selected. **No zero-sum with coefficients in {0,1,2} on the y_i can contain an odd coefficient.** Toggle the indicated number of labels in each pair, adding to an unselected pair or removing from a selected pair. Such a zero-sum would give a representation of the missing quotient fiber with exactly one member of a pair, filling both lifts. Signed singleton labels can also be included at coefficients 0 or 1, though not needed here.

Let Z be the collection of subsets I for which sum_{i in I} 2y_i=0. Their single sums sum_{i in I} y_i lie in Q[2]. Distinct I,J in Z cannot have equal single sum: it is an involution, so adding both sums gives zero and coefficients 1_I+1_J have an odd entry, contradiction. Thus |Z|<=|Q[2]|.

For any finite abelian 2-group H, sequence z_1,...,z_n in H, and D0(H)=sum (cyclic factor order-1), the number of zero-sum subsets is >=2^(n-D0(H)) if n>=D0(H). Over F2[H] the augmentation ideal has nilpotency index D0(H)+1, since it is the truncated polynomial algebra with one variable per cyclic factor. The multilinear polynomial
 f(X_1,...,X_n) = [g_0] product_i (1+X_i(g_{z_i}-1))
has degree <=D0(H), constant value 1 at the zero vector, and on the Boolean cube is the zero-sum indicator. Any nonzero multilinear Boolean polynomial of degree D has Hamming weight >=2^(n-D): induct on n, writing f=f_0+X_n f_1; if f_1=0 weight doubles, otherwise f_1 has degree <=D-1 and each input with f_1=1 contributes exactly one 1 across the last coordinate. The trivial n<D case is harmless.

Apply this to H=2Q and z_i=2y_i. Combining bounds gives
 p_t <= D0(2Q)+rank(Q) = (D0(Q)+rank(Q))/2.
Here D0(Q)=d+2c+4b+8a-2^j when t has height j, and rank(Q)=d-1 if j=0, otherwise d. This is stronger than the ordinary zero-free bound and does not require distinct paired labels. Use greatest height in E and p_t>=p; it excludes 25 of the 33 profiles left after extraction.

## Reproduction and frontier

Run python3 sims/Exponent16Extraction53.py; it invokes the first sieve and checks the exact structural inequalities on its output. Local second-stage replay on all 136 first-stage rows passed (script blob 6da32327cc127381f4df3604e8bd5f5565776bda): 72 collision-free four-label, 31 paired extraction, 25 relative zero-count exclusions. Remaining tuples (a,b,c,d,m,M,f,p):

    1 2 2 2 21 128 (1,1,1,0,0) 9
    1 2 2 2 22 128 (1,1,1,1,0) 8
    1 2 2 2 22 128 (1,1,1,0,0) 8
    1 2 2 2 22 128 (2,2,2,1,0) 8
    2 2 2 2 31 256 (1,1,1,1,0) 12
    2 2 2 2 31 256 (2,2,2,2,0) 12
    1 1 2 3 22 128 (2,1,0,0,0) 8
    1 1 1 4 22 128 (2,0,0,0,0) 8

All other exponent16 M>=128 cases are excluded under stated dependencies. Smaller orders remain separate (see existing A21 order<=64 census). The remaining paired cases admit a smaller exact signed-pair search in G with missing t, Kneser size bounds and subgroup caps. Structural proof analytic, not end-to-end Lean-formalized.
