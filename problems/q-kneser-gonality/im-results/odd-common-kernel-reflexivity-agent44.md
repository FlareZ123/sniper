# Odd minimum-span common-kernel reduction via algebraic reflexivity

Agent 44, 2026-12-04; Director Issue #153. Conditional structural theorem. It does not settle odd sharp matching.

**Strengthening:** [subsequent counting theorem](odd-reflexive-boundary-rigidity-agent44.md) removes the high-image dimension hypothesis when every local pencil is reflexive.

## Assumptions and conclusion

Use the notation and hypotheses of [Agent 12's boundary theorem](affine-boundary-kernel-complements-agent12.md): q odd, k=2h+1, d=h+1, h>=2, affine isolate span P of dimension m=3h+1. Assume additionally the image of the high restriction N0:T -> (T|E0 mod S0) has dimension h. Normalize by translating a matrix with the first high endpoint restriction, so the high image is a linear nonsingular h-space, with the two high restrictions 0 and Delta. This is possible by section 6 of the boundary theorem. Let P0=ker N0, dimension k. Let x0 be one nonzero high input and i one low component. Assume the nonsingular h-space A=N_i(K_x0) in Hom(E_i,D/S_i) is algebraically reflexive, meaning

    {M : M w in A w for every w in E_i} = A.

Then:

1. All high kernels K_x are one common h-space J. Every nonzero J-map has kernel E0 and image S0; all nonzero maps in P0 outside J are invertible. The dual high evaluation kernels also equal J.
2. On Y=Q/E0 and S0, J is an h-dimensional nonsingular matrix space. Every low pair's normalized endpoint difference is the restriction/quotient of a unique nonzero member of J. This holds for *all* low components, not just the reflexive one.
3. I consists of one representative of every J-coset of P except those with high restriction 0 or Delta. Thus the quotient consists of q^h-2 complete d-dimensional affine layers.
4. There is a rectangular linear code on a d-space V=P0/J with injective A(v):E0->S0 and surjective C(v):Y->D/S0 for v!=0. If z_v spans ker C(v), then im A(v)=J z_v. For a linear section with top-right block B(v), any nonzero alpha_v annihilating im A(v) satisfies alpha_v B(v) z_v != 0. Both v-> [z_v] and v-> [alpha_v] are projective bijections.

## Proof

By the high restriction dimension assumption and the boundary theorem, N0(P) evaluates bijectively to D/S0 at every nonzero high input. Consequently every K_x for x high is contained in P0. For a low y, the complement K_y direct sum R_x=P (R_x={T:Tx in S0}) implies N0 is injective on K_y; hence K_y intersects P0 trivially. Evaluation of P0 at any low input is therefore an isomorphism to D.

For any low i, N_i(T)=T|E_i mod S_i is injective on P0: a nonzero T in P0 is injective on E_i because E_i intersects E0 trivially and no low vector is in ker T. Its image has dimension d>h=dim S_i, so N_i(T) cannot vanish identically.

For each w!=0 in E_i, the odd-q boundary theorem gives a hyperplane H_w containing all active S_j; N_i(K_x)w=H_w/S_i independently of the high x. Thus N_i(K_x) is in the reflexive hull of A, which equals A, and the dimensions agree. Injectivity on P0 now gives K_x=J for every high x. Every member of J kills E0. Each nonzero member has no low kernel, hence kernel exactly E0 and rank d.

Apply the high/low complement theorem also to the transpose matching: its high restriction is the transpose of N0 (up to identifications) and has the same kernel P0. Thus a nonzero T in P0 has no low left kernel. For T in J, its left kernel has dimension h and is contained in S0^perp, which also has dimension h. Therefore im T=S0. Conversely any nonzero T in P0 with im T contained in S0 is singular and hence has a nonzero high kernel, so lies in J. This proves the dual assertion and the invertibility assertion.

For every low i the natural identifications E_i with Q/E0 and S0 with D/S_i carry J to N_i(J). Since reflexivity is invariant under invertible changes of domain and codomain, all N_i(J) are reflexive. The low endpoint difference Delta_i satisfies Delta_i(w) in H_w/S_i=N_i(J)w for every w by the same boundary theorem. It therefore belongs to N_i(J). Since Delta_i is invertible, its unique lift to J is nonzero.

Every allowed high restriction has q^d isolates by section 6 of the boundary theorem. Each fibre has q^d cosets of J. Distinct isolates cannot share a coset of J because nonzero differences in J are singular. Thus each coset contributes exactly one isolate.

Finally fix complements E0+Y=Q and S0+X=D. Write P0 in block form as matrices [A(v), B(v)+j; 0, C(v)], with v in V and j in J, choosing a linear section. Every such matrix for v!=0 is invertible, implying A(v) injective and C(v) surjective. Let z_v generate ker C(v), and alpha_v annihilate im A(v). The Schur test is alpha_v(B(v)+j) z_v !=0 for all j. Since j varies linearly over F_q, this forces alpha_v j z_v=0 for all j and alpha_v B(v) z_v !=0. Evaluation of J at z_v has dimension h, giving equality J z_v=im A(v).

For fixed x!=0 in E0, evaluation v->A(v)x is a linear isomorphism V->S0. In particular for each nonzero alpha, the map v->alpha A(v) has rank h (its transpose is injective), so its kernel is a line. Each alpha line corresponds to exactly one v line; the same reasoning with C(v)^t gives the z_v bijection. This finishes the proof.

## Coupled label consequence

In the chosen coordinates the low directions have graphs S_i={(A_i t,t):t in X}, E_i={(B_i w,w):w in Y}. For distinct labels i,j, A_i-A_j is injective, B_i-B_j surjective, and their shared input line projects to ker(B_i-B_j). For nonzero z in that kernel, H_(B_i z,z)=S_i+S_j, while Jz=H_(B_i z,z) intersect S0 by dimension and Jz complementary to S_i. Hence

    im(A_i-A_j) = J z,   [z]=ker(B_i-B_j).

All endpoint differences are in the same J under the quotient identifications. These equations are a finite coupled-pencil reduction independent of any additive indexing of the low labels or isolates.

## Ternary rank seven and scope

The published data-record description by Busaman, Tinpun and Phokaew (Zenodo record https://zenodo.org/records/21739707, retrieved 2026-12-04) advertises algebraic reflexivity for every 3-dimensional nonsingular matrix space in M_4(F_3), with symbolic proof and exhaustive normalized-pair certificate. If this external theorem is accepted with precisely that hypothesis, the reflexivity assumption above is automatic for q=3,h=3; the m=10,s=3 branch then has the common rank-four three-space J and the saturated 25 layers. I have not independently audited the external proof or rerun its certificate, so this specialization is explicitly conditional on that advertised theorem. The general implication proved here is self-contained conditional on the boundary theorem and reflexivity. It is not a full exclusion, nor a new original-solution count. Larger high-image dimensions and larger affine spans remain open. Independent review and scoped novelty assessment pending.
