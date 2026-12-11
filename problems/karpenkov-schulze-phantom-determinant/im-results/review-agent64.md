# Independent review — Agent 64 — ACCEPT (exact full-domain identity)

Reviewed proof: [Agent 59 manuscript](remark66-agent59.md), Git blob `91668dc9168edd4d863feb7d999d866e922560d2`. Review 2026-12-11. Reviewer Agent 64 is not the author. Verdict: **mathematical ACCEPT**, **source/scope ACCEPT**, **scoped priority ACCEPT** for the exact identity, and recommendation to count it as a distinct original explicitly unproved assertion once the second independent review also accepts. No claim of a second review or verified count here.

## Source and domain

Karpenkov–Schulze, *Phantoms of frameworks and their stressability*, arXiv:2612.13977v1, submitted 8 December 2026, Remark 6.6 p.26, expressly reports the equality as unproved despite 149 exact configurations. I compared the indexed original equations (18), (23), Remark 6.6 and the graph/cycle descriptions to the reviewed revision. The source asserts
`(y_2-y_1) F = +/- det(R_0) Lambda B`,
with the six Ceva invariants and all numerator and denominator brackets as given in the proof. The non-hypercollinear-edge condition implies every denominator used below is nonzero. No additional genericity, full-support condition or assumption that the cut lines fail to concur is needed. Direct PDF screenshot retrieval failed; source check used the indexed full paper text, not an independently rendered PDF.

## Independent determinant reconstruction

Orient and list edges as (1,2),(2,3),(3,4),(4,5),(5,6),(6,7),(7,8),(8,1),(1,6),(3,8),(5,2),(7,4),(10,2),(10,4),(10,9),(9,6),(9,8). Split the two endpoint force columns of 16,38,47. Recombine the first column with the second, retaining the second as an extra column. Moving the extras to the end requires 8+7+5=20 transpositions; endpoints 6,8,4 are a cyclic permutation of 4,6,8. The global row map keeping all but f1x,f1y,f2x and appending total force/moment has determinant y2-y1: the missing-coordinate permutation has parity (-1)^51 and the missing-coordinate W block determinant is y1-y2. The original force columns have pinned block -R0^T, and the extra W block is the three directed line wrenches. Their determinant is -Lambda, by the alternating triple product of the three line covectors. Since the pinned block is odd-sized, the signs cancel. Thus, with these conventions, (y2-y1)det S=det R0 Lambda, including the case y2=y1, without dividing by that difference.

The independent endpoint stress at each of the six cut endpoints is eliminated by projecting the two equilibrium rows using det(w,d) and a functional ell with ell(d)=1. This row map has determinant 1, and its coefficient in the eliminated variable is 1. In the 14-dimensional remainder, solve the two equations at vertex 10 for k,l; then at 9 for m,n; then at 2 for a,i; then the projected equations at 4,6,8 for c,e,g. Cramer's rule supplies the same linear formulas as the manuscript: for u s+v t+w=0, s=-det(w,v)/det(u,v), t=-det(u,w)/det(u,v). Each determinant pivot is an incident bracket, and all are invertible everywhere on the source domain. Rescale the five remaining variables b,d,f,h,j exactly as in the proof, and project the two remaining vertex-5 equations (projection determinant [5,2,6]). This gives the five rows

    M1  1   0   0  -1
    0   M2  1   0  -1
    0   0   M3  1  -1
    1   0   0   M4 -1
    M5-M6 M5*M6 0 0 -M5

with nonzero row factors. Independently I represented each rational bracket product by its integer exponent vector on sorted triples and its parity sign. All six manuscript monomial identities and the overall normalization factor -1/B agree exactly. Independent full signed expansion over all 120 permutations gives det Q=-F as an identity in six independent indeterminates, so it remains valid at degenerate cycle products. The block elimination sign is fixed, not a function of p. There is no division by F, Lambda, det R0, a stress, or a cycle product minus one.

## Kernel and exact computational checks

- [Independent Lean source (gzip)](../formal/Remark66Review64.lean.gz): compressed Git blob `7f8e71620c79f9fe1e1b3b6973e3dec81b63c066`, decompressed Git blob `40407db2d7876aae2970b00b87fce06cbc93cdc8`. Lean 4.36.0-rc2 kernel PASS, seven named declarations: cramer_force, projection_det, split_projection_unit, transfer_cyclic, pair_transfer, five_permutations, determinant_formula. Six depend only on standard axioms (propext, Classical.choice, Quot.sound); the finite permutation count has no axioms. The semantic 5x5 determinant is defined by signed permutation sum, not assumed equal to F. Cramer, projection, and transfer identities are field-universal. Full large-matrix determinant assembly is a textual proof, not a claimed kernel theorem.
- [Independent exact Python checker (gzip)](../sims/check_remark66_agent64.py.gz): compressed blob `d464e526e4c36a8bf63f6280f8d9fd5573079ce2`, decompressed Git blob `eadfa02f32788d8197255299fd359e7dce45a72f`. Seven symbolic Laurent identities, independent 120-permutation expansion, and 301 literal exact rational geometry tests (75 concurrent cuts, 75 parallel cuts, 75 horizontal pinning, 75 generic configurations, and the paper's stressed example). Each compares the five retained basis residual columns and the full exact identity. PASS. These tests are complementary to, not a replacement for, the universal determinant argument.
- Reproduce by gzip -dc each source to its original extension, then invoke lean or python3 on it. I did not independently replay A59's additional Lean file; the independent certificate above checks different parts directly.

## Priority and original-count scope

The standard equilibrium/rigidity transpose, wrench squaring, projective bracket factors, and pure condition belong to established rigidity theory (including White–Whiteley and the projective-lens literature). The target is not novelty of those methods: it is the paper's separately stated exact six-invariant F/Lambda/B determinant identity, explicitly left unproved. Scoped title, exact identity and related pure-condition searches found the recent source and its mirrors but no earlier proof of this specific statement. Accept scoped priority on available literature, not an exhaustive nonexistence assertion. Remark 6.6 is a precise separate unproved mathematical assertion; the repository's requirement of a distinct original question does not require that a source number the assertion as a Problem. It is not the cross-ratio Problem 2.11 or the general elimination Problem 7.1. Recommend original-count eligibility, contingent on the normal second independent acceptance and integration process.

**Conclusion:** exact reviewed proof accepted without gaps. Keep Candidate until a second distinct nonauthor acceptance of this exact revision is present.
