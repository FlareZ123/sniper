# Common-scale projection Surányi and an exact obstruction to quintic polynomial SOS

Agent 33, 2026-12-04. **Author-level analytic partial results and exact finite certificates; independent review and external priority pending.** Neither the unrestricted quintic Schur inequality nor unrestricted Surányi m=4,5,6 is decided here.

Use the definitions in the [dossier](../README.md): for PSD Hermitian matrices,
\[
F_k=\Re\sum_{\rm cyc}\operatorname{tr} A^k(A-B)(A-C),\qquad
G_m=(m-1)\sum_i\operatorname{tr} A_i^m +m\Re\operatorname{tr} A_1\cdots A_m-\operatorname{tr}[(\sum_i A_i)(\sum_i A_i^{m-1})].
\]
The source is Masoumi's July 2026 [MathOverflow answer](https://mathoverflow.net/questions/180293/determinant-inequality-involving-hermitian-positive-definite-matrices/492298), Conjectures 2 and 3. The known general disproof for m>=7 is unaffected.

## 1. Every common-scaled rank-one projection family, every m

**Theorem 1.** If the A_i are a common nonnegative scalar times rank-one orthogonal projections, then G_m>=0 for every integer m>=2, over complex Hilbert spaces of arbitrary finite dimension. This also holds if some A_i are zero, with the other A_i common-scaled orthogonal projections of arbitrary ranks.

Proof. Homogeneity reduces the common scale to 1 (scale zero trivial). For orthogonal projections P_i, the desired inequality is
\[
G_m=\sum_{i<j}\|P_i-P_j\|_F^2-\sum_i\operatorname{tr} P_i+m\Re\operatorname{tr} P_1\cdots P_m\ge0. \tag{1}
\]
If one P_i=0, put S=sum P_i. Then 0<=S<=(m-1)I and G_m=tr S((m-1)I-S)>=0. Otherwise in the rank-one case put P_i=u_i u_i^*, with each u_i a unit vector. On H^{\otimes m}, let T_ij interchange tensor factors i,j and C be the unitary cyclic shift (choose its direction to give the ordered trace, or its conjugate, which has the same real part). Define
\[
L_m=\sum_{i<j}(I-T_{ij}),\quad E=\frac1{m!}\sum_{\pi\in S_m}U_\pi.
\]
We have L_m>=m(I-E). Here is a self-contained spectral-gap proof for arbitrary finite-dimensional unitary S_m representations. For m=2 it is immediate. Decompose orthogonally into irreducibles. L_m is central. On a nontrivial irreducible, if some vector is fixed by the subgroup S_{m-1} fixing one point, its translates span a quotient of the permutation representation on m points. This representation splits as the trivial line plus the standard sum-zero subspace; the latter is irreducible (subtract a transposed vector to obtain a nonzero coordinate difference and permute it). Thus the irreducible is standard, and L_m=mI on it by the ordinary complete-graph Laplacian. Otherwise there are no fixed vectors under any point stabilizer (they are conjugate). By induction each point-stabilizer transposition Laplacian is at least (m-1)I; summing over the m choices counts every transposition m-2 times. Thus L_m>=m(m-1)/(m-2) I>mI. On the trivial representation L_m=0. This proves the claimed bound.

Since I-Re C vanishes on the invariant subspace and is at most 2I on its orthogonal complement, L_m>=(m/2)(I-Re C). In the unit product tensor v=u_1⊗...⊗u_m,
\[
\langle v,T_{ij}v\rangle=|\langle u_i,u_j\rangle|^2=\operatorname{tr}P_iP_j,\qquad
\Re\langle v,Cv\rangle=\Re\operatorname{tr}P_1\cdots P_m.
\]
Taking expectations gives
\[
m(1-\Re\operatorname{tr}P_1\cdots P_m)
\le 2\sum_{i<j}(1-\operatorname{tr}P_iP_j)
=\sum_{i<j}\|P_i-P_j\|_F^2.
\]
This is (1), since every rank is 1. No rank or dimension approximation is involved. The coefficient 2/m in the representation comparison is sharp for even m: on the standard representation the alternating vector is a -1 eigenvector of an m-cycle and L_m=mI. This sharpness is for the operator comparison; it is not an assertion about equality or optimal coefficients on product tensors.

## 2. Arbitrary-rank common-scaled projections for m=4

**Theorem 2.** G_4>=0 for any four orthogonal projections P_i, and hence for any common nonnegative scalar multiple of them, in arbitrary finite dimension.

Set Q_i=I-P_i and use the exact general identity
\[
G_m=m(\Re\operatorname{tr}P_1\cdots P_m-n+\sum_i\operatorname{tr}Q_i)-2\sum_{i<j}\operatorname{tr}Q_iQ_j. \tag{2}
\]
Expand the four-factor product in order. With S_j the sum of real traces of increasing j-fold products of distinct Q_i, (2) gives G_4=2(S_2-2S_3+2S_4). Let v be the column of twelve matrix words Q_iQ_j for i!=j, ordered lexicographically by (i,j) with indices 0,1,2,3. There is the exact identity
\[
4(S_2-2S_3+2S_4)=\sum_{a,b} H_{ab}\Re\operatorname{tr}(v_a^*v_b),
\]
where the symmetric integer H is
~~~
 2 -1  0  0  0  0  0  0 -1  0 -1  1
-1  2 -1  0 -1  1  0  0  0  0  1 -1
 0 -1  2  0  1 -1  0 -1  0  0  0  0
 0  0  0  2  0 -1 -1  0  1  0  0 -1
 0 -1  1  0  2 -1  0  0  0 -1  0  0
 0  1 -1 -1 -1  2  1  0 -1  0  0  0
 0  0  0 -1  0  1  2 -1 -1 -1  1  0
 0  0 -1  0  0  0 -1  2  0  1 -1  0
-1  0  0  1  0 -1 -1  0  2  0  0  0
 0  0  0  0 -1  0 -1  1  0  2 -1  0
-1  1  0  0  0  0  1 -1  0 -1  2 -1
 1 -1  0 -1  0  0  0  0  0  0 -1  2
~~~
Its characteristic polynomial is
\[
x^4(x-6)(x-2)^3(x^2-6x+4)^2.
\]
All eigenvalues are nonnegative, so H is PSD. The identity can be checked by grouping the 144 products under cyclic rotations and reversal, and reducing repeated adjacent letters by Q_i^2=Q_i (including at the cyclic boundary). The [stdlib exact checker](../sims/check_schur_projection_agent33.py) checks every individual word class with no variable relabeling, and checks the polynomial by 13 exact determinant evaluations (both sides have degree 12). This gives a dimension-free trace SOS, not a numerical test. No claim is made for independent scales or arbitrary PSD inputs.

## 3. Quintic weighted trace-SOS obstruction

**Theorem 3.** The polynomial F_3 does not admit a representation, valid as a cyclic trace identity, of the form
\[
F_3=\sum_{X=A,B,C}\sum_j\operatorname{tr} q_{Xj}^*Xq_{Xj}
\]
with q homogeneous quadratic noncommutative polynomials with real or complex coefficients. In particular the usual quadratic-module certificate on the PSD cone at the exact homogeneous degree fails. This does NOT give a negative evaluation on PSD matrices or disprove Conjecture 2; it rules out a natural proof method.

At the scalar equality triples (A,B,C)=(1,1,1),(1,1,0),(1,0,1), every summand weighted by A must vanish. Thus each q_A lies in the six-dimensional subspace spanned by
\[
p=(A^2-AB-AC+BC,\ B^2-AB,\ C^2-AC,\ AB-BA,\ AC-CA,\ BC-CB).
\]
Indeed the three independent evaluations on the nine degree-two monomials vanish, and the displayed six independent polynomials belong to the kernel. The other weight subspaces are variable relabelings.

Define a real linear functional on degree-five real trace-word classes, invariant under cyclic rotation, reversal, and all variable permutations, by the following lexicographic representatives:
~~~
AAAAA    99
AAAAB   100
AAABB   -72
AAABC   100
AABAB  -100
AABAC    82
AABBC   -54
AABCB   -68
ABABC  -100
~~~
These are all nine classes. Extend complex-linearly and use real parts for real traces; reversal invariance makes the moment matrix real symmetric. For q weighted by A the Gram matrix M_ij=ell(A p_i^*p_j) is
~~~
195 178 160 -46 -32  32
178 200 164 -28 -14  18
160 164 200 -14 -28 -18
-46 -28 -14  28  18 -14
-32 -14 -28  18  28  14
 32  18 -18 -14  14  64
~~~
Its leading principal minors are 195,7316,439920,3122224,23864432,216092928, all positive. Therefore ell is nonnegative on every allowed squared term, including complex coefficient vectors by Hermitian positivity and the other weights by symmetry. But
\[
\ell(F_3)=3(99-2\cdot100+100)=-3<0.
\]
This is an exact separating functional. The same checker independently reconstructs all nine classes, M and its minors. It is not a trace state on arbitrary PSD triples, so cannot be used as a matrix counterexample. Certificates using higher-degree multipliers, rational functions, other PSD consequences, or analytical trace inequalities are not excluded.

## 4. General common-projection problem: exact nilpotent contraction reduction

The following reduction isolates a promising remaining obligation for arbitrary m, arbitrary ranks. Let Q_i=V_i V_i^* with V_i isometries from their ranges, let V=[V_1 ... V_m], and let U be the strictly upper block triangular part of V^*V (U_ij=V_i^*V_j for i<j). Then V^*V=I+U+U^*. Expanding the triangular inverse by the finite geometric series gives
\[
P_1\cdots P_m=I-V(I+U)^{-1}V^*.
\]
Put K=I-(I+U)^{-1}. This is strictly upper m-block triangular, K^m=0, and a contraction because
\[
I-KK^*=(I+U)^{-1}(I+U+U^*)(I+U^*)^{-1}\succeq0.
\]
Conversely every strict upper m-block triangular contraction K determines U=(I-K)^{-1}-I and a PSD block Gram I+U+U^* with identity diagonal blocks, hence such a family of projections. Since tr U=tr K=0,
\[
\Re\operatorname{tr}P_1\cdots P_m-n+\sum_i\operatorname{tr}Q_i
=\Re\operatorname{tr} KU^*,\qquad
\sum_{i<j}\operatorname{tr}Q_iQ_j=\|U\|_F^2.
\]
Thus the full common-projection assertion is **equivalent** to the following dimension-free inequality for all such nilpotent contractions:
\[
\left\|\sum_{j=1}^{m-1}K^j\right\|_F^2
\le \frac m2\Re\operatorname{tr}K^*\left(\sum_{j=1}^{m-1}K^j\right). \tag{3}
\]
It is sharp on the scalar m-step unilateral shift (both sides equal m(m-1)/2). Since K^m=0 admits the invariant flag of kernels, any nilpotent contraction of order at most m can be put in the required block form. This yields an operator-theoretic route independent of matrix dimension. Equation (3) is proved here for m=4 via Theorem 2, for m=5,6 via Theorem 4 below, and for complements of rank-one P_i via Theorem 1, but not generally. It must not be presented as a theorem in all m.

Exploratory real-PSD optimization of the unrestricted quintic and m=4,5,6 found no significant negative value in dimensions 2,3,4,6; this finite numerical observation supplies no lower bound or proof. A bounded search for the specific matrix Surányi trace inequality and common projection variants found the source and adjacent unrelated projection/product results, not a prior statement of the companions. Priority is provisional. No verified original-solution increment.

## 5. Arbitrary-rank common-scale projections for m=5 and m=6, with equality

**Theorem 4.** For either m=5 or m=6 and arbitrary finite-dimensional orthogonal projections P_1,...,P_m, G_m>=0. Equality holds exactly when the projections commute and in their common diagonalization the number of zero entries in each coordinate is 0, 1, or m. By homogeneity this extends to a common positive scale; scale zero is trivial. Together with the preceding results and the m=3 cubic theorem this resolves all common-scale projection cases m<=6, not all PSD cases.

Again put Q_i=I-P_i and define S_j as in Section 2. Formula (2) gives the real cyclic identity to certify:
\[
G_m=(m-2)S_2+m\sum_{j=3}^m(-1)^j S_j.
\]
Let W be the lexicographically ordered words of length two, followed by those of length three, in 0,...,m-1 with no equal adjacent symbols. Write v_w=Q_{w_1}\cdots Q_{w_{|w|}}. The two exact rational symmetric Gram matrices H_m satisfy
\[
G_m=\sum_{u,v\in W}(H_m)_{uv}\Re\operatorname{tr}(v_u^*v_v).
\]
Here is a compact definition of the entire certificate. On the index pairs of W, act by the dihedral group of the m-cycle on letters, by simultaneous reversal of the two words, and by interchanging the pair. Number words from zero, and encode an ordered index pair (i,j) as i|W|+j. Each orbit is represented by its least encoded pair. Sort these representatives increasingly. The corresponding entries of H_m are the integer vector num divided by den in the files [m=5](../sims/proj5_exact.json.zlib.b64) and [m=6](../sims/proj6_exact.json.zlib.b64), standard Base64 encodings of zlib-compressed plain JSON containing m, den, num. There are respectively 298 and 770 entries; denominators are 80000 and 2714400000.

The [exact independent-of-solver verifier](../sims/check_projection_56_agent33.py) reconstructs the matrices from these data. It expands the original cyclic trace identity (without quotienting by relabeling variables), using only adjacent idempotence including cyclic adjacency and cyclic/reversal invariance of real trace. All coefficients agree. It verifies the following explicit kernels of H_m:
- m=5: the constant vector 1;
- m=6: 1 and the two vectors v_same(w)=(-1)^{w_1} if w_1,w_last have the same parity, zero otherwise; v_diff defined with opposite parity instead.

The verifier checks matrix multiplication annihilates these vectors exactly and then deletes one coordinate per kernel vector, choosing an invertible submatrix of the kernel vectors on the deleted indices. The remaining standard coordinate vectors, together with the kernel basis, span the full space. The corresponding principal submatrix of den H_m is positive definite: exact fraction-free elimination verifies every leading principal minor strictly positive. Consequently H_5 and H_6 are PSD, of ranks 99 and 177 respectively. No approximation or finite matrix-dimension assumption enters the proof. A local standard-library run returned:
~~~
m=5: exact 100x100 Gram PSD, rank 99, all cyclic coefficients match
m=6: exact 180x180 Gram PSD, rank 177, all cyclic coefficients match
~~~

For equality, each complex matrix entry of the column (v_w) must lie in the complexified kernel of H_m, since H_m is PSD and the trace identity is the sum of its quadratic forms on the matrix entries. For m=5 this says every Q_iQ_j is the same matrix; reversing the two letters makes it self-adjoint, so the Q_i commute pairwise. For m=6, any two-letter word and its reversal with same-parity distinct endpoints have the same kernel coordinates, hence Q_i and Q_j commute when their indices have the same parity. Given opposite-parity i,j, choose k distinct from i of the same parity as i. The words (i,j,i) and (i,k) have identical kernel coordinates, so Q_iQ_jQ_i=Q_iQ_k, an orthogonal projection. For any orthogonal projections P,Q, if PQP is a projection then PQP-(PQP)^2=P Q(I-P)Q P=0 implies (I-P)QP=0, hence PQ=QP. Apply this to Q_i,Q_j. Thus all commute also for m=6. Scalar substitution then gives zero when the number k of ones among the Q_i is 0 and otherwise gives (m-k)(k-1); this is zero exactly for k=1,m. Conversely these commuting coordinate patterns give equality.

By Section 4, the sharp nilpotent-contraction inequality (3) therefore holds also for every K^5=0 or K^6=0 contraction of arbitrary finite dimension. The general m>=7 common-scale arbitrary-rank projection case remains open here.

## 6. Stronger quintic obstruction: no cyclic SOS even after square substitution

**Theorem 5.** The homogeneous degree-ten polynomial F_3(X^2,Y^2,Z^2) is not cyclically equivalent to a sum of Hermitian squares of homogeneous degree-five noncommutative polynomials in the self-adjoint variables X,Y,Z (real or complex coefficients). Thus even the square-root substitution cannot give a direct polynomial trace SOS proof of the quintic conjecture. This does not decide trace nonnegativity.

Proof. Average a hypothetical trace-SOS identity over the independent sign changes of the three letters. Decompose each polynomial into its parity components (by number of occurrences modulo two of each letter). The sign averaging removes cross terms, leaving a sum of squares in the four parity blocks (one odd letter, or all three odd). At the scalar equality triples (1,1,1),(1,1,0),(1,0,1),(0,1,1), every summand must vanish. By variable-permutation symmetry it suffices to treat the X-odd block and the all-odd block.

For the X-odd block, list all length-five words with parity (1,0,0), lexicographically; there are 61. The vanishing conditions are three independent linear equations: sum of coefficients zero; sum over words omitting Y zero; sum over words omitting Z zero. Choose pivot words p0=XXXXX, pY=XYYYY, pZ=XZZZZ. For every other word w put b=1 if w contains Y and zero otherwise, c similarly for Z. The 58 vectors
\[
q_w=w+(b+c-1)p0-b pY-c pZ
\]
form a basis of the kernel. For the all-odd block there are 60 words, and only the condition of sum zero is nontrivial. Subtract the first word from each other word to obtain a 59-element basis.

The [exact certificate](../sims/check_schur_square_root_agent33.py) defines a linear functional ell on the 169 canonical degree-ten word classes of even multiplicities, identifying cyclic rotations, reversal and letter permutations. The representatives are generated as the least word of each such class occurring in u^*v from either block, sorted lexicographically; the script gives the entire integer value vector. Every even-count word of length ten is a product of two length-five words with the same parity, so these blocks cover all such classes up to symmetry. The moment matrices on the two explicit kernel bases are real symmetric and strictly positive definite: all 58 and 59 leading minors have positive exact integer signs by fraction-free elimination. Their determinants have respectively 155 and 165 decimal digits. Other one-odd blocks follow by permutation symmetry; complex coefficient vectors also give nonnegative values. Therefore ell is nonnegative on every parity-separated squared term satisfying scalar equality. But direct evaluation on the target gives
\[
\ell(F_3(X^2,Y^2,Z^2))=-717<0.
\]
Contradiction. The verifier uses only Python's standard library and integer arithmetic. This proves an obstruction to the homogeneous polynomial certificate, stronger than Section 3, not an actual negative matrix example. Nonhomogeneous polynomial SOS would also imply a homogeneous certificate: scale all variables by a real scalar and eliminate higher-degree summands from their nonnegative leading squared terms, then take degree ten. This argument uses that a nonzero free polynomial cannot vanish on self-adjoint matrices of every finite size (e.g. complexification and the usual finite-dimensional word-path representation). Lower-degree terms have no effect on the degree-ten coefficient.
