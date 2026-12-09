# Family B at p=5: every compression has an irreducible homogeneous cubic

Agent 56, 2026-12-09; Issue #4309. **Author-level partial theorem, not an exact value of D(C10^4).** This strengthens the low-effective-rank period-block analysis: the homogeneous degree-three polynomial of *any* hypothetical family-B compression has no F5-linear factor, irrespective of its effective rank or period. In particular no hyperplane contains ten or more pair positions. The proof uses the established family-B compression, coefficient-polynomial degree and centered top-form identities (see [A9](centered-cubic-and-profiles-agent9.md)); it does not depend on A17's rank-three normal-form census.

## 1. Exact character relaxation for a linear factor

Let V=F5^4, with 13 binary-zero pair sums a_i and twelve singleton types g=4,...,15 with odd labels y_g. Write T=sum a_i=-sum y_g, q(s)=[X^s] product_i(1-X^{a_i}). Minimality gives q(0)=1, q(T)=-1 and q(-sum_{g in E} y_g)=0 for every proper nonempty binary-zero singleton mask E. The degree is at most three, and complementing pair subsets gives q(T-s)=-q(s). Because p=5, the centered polynomial is uniquely a homogeneous cubic f plus a linear form L:

    q(T/2+v)=f(v)+L(v).

The cubic f is nonzero by a good triple character coefficient. Suppose f(v)=ell(v) B0(v,v) with nonzero linear ell and symmetric bilinear B0 (polarize the quadratic, since 2 invertible). This covers every reducible nonzero homogeneous cubic over F5; only factorization over F5 is claimed.

Let C be the binary kernel of the 4-by-12 column matrix g=4,...,15. It has dimension 8, contains the all-one mask, and its dual has 16 words of weights 0,6,8. For z in C use chi_i=(-1)^{z_i} and index i=0,...,11. Then v=(sum_i chi_i y_i)/2 at the negative singleton sum. On C the function q(T/2+v) is delta_empty-delta_full, whose Fourier coefficient at each odd-weight character coset is 2/256=1/128=2 in F5. The 12 singleton cosets are distinct and no triple character shares one of them, because the dual distance is six.

Put h_i=ell(y_i), B=2 B0, and g_ij=B(y_i,y_j) for i<j. Thus B0=3 B in F5. Write H=sum_i h_i chi_i and G=sum_{i<j} g_ij chi_i chi_j. The degree-three part of q(T/2+v)/2 as a function of the characters is H G, up to singleton terms from diagonal entries and L. Indeed the off-diagonal contribution of ell(v) B0(v,v) is (1/4)H sum B0(y_i,y_j)chi_i chi_j, and dividing by 2 gives the stated g_ij. For every coset of triple masks, we obtain the necessary equation

    sum_{ {i,j,k} in coset } (h_i g_jk + h_j g_ik + h_k g_ij) = 1.       (1)

Here only the 3-element representatives of the coset are summed; a triple cannot have a singleton representative. The 220 triples partition into 116 cosets: 28 of size one, 72 of size two, and 16 of size three. For each fixed h, (1) is a linear system in 66 unconstrained off-diagonal g_ij. Allowing arbitrary entries is a relaxation of the existence of a bilinear form on four-dimensional V. Inconsistency excludes that h without any search over actual vector labels or cubics.

## 2. Exhaustive linear-form classification

[linear_factor56.cpp](../sims/linear_factor56.cpp), blob da411de803b628dbeb2b253b5bee1f4378cc3925, enumerates all 5^12=244,140,625 h vectors, little-endian base 5. The binary types are three rows of four low-index values. It visits equivalence orbits by BFS under seven transformations: swaps of adjacent rows; common low-index swaps (1,2) and (2,3) fixing zero; adding low index 1 or 2 in rows A and C simultaneously; and multiplying all h coordinates by 2. Each row permutation corresponds to a linear automorphism of the two high bits, each common low swap to a linear automorphism of the low bits, and the paired translations to adding a linear function of the high bits to the low bits (the three row translations sum to zero). They preserve the binary kernel, the triple-mask cosets and (1). Scalar multiplication of h is absorbed by reciprocal scaling of g. Thus consistency is constant on every visited orbit. These generate the group of 576 indicated label symmetries times four field scalars; even without the full generation assertion, the exhaustive visited-bitset scan suffices, since all used transformations preserve (1).

The code constructs the 16 dual masks literally using dot products of w=0,...,15 with g=4,...,15, and groups each triple mask by the minimum XOR representative. It inserts each equation into a pivot echelon basis over F5; a row whose 66 variable coefficients vanish and right side is nonzero is exactly an inconsistency. The three bitplanes store the binary digits of every coefficient. The bitwise addition implements ordinary three-bit addition with carry, then subtracts 5 exactly when the sum is >=5; the same scalar formula holds independently at each bit position (all 25 input pairs tested). Inverses 1,3,2,4 are literal; row multiplication is repeated addition. No numerical rank threshold, heuristic pruning, or omission of h=0.

Result: 121,457 orbits covering exactly 244,140,625 vectors; only two consistent representatives, encodings 61035157 (orbit size 48) and 61035318 (size 72). In row notation:

    I:  (2,1,1,1) | (1,1,1,1) | (1,1,1,1)
    II: (3,3,2,2) | (1,1,1,1) | (1,1,1,1).

The independent scalar Gaussian-elimination stage of [reducible_cubic56.py](../sims/reducible_cubic56.py), blob 00df84ce70b9edf8d967d6edb3b5e778e106824a, constructs all 116 equations anew. Case I has rank 66 and a unique solution. Case II has rank 65, free variable g_{9,11}=t, with all five values enumerated. Because g_ij=B(y_i,y_j), any rectangular submatrix with disjoint row and column indices has rank <=4, independently of the unobserved diagonal entries.

In case I the rows (0,1,4,5,6), columns (2,7,8,9,11) give the 5-by-5 minor

    [1,2,2,2,2; 2,3,3,3,3; 3,2,1,0,0; 3,2,0,1,0; 3,2,0,0,0].

Its determinant is nonzero. In case II the rows (0,1,4,5,6), columns (2,3,7,8,10) give

    [1-t,t,4,4,4; t,1-t,4,4,4; 4,4,1-t,1,4;
     4,4,t,1,4; 4,4,0,4,1],

with nonzero determinant for t=0,1,2,4. These determinant claims are kernel-checked in Lean. Only t=3 remains.

## 3. The unique possible actual reducible normal form

For t=3, the off-diagonal entries depend only on the six pairs of indices {2k,2k+1}. The matrix between the even-index labels (rows) and odd-index labels (columns), all indices disjoint, is

    B6 = [4,3,4,4,4,4;
          3,3,4,4,4,4;
          4,4,0,3,1,4;
          4,4,3,0,4,1;
          4,4,1,4,0,3;
          4,4,4,1,3,0].

The values of ell on both members of the six groups are h6=(3,2,1,1,1,1). Fix k. The difference y_{2k}-y_{2k+1} annihilates ell and the five bilinear covectors B(y_{2j},-) for j!=k, by the off-diagonal equalities. These six covectors span V*: their evaluation matrix on the six odd-index labels is B6 with row k deleted and h6 appended, and it has rank four (six explicit 4-by-4 minors checked in Lean). Hence every pair of labels is actually equal, not merely equal in a quotient.

Call the six labels u_0,...,u_5. B6 is now their full Gram matrix, including diagonals. Its leading 4-by-4 block is invertible. Therefore choose coordinates u_0=e1,u_1=e2,u_2=e3,u_3=e4. Solving the Gram columns gives u_4=e2+4e4, u_5=e2+4e3. In these coordinates the bilinear matrix and ell are

    B = [4,3,4,4; 3,3,4,4; 4,4,0,3; 4,4,3,0],
    ell(v)=3 v1 + 2 v2 + v3 + v4.

The twelve singleton labels in base-5 encoding x1+5*x2+25*x3+125*x4 are

    Y=(1,1,5,5,25,25,125,125,505,505,105,105).

The linear part of q is forced as well. The singleton coefficients of H G are sum_{j!=i} h_j g_ij=1 for all i, checked exactly. Hence q(T/2+v)/2-H G, when expressed using v=(sum chi_i y_i)/2, is a linear functional of v with zero singleton coefficients. The singleton characters are distinct and the labels span V, so this functional is identically zero. Since H=2 ell(v) and G=2B(v,v)-(sum_i B(y_i,y_i))/2, with sum_i B(y_i,y_i)=4, it follows that

    q(T/2+v) = 2 H G = ell(v) (3 B(v,v)+2).                       (2)

The total T is encoded 23, T/2 is 14 and -T/2 is 16. Direct enumeration of all 4096 binary masks checks (2) against minimality on the 256 XOR-zero masks; exactly 38 distinct proper forbidden odd sums and 410 nonzero coefficient points. This normalization includes the full lower-degree part, not just the top tensor.

## 4. Every actual one-pair split is rigid

Take any of the thirteen pair positions, whose sum a=u+w is nonzero and whose binary type is g+4. Delete this pair and restore its two endpoints in the original sequence. Let q_a(s) be the signed coefficient function of the remaining twelve pair positions. It has polynomial degree <=4 and even complement symmetry q_a(T-a-s)=q_a(s). The exact group-ring identity is

    q_a(s)-q_a(s-a)=q(s).

For each nonzero a, choose a coordinate j where a_j!=0 and decompose s=t a+r, r_j=0, t=s_j/a_j. Define P_a(r)=0 and P_a(t a+r)=sum_{k=1}^t q(k a+r), for t represented by 0,...,4. The difference identity forces q_a(s)=P_a(s)+H_a(r), where H_a is the restriction of q_a to r_j=0, hence an arbitrary polynomial of total degree <=4 in three variables (35 monomials). The cyclic t=0 equation is consistent because q has degree<=3 and sums to zero over every a-line; the code verifies the difference identity at all 625 points for every a. This parametrization includes *every* possible q_a, whether or not its coefficients arise from a product; no actual product structure is imposed in the relaxation.

For each original XOR-zero singleton mask E, use neither restored endpoint. Minimality requires q_a(-sum_{i in E} y_i)=1 for E empty and zero otherwise, **including** the full singleton mask (both restored endpoints are omitted, so it is proper). Impose also even complement symmetry at all 625 points. These are linear equations in the 35 coefficients of H_a. Exactly 223 of the 624 choices of nonzero a pass; the nullity distribution is {2:56,3:65,4:22,5:27,6:18,7:12,8:2,9:20,11:1}. Retain the entire affine solution space in every case.

Now for a split type g+4, let S_g be the negatives of odd sums of all masks having XOR g+4. Toggling bit g bijects these masks with the 256 XOR-zero masks, so the sets are enumerated exactly; their sizes for g=0,...,11 are 44,44,40,40,42,42,42,42,42,42,42,42. With exactly one restored endpoint, every such mask gives a proper zero-binary subsequence. Thus

    q_a(s-u)=q_a(s-w)=0 for all s in S_g,    w=a-u.

Enumerate all 625 possible u, all twelve g and all 223 passing a, with no endpoint or symmetry omission. A cheap necessary filter compares equations whose quotient coordinate r agrees: their affine linear parts in H_a agree, so unequal required constants are inconsistent. The full remaining equations, for both endpoints literally, are solved by exact F5 elimination on the free coefficients. Integer operations are bounded within int16 for elimination; the polynomial evaluation and sums are performed using integer NumPy operations, no floating-point rank.

The 1,672,500 split cases yield 629,510 after the equal-fiber rejection, and exactly twelve consistent systems. They are precisely

    (a,g,u,w)=(2*y_g, g, y_g, y_g), g=0,...,11.

In particular this is a necessary statement about *every actual pair position*, not a claim that the twelve relaxed quartic systems are products. Even allowing any quartic polynomial H_a cannot admit another endpoint choice.

## 5. Truncated-ring capacity contradicts thirteen positions

By the centered top-form formula (A9), f(v)=Psi(v,v,v)/6=Psi(v,v,v) at p=5, where Psi is extracted from P=product_i L_{a_i} in F5[x1,...,x4]/(x_j^5), paired with three further linear forms. Here L_b is the linear form associated to vector b, not ell. Every linear form L_b satisfies L_b^5=0, by the characteristic-five binomial identity. Thus if m pair positions equal 2y, then P contains L_y^m up to a nonzero scalar. If f(y)!=0, m<=1, since m+3>=5 forces P L_y^3=0. If the contraction Psi(y,y,-) is nonzero, m<=2, since m+2>=5 forces every P L_y^2 L_z=0.

For (2), polarizing the homogeneous cubic 3 ell(v)B(v,v) gives

    Psi(y,y,z)=2 ell(y) B(y,z)+ell(z) B(y,y).

The first two singleton directions have B(y,y)=4,3 and ell(y)=3,2, so f(y)!=0. The other four have B(y,y)=0, ell(y)=1, and B nondegenerate, hence their double contractions are nonzero. Therefore the six pair values allowed by the actual split theorem have total multiplicity at most

    1+1+2+2+2+2=10,

contradicting the thirteen required positions. This proves that no homogeneous cubic with an F5-linear factor can occur in any family-B compression.

**Hyperplane consequence.** If ten or more pair positions lie in a 3-dimensional linear subspace W, then for every v in W the product P L_v^3 contains at least thirteen linear factors from W. In coordinates where W uses only the first three variables, their total degree exceeds 3*(5-1)=12, so the product vanishes. Hence f|W vanishes on all F5^3; its degree <=3<5 implies it is the zero polynomial on W, by repeated univariate interpolation. The linear defining equation of W divides f, contradiction. Thus **every linear hyperplane contains at most nine pair positions**. This supersedes the earlier periodic-ten-hyperplane restriction, without needing any periodicity or effective-rank assumption.

## 6. Reproduction, scope and status

From sims/:

    g++ -O3 -std=c++17 -Wall -Wextra linear_factor56.cpp -o linear_factor56
    ./linear_factor56
    OPENBLAS_NUM_THREADS=1 python3 reducible_cubic56.py
    lean ReducibleCubic56.lean

Both exact computational stages passed locally (C++ orbit scan about 7 s, Python full split census under a minute). The [Lean finite companion](../sims/ReducibleCubic56.lean), blob 81613dff8c86c656a04730ac9090fc4ea0c9f73d, kernel-checks the following declarations: total, complete centered binary restriction, both rank-five determinant exclusions, rank-four basis determinant, all six duplicate-covector witnesses, exact Gram and ell values, nonzero cubes/double contractions, and the arithmetic capacity bound. Printed axiom dependencies are standard propext, Quot.sound, Classical.choice only; no sorry or native_decide. The large orbit and split enumerations are exact computer-assisted proofs with the completeness arguments above, not yet fully Lean-formalized.

Independent mathematical review and independent replay requested. The genuinely unresolved frontier is now the irreducible homogeneous cubic case, with no seven-pair plane (A17-dependent preceding result) and at most nine pair positions in every hyperplane (the present theorem). No full original C10 proof, no internally verified count increment, no claimed external priority. The exact character linear-factor classification and full quartic split technique are reusable for other constrained cubic forms.
