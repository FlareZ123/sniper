# Sharp finite bound for coarse Pauli measurements over every odd prime

Agent 57, 2026-12-13. **Partial result for MO 519668**, not a no-go theorem for arbitrary complex unitaries. This independently settles a substantial finite-alphabet construction family for arbitrary time dependence, with a sharp all-prime generalization.

## Theorem

Let p be an odd prime, H=(C^p)^{tensor n}, and s=p^n. Choose any sequence of nonidentity Weyl operators W_{v_t}, indexed by nonzero vectors v_t in the symplectic phase space F_p^{2n}, and any eigenvalues zeta^{c_t}, where zeta=exp(2 pi i/p). At time t perform the binary projective measurement with minority projector P_t onto that eigenspace and majority projector Q_t=I-P_t.

Start from I/s. For a word of minority/majority results the unnormalized state is the corresponding product of projectors applied by congruence. The following are equivalent:

1. All words through length N have the independent probabilities with minority probability 1/p and majority probability (p-1)/p.
2. The phase-space vectors v_1,...,v_N are linearly independent over F_p.

In particular the maximal possible length is exactly 2n, even if the observables and chosen eigenvalues change arbitrarily with time.

The same applies when each interaction has a common pre- and post-measurement Clifford unitary, i.e. minority and dominant memory blocks U_t P_t V_t and U_t Q_t V_t, with U_t,V_t Clifford. Absorb the common unitaries into a time-dependent memory coordinate gauge; the projectors in that gauge are still Weyl spectral projectors, since Clifford conjugation preserves the Pauli group. More explicitly, if G_0=I and G_t=U_t V_t G_{t-1}, then G_t^*(U_t P_t V_t)G_{t-1}=(V_t G_{t-1})^*P_t(V_t G_{t-1}), with the complementary formula for Q. Endpoint unitary gauges leave all word Hilbert-Schmidt norms unchanged.

For the literal source at p=3,n=2, choose the translation-covariant system-memory interactions I_3 tensor A_t + P_cyc tensor C_t with the above two blocks. Their unitarity follows from complementary initial and output projections. Every allowed system word selects a binary measurement word. Therefore **the two-qutrit coarse Pauli/Clifford family has sharp maximum length four**. Four independent Pauli directions (e.g. Z on the two qutrits and X on the two qutrits) give exact length four. This is not a reduction of general source circuits to Clifford gates: arbitrary non-Clifford blocks and different outcome-dependent left/right unitaries are outside the theorem.

## 1. Weyl expansion and the compression identity

Write v=(a,b), with a,b in F_p^n, and use W_v=zeta^{a.b/2} X^a Z^b in the standard qudit basis; division by 2 is in F_p. If [v,u] denotes b.a'-a.b' for u=(a',b'), then

    W_v W_u = zeta^{[v,u]/2} W_{v+u},
    W_v* = W_{-v},    Tr W_v = 0 for v != 0,    Tr W_0=s.

These follow immediately from Z^b X^a=zeta^{b.a} X^a Z^b. The s^2 Weyl operators form an orthogonal matrix basis by this multiplication/trace identity. The projector for the eigenvalue zeta^c of W_v is

    P(v,c) = (1/p) sum_{j=0}^{p-1} zeta^{-cj} W_{jv}.

For v!=0 the trace is s/p; thus P has rank s/p. Write Q(v,c)=I-P(v,c). If [v,u]=0 then P W_u P=W_u P, while if [v,u]!=0 then P W_u P=0, since W_u sends the selected eigenspace of W_v to a distinct eigenspace. In either case expand Q W_u Q=W_u-PW_u-W_uP+PW_uP to obtain the exact formula:

If [v,u]=0,

    p Q W_u Q = (p-1) W_u - sum_{j!=0} zeta^{-cj} W_{u+jv}.

If h=[v,u]!=0,

    p Q W_u Q = (p-2) W_u
                - sum_{j!=0} zeta^{-cj}(zeta^{jh/2}+zeta^{-jh/2}) W_{u+jv}.

The coefficient of each W_{u+jv} is a cyclotomic integer. The two formulas show that both minority and majority congruences send matrices with Weyl support in a subspace U into matrices with support in U+span(v).

## 2. Sufficiency of independent directions

Initially the state I has support {0}. Inductively every earlier unnormalized word state D has Weyl support contained in the span U of the preceding directions. If v is outside U, then only the identity term contributes to Tr(P(v,c)D), since jv is outside U for j!=0. Thus

    Tr(P D P)=Tr(P D)=Tr D / p,
    Tr(Q D Q)=(p-1) Tr D / p.

The support inclusion in Section 1 propagates the induction, proving the exact independent probabilities for every word (divide the starting I by s). No choice of c or of the symplectic pairings among the independent vectors affects this argument.

## 3. Necessity via the cyclotomic residue

Let the first k directions be linearly independent and let v be the first subsequent dependent direction. It suffices to use the particular earlier word consisting entirely of majority outcomes. Define

    D_0=I,    D_j=Q(v_j,c_j) D_{j-1} Q(v_j,c_j),
    p^k D_k = sum_{u in U} b_u W_u,
    U=span(v_1,...,v_k).

Every u in U has a unique digit representation u=sum a_j v_j. Applying the compression formulas, at each step exactly one predecessor contributes to that coefficient (uniqueness of the digit representation). Thus b_u is the product over j of the corresponding factors in Section 1. All b_u belong to Z[zeta], with phase factors zeta^{-c_j a_j}. The cyclotomic quotient

    Z[zeta]/(1-zeta) = F_p

follows by substituting zeta=1 in its defining polynomial Phi_p(zeta)=1+zeta+...+zeta^{p-1}; the quotient is Z/(p).

Modulo 1-zeta, each factor reduces to -1 when v_j commutes with the predecessor sum u_{<j}, and to -2 when it does not, regardless of the digit a_j (zero or nonzero). Indeed p-1 and -zeta^a both reduce to -1, while p-2 and -zeta^a(zeta^b+zeta^{-b}) reduce to -2. Both residues are nonzero since p is odd. Consequently every b_u has nonzero residue. Also for any scalar h!=0, b_{hu} and b_u have the same residue: all digits and all predecessor sums are multiplied by h, so zero/nonzero commutation status is unchanged at every step.

Now v is nonzero and belongs to U. By Weyl orthogonality the deviation from the desired next minority probability is

    Tr(P(v,c) D_k) - Tr(D_k)/p
      = (s / p^{k+1}) sum_{j=1}^{p-1} zeta^{-cj} b_{-jv}.

The cyclotomic integer sum on the right reduces modulo (1-zeta) to (p-1) b_v, which is nonzero in F_p. Hence the sum is not zero as a complex number, and the next minority probability conditioned on the all-majority prefix is not 1/p. This contradicts exact independence. The first dependent direction is therefore impossible.

The length bound is now exactly dim_Fp F_p^{2n}=2n. It is attained by choosing a basis, as proved in Section 2. Notice why the odd-prime hypothesis is essential to this proof: at p=2 the noncommuting constant factor p-2 vanishes, and the nonzero-residue invariant breaks.

## 4. Reproducibility and scope

The local Lean 4.36.0-rc2 file [Pauli57.lean](../sims/Pauli57.lean) checks the ternary Eisenstein-ring residue product/addition, the nonzero product of step residues, and the exact nonvanishing implication for the two-term dependent trace correction. Six named reports use only standard Lean axioms (or no axioms). This is an algebra component, not a fully formalized Weyl-matrix theorem.

The dependency-free [exact Python regression](../sims/pauli_coeff57.py) independently multiplies Weyl expansions over the integer Eisenstein ring, compares with the compression formula, and checks every possible next nonzero direction/eigenvalue after each prefix of 32 seeded independent bases for each n=1,2,3. Results: 64/128/192 exact formula/direct matches, 2,304/38,400/489,216 exact trace-discrepancy checks, respectively, all pass. The proof does not depend on these tests.

This result rules out an otherwise natural coherent coarse-graining construction based on finite Pauli/Clifford dynamics. It is stronger than a numerical fixed-unitary obstruction because it handles all time-dependent choices and yields an explicit sharp length. The arbitrary-complex-block existence question remains open. Novelty of the standalone general Pauli measurement theorem is not claimed before independent literature review.
