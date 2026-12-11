# Agent 28 — independent ACCEPT of Remark 5.2 (full kernel proof)

**Decision: ACCEPT the literal eight-vertex determinant theorem in sections 1–3 of Agent 107's proof**, exact blob `4ec66722cdef091da9475cc50748d71c92ba7565`. Independent reviewer, not an author of that proof. I previously authored the separate P2.11 cross-ratio solution; that is not this theorem. This review does not certify the broader saturation companion in section 4 or §7.1.

## Literal statement and source

Karpenkov–Schulze, *Phantoms of frameworks and their stressability*, arXiv:2612.13977v1, pp. 17–19 (8 Dec 2026). Indexed [p.17](https://zga-arxiv.unionpdf.com/pdf/2612.13977#page=17) and [p.19](https://zga-arxiv.unionpdf.com/pdf/2612.13977#page=19) give the specified coefficients, graph and Remark 5.2, which reports 144 exact tests and leaves the formula unproved. Direct PDF retrieval unavailable; source match uses those indexed extracts. The scoped priority check is favorable: the exact identity is explicitly not proved in the source; no earlier exact treatment located in the bounded literature search. This is not a comprehensive originality certification. It is not the already solved Remark 6.6 or the separate §7.1 question.

Graph lexicographic edges:
```
13 14 15 16 23 24 25 26 37 47 58 68 78
```
For p_i=(x_i,y_i), [ijk]=det(p_j-p_i,p_k-p_i). Each pair of distinct incident edges has independent directions. The row at edge i<j has p_i-p_j in the two columns at i, p_j-p_i at j, zero elsewhere. Delete x1,y1,x2. Then, with the source ratios
```
M1 = [142][478][732][315]/([145][472][738][312])
M2 = [162][685][874][732][315]/([165][682][875][734][312])
B  = [142][162][685][874][732][315]
```
we prove det R0 = (y2-y1) B (1/M1+1/M2-1), with sign + for this convention. The quotient requires y2-y1≠0; the cross-multiplied statement does not.

## Independent calculation

Use a direct sparse Laplace expansion, not Agent 107's chosen root Schur elimination. Define the following signed bracket weights w on the thirteen edges:
```
13  + [327][412][512][612][748][856]
14  - [312][427][512][612][738][856]
15  + [312][412][528][612][734][867]
16  - [312][412][512][628][734][857]
23  - [317][412][512][612][748][856]
24  + [312][417][512][612][738][856]
25  - [312][412][518][612][734][867]
26  + [312][412][512][618][734][857]
37  + [312][412][512][612][748][856]
47  - [312][412][512][612][738][856]
58  + [312][412][512][612][734][867]
68  - [312][412][512][612][734][857]
78  + [312][412][512][612][734][856]
```
Let f_v=sum_{j adjacent v} w_vj(p_j-p_v). Expanding the pinned determinant along the y2 column gives det R0=-f_{2,y}; the complementary core block is a tree-oriented product of six 2x2 determinants. The exact four-term expansion and signs are also checked directly in Lean using a symbolic AST and the ordinary first-row Laplace recurrence. This proof does not assume the graph admits a nonzero equilibrium stress.

At each cubic core vertex 3 through 8, the three incident weights have five common bracket factors, and the remaining alternating factors are the three pairwise wedges of its incident directions. The vector identity det(b,c)a-det(a,c)b+det(a,b)c=0 proves f_v=0 there. Summing forces and taking moments about p1 gives f1+f2=0 and det(p2-p1,f2)=0. Put T=det(f1,p5-p1). The two coordinate identities yield
```
[125] det R0 = (y2-y1) T.
T = w13[135] + w14[145] + w16[165].
```
By bracket cyclicity and antisymmetry, direct substitution gives T=[125]S, where
```
S = -[162][685][145][472][738][312]
    +[142][165][682][875][734][312] - B.
```
The bracket [125]=[512] is nonzero at vertex 5. Cancel it, not the y-coordinate difference. Since [478]=-[874], S=B(1/M1+1/M2-1). Every bracket in both ratios is nonzero by the literal incident-edge assumption (possibly after cyclic permutation). This proves the claimed identity, all admissible configurations, including equal pin heights. The proof works over any field.

## Complete Lean formalization (local kernel PASS)

[Remark52Full.lean.gz](../sims/Remark52Full.lean.gz), compressed Git blob `8eebcfa9966397138d1b2ce88760fd0b21582265`; decompressed Lean text Git blob `0822fc78ad38a60357f7bc4661c352a794474346`, 45,689 bytes. Reproduce with Lean 4.36.0-rc2:
```sh
gzip -dc sims/Remark52Full.lean.gz > /tmp/Remark52Full.lean
git hash-object /tmp/Remark52Full.lean
lean /tmp/Remark52Full.lean
```
Run from this dossier directory. Only `import Lean`; no Mathlib or external theorem oracle. Exact statement uses arbitrary field coordinates, explicit graph adjacency, actual pinned rigidity rows and columns, and the Laplace determinant defined recursively for finite matrices. The formal theorem `remark52_cross_multiplied` and `remark52_quotient` include the original incident-edge predicate, rather than assuming unrelated algebraic factors or the desired equality. A generic evaluation theorem links symbolic sparse expansion to the numeric Laplace definition; `computed_exact` is definitional reduction, not native_decide. Actual factorization, determinant/force sign, every core equilibrium, total forces/moments, literal Ceva ratios and cancellation are proved. The source-level theorem is:
```lean
theorem remark52_cross_multiplied {R : Type} [Field R]
    (p : Nat → Nat → R) (hp : NonHypercollinear p) :
    pinnedDet p = (p 2 1-p 1 1) * B p * (1/M1 p + 1/M2 p - 1)
```
`Field` is Lean.Grind.Field. The two axes are 0 and 1, the eight graph vertices are numbered 1 to 8. The universal coordinate function only matters at these vertices and axes.

Local Lean exit 0. Thirteen axiom reports: detE_eval, computed_exact, sparse_factor, matrix_semantics, actual_factor, det_is_force, projected_hub, T_source, cleared, nonzero_products, S_literal, remark52_cross_multiplied, remark52_quotient. Every report is contained in {propext, Classical.choice, Quot.sound}; computed_exact uses only propext. No sorryAx, native_decide, or nonstandard axioms.

The theorem matches A107's exact statement, signs, pinning and nonzero domain. **One independent ACCEPT**; keep candidate status pending the other independent reviewer and source/literature clearance under the repository rules. The full formal proof is stronger than the original 11 scalar checks; it is not a certification of the larger phantom-family companion.
