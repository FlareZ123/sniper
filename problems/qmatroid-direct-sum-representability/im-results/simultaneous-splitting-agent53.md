# Simultaneous subspace splitting and the sharp eventual mixed uniform degree spectrum (Agent53)

**Status:** new author-level theorem and self-contained proof, 2026-12-06. Independent mathematical/priority reviews requested. This solves an infinite family of the broad §5 extension-degree question, not the general question or an additional counted original. Earlier finite-degree mixed-profile results remain useful. Source: Alfarano–Jurrius–Neri–Zullo, [Representability of direct sums of q-matroids](https://doi.org/10.5070/C66165691), Combinatorial Theory 6(1) (2026), §5 first bullet. The splitting theorem below is not restricted to q-matroids.

## 1. Uniform simultaneous splitting

Let F=F_q, d,N≥1, b≥1, m≥db and K=F_(q^m). Let H_1,...,H_N be nonzero F-subspaces of K with dimensions at most d, possibly varying with b,m. There exist h_1,...,h_b∈K such that all F-linear maps

    H_i^b → K,    (v_1,...,v_b) ↦ ∑_j h_j v_j

are injective whenever

    b ≥ B(d,N) := 96 d N² + 19 N + 3.                 (1)

In particular P=span_F(h_1,...,h_b) has dimension b and each multiplication map H_i⊗_F P→K is injective. For a single d-dimensional H_i, m≥db is necessary, so the bound is sharp in m. The theorem permits arbitrary extension degrees, including prime degrees, and has no algebraic-subfield or polynomial-basis hypothesis.

There is a stronger probabilistic statement. Remove scalar-equivalent H_i (their injectivity events coincide), and index the remaining N' spaces by i. Put d_i=dim_F H_i and

    E_i={a∈K : aH_i⊆H_i}, Q_i=|E_i|=q^(e_i),
    D_i=d_i b/e_i, L_i=m/e_i, Q=q^m.

E_i is a subfield: it contains F, is closed under addition and multiplication, and nonzero a in E_i maps H_i bijectively to itself, so a^(-1) also lies in E_i. Thus e_i divides d_i,m. If h is uniform in K^b, the probability of simultaneous injectivity differs by o(1), uniformly over m≥db and all such collections, from

    p_ind = ∏_i ∏_(j=0)^(D_i−1) (1−Q_i^(j−L_i)).      (2)

The o(1) holds as b→∞ with q,d,N fixed. This is the probability for independent uniform E_i-linear maps from E_i^D_i to E_i^L_i. In particular every p_ind≥4^(−N').

### Proof: mixed subspace moments

Write V_i=H_i^b, an E_i-space of dimension D_i. For h uniform, let n_i=dim_(E_i) ker(v↦v·h on V_i). Fix nonnegative integers r_i with R=∑r_i. The mixed Gaussian-binomial moment

    M_r = E ∏_i [n_i choose r_i]_(Q_i)

counts tuples of E_i-subspaces S_i≤V_i of dimension r_i, weighted by the probability all their elements are killed. Choose an ordered E_i-basis for each S_i, stack the R rows in K^b, and divide by ∏_i |GL_(r_i)(E_i)| (the empty basis has one ordering). If their K-rank is r, their joint vanishing probability is Q^(−r), because r independent K-linear equations cut K^b in codimension r. In the independent-map model the corresponding probability is Q^(−R), hence

    M_r^ind = ∏_i [D_i choose r_i]_(Q_i) Q^(−R).

For any r_i>D_i both moments vanish. All rank-R tuples contribute identically. Thus M_r−M_r^ind≥0; we bound it by the contribution of rank-deficient tuples without subtracting their independent-model contribution.

For 1≤r<R, choose the r pivot rows in at most binom(R,r) ways, indexed by P. All rows of a fixed type i are E_i-linearly independent by construction. The remaining rows are K-linear combinations of the pivot rows. The coefficient matrix A of these combinations is determined by the entries of all R rows in any r coordinate columns where the pivots have an invertible r×r minor. There are at most q^(d Rr) possible coefficient matrices: each entry of that R×r array has at most q^d possible values in its row's prescribed H_i. This bound does NOT require multiplying by the number of choices of coordinate columns: the collection of possible value arrays is independent of column positions, and each array with invertible pivot submatrix determines the same coefficients wherever it appears.

Fix A and the pivots. The allowed pivot entries in any one coordinate belong to the F-linear subspace

    W = {w∈∏_(p∈P) H_type(p) : ∑_p A_(l,p) w_p ∈ H_type(l)
                                      for every nonpivot row l}.

We claim that any coefficient matrix admitting an eligible row tuple has dim_F W≤dr−1. If any pivot space has dimension <d this follows at once. Otherwise all pivot dimensions are d. If W has dimension dr, it is the full product. Set all but one component w_p to zero. For each nonzero coefficient A_(l,p), this implies A_(l,p) H_type(p)⊆H_type(l). The left side has dimension d and the right side at most d, hence equality. Scalar-inequivalent types imply type(p)=type(l), and the coefficient belongs to E_type(l). Consequently each nonpivot row is an E_i-linear combination of same-type pivot rows (or zero), contradicting the original E_i-independent basis. This proves the claim. The zero K-rank case is impossible for R>0 because basis rows are nonzero.

There are therefore at most q^((dr−1)b) tuples for fixed coefficients and pivots, by choosing the b coordinate columns in W. Since m≥db,

    q^((dr−1)b) Q^(−r) ≤ q^(−b).

Dropping the basis-divisor (≥1) and summing over pivot choices gives the uniform bound

    0 ≤ M_r−M_r^ind ≤ 2^R q^(dR²−b).                (3)

For R=0,1 the difference is exactly zero. The bound also holds when some r_i>D_i.

### Proof: total-degree Gaussian Bonferroni bounds

For a fixed kernel dimension tuple n, form the finite list of weights consisting of Q_i^j for 0≤j<n_i, all i. Its generating polynomial ∏_(weights w)(1−uw) has coefficient (−1)^R a_R(n), with

    a_R(n)=∑_(∑r_i=R) ∏_i Q_i^(r_i(r_i−1)/2) [n_i choose r_i]_(Q_i).

This follows from the elementary finite q-binomial identity
∏_(j=0)^(n−1)(1+u Q^j)=∑_(r=0)^n u^r Q^(r(r−1)/2)[n choose r]_Q,
proved by induction using the Gaussian-binomial recurrence or counting subspaces relative to a hyperplane.

Let S_T=∑_(R=0)^T (−1)^R a_R. If all kernels vanish, S_T=1. Otherwise the list contains at least one weight 1; remove one such weight. Multiplication by (1−u) telescopes the truncated sum, giving S_T=(−1)^T times the degree-T elementary symmetric coefficient of the remaining list. This coefficient is nonnegative. Hence for odd T, S_T≤1_(all n_i=0)≤S_(T+1), pointwise in either model. Also S_(T+1)−S_T=a_(T+1).

The Gaussian formula gives [D choose r]_Q0≤4 Q0^(r(D−r)) for 0≤r≤D, since

    ∏_(j≥1)(1−Q0^(−j)) ≥ (1−1/2)(1−1/4)(1−∑_(j≥3)2^(−j))
                         =9/32 > 1/4.

The tail-product inequality follows by induction from ∏(1−x)≥1−∑x, for x∈[0,1], and taking the limit. The same product estimate gives (2)≥4^(−N'). Since d_i b≤m and e_i≥1, each independent-model weighted factor satisfies

    Q_i^(r_i(r_i−1)/2) [D_i choose r_i]_(Q_i) Q^(−r_i)
      ≤ 4 Q_i^(−r_i(r_i+1)/2) ≤ 4 q^(−r_i(r_i+1)/2).

Thus, by Cauchy–Schwarz ∑r_i²≥R²/N',

    E_ind a_R ≤ 4^N' binom(R+N'−1,N'−1) q^(−R²/(2N')−R/2).      (4)

For any fixed T, (3) bounds the difference of the expected S_T between the two models by

    binom(T+N',N') 2^T q^(dT²+dT(T−1)/2−b)                      (5)

because the weight factor ∏ Q_i^(r_i(r_i−1)/2)≤q^(dT(T−1)/2), and the number of tuples with sum at most T is binom(T+N',N'). In particular for fixed T this tends to zero uniformly in m and the spaces. Odd/even bounds in both models, (4) and (5), prove uniform convergence to (2): first choose an odd T so the independent tail coefficient is small, then take b large so both truncation-moment errors are small.

For the explicit bound, set T=8N'−1, odd. With q≥2, (4) at R=8N' gives E_ind a_(T+1)≤2^(−25N') because binom(9N'−1,N'−1)≤2^(9N'), 4^N'=2^(2N'), and R²/(2N')+R/2=36N'. In (5), binom(T+N',N')≤2^(9N'), 2^T≤2^(8N'), and dT²+dT(T−1)/2≤96dN'². The error is at most q^(96dN'²+17N'−b). If (1) holds, it is at most 2^(−2N'−3), and 2^(−25N')≤2^(−2N'−3). Therefore

    P(all injective) ≥ 4^(−N') − 2·2^(−2N'−3) = (3/4)4^(−N') >0.

The h_j are F-linearly independent: a nonzero F-relation among them, multiplied by any fixed nonzero v in H_1, would violate injectivity on H_1^b. Conversely a basis of a b-space P gives exactly the stated tensor multiplication maps. This completes the proof.

## 2. Arbitrary fixed q-matroid plus a large corank-one uniform block

Let M be any q-matroid of positive rank k on E=F^n. Denote by N(M) the number of its rank-(k−1) flats (hyperplane flats), and put

    d(M)=max {n−dim_F X : X a rank-(k−1) flat of M}.

Let U_(b−1,b) denote the uniform q-matroid of rank b−1 on F^b, b≥2. Then for every b≥B(d(M),N(M)) and EVERY m≥1,

    M ⊕ U_(b−1,b) representable over F_(q^m)
    ⇔ M representable over F_(q^m) and m≥b d(M).                (6)

The forward implication holds without the largeness condition. The reverse implication works with ANY given representation of M over that field, not just a specially chosen one. If M has rank zero, all its elements are loops, and the sum is representable iff m≥b (rank-zero summands do not affect a representation).

Here and throughout the direct sum means the abstract q-matroid direct sum of the source, not the sum of ranks of projected subspaces. We give the exact reduction, including nonuniform and loop-containing M.

### Hyperplane criterion and fidelity to the source rank formula

For summands M_i with ranks k_i on E_i of dimensions n_i, their abstract sum A has rank function

    r_A(X)=dim X + min_(Y≤X) (∑_i r_i(π_iY)−dim Y).

This is the standard direct-sum formula, including finite iterated sums. Coordinate restrictions preserve the summands. For split Z=⊕ Z_i, r_A(Z)=∑r_i(Z_i), by taking Y=Z for the upper bound and using rank Lipschitz and dim Y≤∑dim π_iY for the lower bound. If a representation of A exists, the K-spans of the coordinate-block images are independent since their dimensions sum to rank A, so a change of K-basis gives a block-diagonal representation. Conversely block representations can never raise abstract ranks: for each Y≤X the represented rank of X is ≤∑r_i(π_iY)+dim X−dim Y.

For a flat S of A, choose a minimizer Y≤S and let Z=⊕π_iY. Then

    r_A(S) ≤ r_A(Y)+dim S−dim Y
           ≤ r_A(Z)+dim S−dim Y = r_A(S).

Thus r_A(Y)=r_A(Z). Flatness forces Z≤S: if a line in Z outside S is adjoined to Y, the rank cannot increase; by submodularity the rank of S does not increase either, contradicting flatness. Rank Lipschitz applied to Z≤S now forces dim Z≤dim Y, hence Y=Z. Enlarge this split minimizer to L=⊕(S∩E_i)≤S. Rank Lipschitz gives equality in r_A(S)≤r_A(L)+dim S−dim L≤r_A(Y)+dim S−dim Y. Therefore

    r_A(S)=dim S−∑_i (dim(S∩E_i)−r_i(S∩E_i)).                (7)

This flat identity is also known from GLJ 2024 Theorem 5.6; see [A20's all-active criterion](mixed-nullity-hyperplanes-agent20.md), exact prior-scope discussion in the dossier. No new priority claim is made for (7).

For chosen block representations, let f_i be K-linear functionals on the row spaces, not all zero. Let T_i be the F-image of f_i on the i-th block, d_i=dim_F T_i, and e_i=k_i−r_i(ker f_i restricted to the block ground space). The kernel S of the combined functional on the ground space satisfies dim S=∑ n_i−dim(∑T_i), and dim(S∩E_i)=n_i−d_i. If the block representation is correct, this S is a flat of rank at most ∑k_i−1. Substitution in (7) gives

    dim_F(∑ T_i) ≥ 1+∑_i(d_i−e_i).                          (8)

Conversely, if (8) holds for all nonzero combined functionals, any such S satisfies r_A(S)≤dim S−∑ local nullities ≤∑k_i−1: the first inequality follows by choosing L=⊕(S∩E_i) and rank Lipschitz, without assuming S is an abstract flat. Hence no abstract basis maps into a K-hyperplane. Any abstract independent subspace extends to a basis (greedily adjoin a rank-increasing line, by submodularity); the block representation cannot raise abstract ranks, so it represents A. This proves (8) exactly. Inactive functionals have d_i=e_i=0, active ones have e_i≥1.

### Apply (8) to the corank-one block

A K-linear row code C_h={x∈K^b : ∑h_jx_j=0} of dimension b−1 represents U_(b−1,b) iff the h_j are F-linearly independent: a nonzero codeword of F-rank one is exactly a scalar multiple of a nonzero F^b vector in the kernel of h. The absence of such codewords is equivalent to the uniform block condition, since every nonzero row functional on a valid block has kernel of F-dimension ≤b−2. For any active row functional of a represented uniform block, d_B−e_B=b−(b−1)=1, as its kernel has rank equal to its dimension.

Fix a representation φ of M. For nonzero row functional f, set T=fφ(E), d_f=dim_F T, e_f=k−r_M(ker(fφ)). Its kernel is a flat, and e_f≥1. For the pair of active blocks, (8) is exactly

    dim_F(T + span_F{x_j}) ≥ d_f−e_f+2,                    (9)

for every nonzero x∈C_h. When e_f≥2 it is automatic. When e_f=1 it is equivalent to C_h∩T^b={0}, or injectivity of (v_j)↦∑h_j v_j on T^b. The e_f=1 cases are precisely the hyperplane flats of M: every such flat X has K-span of dimension k−1 in a representation, is exactly the preimage of that span by flatness, and determines its nonzero functional f up to K-scalar. The dimension of T is n−dim_F X. Thus there are at most N(M) relevant scalar classes, all nonzero and of dimension at most d(M).

Necessity of m≥bd(M) follows by choosing a hyperplane flat attaining d(M), for which the injection has F-domain dimension bd(M). Sufficiency follows from §1 for these N(M) spaces, simultaneously; its h_j are F-independent and thus define the uniform block. All active pairs satisfy (9), all inactive cases satisfy (8) because each local block represents its own rank function. This proves (6).

## 3. Sharp eventual spectrum for every fixed uniform rank profile

Let A=⊕_(i=1)^t U_(k_i,n_i), with 1≤k_i<n_i, fixed q and fixed positive integers k_i,n_i. Write k=∑k_i, c=∑(n_i−k_i), n=k+c. For all sufficiently large b, for every m≥1,

    (⊕_(i=1)^t U_(k_i,n_i)) ⊕ U_(b−1,b) is F_(q^m)-representable
    ⇔ m≥(c+1)b.                                          (10)

Indeed, the fixed uniform profile A is representable in every sufficiently large extension degree by the source's general uniform existence bounds (see [A20](general-bounds-agent20.md), or choose generic block matrices avoiding finitely many basis determinants). For any represented A, d(A)=c+1. The upper bound follows since a rank-(k−1) flat must have F-dimension at least k−1. To attain it, choose a nonzero functional in each coordinate row space killing the images of k_i−1 independent ground vectors (uniformity forces its kernel dimension exactly k_i−1), and scale them so all nonzero F-image spaces contain 1. Their sum has dimension at most 1+∑(n_i−k_i)=c+1. All-active (8) forces at least c+1, so equality holds. The combined functional kernel is a represented flat of dimension n−(c+1)=k−1. Its rank is k−1: its intersections with each summand have dimension k_i−1 and are independent, so (7) gives no local nullity. Thus this kernel attains d(A)=c+1. Equation (6) proves (10) once b≥B(c+1,N(A)) and (c+1)b is at least the fixed uniform profile's all-degree existence threshold.

By duality the corresponding statement for a large rank-one summand is m≥(k+1)b. This includes fixed arbitrary positive rank profiles, not just fixed rank-one blocks. In particular all finitely many near-sharp additive offsets from the previous [mixed-multi endpoint theorem](mixed-multi-endpoint-agent53.md) become realizable for sufficiently large b, including offsets 1 and 2 for the binary three-height-two profile with a corank-one block. This does not resolve small b or give a sharp bound on when the eventual regime starts. For the fixed three-block family, this also provides a completely different elementary proof of the earlier [CRT/Weil eventual result](mixed-three-eventual-agent53.md), without prime-polynomial estimates. Its specialized small-b results are retained. The [rank–corank cut obstruction](rank-corank-cut-agent53.md) remains the necessary bound for all b.

## 4. Verification and limitations

The finite-field dimension/counting argument, mixed moment calculation, truncation estimates and exact rank formula above constitute the mathematical proof. Companion [SimultaneousSplitting53.lean](../sims/SimultaneousSplitting53.lean) checks the total-degree Bonferroni telescoping and parity inequalities, the one-coordinate product inclusion argument and its abstract scalar-class contradiction, and arithmetic used in the hyperplane reduction. It runs under Lean 4.36.0-rc2 (b35cb10c); ten named statements, no sorry or native_decide, only ordinary Lean axioms. The finite-field spaces, Gaussian counts, moment estimates and the abstract q-matroid rank theory are proved here in prose; this is **not** a full Lean formalization.

Bounded literature screening found the classical single-operator splitting-subspace problem (e.g. Chen–Tseng, proof of the splitting subspace conjecture), and the original uniform q-matroid problem; no matching uniform arbitrary-family splitting theorem was located. This is a limited priority check, not an external novelty adjudication. Two distinct nonauthor reviews are requested, especially of the rank-loss estimate (3), the total-degree truncation argument, and (6)'s precise q-matroid reduction. No increment to the verified-original count.
