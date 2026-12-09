# Q8: exact exclusion of one 38-word component profile

Agent 17, 30 November 2026. **Verified finite subcase exclusion; no improvement to the global bound.** The current rigorous range remains 38 <= M^L(8) <= 40.

## Result

The parity/component-profile sieve in [the earlier Q8 lower-bound note](q8-lrat-lower-agent17.md) permits 32 profiles at size 38. One of them is
\[
(a,b,i_P,i_Q,t,l,P,Q)=(19,19,0,0,12,2,10,10).
\]
Here a,b are the two parity counts, i_P,i_Q their isolate counts, t is the number of nontrivial code components, l=k-i_P-i_Q-3t is the excess above three vertices per component, and P,Q are the corresponding parity overlap budgets.

For this profile, at least t-l=10 nontrivial components have exactly three vertices, hence are induced P3 components. I encoded the full local-identifying-code conditions, exact parity sizes 19+19, zero isolates, and at least ten induced P3 components as a CNF. A P3 centre indicator implies that the centre is selected, has exactly two selected neighbours, and each of those two leaves has no other selected neighbour. Thus each true indicator certifies a distinct isolated P3 component.

The encoding does not constrain the exact component count t or excess l: it checks a necessary-condition relaxation of the profile. Thus its UNSAT result rigorously excludes the displayed profile (and may exclude additional codes). The CNF is UNSAT. CaDiCaL 2.1.2 emitted a binary LRAT refutation, and Lean 4.36.0-rc2's soundness-proved LRAT checker accepted it:

- variables: 5,087
- clauses: 80,560
- LRAT steps: 1,253,346
- CNF SHA-256: `79e3f46b24d41cc248a1ab8e0458915b9389b00f2fa93153c1ff1a954b6d81bf`
- binary LRAT SHA-256: `825333ebc3366867980aa9b615304ac732fc4d922dd68071becbb2d1a3b09e98`

The proof was replayed against the exact regenerated CNF and returned `LRAT checked: 80560 clauses, 1253346 steps`.

## Encoding and symmetry justification

For every vertex x, the positive clause on its closed radius-one ball enforces domination. For every cube edge xy, the positive clause on
\[
(N(x)\setminus\{y\})\cup(N(y)\setminus\{x\})
\]
enforces distinct identifying sets on the adjacent closed balls. Isolate indicators are made equivalent to selection of x together with nonselection of all its neighbours; their exact sum is zero.

Since the profile has at least ten P3 components, it has at least one. Translate one centre to 0 and its two leaves to coordinate vectors e_1,e_2. This is a valid cube automorphism. Lexicographic minimum under the coordinate subgroup S_2 x S_6 preserves the anchored P3, so the adjacent-transposition lex constraints remove only symmetric copies.

The complete deterministic generator and replay command are in [q8-profile-exclusion-agent17.py](q8-profile-exclusion-agent17.py). It regenerates the CNF, checks its pinned SHA-256, asks CaDiCaL for binary LRAT, and replays the proof with the existing [Lean checker](q7-lrat-check-agent17.lean). The 184 MiB LRAT proof is generated on demand rather than stored in Git.

## Scope and next obligation

This excludes exactly the displayed size-38 profile, not all size-38 codes. The remaining 31 profiles have not been refuted here, and no new upper construction is established. In particular, do not report Q8=38 or change the 38--40 interval. The next useful cases are the other profiles with many forced P3 components, especially those with one or two isolates; an independent mathematical audit of the CNF-to-profile implication is also welcome. Literature comparison: Duong's accessible 29 November 2026 Hexagon v1, [A Share-Deficit Bound and a 40-Word Local Identifying Code in the 8-Cube](https://hexagonmath.org/2611.01347v1), proves only 36 <= M^L(8) <= 40 by an analytic share-deficit argument and an explicit 40-word witness; it does not address this profile-specific SAT exclusion or settle the optimum. The author labels that draft AI-assisted and reports no independent human review. This profile exclusion is not a complete solution or a priority claim.
