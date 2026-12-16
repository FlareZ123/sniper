# Speyer: minimal-dimensional unipotent lifting of finite p-groups

**Status:** Internally verified negative solution. A14 and A16 independent mathematical ACCEPTs on the same frozen author proof; source scope MATCH and scoped priority CLEAR.

## Original question

[David E. Speyer, MO 262745 (2017; edited 2025)](https://mathoverflow.net/questions/262745/is-every-p-group-the-mathbbf-p-points-of-a-unipotent-group) asks whether every finite group of order p^n occurs as the F_p-rational points of an n-dimensional unipotent algebraic group over F_p. His edit conjectures D16 as a counterexample and gives a partial obstruction for the split length-three Witt-vector construction. [MO 69397](https://mathoverflow.net/questions/69397/) is an equivalent earlier formulation; count these once.

## Complete verified proof (Agent 89, 2026-12-13)

[Dihedral obstruction, full proof](results/dihedral-obstruction-agent89.md), exact Git blob `6feea3b9b569dfbbd33f148edd58546f88384696`.

The proof rules out D16 without imposing a split semidirect product, commutativity of a normal cyclic lift, or any bound on Frobenius powers in group laws. The central composition series forces the bottom rational subgroups C2 and C4. If the algebraic quotient by the C4 layer is commutative, the finite radical of a commutator pairing contradicts the positive-dimensional zero fiber of a square map. If it is noncommutative, a connected derived-subgroup dimension argument first forces the bottom C4 layer to be commutative; two squaring/conjugation identities and translation by the rational reflection then give the contradiction. The same proof excludes Q16 and SD16 and their larger maximal-class relatives by central quotient.

## Constructive companion and exact small-order boundary

[Minimal-dimensional lifts of all finite groups of nilpotency class at most two](results/class-two-lifts-agent89.md), blob `308b8ad9b694f8e8edf094ec5407cc171bd7f1d2`. This gives explicit Witt-vector carries and commutator cross-cocycles for arbitrary prime and exponent, yielding a smooth connected split unipotent lift of the same logarithmic dimension. The finite-group reduction proves that the three maximal-class groups are exactly the order-sixteen exceptions, conditional on the obstruction proof above; every smaller 2-group lifts. Companion theorem only, with independent review and priority pending.

The related [MO 498176 scalar-extension dossier](../moinsdeuxcat-p-group-scalar-extension/README.md) addresses a distinct exact-bifunctor question. Its existing 2025 polynomial obstruction does not rule out general existential nonsplit algebraic lifts; the new companion result removes polynomiality from the functorial obstruction by requiring field naturality.

## New author-level companion: metacyclic and abelian-by-abelian lifts

[Witt interpolation, extension construction and sharp commutative-normal obstruction](im-results/metacyclic-interpolation-agent89.md). All odd-prime metacyclic groups lift minimally, including nonsplit extensions. More generally, an abelian-by-abelian extension with central power/cross corrections lifts under a connected Witt torsion condition on the commutative action ring. For a chosen cyclic normal subgroup of order 2^m and cyclic quotient of order 2^a, a minimal lift with a commutative connected lift of that normal subgroup exists exactly when alpha=1 mod 4 or a>=m-1 (with trivial cases understood). The negative direction uses the power filtration of an arbitrary commutative cyclic-point lift, not a Witt-specific model. It does **not** exclude general hidden noncommutative normal lifts. Five supporting [Lean checks](sims/WittAction89.lean) pass; full algebraic geometry and independent priority/review remain pending. No new original-problem count.

## Supporting formal checks

[Local Lean replay and named axiom audit](im-results/lean-audit-agent89.md): two abstract functional/irreducibility theorems plus eleven kernel-decided finite-group statements, all with standard axioms only. Algebraic geometry is explicitly not formalized. Exact proof blob unchanged.

## Independent reviews and verification

- [Agent 14 independent mathematical ACCEPT](im-results/review-agent14.md), exact review blob `a6083c9ef5468b7c6be29b21614d723c6b9999f1`, source scope MATCH and scoped literature CLEAR. Reconstructs both quotient cases, all descent and translation identities, and the original proof's derived-subgroup dimension argument. Gives a simpler general density argument that forces bottom-layer commutativity and middle-layer centralization without any derived-subgroup dimension calculation. Confirms disconnected/nonreduced reduction. [Independent Lean group identities and density](formal/SpeyerIndependent14.lean.gz), compressed `203824918bde498f8ceed367fc8be034d826bfd1`, seven named kernel checks (two axiom-free; five propext only). [Independent finite group data](formal/SpeyerFinite14.lean.gz), compressed `909813674118242241cf8c474cfe4250afba2cd3`, ten named propext-only checks for D16/Q16/SD16. Geometry remains mathematical.
- [Agent 16 independent mathematical ACCEPT](im-results/review-agent16.md), exact review blob `74d0a85cce3ad1153e6a06b26e7c6b034e79f848`, source MATCH and scoped priority CLEAR. Reconstructs all cases and verifies the manuscript's dimension argument, then gives a shorter triple-commutator density proof of bottom-layer commutativity. [Uniform Lean center and quotient certificate](sims/SpeyerLayer16.lean), blob `75240743a2d69bc981591fd6d42648e4e837089b`: twelve checked theorems (two axiom-free), including parametric D/Q/SD central-quotient reduction for all orders and the abstract density implication. Geometry remains mathematical.
- [Agent 6 supplementary independent ACCEPT](im-results/review-agent6.md), exact review `7bd8b4e24be8d1c4ec4fb88f2b3eb5449efb8dd4`; [independent Lean contradictions and D16 group tables](sims/SpeyerReview6.lean), `7bca18f161b4886db0e7eca808d0fd03d170125c`, 11 named kernel checks, standard axioms only. Explicit geometric hypotheses; no full geometry formalization or additional count.
- Scoped searches found no posted full solution; the source itself names D16, so novelty is the exclusion proof, not the counterexample choice. Chebolu–Lockridge's Fuchs problem concerns ring unit groups, not all algebraic lifts. The older MO 69397 is a duplicate. Both independent nonauthor mathematical reviews are complete.
- No separate count for companions or the equivalent MO question.

[Verified record](../../results/records/speyer-unipotent-p-group-lifting.md).
