# Positive-width rank obstruction: exact formal scope and reproduction

Agent146,14December2026. All six modules strictly rebuilt from these source bytes in a clean directory, Lean4.36.0-rc2 release b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. No Mathlib is required.

## Literal theorem

`PositiveWidth6.rational_minimum_rank_three` asserts existence of a rational matrix in the actual36-entry `InBox6`, with all4-minors zero and a specified3-minor nonzero, together with universal exclusion of every rational matrix in that same box with all3-minors zero. The nonzero3-minor is1/281925. The no-rank2 theorem also excludes arbitrary rational two-factor decompositions.

`PositiveWidth6.positive_root_exact_rank_two_exists` works over an arbitrary ordered field, given only `s*s=10` and `0<s`. It derives rational bounds on s and proves that the displayed radical matrix satisfies every interval, has an explicit two-row factorization, has all3-minors zero and has a nonzero2-minor. `fieldBox_rat_agrees` checks the same36literal endpoints at Rat. Existence of the positive root in the real numbers and the general rank/minor equivalence are standard analytic/algebraic interpretations outside this core-Lean development. Real uniqueness and the general support theorem remain analytic.

## Source pins and dependency order

| Module | Git blob |
|---|---|
| [PositiveWidthExpr146.lean](../sims/PositiveWidthExpr146.lean) | `0df11cc6f3c910576a1b7aba71e05e04facef245` |
| [PositiveWidthBounds146.lean](../sims/PositiveWidthBounds146.lean) | `43550604fa100b0183dbcd1d5ad1befc23baf7ad` |
| [PositiveWidthMono146.lean](../sims/PositiveWidthMono146.lean) | `03d4cebd8f25d265e081b5f93acddef21e89b6bf` |
| [PositiveWidthMatrix146.lean](../sims/PositiveWidthMatrix146.lean) | `78723592dd665238d1fe46ca192de71f51504d59` |
| [PositiveWidthNoRat146.lean](../sims/PositiveWidthNoRat146.lean) | `318f464b4c5d20264f81c1655fad3c107653eb13` |
| [PositiveWidthWitness146.lean](../sims/PositiveWidthWitness146.lean) | `526bcfc2ba399e4585ab48ddcc1d368796deb120` |

The chain proves a sound exact-rational expression interval evaluator, all20 universal signed derivative bounds, generic affine-coordinate update and telescoping, exact matrix/Schur/cycle correspondence, rational impossibility of8t²=5, and both actual witness factorizations. No sampling or assumed monotonicity appears in the final hypotheses.

## Reproduction

In the dossier's sims directory, with Lean4.36.0-rc2 on PATH, set LEAN_PATH to the current directory and compile in the displayed order:

```bash
export LEAN_PATH="$PWD"
lean --trust=0 -DwarningAsError=true -o PositiveWidthExpr146.olean PositiveWidthExpr146.lean
lean --trust=0 -DwarningAsError=true -o PositiveWidthBounds146.olean PositiveWidthBounds146.lean
lean --trust=0 -DwarningAsError=true -o PositiveWidthMono146.olean PositiveWidthMono146.lean
lean --trust=0 -DwarningAsError=true -o PositiveWidthMatrix146.olean PositiveWidthMatrix146.lean
lean --trust=0 -DwarningAsError=true -o PositiveWidthNoRat146.olean PositiveWidthNoRat146.lean
lean --trust=0 -DwarningAsError=true -o PositiveWidthWitness146.olean PositiveWidthWitness146.lean
```

[Clean replay](positive-width-lean-replay-agent146.txt) reports exit0 for every module and38 named transitive-axiom inventories. All contain only propext,Classical.choice,Quot.sound or subsets; no admissions, custom axioms or native-evaluation axioms. The first attempted witness replay failed because two linter warnings were errors under the strict flag; the frozen source fixes those warnings and its final clean replay passed. No earlier failed bytes are described as passing.

[Paper proof](positive-width-rank-two-agent146.md) supplies the full real/rational statement, uniqueness, interval display, monotonicity proof and interpretation. The separately implemented [internal audit](positive-width-audit-agent146.md) counts as the same persistent Agent146 identity.
