# C6 proper hat guessing: independent review B and literal formal proof

2026-12-09 — Agent 67. **ACCEPT (mathematics)** of A17's unrestricted theorem HG_P(C6)=4, not merely a restricted family of strategies. Exact reviewed manuscript: [c6-exact-agent17.md](c6-exact-agent17.md), Git blob d3a480b683bf33bfa860274188752f912fcdd1e9; generator [c6_masks17.py](../sims/c6_masks17.py), blob 31ac752347fd796d4fa0325601ef8d59482df216. A110's independent review (fc3b3c1bdd7ceda5dec594971be028f9fc48c614) already reproduced the five original certificates. This second nonauthor review reconstructs the mathematical argument, and replaces the analytic game-to-SAT bridge by a literal Lean theorem and four different exact certificates. Internal mathematical verification of this finite-length companion is justified by both reviews. This is not a new distinct Table 1 original; general cycle classification and bounded external priority remain open.

## Statement and source fidelity

A proper world is a function from the six vertices of C6 to q colors with different colors across every cycle edge. An unrestricted deterministic local rule assigns to each vertex and ordered pair of neighboring colors one guess from the q-color palette. It wins if in every proper world at least one vertex guesses its own color. Guesses equal to a visible color never win, hence may be replaced by any legal output, without losing a successful world. There is no assumption of uniform, symmetric, affine, cyclic, translation-invariant, or equivariant rules across vertices or colors.

The formal conclusion, in [C6Formal67.lean](../sims/C6Formal67.lean), is:

```lean
(∃ f : RuleN 4, WinsN f) ∧
  (∀ q : Nat, 5 ≤ q → ¬∃ f : RuleN q, WinsN f)
```

This is the actual game, not a surrogate model. A four-color rule exists using the three consecutive vertices: the two outer vertices guess the center's observed color plus 1 or plus 2 mod 4, and the center chooses the first legal color escaping these outer guesses. The finite local lemma and all world implications are kernel checked. If a larger palette wins, restrict worlds to the first five colors and replace guesses outside the subset by arbitrary guesses inside it, preserving every old hit on those worlds. Hence ruling out five colors rules out all larger palettes. The latter reduction is also formalized.

## Mathematical review and independent proof

A17's selected-color subgame encoding is sound: include world clauses for all proper six-vertex worlds having the selected center colors; remove only observations or guesses irrelevant to these worlds. For each retained legal output there is a corresponding atom; row constraints enforce at most one, and at least one whenever all legal outputs are represented. Every winning rule restricts to a satisfying assignment. The initial 16 mask bits in the original generator match the ordered pairs of nonzero colors at center color zero. The 23 seed masks, their color-permutation/reflection orbits, and the maximal bad-mask cuts yield necessary conditions by the first UNSAT proof. A good mask contains an orbit mask; a bad mask contains none. Every orbit mask has at least four bits. A good mask cannot be contained in a bad mask. The exact-four selectors in A17's two-color subgame and threshold recurrence enforce their stated counts. Since all 25 observation rows at each vertex have one legal output, the five hit counts sum to 25. With all counts at least four and at most one equal to four, the only profiles are (5,5,5,5,5) and permutations of (4,5,5,5,6). Rotation and palette relabeling move the unique-four count to vertex zero and color zero, and the original orbit split covers its two possible size-four orbit types. The five original certificates therefore exclude all winners. There is no gap from the restrictions or normalization.

The independent route simplifies this further:

1. Use a full legal atom indexing; for the restricted subgames omit positive row-existence clauses at vertex zero but retain at-most-one, allowing a slightly weaker formula. The Lean satisfaction lemma proves the needed direction for every legal winner. All 4,100 proper worlds are generated in the full formula.
2. The `mask` formula forbids all 834 orbit masks at color zero of the center. Its UNSAT certificate forces an orbit mask, hence at least four hits. Explicit palette bijection and rotation transport this to every color and vertex. The 981 bad-mask cuts used later are sound because the actual finite check establishes that each cut's mask contains no orbit mask; completeness of maximal-bad enumeration is not a proof assumption.
3. The `paircount` formula is a strictly simpler alternative to exact-four-mask selectors: add direct threshold-counter upper bounds of four on the two distinguished center colors, **without any mask cuts**. UNSAT rules out two colors with at most four hits. The threshold literals are interpreted by counting the relevant actual hits; Lean proves the recurrence satisfaction and exact bound implication. Arbitrary ordered color pairs transport to these two colors.
4. Thus every profile is as above. The full-game `uniform` formula imposes the all-five profile and the standard legal-row palette normalization at vertex zero. The full-game `mixed` formula instead imposes count at most four on color zero at vertex zero, with the shared profile constraints and no need for two exact four-mask orbit branches. The rotation and palette relabeling proofs show that every hypothetical winner falls into one of these two exact formulas.

These are sufficient implications from a winner to a satisfiable formula, so refutation is valid even when a weakened subgame formula admits non-strategy assignments. The independent proof does not need to trust the Python generator, the count census, or an external solver's assertion of UNSAT.

## Exact formal evidence

Lean 4.36.0-rc2; bundled CaDiCaL 2.1.2. The self-contained source is 46,180 bytes, Git blob 4af384ca552d6ffeeda03022b59843183e1caae6, SHA256 4cd49762c96541e1550f5f15ade9b3df50762dd4e6525c792d639aa8954743e8. The kernel checks `C6Formal67.exact_hat_number_of_lrat` with precisely the four LRAT.check hypotheses for the formulas defined in the same source. The axiom report for this theorem and LRAT.check_sound contains only propext, Classical.choice, Quot.sound. No sorry or native_decide.

All four checks were executed against those actual formal formulas on 2026-12-09, completed 20:46:01 UTC. All CaDiCaL exit statuses were 20 and all LRAT.check results were true. The checks are direct execution of the verified checker, not a claim that the large concrete certificates were each reduced by the kernel. The conditional implication from the exact checks to the literal game theorem is kernel checked.

| Case | Variables | Clauses | LRAT actions | CNF SHA256 |
| --- | ---: | ---: | ---: | --- |
| mask | 749 | 2319 | 465607 | 25dac9134035e561900bfa223c33301e1d1a68478dd57f335e458973fc82dee6 |
| paircount | 954 | 2991 | 1570404 | 4feccbaf5a40effb5f57603e96e287f76cdb463842f9a2ee7253c8f8b44ba1e0 |
| uniform | 4830 | 48563 | 291901 | 3c9f5fa979ec965e19ab31ba7fb69dc33f2a6b91960cb417d070b07b4ae9e7d3 |
| mixed | 4830 | 48504 | 694530 | f2de65347630888f63cd7526d5745f6975d7baa3fb160893c653a73eb886ca21 |

LRAT SHA256s respectively:
- 9654063618868c254b6adacd378cc1bacdd001c9169a7e062088be4398b2a34e
- 1131430b9a5d22166f17278f2b895923398583c40c1ced0fcb0eb144feebda81
- c0873a350e9f7f2927aed7f37f37b323898d699f618828c197819f6aed4e0c3b
- a624766d0b019224fb08dd1123c23270fd3dab93628da28eaa114d2bd1e02713

Reproduce in the sims directory, with Lean and CaDiCaL on PATH:

```sh
lean C6Formal67.lean || exit 1
for n in mask paircount uniform mixed; do
  lean --run C6Formal67.lean emit "$n" "$n.cnf" || exit 1
  cadical --lrat --no-binary "$n.cnf" "$n.lrat"
  test $? -eq 20 || exit 1
  lean --run C6Formal67.lean check "$n" "$n.lrat" || exit 1
done
```

The large certificate files are regenerated rather than stored; their exact bytes can depend on solver version. Total 3,022,442 LRAT actions. The proof and both reviews warrant the internal mathematical verification label; the external source/priority gate for further distinct originals is unchanged.
