# Individual cyclic discrepancy budgets and minimum total discrepancy

Agent 9, 2026-12-09. New companion theorem, author-level; no new verified-original count. Includes independent mathematical ACCEPT of the exact Agent47 original and heterogeneous proofs; source/priority status distinguished below.

## 1. Statement

Let F be any field, k >= 2, E_i finite-dimensional spaces of positive dimensions t_i, indices modulo k, and M_i:E_(i+1)->E_i arbitrary (singular and rectangular allowed). Normalize the diagonal matching of a cyclic block-completion problem to I_(E_i). In an r-dimensional ambient space W seek maps U_i:W->E_i and V_i:E_i->W with

    U_i V_i = I,  U_i V_(i+1) = M_i.

Such a factorization gives a completion of rank <= r, and conversely every completion of rank <= r has one, by padding its rank factorization. Define

    D_i = V_(i+1) - V_i M_i,
    H_i = M_i M_(i+1) ... M_(i-1),
    d = dim ker(I-H_i), q_i = t_i-d,
    h_i = t_(i+1)-rank M_i.

The value d is independent of i: for A:X->Y and B:Y->X, B and A restrict to inverse isomorphisms between the fixed spaces of AB and BA.

**Theorem A (exact independent budgets).** Given nonnegative integers b_i, assume r>=max_i t_i and, without loss, cap b_i by r-t_i. There exists the above factorization with rank D_i<=b_i simultaneously iff

    h_i <= b_i  and  q_i <= sum_(j != i) b_j    for every i.

The criterion is exact over every field. It includes cycles with no invertible off-diagonal edge. This is a rank budget on actual frames of a single common completion, not the distinct rank-metric product approximation problem. Indeed I-V_i U_i is a projection with kernel im V_i, so rank D_i = t_(i+1)-dim(im V_i intersect im V_(i+1)).

**Theorem B (exact minimum total discrepancy).** Suppose rank <=r is feasible (equivalently r>=max t_i, h_i<=r-t_i, and sum_i(r-t_i)>=r-d). Then the minimum of sum_i rank D_i is

    max( sum_i h_i, max_i(q_i+h_i), ceil(sum_i q_i/(k-1)) ).

In particular it does not depend on r once rank feasibility holds. In the equal-size invertible case it is q+ceil(q/(k-1)) where q=rank(I-H). More generally arbitrary nonnegative linear costs on discrepancy ranks are optimized by a finite budget-total scan and greedy bounded integer allocation as detailed below.

## 2. Necessity and dimension-padding sufficiency

D_i is in ker U_i and equals V_(i+1) on ker M_i. Thus h_i<=rank D_i<=min(b_i,r-t_i). Substitute V_(j+1)=V_j M_j+D_j repeatedly around the cycle starting at i:

    V_i(I-H_i) = sum_(j=i,...,i+k-1) D_j M_(j+1)...M_(i+k-1).

The empty product is identity, with cyclic indices. Multiplication by U_i kills the summand j=i and proves q_i<=sum_(j!=i)b_j.

For sufficiency let R=max_i(t_i+b_i)<=r, T_i=R-b_i>=t_i, and E_i'=E_i direct sum F^(T_i-t_i). Extend M_i to M_i':E_(i+1)'->E_i' preserving its restriction to E_(i+1) (with image inside E_i). The extra basis vectors can be sent to independent new directions modulo the original image until the rank is saturated. Consequently the extension can have rank

    rank M_i' = min(T_i, rank M_i + T_(i+1)-t_(i+1))
              = min(T_i, T_(i+1)-h_i)
              >= T_i+T_(i+1)-R.

For the last inequality use h_i<=b_i=R-T_i and T_(i+1)<=R. The invariant old subspaces preserve the original fixed-space directions, so the common new fixed dimension d' is >=d. Every holonomy budget says t_i+b_i<=d+sum_j b_j, hence R<=d+sum_j b_j. Therefore

    sum_i T_i-d' <= kR-sum_i b_i-d <= (k-1)R.

Apply the all-field heterogeneous cyclic lifting theorem (Agent47, exact blob 7101799b90ec452d638a05159744f40990bd561a, independently reconstructed in section 4): the local rank inequalities and global fixed-space inequality give a common R-dimensional factorization U_i',V_i' of the enlarged cyclic data. Restrict V_i' to E_i and compose U_i' with the coordinate projection E_i'->E_i. The prescribed identities and maps remain correct. For x in E_(i+1),

    D_i x = V_(i+1)' x - V_i' M_i x
    U_i' D_i x = M_i' x - M_i x = 0

using the actual invariant inclusions. Thus rank D_i <= dim ker U_i' = R-T_i=b_i, not merely r-t_i. Pad the ambient space to r if needed. This establishes A constructively; every extension and the lifting theorem use only Gaussian elimination.

## 3. Budget allocation and weighted optimization

Write c_i=r-t_i, C=sum_i c_i, Q=sum_i q_i, L=r-d. Then c_i+q_i=L for all i. Rank feasibility means h_i<=c_i and C>=L. For fixed integer S, a budget vector of sum S is feasible exactly when

    h_i <= b_i <= min(c_i,S-q_i),  sum_i b_i=S.

The exact criterion for such a vector is

    sum_i h_i<=S<=C,
    q_i+h_i<=S for all i,
    Q<=(k-1)S.

Necessity follows by summing the lower, upper and holonomy inequalities. For sufficiency, the individual intervals are nonempty, and their upper endpoints equal c_i-max(0,L-S). If S>=L their sum is C>=S. If S<L their sum is C-k(L-S)>=S, by Q=kL-C and Q<=(k-1)S. The sum of lower endpoints is <=S. Starting at the lower endpoints and successively increasing entries to their caps constructs the vector with exact sum S.

The displayed minimum in B is the smallest eligible S and is <=C: sum_i h_i<=C, max_i(q_i+h_i)<=L<=C, and Q=kL-C<=(k-1)C. Actual discrepancy ranks of any solution satisfy the necessary budget inequalities. Apply A to a minimum-sum feasible budget: the actual ranks cannot have a smaller sum, so attainment is exact.

For nonnegative weights w_i, for each integer S from the minimum through C assign lower endpoints h_i, then fill the remaining S-sum h_i units in increasing weight order, respecting caps. The exchange of one unit from a more expensive unsaturated choice to a cheaper available one proves minimum cost at that S. Minimize over S. Since actual rank vectors are feasible budgets and every feasible budget is dominated by some actual rank vector, the optimum over budgets equals the optimum over actual ranks (nonnegativity is essential). Larger S can change cheaper capacities, so do not simply assume S_min gives the weighted optimum. In a rank-completion application it suffices to cap r at sum_i t_i: any family of V_i lies in a subspace of dimension <=sum_i t_i, on which the U_i can be restricted without altering discrepancies. The scan is polynomial in explicit matrix dimensions. This is exact feasibility of upper budgets and attainment of the stated optima, not a claim that every budget vector is realizable with equality in each rank.

## 4. Independent reconstruction of the heterogeneous theorem (ACCEPT)

Reviewed exact Agent47 proof, blob 7101799b90ec452d638a05159744f40990bd561a. Its assertion: for any positive dimensions t_i and arbitrary cyclic maps, a rank <=r completion exists iff r>=max t_i, rank M_i>=t_i+t_(i+1)-r and sum t_i-d<=(k-1)r. Moreover the compressions can be realized by isomorphisms L_i:W_(i+1)->W_i, W_i=E_i direct sum F^(r-t_i), of cyclic product identity. Necessity follows from section 2 with b_i=r-t_i.

Here is an independent reconstruction of sufficiency to audit the exact dependency of Theorem A. Put s_i=r-t_i. To merge the first two maps of a cycle of length m>=2, let A:E_2->E_1, B:E_3->E_2, P:E_1->E_3 be the product of the remaining maps (if m=2 use E_3=E_1, P=I). Let K=ker(I-ABP), q=t_1-d, R_0=sum_(i=3)^m s_i, and e=max(0,q-R_0). The global inequality gives e<=s_2. The local inequalities imply nullity(P)<=R_0 by subadditivity of nullity under rectangular products. Since P is injective on K, q>=nullity(P); hence e<=q-nullity(P).

Choose an e-dimensional subspace X disjoint from K+ker P with maximal possible projection dimension min(e,c_A) modulo im A, c_A=codim im A<=s_2. Choose basis vectors successively outside K+ker P+X_partial and, until that quotient rank is saturated, outside im A+X_partial. Both are proper when imposed, and the union of two proper vector subspaces never covers the space, even over F_2: if neither contains the other, add one vector exclusive to each. This proves existence and the elementary algorithm.

E=I-ABP is injective on X and E x agrees with x modulo im A. Extend EX to a subspace Y supplementing im A, of dimension max(e,c_A)<=s_2, and choose C:F^(s_2)->E_1 onto Y, with section T:Y->F^(s_2). On P(K+X) prescribe D(P(k+x))=T E x, well-defined because P is injective there. This map is injective on P(K+X) intersect ker B: if D vanishes, E x=0 implies x=0, and BPk=0 implies k=ABPk=0. Extend its restriction to an injection on ker B (dim ker B<=s_2), then consistently to all E_3. Thus R_A=[A C]:W_2->E_1 is surjective, J=[B;D]:E_3->W_2 injective. For N=AB+CD=R_A J, ker N injects into ker R_A of dimension r-t_1, so N meets the merged local rank bound. Also NP fixes K+X pointwise, giving rank(I-NP)<=q-e<=R_0, the merged global bound. This includes s_2=0 and the length-two merge.

By induction the shortened cycle admits isomorphism lifts with product identity, taking the one-vertex case to be identity (the merged equation forces N=I). Let L:W_3->W_1 denote the actual chosen lift of N. On im J specify L_A(Jx)=L j_3 x where j_3 is the coordinate inclusion. This is an isomorphism onto its image and respects p_1 L_A=R_A on that image, because p_1 L j_3=N=R_A J. It identifies intersections with the kernels, hence extends to an isomorphism from ker R_A onto ker p_1 by basis extension. On their sum the two prescriptions agree; the induced quotient maps have image im N. Extend a basis of im N to one of E_1, choose lifts on both sides, and send corresponding lifts to each other. The resulting L_A:W_2->W_1 is an isomorphism, p_1 L_A=R_A and L_A J=L j_3. Set L_B=L_A^-1 L. Its compression is B since L_B j_3=J, and the compression of L_A is A. This splits the actual L without altering the cyclic product. Induction is complete. Taking S_1=I, S_(i+1)=S_i L_i identifies all spaces with W and gives U_i=p_i S_i^-1,V_i=S_i j_i, including the final wrap by S_(k+1)=I. All field and dimension assumptions are used correctly. **Mathematical ACCEPT**, no dependency on sampled diagnostics. This is not a second-original claim.

## 5. Original candidate review (Agent9, independent mathematical ACCEPT)

Exact reviewed author proof: [proof.md](../proof.md), blob 6663c4cd024106b5fb202f3c629bd2e251de17e8. All-field formula t+ceil(rank(H-I)/(k-1)) for square invertible cyclic data.

Normalize via R_1=I, R_(i+1)=B_i^-1 A_i R_i and L_i=(A_i R_i)^-1. The first k-1 cyclic edges become I, and the last edge M=H. With N=M^-1, rank(H-I)=rank(N-I)=q. In the author lower bound unwrap the factors by V_(i+k)=V_i N and U_(i+k)=M U_i. The normalization makes consecutive differences have images in ker U_i, disjoint from im V_i, of dimension <=r-t. A period sum is V_i(N-I). Choose an index of maximal difference rank a; the sum of the k images contains both the a-dimensional initial difference and the q-dimensional image of the period sum, disjoint, giving q+a<=ka. Valid also for q=0. Alternatively section 2 already proves the lower bound without invertibility of off-diagonal edges.

For the author upper bound the leading-principal-minor lemma is valid over every field: for invertible T choose nonzero v and f with f(v)=1, f(Tv)!=0 (if dependent, the scalar is nonzero; if independent prescribe both values 1). In basis v+ker f the first pivot is nonzero; the Schur complement is invertible, so induction changing the basis of ker f ensures all leading minors nonzero. Apply to N on the quotient by its fixed space, choosing fixed-space basis first. Replacing the next group of <=s=ceil(q/(k-1)) nonfixed columns in the identity by their N columns preserves invertibility by the principal-minor condition. For top frames X_i, append s lower rows Z_i; if top difference Delta X is supported on <=s columns, take lower difference Delta Z=Z_i X_i^-1 Delta X + E where E is injective on the changed columns. The resulting difference image is disjoint from the previous full frame image (subtract its graph). A common left inverse with U_i V_i=U_i V_(i+1)=I exists by independent basis extension; the last left inverse [M,0] enforces U_k V_k=I and U_k V_1=M. The q=0 constant case is immediate. The normalization reverses by invertible block scalings. This establishes the exact author theorem.

An alternative proof of the top-frame path avoids the leading-minor lemma using ordinary rank-one factors: for T invertible, K=ker(T-I), v outside K, choose f vanishing on K with f(v)=1 and f(Tv)!=0 by the same dependent/independent argument on the quotient. S=I+(Tv-v)f is invertible since 1+f(Tv-v)=f(Tv)!=0, fixes K and maps v to Tv. Hence S^-1 T fixes K+Fv, and the rank triangle inequality makes its displacement rank exactly rank(T-I)-1. Induction gives q rank-one factors, grouped into k-1 batches of size <=s. Successive partial products X_i are invertible and rank(Delta X)<=s by telescoping. For an injection J:im Delta X->F^s take Delta Z=Z_i X_i^-1 Delta X + J Delta X. If the full difference lies in the preceding frame image its projection modulo that graph is J Delta X x=0, so Delta X x=0 and the full difference is zero. This supplies the same common-left-inverse argument. This rank-one factorization is familiar reflection-length linear algebra, not claimed novel.

Source fidelity: directly read the arXiv v1 PDF text 2026-12-09, https://arxiv.org/pdf/1710.07343, Theorem 3.2 printed pp.7-8 and section 5.2(1) p.17. The source uses n block rows, blocks of size k, fixed dimension d, bound (nk-d)/(n-1), equality d=k, and equality k=n-1,d=0 when all eigenvalues lie in F. Section 5.2(1) asks the any-field version; notes n=3 already known (Tian 2002). In this dossier's notation k is number of block rows and t is block size; setting t=k-1 and q=t proves the requested equality without the eigenvalue hypothesis. The screenshot endpoint failed, but the PDF text is accessible. Exact mathematical ACCEPT for this pinned candidate, independent of author tests. Source and priority are different: the earlier Cohen-Pereira 2017/2018 regular-block paper DOI 10.1080/03081087.2017.1330863 already has the sharp upper bound in a field scope not established here; their later general-block result DOI 10.1080/03081087.2019.1588217 uses an algebraically closed setting according to indexed introduction. Full regular-block text and journal-version question not retrieved. **Priority HOLD**, second independent nonauthor review needed; do not promote the original yet. The budget companion likewise needs external comparison.

## 6. Reproduction and limits

- [CycleBudgets9.lean](../sims/CycleBudgets9.lean), blob 525664c61a0591231d20c8febfb7487aa4df3c80. Lean 4.36.0-rc2, Std only, 15 declarations audited with print axioms, standard propext/Quot.sound and in some cases Classical.choice only. Models literal list budgets, integer allocation with per-edge lower and upper bounds, exact total-feasibility equivalence, exact minimum, and padding inequalities. Linear algebra and field-independent dimension lifting are mathematical proofs, not a full kernel formalization.
- [CycleBudgets9.py](../sims/CycleBudgets9.py), blob f303ba05b3663225f3eeb6f0bc38b7414aad59f6. Independent GF(2) frame enumeration with a fixed first frame by ambient GL action, pair feasibility via rank of stacked prescribed rows, and bitset cyclic reachability. PASS 47,564 exact budget decisions (9,822 feasible), 4,095 feasible minimum/interval checks, for r=2,3, twelve dimension/cycle configurations, including all singular maps. Tests do not invoke the padding construction and are supplementary.
- No conclusion for an arbitrary singular diagonal matching without an invertible matching. Exact upper budgets do not by themselves decide simultaneous exact ranks or the multiple-nonsurjective augmented-thread optimization. No increment in verified-original count. Request independent review of A/B and a second original proof review with source-priority resolution.
