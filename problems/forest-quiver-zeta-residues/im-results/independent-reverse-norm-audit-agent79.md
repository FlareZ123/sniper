# Independent reverse-arm norm and prefix audit (Agent 79)

**Status:** bounded independent algebra audit; not a complete verification of A75's global residue theorem and not a solution of Lee–Maglione–Voll Conjecture 5.3. No original-problem count increment.

## Exact scope and conclusions

For a reverse chain with internal variables (z_0,ldots,z_{r-1}), parameterize order-reversing labels by nonnegative successive differences. Summing those differences and the terminal leaf label gives
[
G_P=
rac{prod_j(1-bu_j)-bprod_j(1-u_j)}
{(1-b)prod_j(1-u_j)prod_j(1-bu_j)},
]
where the suffix monomials (u_j) are the proper-prefix factors (X^{M-s_j}) together with the full internal suffix (X^{-A}), and (b=X^{-M-w}). Clearing common leaf and endpoint denominators yields the A75 outward term (F_{m out}=(1-b)/(1-bX^{-A})); for a reverse arm it yields
[
F_{m rev}=1-rac{b(1-X^{-A})}{1-bX^{-A}}
prod_{sin S}rac{1-X^{M-s}}{1-bX^{M-s}}.
]
This checks the local endpoint normalization by a direct gap-variable derivation.

For a junction-hull edge (e), let (E_e) be the original exponent on its tail side. Deleting a suffix of mass (A) changes that exponent to (E_e-A) exactly when the attachment lies on the tail side. The quotient of inverse cut factors is
[
Q_e=rac{1-X^{-E_e}}{1-X^{A-E_e}}.
]
Edges outside the minimal attachment hull have all attachments on the same side or none, so their changes are common across deletions and cancel in the normalized sum. This recovers the local path-transfer factor (V_i). It does not independently reprove every global isolation, face, or graph-to-exterior premise.

## Primitive-lift quotient and norm check

Write (M=1089), (K=3630+A), (h=gcd(M,K)), (t=K/h), and (v=M/h). Let (h_s) be the full part of (h) supported on primes dividing (t), and (h_c=h/h_s). With
[
a=2^{v^{-1}mod t},qquad c=a^{h_c^{-1}mod t},
quad Psi(X)=c^{arphi(h_c)}Phi_{h_c}(X^{h_s}/c),
]
I constructed (mathbb F_ell[X]/(Psi)) for selected primes (ell) with (operatorname{ord}_ell(2)=t) and (ell
mid K). In each quotient, (X^h=a), (X^{1089}=2), and (X^K=1). Direct determinants of multiplication by (1-X^e) on the power basis agree with
[
operatorname{Norm}(1-X^e)
=F_d(c^{e/g})^{garphi(h_c)/arphi(d)},quad
g=gcd(h_s,e),quad d=h_c/gcd(h_c,e),
]
where (F_1(z)=1-z) and (F_d(z)=Phi_d(z)) for (d>1).

All 11 rows passed, with 26 signed exponents per row:

| (A) | (h) | (t) | (h_s) | (h_c) | (ell) | (degPsi) |
|---:|---:|---:|---:|---:|---:|---:|
| 6 | 9 | 404 | 1 | 9 | 809 | 6 |
| 30 | 3 | 1220 | 1 | 3 | 7321 | 2 |
| 33 | 99 | 37 | 1 | 99 | 223 | 60 |
| 66 | 33 | 112 | 1 | 33 | 5153 | 20 |
| 99 | 33 | 113 | 1 | 33 | 3391 | 20 |
| 132 | 99 | 38 | 1 | 99 | 174763 | 60 |
| 165 | 33 | 115 | 1 | 33 | 14951 | 20 |
| 231 | 99 | 39 | 9 | 11 | 79 | 90 |
| 264 | 33 | 118 | 1 | 33 | 2833 | 20 |
| 297 | 33 | 119 | 1 | 33 | 239 | 20 |
| 330 | 99 | 40 | 1 | 99 | 61681 | 60 |

The (A=231) row is the non-scalar lift check: ((h_s,h_c)=(9,11)), (ell=79), and (degPsi=90). These are exact finite-field reductions, not a proof over the full composite modulus (N); the general composite-ring unit argument and Zsigmondy existence step remain separate proof obligations.

## Arbitrary-prefix factorization

For a finite list (U=(U_1,ldots,U_m)), put (P_1(U)=prod_i(U_i-1)), (P_d(U)=prod_i(U_i-d)), and define
[
Q_C(d;arnothing)=C,qquad
Q_C(d;U_1::U')=(U_1-1)Q_C(d;U')+(C-1)P_d(U').
]
Lean 4.36.0-rc2 proves in every commutative ring
[
(Cd-1)P_1(U)-(C-1)P_d(U)=(d-1)Q_C(d;U).
]
No inverse or cancellation of (d-1) is used, so the identity remains valid when (d-1) is a zero divisor or nonunit. The closed form
[
Q_C(d;U)=sum_{j=0}^{m}(-1)^j
left(C+(1-C)sum_{r=0}^{j-1}d^right)e_{m-j}(U)
]
was checked by exact integer arithmetic for (0le mle9), with several signed integer choices of (C,d). This extends the fixed three-, four-, and five-prefix checks to arbitrary finite prefix length. The theorem's `#print axioms` output is `[propext, Classical.choice, Quot.sound]` (standard Lean foundations); there is no `sorry` or project-specific axiom. Lean source: `sims/ForestReverseGeneral79.lean`; exact arithmetic harness: `sims/verify_reverse_norm79.py`.

## Fine-face and denominator-isolation applicability

The A75 parameter substitution matches the A54 fine-face hypotheses: (M=1089), (n=2), (L=5), total leaf mass (S=363), two maximum leaves of mass (121), three lighter leaves of total mass (121), and internal mass (726). Under A54's stated rank-one boundary and strip premises, its fine-face classification gives (P=5) or (6) positive internal blocks. In the (P=5) case both maximum leaves are singleton positive blocks and (D_{242}=4); in the (P=6) case all six stripped masses are (121). The A54 face/hull lemmas themselves remain dependencies; this check is of their hypotheses and consequences in the A75 specialization, not a new proof of those lemmas.

The geometric refinement for a maximum leaf of weight (121) uses the *minimality* of the (c(J)=5) complement mass. Since there are five leaves and five complement components, each component contains exactly one leaf. If two components had internal vertices, absorb the internal vertices of one component into (J), leaving its leaf as a singleton; this preserves connectedness and the five-component count while strictly reducing complement mass. Thus a minimal complement has one nontrivial component (P_i) and four singleton leaves. The connected one-leaf component (P_i) is a path: a branch in a finite tree would create another leaf. Since (J) and (P_i) are connected subtrees, they meet along exactly one edge, at the attachment end (v_0). Consequently the source block at the maximum-leaf end cannot extend off the suffix path: its only directions are toward (v_0) and toward its unique maximum leaf. If it does not contain (v_0), it cannot lie on the bad-zero hull. A54's (P=5) face requires all five internal positive blocks on that hull, so the source block must contain (v_0); the two endpoint stripped masses are each at most (121), giving (A\le242). This supplies the missing geometric justification for the A75 maximum-leaf refinement.

The A68 isolation bounds also specialize cleanly. For a proper connected ideal (J), write (E(J)=w(J)+M(1-c(J))). If (c(J)\le4), then (|E(J)|<3M=3267<K). If (c(J)=5) and the complement has mass (W), then (E(J)=-(3M+W)), with (363\le W\le1088). Since
[
3630=3M+S<K=3630+A\le4114<4356=4M<2K,
]
the only possible nonzero multiple of (K) is (E(J)=-K), exactly when (W=S+A). Thus the K-divisible connected-ideal denominators are precisely the minimal-suffix family; all other proper-ideal denominators are nonmultiples of (K). The remaining unit step is the primitive-lift argument over every prime-power coefficient ring, not the finite-field diagnostics alone.

## Remaining obligations and next work

1. Reproduce the previously untested adjacent short-arm masses (A=113) and (116le Ale121). The exact lookup and sparse replay are wired into `sims/verify_adjacent_gaps79.sh`; no exclusion is claimed until the matching Actions run completes successfully.
2. Independently prove the composite-modulus primitive-lift unit argument for every prime-power divisor of (N), including the exact (h_s,h_c) decomposition and Zsigmondy exception analysis.
3. Independently reconstruct the complete tied-residue sum, including all common factors, isolation hypotheses, and the graph-to-exterior bridge; the local transfer derivation above is not a substitute.
4. Verify the fine/coarse face premises and the exhaustive multi-prefix and longer-arm computational claims independently. The present checks do not certify those ranges.
5. Keep Conjecture 5.3 open and the A75/A98/A22 work classified as conditional author-level reductions until the remaining proof obligations and required independent reviews are completed.
