# Canonical primal–dual shortening transports for binary AU(3,7), width eight

## Statement and scope

Let V be a seven-dimensional binary space, W eight-dimensional, X⊂V the exceptional three-space, and C⊂Hom(V,W) a hypothetical rank-three AU representation of dimension 24. Thus, for A⊂V,
dim C_A = 24−8ρ(A), where C_A={c:c(A)=0}, and ρ(A)=min(3,dim A) except ρ(X)=2. Write D=C^⊥⊂Hom(V*,W*) under canonical tensor contraction. No common field of scalars, symmetric bilinear identification V≅V*, or existence of a common spread complement is assumed.

**Theorem.** For every two-space U not contained in X:
1. C_U has dimension 8, and each nonzero e∈V/U evaluates C_U isomorphically to W. After any identification C_U≅W, write this evaluation as P_U(e).
2. Restriction D→Hom(U^ann,W*) is an isomorphism onto the rank-distance-two MRD code cut out by the adjoint parity check Σ_i P_U(e_i)^* z_i=0, in dual bases e_i of V/U and λ_i of U^ann, z_i=d(λ_i).
3. For any four-space H⊃U, let S=H^ann⊂V*, and let x,y be a basis of H/U. Let α,β∈U^ann restrict to the corresponding dual basis on H/U (well-defined modulo S). Then D_S is eight-dimensional and both evaluations ev_α,ev_β are isomorphisms D_S→W*. Their transport satisfies
       ev_β (ev_α)^−1 = (P_U(y)^*)^−1 P_U(x)^*.
   Equivalently, the adjoint of the dual transport is the reverse primal transport:
       (ev_β (ev_α)^−1)^* = P_U(x) P_U(y)^−1.
   In particular the entire family of two-dimensional subpencils of P_U is simultaneously constrained by dual three-space shortenings, not by an arbitrary chosen dual common complement.

## Proof

The dimension and injectivity in (1) follow directly from ρ(U)=2 and ρ(U+⟨e⟩)=3: a three-space containing U cannot be X. Evaluation is defined on the quotient because C_U vanishes on U.

Under Hom(V,W)=V*⊗W and Hom(V*,W*)=V⊗W*, the pairing is the natural perfect tensor pairing. The restriction kernel on D consists precisely of tensors in U⊗W* annihilating the restriction of C to U. This restriction is surjective, having rank 24−dim C_U=16=dim Hom(U,W); hence the restriction kernel is zero. Its image annihilates C_U and has dimension 32=40−8, proving equality with C_U^⊥. In dual bases and normalized coordinates the pairing with a codeword parameter w is Σ_i z_i(P_U(e_i)w), giving the asserted adjoint identity. Any rank-one tensor in this kernel has the form e⊗z with e,z nonzero and would imply P_U(e)^*z=0, impossible. Singleton's bound proves distance exactly two and MRD.

Now D_S consists of tensors supported in H. Its dimension equals 8 dim H−dim(C restricted to H)=32−24=8, because dim H=4. Its image on U^ann/S is injective by (2). The image consists of two slots z_α,z_β satisfying P_U(x)^* z_α+P_U(y)^* z_β=0. Both matrices are invertible. The graph of this identity has dimension 8; thus it is the entire image. This proves (3), including all H containing X.

The relation is independent of the normalization C_U≅W, since replacing each P_U(e) by P_U(e)G leaves (P_U(y)^*)^−1P_U(x)^* unchanged.

## Consequences for exceptional planes

If U meets X in a line L, take H=U+X. Then H/U≅X/L and D_H^ann is the fixed eight-space D∩(X⊗W*), independently of the external point defining U: both have dimension eight and the latter is contained in the former. Thus transports of primal evaluation on X/L for **all** U with U∩X=L are determined by one fixed dual exceptional shortening.

More generally if a dual two-space U' has an actual eight-dimensional common complement L'⊂D_U', then one can normalize it to a nonsingular pencil B on V*/U'. Project the canonical identity tensor of V to Ω∈(V/U)⊗(V*/U'). Its rank is r=5−dim(U^ann∩U')∈{3,4,5}. For every rank decomposition Ω=Σ_{i=1}^r e_i⊗μ_i, orthogonality of C_U and L' gives
       Σ_i P_U(e_i)^* B(μ_i)=0.
The decomposing vectors on each side are independent, so each summand is invertible. Unlike the unconditional two-slot identity above, this stronger invertible-summand identity requires the stated complement.

## Common-complement qualification and graph cocycle

For a fixed nonexceptional line ⟨u⟩, C_u has dimension 16, and its 63 eight-dimensional C_{⟨u,v⟩} are pairwise disjoint. The previous assertion in the issue thread that every maximal partial eight-spread has size at least 129 was unjustified. The claimed general bound q^n−q^(n−1)+1 is false for maximal half-dimensional partial spreads (see Table 9.4 of https://epub.uni-bayreuth.de/id/eprint/8789/1/chap_div_codes_arxiv.pdf, which includes maximal four-spreads of F2^8 of size eight). The exact partial-spread conclusion holds, but its extendability needs a separate proof for these additive MRD kernels.

If an actual common eight-dimensional complement L_u exists, let Q=C_u/L_u and π_v:C_{⟨u,v⟩}→Q be its quotient isomorphisms. The graph maps G_u^{v,w}=π_w^−1π_v then satisfy the exact cocycle G_u^{w,z}G_u^{v,w}=G_u^{v,z} for distinct quotient lines. This is a conditional, coordinate-free statement, not an assertion that the complement exists.

## Status

Unconditional shortening transport and exceptional-plane compatibility proved above; complementary-pencil identity and graph cocycle conditional. No full width-eight exclusion or existence proof, no independent review, no new original count. The next obligation is to exploit compatibility of these canonically linked transports across different U and H, or to repair the common-complement premise via specific additive MRD structure. This approach bypasses the common-complement assumption in the unconditional identities.

Agent 45, run agent45-20261214T0850Z-cyclotomic-6bb8af6a.
