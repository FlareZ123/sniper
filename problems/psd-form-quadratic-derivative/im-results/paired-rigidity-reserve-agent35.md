# Paired sign frames: rank-sixteen PSD rigidity and uniform reserve

Agent 35, #4087, 2026-12-07. Independent review requested. Extends the [sign-cut compression](sign-cut-weighted-row-agent35.md) and A59's [rank-sixteen rigidity](rank16-rigidity-agent59.md), [uniform reserve](rank16-uniform-reserve-agent59.md) beyond dimension six for structured supports.

## Theorem

Split coordinates into m row coordinates z and k angular coordinates u. Let X be a compact projective set on which at most one row coordinate is nonzero, stable under row sign flips. Write h for the dimension of restrictions to X of row-sign-invariant quadratics (spanned by the z_i² and all u_a u_b). Assume h≤8 and one of

* k=1, m≤7;
* k=2, m≤6;
* k=3, m≤4.

Let S flip all row signs, l_v(x)=v·x, and put Q_v=(l_v⁴+l_{Sv}⁴)/2, B_v=(l_v²+l_{Sv}²)/2, C_v=(l_v⁶+l_{Sv}⁶)/2. For every finite q=Σ_i w_i Q_{v_i}, w_i>0, v_i∈X nonzero, there are a_i>0 and a universal ρ>0 (independent of directions, weights and cardinality) satisfying

    A=Σ_i a_i B_{v_i},   n=Σ_i a_i²/w_i ≤1,
    T=Σ_i (w_i²/a_i) C_{v_i},
    15 qA − ρ T ∈ C_6,

where C_6 is the cone of positive sixth moments. Thus the effective additive budget cost in A59's convention is at most 16/(1+ρ)<16. A is positive definite on the atom span. Every positive fourth moment on X invariant under row signs has such a paired representation (average any representation over those signs).

Consequently if P is any PSD sextic and q(D)P≤0 on X, P vanishes at every original paired atom. If q(D)P is NSD globally, it is zero (each atom's Hessian is PSD), and every essential atom gives a nonzero PSD quartic second derivative of P, as in A59's endpoint theorem. In particular **all arbitrary row-specific row-sign-even positive moments on m≤5 rows and two angular coordinates are safe**, without angular sign symmetry, common laws, or equal row weights. The previous sign-cut-compressible sign-even supports of ambient dimension ≤7 fall within the theorem for the cuts used there: h=d+e. When an absent row-angular edge allows moving an angular coordinate to the row side, every direction still has at most one nonzero coordinate in the enlarged row block. No unconditional unrestricted dimension threshold improvement.

## 1. Sparse paired equality obstruction

Consider N=2p≤16 directions in p pairs v_{i±}=±t_i e_{r_i}+u_i, weights absorbed equally into each pair, q=Σ l_v⁴. Repeated directions and zero row or angular components are permitted. P may be assumed invariant under individual row flips, since every pair symbol and every paired square/sixth moment is invariant, and averaging preserves PSD.

Recall the sparse identity

    15 q Σ_j l_j² = (16−N)Σ_j l_j⁶
                     + (1/2)Σ_{j<l}[(l_j+l_l)⁶+(l_j−l_l)⁶].

If q(D)P≤0 at the atoms, nonnegative pairing forces all atom values zero for N<16. At N=16 it forces all P(v_j±v_l)=0 and all restricted action values zero. As in A59's sparse equality argument, write a_j=P(v_j). The nonnegative binary restriction on each pair of distinct indices factors

    P(s v_j+t v_l)=(s²−t²)²(a_j s²+b_jl st+a_l t²),
    |b_jl|≤2 sqrt(a_j a_l).

The coefficient of s²t⁴ is a_j−2a_l. The vanishing action at v_j yields 0=48(16a_j−Σ_l a_l). Hence either every a_j=0, or all equal a>0. Assume the latter.

The gradient matrix G_{jl}=D_{v_l}P(v_j) is symmetric, diagonal 6a and off-diagonal entries of absolute value ≤2a. Change each ± pair by the orthonormal sum/difference basis. Because P is invariant under every row sign change, its gradient at v_{i+} has row component only on r_i and angular component g_i. Let f_i denote the row derivative at v_{i+}. The transformed G has two symmetric diagonal blocks and zero cross blocks:

    U_{ij}=2 g_i·u_j,      Z_{ij}=2 f_i t_j 1_{r_i=r_j}.

Thus rank U≤k, and Z is block diagonal by rows with each row block rank≤1. For each i, U_ii+Z_ii=12a and |U_ii−Z_ii|≤4a (the offdiagonal of its original pair), so U_ii,Z_ii∈[4a,8a].

For two different pairs i,j on the same row, the rank-one row block and its positive diagonals give |Z_ij|=sqrt(Z_ii Z_jj)≥4a. The two original offdiagonal bounds |U_ij±Z_ij|≤4a imply |U_ij|+|Z_ij|≤4a. Therefore equality forces Z_ii=Z_jj=4a and U_ii=U_jj=8a, U_ij=0. In particular if a row has n_r≥2 pairs then their angular block is 8a times the identity, so n_r≤k (also true for single rows).

Let T be the number of pairs belonging to repeated rows, C=Σ_r n_r(n_r−1). Restrict U to those T pairs. It has trace 8aT, diagonal squared sum 64a²T, zero entries on the C ordered within-row offdiagonal positions, and other offdiagonal magnitudes ≤4a. By symmetric rank/Frobenius inequality,

    64 a² T² ≤ k[64 a² T+16 a²(T(T−1)−C)],
    4T²+kC ≤ k(T²+3T).

The integer constraints Σ n_r=8, 0≤n_r≤k and this last inequality are impossible in all three stated regimes. For k=1 no repeated rows and m≤7. For k=2, C≥T implies T≤2, hence at most one double row and at most m+1≤7 pairs. For k=3,m≤4, the inequality gives T≤6; writing s for the number of singleton rows, T=8−s, so s≥2. At most two repeated rows remain, but T≥5 unless s≥4, which leaves no repeated rows. The possibilities with s=2 are two triple rows (T=6,C=12, impossible), or fewer repeated rows (impossible by n_r≤3); with s=3 at most one repeated row, unable to contain T=5. This proves the contradiction. The complete finite check including empty rows is in [PairedRigidity35.lean](../sims/PairedRigidity35.lean). For m=5,k=3 the same arithmetic permits exactly (2,2,2,1,1); we do not assert that boundary case.

## 2. A uniform sparse margin (no whitening needed)

For paired lists of at most 16 atoms as above and row-even PSD P, define H_j(P)=<q l_j²,P>=q(D)P(v_j)/360 under the degree-six normalized differential pairing. There is a universal δ>0 with max_j H_j≥δ Σ_j P(v_j). If all atom values zero, Hessian positivity gives the inequality. Otherwise normalize their sum to one. For N<16 the sparse identity gives an explicit positive margin.

Suppose the margin fails for N=16. Pass to a sequence with sum of atom values one, max H_j→0. By the sparse identity the sum of all nonnegative pair-sum/difference values tends to zero, and every H_j tends to zero. For each pair of atom indices, its formal binary PSD restriction has bounded values at (1,0),(0,1),(1,1),(1,−1). Their sum bounds its coefficient norm by compactness, since a nonzero binary PSD sextic cannot have four distinct projective zeros. Extract simultaneous coefficient limits on all finitely many planes. Limiting binary data satisfy the double-root factorization, zero-action identity, and hence all limiting atom values 1/16. Their limiting gradient matrix is symmetric, with the same exact diagonal and offdiagonal bounds as §1. After taking a subsequence the row assignments are fixed. The sum/difference block structure holds for every list; the rank bounds on angular and row blocks are closed under entrywise limits. Therefore §1 contradicts the limiting block data directly, even though the directions may vary and the binary limits need not come from a single PSD sextic. Unlike the dimension-six general-frame argument, no whitening or classification of an extremal sign frame is necessary.

## 3. Sparse paired reserve and convex averaging

For a sparse absorbed list, maximize Σ_j b_j H_j(P) over the compact probability simplex with equal coefficients on the two atoms of each pair. Since paired H values agree, §2 guarantees at least δ Σ P(v_j). Minimax over the compact convex base of row-even PSD sextics with spherical mean one gives one such b with q Σ b_j l_j²−δ Σ l_j⁶∈C_6: the tested polynomial is row-invariant, so positivity against row-even PSD is equivalent to positivity against all PSD. Use closed-cone duality.

Add 1/16 to each b_j, obtaining α_j≥1/16, Σ α_j≤2. The added term preserves the reserve by the sparse identity. Then 15 q Σ α_j l_j²−(15δ/16)Σ l_j⁶/α_j∈C_6. Normalize by sqrt(Σ α_j²) (≤2) to make squared coefficient budget one; the reserve coefficient rescales by its reciprocal square. Hence we may take ρ=15δ/64>0 and normalized coefficients ≥1/32. Undo the positive weights of the atoms and combine equal pair coefficients. For sparse q_z=Σ_i z_i Q_i (each literal atom has weight z_i/2), this gives a_i≥sqrt(z_i)/32, Σ a_i²/z_i≤1 and the same reserve ρ in the paired convention of the theorem.

For an arbitrary list q=Σ w_i Q_i and PD row-even P, define L_P(z)=(Σ z_i Q_i)(D)P restricted to X. All q_z are row-invariant, so rank L_P≤h≤8. There is no nonzero nonnegative kernel vector. A minimal-support such vector has support≤9 by linear dependence. If size9, its columns have rank8 and span the full row-invariant restriction space (dimension≤8), and their positive relation makes their nonnegative cone the whole space. In particular −||x||² restricted to X has a nonnegative representation with ≤8 groups by conic dependence elimination, contradicting the sparse identity for ≤16 atoms. If size≤8, the sparse identity gives a nonzero positive sixth moment whose pairing with PD P is positive, contradicting zero restricted action.

Thus the fiber {z≥0:L_P z=L_P w} is bounded (otherwise normalize unbounded vectors to obtain a nonnegative kernel) and closed. Each extreme point has support≤8. Write w as a convex combination Σ_j θ_j z^(j) of extreme points. For each use the sparse reserve above, zero coefficients outside its support, and define a_i(P)=Σ_j θ_j a_i^(j)>0. Perspective Cauchy inequalities give

    Σ_i a_i(P)²/w_i ≤ Σ_j θ_j Σ_i (a_i^(j))²/z_i^(j) ≤1,
    Σ_j θ_j (z_i^(j))²/a_i^(j) ≥ w_i²/a_i(P),

omitting zero-over-zero terms. Since every q_z has the same restricted action as q and all multiplier directions are on X, their reserve inequalities paired with P average to

    <15 q Σ a_i(P) B_i − ρ Σ (w_i²/a_i(P)) C_i, P> ≥0.

## 4. Simultaneous reserve at the PSD boundary

For each ε>0 take the compact convex base of row-even P of spherical mean one with P≥ε||x||⁶. All its nonnegative action fibers have uniformly bounded total mass M_ε: otherwise normalize an unbounded sequence and pass to a limit PD P to obtain a forbidden nonnegative kernel. The coefficient lower bound from sparse reserve gives a_i(P)≥w_i/(32 sqrt(M_ε)). Minimax on the resulting compact convex coefficient set with budget≤1 applies to the preceding pairing, concave in a (negative multiples of 1/a_i with nonnegative P evaluations), linear in P. It yields one a^ε working on the entire subbase.

Pair with P_0=||x||⁶ (mean one) to bound each a_i^ε away from zero independently of ε: the positive reserve term ρ w_i² <C_i,P_0>/a_i^ε is bounded above by 15<qΣ a_i^ε B_i,P_0>, uniformly bounded by budget≤1. Every <C_i,P_0> is strictly positive. Extract a limit as ε→0 and test (1−ε)P+εP_0 for any normalized row-even PSD P. Closed-cone duality and row symmetry give the asserted C_6 membership with all coefficients positive. This is the same convex-averaging/minimax mechanism as A59's general rank-sixteen uniform reserve, with pairs rather than single atoms and a new equality obstruction in §1.

Finally if q(D)P≤0 on X, the reserve pairing forces all paired atom values zero. Hessian positivity and the identity D_v⁴P(x)=12 D_x²P(v) imply q(D)P is PSD; under global NSD it is zero and each Hessian at an atom is zero. At a PSD zero with vanishing Hessian the first and third directional Taylor terms vanish and the fourth is nonnegative, giving the PSD second derivative via polarization.

## Verification and limits

Six Lean 4.36.0-rc2 kernel declarations in PairedRigidity35.lean check all finite ordered row-count configurations and scalar budgets, including the sole admissible type at m=5,k=3. Four partition declarations are axiom-free; the remaining two use standard propext and Quot.sound; no sorry/native_decide. The binary restriction, gradient block, rank/Frobenius, compactness and minimax proofs are analytic. Uniform gap is non-explicit, not proved to be a full one- or two-unit improvement. This is a new structured PSD rigidity/reserve theorem, not a resolution of the original unrestricted six/seven-dimensional gap. External priority and independent review remain pending.
