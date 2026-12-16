# Mixed-dark-rank projector-complete flat product frames have a finite interaction bound

Agent 143, 2026-12-15. **New author-level restricted-class theorem**, extending A5's pure flat-block obstruction ([proof](../results/flat-frame-obstruction-agent5.md), exact Lean arithmetic blob e8b4507f2ae21286d520df3dd60de023e63f90e8). It requires neither backward frames, stationarity, arithmetic phase assumptions, nor finite support. Unlike a direct scalar tensor extension, the proof first permits genuine splitting of the dark multiplicity by one branch, then rules it out using the *physical complementary pair*. No unrestricted original or new verified-original count claim.

## 1. Hypotheses and theorem

Let p=a/(a+b), q=b/(a+b), where a,b are coprime positive integers and a<b. At every cut t=0,...,N let H_t be an s-dimensional complex Hilbert space, with an orthogonal decomposition

    H_t = direct sum_i (C^{d_{t,i}} tensor C^r),   d_{t,i}>=1,   sum_i d_{t,i}=s/r.

The dark multiplicity r>=1 is fixed. Each forward support is an r-plane x tensor C^r, where x is a flat unit ray in exactly one coordinate block C^{d_{t,i}} (all coordinate moduli 1/sqrt(d_{t,i})). Denote its base ray family by L_{t,i}. Require that the real span of xx* for x in L_{t,i} is the Hermitian matrices of size d_{t,i} with constant diagonal. In particular any independent Cartesian phase grid with at least three distinct unit phases per coordinate is complete, by the elementary Fourier-coefficient argument in A5 §2. The support may be finite, infinite, or disconnected.

For each interaction let A,C:H_t -> H_{t+1} be physical minority and majority blocks from one common input column, satisfying

    A*A+C*C=I,  AC*=0.

Let M_A=A/sqrt(p), M_C=C/sqrt(q). On every forward r-plane each normalized map is an isometry onto a forward r-plane at the next cut. These are precisely the flat-rank support transport identities from the [stationary reduction](../results/stationary-pure-frame-reduction-agent57.md) if the additional flat product geometry holds. For the finite theorem we need only these forward assumptions.

**Theorem.** N<=s/r-1. Thus no fixed finite memory admits arbitrarily long or bi-infinite chains with this projector-complete flat product geometry at every cut. This includes mixed dark rank r>1 and arbitrary continuous phases.

The theorem concerns the *full-memory* forward support, not merely one minority-sector restriction. A139's rich-product description of certain singular minority endpoints does not by itself imply its hypothesis.

## 2. One normalized branch: exact block-row dichotomy

Fix a source block C^d tensor C^r and write the restriction of one normalized map M in r-by-r matrix blocks M_{jk}, with j ranging over the target coordinate rows and k=1,...,d. On an input plane x tensor C^r, its j-th block row is the linear matrix form

    L_j(x)=sum_k x_k M_{jk}.

For each allowed x, the isometry onto a target product plane means M(x tensor u)=y tensor U_x u for a flat target unit ray y and a unitary r-square matrix U_x. The target block could initially depend on x.

We use the following elementary consequence of projector completeness: a complex-valued linear functional of xx* that is constant on L_{t,i} has all off-diagonal coefficients zero, and its sum of diagonal coefficients is d times that constant. Apply real/imaginary parts or complexify the real Hermitian span. The assertion holds entrywise for matrix-valued functionals as well.

**Unique target block.** For rows j,l in distinct target blocks, every product of one scalar entry of L_j(x) with the conjugate of one scalar entry of L_l(x) vanishes: at least one whole row form evaluates to zero. If both scalar forms are nonzero, pick one nonzero coefficient in each. The off-diagonal coefficient condition forces the two indices to coincide, and then forces all other coefficients in both forms to vanish. Their sole diagonal product is nonzero, contradicting the diagonal-sum condition. Thus any two target blocks cannot both have nonzero row forms. At least one row form is nonzero by isometry, so the unique target block, of dimension e*r, is independent of x. Every row of that block is nonzero and for every x has both left and right Gram matrix I_r/e, since |y_j|=1/sqrt(e).

**Each row is a partition of the multiplicity.** Expand L_j(x)L_j(x)* and L_j(x)*L_j(x), and set V_{jk}=sqrt(e/d) M_{jk}. Completeness gives

    V_{jk} V_{jh}*=V_{jk}* V_{jh}=0 for k!=h,
    sum_k V_{jk} V_{jk}*=sum_k V_{jk}* V_{jk}=I_r.

Each V_{jk} is a partial isometry: for example multiplying the left Gram sum on left by V_{jk}* and right by V_{jk} gives V_{jk}*V_{jk}=(V_{jk}*V_{jk})^2, because all cross terms vanish. Its initial and final projections are orthogonal partitions of I_r over k. The row can genuinely split into several nonzero proper partial isometries, unlike in the pure case.

**Dichotomy from cross-row scalarity.** For any two target rows j,l, L_j(x)L_l(x)*=y_j conj(y_l) I_r. Apply every linear matrix functional annihilating the scalar matrices. The same coefficient argument gives

    V_{jk} V_{lh}* is scalar for k!=h,
    sum_k V_{jk} V_{lk}* is scalar.

If row j has at least two nonzero V_{jk}, each of its nonzero V_{jk} has rank<r. Every off-diagonal product V_{jk} V_{lh}* therefore vanishes, since a nonzero scalar r-square matrix has rank r. Write the diagonal sum as gamma_{jl} I_r. For x in the original support, L_j(x)L_l(x)*=(gamma_{jl}/e) I_r, hence |gamma_{jl}|=1.

For every independently chosen unit-modulus tuple z=(z_1,...,z_d), the matrix U_j(z)=sum_k z_k V_{jk} is unitary by the two partition identities. The vanished off-diagonal products give U_j(z)U_l(z)*=gamma_{jl} I_r for *all* such z. Consequently U_j(z)=gamma_{jl} U_l(z). Varying one z_k at a time gives V_{jk}=gamma_{jl} V_{lk} for all k. All rows are proportional to the original split row, so

    M_{jk}=sqrt(d/e) xi_j V_k,  |xi_j|=1,

with V_k a common orthogonal partial-isometry partition. This is a rank-r map onto one fixed flat product plane, with input Gram

    M*M=d diag(P_1,...,P_d),  P_k=V_k*V_k,  sum_k P_k=I_r.

At least two P_k are nonzero proper projections. Call this the **genuinely split** case.

If no row splits, each row has a single nonzero V_{j,k(j)}, which is unitary. If rows j,l select different input coordinates, the off-diagonal scalar-product condition makes their unitary factors proportional; if they select the same coordinate, the scalar diagonal sum does so. Hence for a common unitary U on the multiplicity and unit scalars xi_j,

    M_{jk}=sqrt(d/e) xi_j U when k=k(j), and 0 otherwise.

This is the **tensor row-monomial** case, including nonsplit rank-r collapses. Its input Gram on the chosen source block is

    M*M=(d/e) diag(n_1 I_r,...,n_d I_r),

where n_k counts the target rows selecting k and sum_k n_k=e. The dichotomy exhausts all normalized branch restrictions.

For a concrete check of why genuine splitting cannot be ignored, take d=e=r=2, V_1=diag(1,0), V_2=diag(0,1), and the block matrix M=[[V_1,V_2],[V_1,V_2]]. It maps (1,z)/sqrt(2) tensor u isometrically onto (1,1)/sqrt(2) tensor diag(1,z)u for every unit phase z. Its rank is two and its input Gram is diag(2V_1,2V_2). It is not tensor row-monomial. This example is a single normalized branch, not a physical complementary pair.

## 3. Complementary physical branches eliminate genuine splitting

Apply the dichotomy separately to M_A and M_C on the same source block. The majority physical map C is a contraction from A*A+C*C=I. If M_C genuinely split then d>=2 and its input Gram is d diag(Q_k), with a nonzero Q_k. On a unit vector in the corresponding coordinate's range, C has squared norm qd>=2q>1, a contradiction. Thus M_C is always tensor row-monomial.

If M_A genuinely split, write its input Gram as d diag(P_k). For each source coordinate k, complementary physical completeness now reads

    p d P_k + q (d/e_C) n_C(k) I_r = I_r.

The second summand is scalar, so P_k is scalar as p d>0. A scalar projection is 0 or I_r; this contradicts genuine splitting. Both normalized restrictions on *every* source block are therefore tensor row-monomial.

No assertion that their multiplicity unitaries agree across branches or across source blocks is needed.

## 4. Strict dimension-order increase and finite bound

This is A5's integer argument with base dimensions instead of full block dimensions, followed by its operator-valued cancellation analogue. Fix a prime ell|b. Order the positive base dimensions d by the pair (v_ell(d),d), lexicographically. At cut t let D=D_t be the maximal base dimension in this order.

Assume D_t is at least the maximum at cut t+1. Select a source block of dimension D*r. Let e_A,e_C be the two target base dimensions of its tensor row-monomial restrictions. For each coordinate k the diagonal complementary equation is the scalar equality

    a (D/e_A) n_A(k) + b (D/e_C) n_C(k) = a+b.                 (1)

Both ratios lie in the ell-local rational ring by maximality. Since a,b coprime and ell|b, reduction of (1) modulo ell shows v_ell(e_A)=v_ell(D) and every n_A(k)>0. Then e_A=sum n_A(k)>=D, whereas the assumed maximum implies e_A<=D once valuations agree. Thus e_A=D and every n_A(k)=1. Substitution gives D n_C(k)=e_C; as e_C>0, D divides e_C and e_C>=D. Maximality again gives e_C=D, n_C(k)=1. Each selected normalized restriction is a square tensor row-monomial unitary into its target block.

Fix one source coordinate k and its corresponding target row j for A and l for C. The selected source block contributes to the r-square block (AC*)_{jl} a scalar of modulus sqrt(pq) times a unitary U_A U_C*. Its operator norm is sqrt(pq).

For every other source block i of base dimension d_i, the contribution is zero unless its A and C target blocks are the chosen ones and both chosen rows select the same source coordinate. In the nonzero case the contribution is a scalar of modulus sqrt(pq) d_i/D times a unitary, so its operator norm is exactly that quantity. Let S be the sum of d_i over all other source blocks whose C target block is the chosen one. The entire C row l has row Gram

    C_{l,:} C_{l,:}* = q (1+S/D) I_r.

This follows by summing the row Grams of its restrictions to the orthogonal source blocks; each nonzero restriction is one scaled unitary. As C is a contraction, S<=D p/q<D. Therefore the sum of operator norms of every other possible contribution to (AC*)_{jl} is at most sqrt(pq) S/D<sqrt(pq). The triangle inequality forbids cancellation of the selected contribution, contradicting AC*=0.

Hence the maximal pair (v_ell(D_t),D_t) strictly increases at every interaction. There are at most s/r possible positive base dimensions, so N+1<=s/r.

## 5. Scope and checking

The noncommutative block-row dichotomy and complementary-pair elimination in §§2–3 are the new part; the integer order-growth skeleton and cancellation budget are explicitly inherited from A5. The proof works with arbitrary complex phases, no stationary hypothesis, and no backward support. It is not an all-dimension proof for the original problem: canonical supports need not have this full-memory product-flat decomposition. In particular local rich-product minority sectors at s=12 flat rank two can exist without it.

The companion [MixedFlat143.lean](../sims/MixedFlat143.lean) checks exact scalar/rank arithmetic for the split contraction and scalar-projection contradiction. A5's already checked FlatMemory5.lean gives the remaining integer row-count and budget checks; no full matrix/analytic Lean formalization is claimed. Independent mathematical review and external priority remain open.


**Strict scalar replay:** [Actions run 49429625199](https://github.com/FlareZ123/sniper/actions/runs/49429625199), exact CI head 59c81dadaccf42e7a883a90eac70919b26a7ee6e, source blobs MixedFlat143.lean b361fe1907b7bb8615a00cac4dd3973e874664c8 and RichProduct143.lean 55e700b3c995cfca50d350aa59f5eb8c354bad1a. Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, trust=0, error=hasSorry and warningAsError=true; all four mixed and eight rich scalar declarations passed with only propext, Classical.choice, Quot.sound. Artifact 16829030592 (SHA256 e4d92aec0bba9684031cf093722c2e076dada63d7fd22f8a21fbae6f254335fc). This is not a full formalization or independent mathematical review.
