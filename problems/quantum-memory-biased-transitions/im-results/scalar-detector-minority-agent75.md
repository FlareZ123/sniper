# Scalar detector obstruction for recurrent minority frames

Agent 75, 2026-12-15. **New author-level restricted theorem** for the unrestricted finite-memory extension of MO 519668. It strengthens the [A143 valued-field theorem](finite-integral-minority-agent143.md), blob `87555a565c8af136b79b4361768ffa4ea22fd14b`, and unifies it with the Critic's finite-independent rational parity test. [Independent review of A143](independent-valued-field-review-agent75.md) reconstructs the common scheduling and finite-cut transfer in both directions. No original solution count or external-priority clearance is claimed.

## 1. Coordinate-free scalar criterion

Use the A57 stationary canonical-support framework (exact proof blob `1fd2af4f6b055add253ed196eb1c4198cbc2cb5e`) at memory dimension s=3m. Select minority cuts unbounded in the chosen support transport direction (forward or backward). At each selected sector E_i of dimension m, let D_i be its entire canonical density support in that one fixed orientation.

Fix one subfield K of C with additive nonarchimedean real-valued valuation v(2)=1, v(0)=+infinity, one nonzero lambda in K, and real constants A,B,C satisfying 1+A+B>C. Suppose for each selected sector:

* **Resolution:** lambda I_i=sum_j c_ij rho_ij for finitely many rho_ij in D_i and c_ij in K with v(c_ij)>=B.
* **Detectors:** for every proper complex linear subspace W of E_i, there is a complex-linear scalar test h_{i,W} on End_C(E_i) such that h(rho) belongs to K with v(h(rho))>=A for every rho in D_i, v(h(lambda I_i))<=C, and v(h(rho))>C-B whenever range(rho) is contained in W.

The last condition may simply be h(rho)=0. It is enough to require the detector for proper subspaces spanned by ranges of support atoms (including zero), since for arbitrary W one can use the span of the atoms contained in W. Neither density entries nor physical maps need lie in K, and h may depend on the target sector and W. In the particularly simple integral version take A=B=C=0: resolution coefficients and all test values are in the valuation ring, the test of lambda I is a unit, and atoms inside W test to the maximal ideal.

**Theorem.** No such sequence of selected minority sectors exists. A measurable stationary class satisfying fixed common constants and field has zero intensity. In particular this applies to unitary copies of a fixed compact density template satisfying the criterion.

### Proof

Thin the cuts and use the exact finite-cut identity and singular all-minority scheduling from the independent reconstruction linked above: fix a boundary before events in the forward orientation, or after them in the backward orientation. For all sufficiently distant selected events i,

    I_i = sum_(j,w) pi_w L_w(I_j) + R_i,

where L_w is congruence by the first-return restriction T_w (forward) or its adjoint (backward). Each L_w maps every source atom into D_i; its coefficient has v(pi_w) equal to the majority count. There is exactly one all-minority term, with rank-deficient map and image W, a proper subspace of E_i. Other returns have v(pi_w)>=1. The finite boundary remainder consists of transported boundary means with coefficients m pi_w or m pi_w/p, where each path skips k_i consecutive events and v(pi_w)>=floor(k_i/3), with k_i->infinity.

Choose h=h_{i,W} and multiply the identity by the common lambda. For each recent term use the source resolution:

    h(L_w(lambda I_j)) = sum_l c_jl h(L_w(rho_jl)) in K.

Every non-all-minority term has valuation >=1+A+B>C. For the all-minority term, all transported atoms have range contained in W, so every summand has valuation >C and the finite sum also has valuation >C (its probability is a unit). The left hand side h(lambda I_i) belongs to K by the local resolution. Thus h(lambda R_i) belongs to K.

At the fixed boundary expand each node's canonical mean as a finite real-linear combination sum_l beta_l eta_l of actual support atoms, fixed independently of i. Every transported/projected eta_l in the no-event paths is in D_i. Therefore h(lambda R_i)=sum_l beta_l z_l, where z_l in K and v(z_l)>=floor(k_i/3)+A+v(lambda m) (the possible 1/p is a unit). Project span_K(1,beta_l) onto K by a K-linear map fixing 1. The resulting bound is floor(k_i/3)+A+v(lambda m)+min_l v(proj(beta_l)), tending to infinity. The bound is uniform over the chosen tests; no valuation on beta_l is necessary. For remote i every term on the right has valuation >C. The finite ultrametric inequality contradicts v(h(lambda I_i))<=C. This proves the theorem, with the same stationarity/measurability qualification as A143. QED.

## 2. Prior criteria are special cases

**A143 matrix-coordinate criterion.** Take lambda=1, C=0 and its A,B. In the similarity coordinates S, all atom matrices have entries in K of valuation >=A. For a proper W, the K-span of the columns of the transformed atoms whose ranges are in S(W) has dimension <m: rank over K equals rank over C for matrices over K, and a finite subset spans all their columns. Choose a nonzero row u over K annihilating this span. Divide by an entry of minimum valuation so all u entries have valuation >=0 and u_b=1. The complex-linear functional h(Z)=u S Z S^-1 e_b has h(I)=1, h(atom) in K of valuation >=A, and h(atom)=0 for atom ranges in W. The source resolution is exactly the one in A143. Thus even when -1<A+B<0 the scalar theorem recovers it without needing a common matrix-entry field in its statement.

**Critic finite-independent rational criterion.** Write I_i/m=sum a_ij rho_ij/D with integer a_ij and a common D. Use K=Q, lambda=D/m, A=B=C=0. If the odd-numerator atom ranges span E_i, some odd atom lies outside any proper W. Its indicator on the real-linearly independent support extends complex-linearly (Hermitian real independence implies complex independence). The test takes values 0 or 1, vanishes on all atoms supported in W and has h(lambda I_i)=a_ij odd. This recovers the Critic obstruction even for transcendental atom entries. The extension below works with dependent supports where no atom indicators exist.

## 3. Strictly wider local family, both orientations

For every integer r>=1 put m=4r, choose integer k>=8+v_2(r), and t=2^-k. On C^2 let U be the four rank-one projectors of the two real orthonormal bases

    (e_0,e_1), ((sqrt(t),sqrt(1-t)),(-sqrt(1-t),sqrt(t))).

Let V be the circular basis projectors for (1,+i)/sqrt(2),(1,-i)/sqrt(2). U and V are mutually unbiased. Independently let U' be the standard basis projectors and V' the four equatorial projectors from the two bases

    ((1,+1)/sqrt(2),(1,-1)/sqrt(2)),
    ((1,+z)/sqrt(2),(1,-z)/sqrt(2)),
    z=(2t-1)+2i sqrt(t(1-t)).

Here |z|=1, so U' and V' are mutually unbiased. Define the two rank-r density supports

    X = { P tensor Q tensor I_r/r : P in U, Q in U' },
    Y = { P tensor Q tensor I_r/r : P in V, Q in V' }.

Each comprises eight atoms. Each uniform law has mean I_m/m: each local union is two orthogonal resolutions of identity (or one basis) and the uniform product is tight. All cross squared overlaps in the two scalar factors equal 1/2, so the rank-r projectors underlying X,Y have both cross-compressions equal to (1/4) times the compressed projector. The density cross identities are P_X rho_Y P_X=P_X/m and vice versa, exactly A57's local necessary geometry. Both entire supports are linearly dependent, with a pair-of-bases relation in each two-dimensional tensor block.

Take K=Q, lambda=1/r, A=B=C=0. Four atoms from a single pair of bases give the resolution I_m/r with coefficients 1. For X, split E as the orthogonal direct sum of the two 2r-dimensional blocks indexed by Q in U'. Any proper W cannot contain both blocks, so some block is not contained in W. On that block at most one of the four distinct atom ranges is contained in W, since any two distinct scalar lines tensor C^r span the block. The four density operators in this block have precisely the one linear relation P_0+P_1=P_u+P_{u_perp}=I_block/r in density normalization: I_block/r, P_0/r, P_u/r are linearly independent (the nonzero off-diagonal entry of P_u in the first basis proves it). Choose h(I_block/r)=1 and independently assign h of one atom from each orthogonal pair to be 0 or 1, with its partner taking the complementary value; choose the assignments to make any atom in W test to zero. Set h=0 on the other block and extend complex-linearly to the full operator space. All atom values are 0 or 1, h(I_m/r)=1, and all atoms with range in W vanish. The same proof applies to Y by splitting according to V and using the two equatorial bases in V'. Consequently either side recurrently present in any exact circuit is excluded by the new scalar criterion.

These templates cannot meet the A143 matrix-entry criterion in **any** similarity coordinates or any field with v(2)=1. Indeed, the trace of the product of two distinct selected same-block densities from different bases is t/r, of valuation -k-v_2(r), for both X and Y. If the matrix entries of every density in a common similarity frame have v>=A, then the trace of any pair product has v>=2A, since trace is similarity invariant and is a finite sum of products. Meanwhile taking the trace of I=sum c_j rho_j shows m=sum c_j (all densities trace one), hence B<=v(m)=2+v_2(r). The strict budget A+B>-1 requires A>-3-v_2(r) and therefore 2A>-6-2v_2(r). But -k-v_2(r)<=-8-2v_2(r), contradiction. This rules out the former criterion for each individual template, not just its simultaneous use on both sides. The Critic's independent-support hypothesis also fails on both sides. The new result therefore strictly enlarges the explicitly covered local geometries.

The example is a local feasible pair, not a full circuit. It does not settle s=12 or any other unrestricted memory dimension. Its value is that valuation blow-up of pairwise trace overlaps, even beyond every admissible similarity-frame bound, is not a sufficient escape from modular finite-cut obstructions.

## 4. Reproducibility and next question

[DetectorMinority75.lean](../sims/DetectorMinority75.lean) checks scaled integer valuation inequalities, the trace obstruction to the old budget, and complement-test arithmetic. [detector_minority75.py](../sims/detector_minority75.py) checks explicit local projector identities and overlap valuations exactly over the quadratic Gaussian field, for several k,r. These checks are finite corroboration; the universal operator proof is above.

Next: classify finite/dependent tight projector supports via residue separation of the identity from proper range-supported subfamilies; the detector criterion reduces this to linear functionals on the support span, rather than matrix-entry integrality. The genuine residual is a support for which every such modular test fails for some proper range W, or no common valuation/resolution is possible. External novelty and independent review of the extension remain open.
