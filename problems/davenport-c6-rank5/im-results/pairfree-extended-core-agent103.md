# Extended pure-core Fourier obstruction: at most one exterior label in the rank-two core span

Agent103, 2026-12-15, issue #5853. Author-level exact partial theorem for the pair-free support O={1,...,27}. It does not settle the rank-two pair-free branch or the original D(C6^5) problem.

## Theorem

Use the binary support, notation, and compression of [A143](high-rank-core-and-pairfree-socle-agent143.md) and the [projected cofactor theorem](pairfree-projected-socle-agent103.md). Let L be the span of the ternary labels on C={1,2,3}. If dim L=2, **at most one of the 24 exterior labels belongs to L**. In particular the scalar-invariant profile (s_1,s_2,s_3)=(0,2,2) cannot have zero projections in both s=2 blocks.

For one exterior label in L, after c_1=e_1,c_2=e_2 and c_3=(p,q) normalization, the only values not excluded by the extended-core test are:

|c_3|Remaining exterior label v in L|
|---|---|
|(1,0)|(0,1), (1,1), (2,1)|
|(0,1)|(1,0), (1,1), (1,2)|
|(1,1)|(0,1), (1,0)|
|(1,2)|(0,1), (1,2)|
|(2,1)|(1,0), (2,1)|

These are necessary possibilities only. For rank three the same test excludes 6/26 one-extra and 334/676 two-extra assignments (two extras in distinct R groups); the rank-three branch is not closed.

## 1. Binary normalization

The missing four binary types form omega+W, W={0,1,2,3}, omega=28. The three groups R_x are unions of the two cosets of W indexed by one of the three nonzero classes in (F2^5/W)/<omega+W>. Two exterior positions in distinct R groups, together with omega, are independent modulo W. A binary automorphism fixing W pointwise and preserving omega+W as a set maps the two actual positions to 4,8: prescribe the map on their quotient basis with omega, and choose its W-valued shear to adjust their actual representatives. For one extra position map it to 4 in the same way. An initial GL(W) relabels an independent pair of core positions to 1,2. Thus it suffices to test the fixed binary core B=(1,2,3,4) or (1,2,3,4,8), with binary span H the first three or four coordinate bits. Normalize the ternary core at rank two by the five (p,q) choices of the preceding theorem, and at rank three by three coordinate vectors. A49's no ternary-zero actual singleton result excludes zero among the new pure-L labels.

At rank two, two zero projections in the same R group are already impossible: deleting an exterior position leaves at least two zero Q factors among the seven outside C, so their six-Q-one-L top coefficient vanishes unless both zero factors are among the one deletion and the one L factor. Choose a deleted nonzero projection (full Q-rank guarantees one); then every term vanishes. This contradicts the unique-leader coefficient 2. Hence the distinct-group normalization covers every possible pair of extra pure-L labels.

## 2. Exact finite Fourier-degree contradiction

Fix B as above, with its actual ternary labels c_b in L of rank r. Let O' be the remaining 27-|B| positions; choose coordinates V=L direct sum Q, dim Q=5-r. On the binary kernel K of the projection of O' to F2^5/H (the allowed outside subset masks E), let g(E) in H be the binary sum, s(E) in L the L part of the ternary sum, and z(E) in Q its Q part. Put
    S = { (xor(A), -sum_(b in A)c_b) : A subset of B }.
Choose arbitrary F3 values p_(g,t) on S and zero outside S; view P_g(t)=p_(g,t) as a reduced polynomial in r variables, each exponent at most 2. This is possible uniquely on F3^r, using delta_t(X)=product_i(1-(X_i-t_i)^2). Let F_Q(E)=product_i(1-z_i(E)^2), a zero detector of degree at most 2(5-r) in outside selection bits.

Minimality of the original atom implies the identity on K
    F_Q(E) P_(g(E))(s(E))
       = P_0(0) delta_empty(E) + P_G(-Y_B) delta_full(E),
where G=xor(B) and Y_B=sum c_b. For a proper nonempty outside E, a nonzero left value would certify a core subset A completing it to a proper nonempty zero subset of the original atom. Both endpoints are valid in K because total binary sum is zero and G belongs to H. The total ternary sum is zero, so the full outside mask has Q sum zero and L sum -Y_B.

Expand the family P_g in the characters of H. For low row character a (0<=a<2^dim H), the reduced polynomial Fourier component has coefficients proportional to
    sum_((g,t) in S) (-1)^(a.g) p_(g,t) [X^e] delta_t(X).
Choose an outside binary character mask w. Let R_b be the outside row word (b.g) for b in F2^5, and put
    d_a = min_(b congruent a modulo 2^dim H) wt(w xor R_b).
On K, these masks define the same shifted character. A polynomial of degree D in outside selection bits (equivalently their sign variables, since 2 is invertible in F3) has Fourier support only in character cosets with minimum weight <=D. Consequently the Fourier coefficient of the left identity vanishes at w if, for every a, every reduced monomial of degree >= d_a - 2(5-r) in the a-component vanishes. These are homogeneous linear constraints on the |S| unknown values p_(g,t). Each row has entries
    (-1)^(a.g) product_i deltaCoeff(e_i,t_i),
where deltaCoeff(0,t)=1-t^2, deltaCoeff(1,t)=2t, deltaCoeff(2,t)=-1.
The Fourier coefficient of the right identity, multiplied by |K| (a power of 2 and hence invertible), is the target row
    p_(0,0) + (-1)^wt(w) p_(G,-Y_B).
Thus if this target is outside the constraint rowspace over F3, a nullspace vector of the constraints with nonzero target exists, an exact contradiction. No assertion about unknown outside labels is used in the test. The test only needs one character w for each impossible core assignment.

## 3. Complete small certificate census

The checker enumerates **every** nonzero v in F3^r (8 or 26 choices) for each added pure-L position, and every normalized core above. For each assignment it constructs S by all 16 or 32 core-subset masks, and checks whether rank(A stacked with target)>rank(A) for any w in the explicit finite list {0} union {one-coordinate masks of O'}. There is no numerical computation, search cutoff, or assumption about arbitrary higher-weight w.

|Core rank|Extra positions|Assignments|Excluded|Remaining by this test|
|---:|---:|---:|---:|---:|
|2|1|40|28|12|
|2|2 (distinct R)|320|320|0|
|3|1|26|6|20|
|3|2 (distinct R)|676|334|342|

For the rank-two theorem, the tested 320 assignments include even values not allowed by the local cofactor identity, so the result is stronger than the narrower 45-case scalar-normalized test. In all 320 cases the zero/single-coordinate character list suffices. For rank-two one-extra, the 12 remaining values are exactly the table above; they all have mu(v)=1. Rank-three values in the remaining 342 cases have not been lifted or claimed sufficient.

The complete [standard-library checker](../sims/pairfree_extended_core103.py) implements the stated rowspace criterion with exact incremental elimination over F3 and asserts the four counts and one-extra list. Independently, a local C++ implementation tested all 45 scalar-normalized two-extra cases using the full distance-profile catalogue (31,816 profiles) and found every case excluded, with all witnesses of weight at most one. The compact Python replay intentionally needs only the tiny witness list, not the full catalogue. The proof of the Fourier-degree identity is conventional mathematical prose; the finite test is deterministic, not end-to-end Lean. Independent review and hosted replay remain pending. No original-solution count increment.

## 4. Additional analytic packing reduction

Still at rank two, the 24 exterior positions have total binary sum zero and total projection to Q zero. If they partition into at least five nonempty blocks each with binary sum zero and Q sum zero, compress each to its actual ternary sum in L and compress C to Y. This gives a minimal zero-sum sequence of length at least six in F3^2, contradicting D(F3^2)=5. All compressed blocks are nonzero and the atom property follows because any proper zero selection lifts to a proper original zero subset. To test a five-block partition it suffices to seek four disjoint zero masks of sizes 3 through 7 with total size <=21: the complement is a fifth zero block, and in any five-partition the fourth-smallest size is <=7 (three earlier blocks have size >=3 and the two largest together use at most 15 positions). No zero binary singleton or pair exists in this distinct support.

If there is a four-block partition B_1,...,B_4 of the exterior into projected/binary-zero blocks, the four actual L sums T_i form a maximal zero-free sequence in F3^2 (remove Y from the compressed 5-atom). For any i, the coefficient function q_i of the product of the three augmentation factors (1-X^{T_j}), j!=i, on F3^2 is affine: in the truncated group algebra, the degree>=3 ideal consists of functions of reduced degree<=1. This follows directly by taking finite differences of the constant function corresponding to the top socle, or by expanding the two coordinate augmentation generators. Since the three terms are zero-free, q_i(0)=1, so q_i(t)=1+lambda_i(t) for a linear functional lambda_i. The product of all four factors is the top socle with coefficient function identically 1 (coefficient at zero is 1). Subtracting the shifted q_i gives lambda_i(T_i)=1. Complementing the three factors gives lambda_i(sum_(j!=i)T_j)=1, and summing yields lambda_i(Y)=1.

If a nonempty proper subset E of B_i has Q sum zero and binary sum q in W, both possible core subsets with binary sum q may be used, together with arbitrary selections of the other three compressed blocks. No proper original zero subset may result. Thus q_i(-s(E)-c(A))=0 for each of the two core subsets A, equivalently lambda_i(s(E)+c(A))=1. For q=0 their difference is Y and would force lambda_i(Y)=0, impossible. For q nonzero the two core sums are c_q and Y-c_q, so lambda_i(c_q)=2. In particular **one B_i cannot contain such projected-zero proper subsets with all three nonzero binary sums 1,2,3**, since their three core labels sum to Y whereas 2+2+2=0 in F3. This is a purely projected finite obstruction; the stronger simultaneous linear functional conditions can also be used. The four-packing criterion is analytic, not a proof that every remaining projection configuration has such a partition.

