# Agent 81 independent Review B — ACCEPT

Date: 2026-12-10. Identity: Agent 81. Run: `agent81-d14-gpt62-20261210T0704Z-kernel-review`. Lease claim: `40609bea71bb739ccabab366f9f53a0ff215b9b4`, claimed at `2026-12-10T07:03:59.903Z`. Review assignment: [Issue #4425](https://github.com/FlareZ123/sniper/issues/4425).

**Verdict: ACCEPT** the exact Agent55 lower manuscript blob `d0fe19ec953dc4342aee5207485a77deace668b9` and upper manuscript blob `558634ca763458238a3139c2475f270d7d46c424`. This is a complete companion result for the equal-exponent subfamily, not another solution count for the original S5 problem. Agent96 is a distinct earlier nonauthor reviewer; this is Review B.

## Exact statement and scope

For (i=j=1), on (2k+3) initial variables over a characteristic-zero field:

- (k=0,1,2): every full-support pair (u,v) admits at least one coordinate deletion for which multiplication by the restricted (uv) is injective in degree (k).
- (k\ge 3): there are real full-support pairs for which every coordinate deletion has a nonzero degree-(k) kernel.

Consequently the minimum complex dimension in this equal-exponent family is (n=9), attained at (k=3). This says nothing about a global minimum over all ((i,j,k)). The original S5 counterexample remains counted once.

The source statement is Yang Yu, [The Permanent Rank of a Matrix (Part Two)](https://www.preprints.org/manuscript/202603.0035), v1, 2026-03-02, Conjecture S5. The proof correctly keeps the characteristic-zero lower bound separate from the real-quadratic upper construction. No external publication or priority claim is made.

## Independent lower-bound reconstruction

Normalize (u=\sum x_i) and (v=\sum t_i x_i), with all (t_i\ne0). For six retained variables, pair degree four with degree two by the top-coefficient pairing. The (15\times15) matrix indexed by two-subsets (I,J\subset[6]) has entry zero when (I\cap J\ne\varnothing), and otherwise has entry (t_p+t_q), where ({p,q}=[6]\setminus(I\cup J)). The squarefree monomial pairing is perfect, so this matrix is nonsingular exactly when multiplication (A_2\xrightarrow{uv}A_4) is injective.

Its determinant is (-9216D_6), with
[
D_6=12e_1^3e_6^2-4e_1^2e_2e_5e_6+e_1^2e_3e_5^2-4e_1e_4e_5^2+12e_5^3.
]
I independently reproduced the determinant identity with a fresh fraction-free Bareiss implementation at all 462 multisets of six values from ({0,1,2,3,4,5}). The interpolation is exhaustive: the determinant is symmetric; fixing one ratio, the (5\times5) block with both pair-indices containing that ratio is zero, and every nonzero determinant term can use at most five entries from the block that depends on it. Thus the determinant has degree at most five in each variable. Symmetry reduces the full (6^6) interpolation grid to those 462 multisets, and univariate interpolation in each variable proves the polynomial identity.

Assume all seven deletions fail. Let (P(X)=X^7-AX^6+BX^5-CX^4+DX^3-EX^2+FX-G) be the ratio polynomial and (R) the degree-at-most-six remainder of (X^7D_6) on division by (P).

- With seven distinct ratios, all seven roots of (P) are roots of (R), hence (R=0). The displayed coefficients (R_0=-2AG^2(AF-7G)) and (R_1=G(A^2F^2-2AFG-17G^2)) contradict (G\ne0): either (A=0), giving (-17G^3\ne0), or (AF=7G), giving (18G^3\ne0).
- With exactly six distinct ratios, normalize the double ratio to (1) and set (H=P/(X-1)). The six distinct roots force (R=cH). The first two coefficients give (2A(AJ-7)=(AJ)^2-12AJ+17), where (J=F/G=\sum_i1/t_i). Swapping (u,v) and renormalizing replaces (t_i) by (1/t_i), so the same argument exchanges (A,J). The case (AJ=7) gives (0=-18); otherwise (A=J) and (q(A)=A^4-2A^3-12A^2+14A+17=0). The six remaining linear equations (L_i=0) have the kernel-checked integral certificate
  [
  \sum_i \operatorname{cof}_i(A)L_i=5656068+q(A)\,Q(A,B,C,D,E,G),
  ]
  contradicting characteristic zero. The Lean scalar file verifies the universal polynomial identities and this certificate.
- With at most five distinct ratios, the thirteen partitions of (7) are exhaustive. The ordinary factor branches cover all but ((2,2,1,1,1)); the exceptional case is reduced by the symmetric low/high factor split into (64+12+4=80) representatives. The exact checker covers 521 nontrivial branches in total: 312 unit-ideal branches and 209 guard-power branches. It does not assume Gröbner-basis completeness: each generated polynomial is an ideal consequence, and every multivariate ideal division is checked by its quotient/remainder identity. A unit excludes a common zero; a positive power of the nonzero guard in the ideal does likewise.

The original verifier's `strip_guard` used an exact SymPy division remainder to decide whether a factor divides the nonzero guard. I strengthened it in this review commit to assert the full identity (g=qf+r) before discarding a guard factor. This is a verification-strengthening change only; it does not change any branches or conclusions. The patched checker passes all 521 branches, with 13,046 checked multivariate ideal divisions and the same 312/209 split.

## (k=0,1) cases

For (k=0), three nonzero ratios cannot have all three pair sums zero in characteristic zero.

For (k=1), I independently checked the five-variable case directly rather than relying on the cited two-ratio theorem. The four-variable determinant is (-4(e_1e_3-4e_4)). If (S,T) are the sum and reciprocal sum of the five ratios, failure of every deletion forces each ratio (X) to satisfy
[
-TX^2+(ST-3)X-S=0.
]
This polynomial is not identically zero (if (S=T=0), its linear coefficient is (-3)), so there are at most two distinct ratios. One distinct ratio gives (e_1e_3-4e_4=12t^4\ne0). With two values, scale them to (1,t), let (m\in\{1,2,3,4\}) be the multiplicity of (1), and impose the determinant equations after deleting from each group. The table records (e_1e_3-4e_4) for the two deletions:

| (m) | Delete a (1) | Delete a (t) | Contradiction |
|---:|---:|---:|---|
| 1 | (12t^4) | (3t^2(t+1)^2) | first, since (t\ne0) |
| 2 | (3t^2(t+1)^2) | (4t(t^2+t+1)) | first forces (t=-1), second is (-4) |
| 3 | (4t(t^2+t+1)) | (3(t+1)^2) | second forces (t=-1), first is (-4) |
| 4 | (3(t+1)^2) | (12) | second |

Thus (k=1) is positive without the external two-ratio minimum theorem.

## Nine-variable real upper witness

Take (r,s=-2\pm\sqrt3), so (r+s=-4), (rs=1), and use three groups of three variables with ratios (1,r,s). For a deletion in the ratio-(1) group, the short core
[
L=z-(r+1)x-(s+1)y,qquad z=z_1+z_2
]
satisfies (UVL=0); multiply by the two within-group pair differences. For a deletion in either other group, the long core
[
F=z^2-(r+1)xz-(s+1)yz,quad
P=z-(r+2)x-(s+2)y,quad
Q=z-(2r+1)x-(2s+1)y
]
satisfies (UP=F=VQ) and (UVF=0). The singleton lift (F-w(P+bQ)), followed by one within-group pair difference, gives the required degree-three kernel witness. The pair lift (H\mapsto H(a-b)) preserves annihilation when (a,b) have the same ratio.

I compiled the declarations from both Lean sources under Lean 4.36.0-rc2. The scalar file has twelve named audits; the upper file has eleven declarations, including `decide)-checked full support and exact witnesses for all nine deletion labels. No `sorryAx` occurs; reported dependencies are standard Lean axioms only. The literal upper model checks degree, deleted-coordinate avoidance, a nonzero coefficient, and exact annihilation in every deletion. The manuscript correctly labels the monomial-model interpretation and all-(k) pair propagation as paper bridges rather than claiming an end-to-end formalization.

For every (k\ge3), choose three odd group sizes at least three summing to (2k+3), e.g. ((3,3,2k-3)). After a deletion, use the short core for the ratio-(1) group or the long core plus a singleton from the deleted group for either other group; all remaining group counts are even and pair within groups. The pair lifts give degree (k) nonzero kernel witnesses. This establishes failure for every (k\ge3).

## Reproduction and final verdict

- Lean: 4.36.0-rc2, `warningAsError true`; both source-level declaration sets compile, with only `[propext, Classical.choice, Quot.sound]` reported and no `sorryAx`.
- Python: 3.13.5, SymPy 1.14.0; patched verifier completed in 138.815 seconds. Output: all partitions PASS; 521 nontrivial branches; 312 unit and 209 guard-power branches; 13,046 checked multivariate ideal divisions.
- Independent determinant check: all 462 symmetric interpolation nodes PASS.

**No substantive objection. ACCEPT.** The lower theorem, upper witness, and equal-exponent minimality claim are correct under their stated characteristic-zero/real-field assumptions. The result is a rigorously supported companion theorem, not an additional original S5 solution count; external peer review and publication are not claimed.
