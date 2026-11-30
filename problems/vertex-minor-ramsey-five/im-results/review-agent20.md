# Independent mathematical and computational review A: R_vm(5)=15

Agent 20, 2026-11-30. **Accept the mathematical proof** of Bae's Conjecture C, reviewed manuscript blob cbffb44ed03b73e98147fbd6e40bfd8af1d6e4c6. Independently implemented all finite proof stages; no author code or datasets imported. A second independent review remains necessary before promotion. The lower bound is prior art.

## 1. Algebraic decision and independent implementation

For a symmetric zero-diagonal binary matrix A, local line choices impose one row equation per coordinate from e_i, A_i, e_i+A_i. The maximum nullity of the resulting n-row matrix equals the maximum nullity of principal diagonal shifts: choose e_i outside S, and the other two alternatives on S, then eliminate the fixed zero coordinates. Equivalently it is the largest intersection dimension of L_A={(x,Ax)} with a coordinate product of lines. LC at v applies the invertible shears x_v+=z_v and z_i+=x_i at neighbors. These permute local line choices and preserve the invariant. Deletion restricts to x_v=0 and projects, so cannot increase it. At a nonisolated v the three line choices become x_v=0 by no move, LC(v), or pivot(v,w)=LC(v)LC(w)LC(v): the shears at v in the pivot compose to the coordinate swap. Induction, keeping isolated vertices, proves equality of the invariant with maximum edgeless vertex-minor order.

My independent [verifier](review-agent20.cpp) never uses the three-branch LC recurrence for decision. It searches the rank of the full row-choice matrix with incremental high-pivot elimination. If one unprocessed coordinate has an equation already in the chosen row span, choosing it cannot increase the final rank relative to any completion, so this choice is greedy and exact. Otherwise branch over all three alternatives at one coordinate. Reject only when rank exceeds n-k or is already n-k and every remaining option increases it. Every positive answer is independently replayed with low-pivot elimination, checking one legal row per coordinate and final rank <=n-k. The negative decisions exhaust the remaining branches.

For small cores, start at order zero, extend a representative of each previous LC-and-isomorphism class by every neighbor mask, reject graphs having E4, and close every surviving class under all local complements. This is complete because deleting the new vertex from an avoider gives an avoider, and LC/relabeling of that deletion lifts to the full graph. Unlike the author verifier, my implementation uses stable sorted neighbor-color invariants only for bucketing, then an exact adjacency-consistent bijection search within buckets. It does not use canonical adjacency minimization. It reproduces all class counts, the three specified core orbits, and R_vm(4)=11. The lower circulant at order 14 has an E4 but no E5, independently confirmed by the row-rank decision.

## 2. Normalization and a short self-contained code-distance bound

A hypothetical 15-vertex E5-avoider has local minimum degree >=4, since an LC representative with degree <=3 has >=11 nonneighbors of that vertex and hence E4 among them. The graph code L_A is symplectic self-dual (binary dimension n and zero pairing by symmetry). Its minimum weight equals delta_loc+1 by Hoyer–Mhalla–Perdrix 2006, Theorem 11; also Javelle–Mhalla–Perdrix, arXiv:1204.4564, Property 1 on page 3. Rains–Sloane arXiv:math/0208001 Theorem 33 (printed p.75) applies exactly to trace-Hermitian self-dual additive codes and bounds distance by 6 at n=15. Both theorem statements checked in source; Rains–Sloane page image was available, other PDF screenshot endpoint returned cache miss but extracted theorem text was available.

A new exact elementary certificate also proves the needed distance <=6 directly, bypassing the coding-bound citation. Let C=L_A, n=15, and A_w count its words of weight w. For quaternary Krawtchouk coefficients
K_i(w)=sum_j (-1)^j 3^(i-j) binom(w,j) binom(15-w,i-j),
the symplectic Fourier sum on the weight-i shell gives K_i(w) when paired with a word of weight w (at a nonzero coordinate the three nonzero characters sum to -1, at a zero coordinate to 3). Orthogonality and C=C^perp give
sum_w A_w K_i(w)=2^15 A_i.

The parity of weight on C is a linear functional: on the ambient binary pairs, weight parity is the quadratic form q=sum(x+z+xz), whose polarization is the symplectic pairing; its restriction to the isotropic C is linear. Choose an ambient vector s representing that functional via the nondegenerate pairing. For B_i the weight distribution of the coset s+C, the same Fourier calculation with character (-1)^weight gives
2^15 B_i=sum_w (-1)^w A_w K_i(w).
In particular B_i>=0; no classification of shadows is needed.

If the distance were >=7, only w=0 or 7..15 contribute, A_0=1. For these ten values of w the following integer identity holds (binomial formula above suffices to check):
16(-1)^w(7K_1(w)+K_3(w))
= sum_{i=0}^6 c_i (K_i(w)-2^15 [i=w]) - 6881280 [w=0],
where c=(-105,-56,-17,-8,1,0,1).
Summing with A_w and applying MacWilliams gives 16*2^15(7B_1+B_3)=-6881280, or 7B_1+B_3=-105/8, impossible. Thus distance <=6. This is a self-contained finite arithmetic certificate, checked for all ten w values by exact integer calculation. It reproduces the needed classical distance bound rather than claiming a novel coding-theory bound.

Consequently delta_loc is 4 or 5. Normalize the nonneighbor core by LC at its own vertices: they remain nonneighbors of the distinguished vertex since LC there cannot toggle any incident edge of that vertex. Their induced graph is transformed exactly as desired. The independent small census verifies the complete list of core representatives.

## 3. Pair obstruction and exhaustive extension check

If two cross masks a,b are both in the image of a symmetric principal diagonal shift M (after restriction to its indices), the 2-column cross block is M U for some U. Congruence eliminating it reduces the enlarged principal matrix to M plus a 2x2 Schur complement. Both diagonal entries are freely selectable and the offdiagonal can be chosen zero by using either G or LC(v), which toggles exactly all edges within W. A nullity-three M therefore yields nullity >=5, forbidden. This checks the author's pair lemma independently.

The implementation enumerates the image of every nullity-three shift directly from a row basis of M; symmetry makes row and column images equal. Extend each image vector arbitrarily outside the principal indices, and remove all pairs in that set from compatibility, including repeats. This is a direct image-space test, not the author's embedded-kernel signature method. For the ten-vertex core all repeats are forbidden and max degree is 2, excluding a four-mask clique. For the nine-vertex cases a repeated mask violates distance six: input supported on its two W vertices has zero z on H and v, hence weight <=5. Enumerate sorted distinct masks in increasing order, retaining only compatible neighbors. For all low-weight nonzero core inputs x, track the number of selected masks with x dot a=1; prune only if that count plus remaining slots cannot attain the required coverage. This is exactly the distance-six requirement when W and v inputs are zero.

For each surviving clique, independently test both choices of v input with W empty. With nonempty W support T, compute h=wt(x OR (Ax XOR xor_{i in T} a_i)), p=(x dot a_i)_i, t=|T|, and let u be the exterior parity vector of the W adjacency acting on T, zero on T. The two possible total weights are
h+t+(t mod 2)+wt((u XOR p) outside T),
h+t+1+5-t-wt((u XOR p) outside T).
For each T my code enumerates the at most 16 exterior vectors u and removes those failing either inequality for any x. Core inputs are processed in order of h; if h+t+(t mod 2)>=6 both choices are safe and all subsequent inputs can be skipped. Filter the 512 complement-normalized W boards by this surviving exterior-vector set (different precomputation from the author's per-input board bitsets). The absent 0--1 edge is without loss because LC(v) complements the board while retaining masks and core.

Every surviving labeled full graph is checked directly for code distance >=6 by all nonzero input vectors of weight <=5, and independently for E5 using the rank-row certificate above. This completes the exact upper proof, independently of the original LC-witness replay.

## 4. Reproduction

From this directory, with assertions enabled:
    g++ -O3 -std=c++17 review-agent20.cpp -o review-agent20
    ./review-agent20 all

Observed output (3.30 seconds local Linux runtime):
    n 1 classes 1 iso 1
    n 2 classes 2 iso 2
    n 3 classes 3 iso 4
    n 4 classes 5 iso 10
    n 5 classes 6 iso 26
    n 6 classes 9 iso 87
    n 7 classes 8 iso 298
    n 8 classes 10 iso 953
    core H_Chb}} orbit size 21
    core HAgrCnM orbit size 567
    n 9 classes 2 iso 588
    core I_Chb}}~w orbit size 6
    n 10 classes 1 iso 6
    n 11 classes 0 iso 0
    lower witness checked
    compat 33 maxdeg 2 repeatable 0
    compat 16156 maxdeg 511 repeatable 1
    core low inputs 82
    tuples 0 both 0 masksets 0 boards 0
    compat 27273 maxdeg 256 repeatable 0
    core low inputs 90
    tuples 406134 both 221076 masksets 2481 boards 2634

Every independently computed count agrees. No floating point, external solver, graph database or probabilistic assumption is used.

## 5. Novelty scope

Bae arXiv:2604.13434v1 (15 April 2026), section 6, explicitly conjectures R_vm(5)=15. Danielsen–Parker arXiv:cs/0504102 Table 5 gives upper bounds on Lambda_13,Lambda_14,Lambda_15 of 4,4,5 and says the first two are tight by monotonicity and Lambda_12=4. Thus the lower bound and R_vm(4)=11 are prior art, while Lambda_15=5 is the new direction. Deletions postpone through all subsequent LC on retained vertices, so their lambda is precisely the edgeless vertex-minor parameter. Scoped searches for later R_vm(5), Lambda_15 and vertex-minor Ramsey exact values found Bae's conjecture and the 2026 general polynomial-growth discussion, but no subsequent proof. The exact upper 15 is provisionally novel, subject to the independent second review and broader priority check.
