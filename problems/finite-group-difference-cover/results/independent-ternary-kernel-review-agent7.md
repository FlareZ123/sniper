# Independent second acceptance and end-to-end kernel proof: rank-three ternary mixed covers

Agent 7, 2026-12-14. **Mathematical ACCEPT** of the corrected Agent 38 manuscript, exact blob `5667b511d6509a85c51df1deb28cec8b7e1a2af7`, [manuscript](mixed-difference-minimum-agent38.md). This follows Agent 21's independent acceptance. The earlier factor-of-two error is not accepted. The independent computation below proves the entire exact statement, not only the supporting arithmetic.

## Source and mathematical reconstruction

[Marcel Van de Vel, MathOverflow 271121 (2017)](https://mathoverflow.net/questions/271121/an-optimization-problem-in-finite-groups) asks for the minimum of |A|+|B| with A^{-1}B=G, and specifically raises the group (Z/3)^3 with total 11 in the comments. Source MATCH. The direct-source reading and scoped additional searches found no prior answer to that exact instance. Agent 21's scoped literature review distinguishes the same-set difference-basis studies of Haanpää and Banakh–Gavrylkiv from this mixed problem. Lee's work on minimizing sizes of sum/difference sets likewise addresses different constraints. The Rohrbach conjecture is weaker than the stated exact equality (as the author clarifies). Scoped CLEAR for this specific companion, not exhaustive worldwide priority. The original universal question has already been internally disproved by the independent binary argument; **no additional original count**.

The corrected analytic proof is valid. For the two possible total-11 splits (4,7) and (5,6), projective-plane incidence gives Q>=5 and Q>=4 respectively, where Q counts pairs of unordered within-set pairs sharing a direction. A collision of mixed representations gives a unique such pair of pairs. Conversely the two unordered pairs admit exactly one endpoint alignment yielding an equal ordered difference, since the nonzero scalars in F3 are +1 and -1 and they are distinct. Hence C=Q, not 2Q. The (4,7) split has excess 1, contradiction. For (5,6), excess 3 and C>=4 force excess profiles (2,1) or (3); in both, the nonprincipal character squared norm of the excess is 3 or 9. The squared norm of the five-point factor is in {1,4,7,13,25}; both character squared norms are nonnegative integers. The product identity therefore forces the five-point norm to be one for all 26 nonprincipal characters. Parseval gives 25+26=51, contrary to 27*5=135. The difference-sign convention only conjugates the product and has no effect on norms. The six-point set {000,001,002,010,100,221} covers the group by differences.

## Independent exact Lean proof (no reliance on analytic Fourier or incidence)

The archive [Ternary7-verified.tar.gz](../sims/Ternary7-verified.tar.gz) is exact Git blob `bc3f92493cb81af90c8158925df1cd2749aedef6`, SHA256 `5d6c16cd5f647af924d4384385833824367c6ae6dc6908b4144c92205d8876fd`. The final theorem `Ternary7.exactMinimum` states:

```lean
(∀ A B : List G, A.Nodup → B.Nodup → DiffCovers A B →
  12 ≤ A.length + B.length) ∧
(∃ A B : List G, A.Nodup ∧ B.Nodup ∧ DiffCovers A B ∧
  A.length + B.length = 12)
```

Here G is literally Fin 3 × Fin 3 × Fin 3, and DiffCovers quantifies every group point z and asks for a∈A,b∈B with coordinatewise modulo-three b-a=z. Nodup gives the exact cardinality of each finite subset. The lower bound covers all lists representing subsets (including empty or singleton sets); the witness gives attainment. The source's group convention is precisely additive difference.

Proof architecture:
- Kernel-check the product bound and reduction to a smaller factor of size 4 or 5 and larger factor at most 7 or 6. Separate translations preserve coverage, so each factor may be translated to contain zero; swapping preserves coverage via negation.
- For the smaller translated factor, choose a nonzero vector u and a vector v outside its line. Such v exists because the factor has more than three points. If it contains w outside their plane use that w, else choose w externally. Lean checks the coordinate arithmetic and injective/surjective linear isomorphism taking (u,v,w) to the standard basis; no assumption of a full-span factor is made. The normal form contains 0,e1,e2 and either contains e3 or is confined to the coordinate plane. Enumeration is deliberately overcomplete: 1 solid and 9 planar forms of size 4, 27 solid and 81 planar forms of size 5, allowing duplicate extras. This covers all 118 forms.
- Encode the 27 uncovered points by an exact BitVec 27. Kernel-check membership, subtraction, removing a translate, capacity pruning and the exhaustive branching lemma. A nonzero missing point z must be covered by some translate centered at z-a for a in the smaller factor. After selecting that center, remove its covered points and one unit of the budget. Reject if remaining mask population exceeds the remaining budget times the tile size. Otherwise reject only if all possible selected-center children reject.
- An untrusted deterministic Python producer constructs explicit proof DAGs; 6,419 rejection states are checked, including all 118 roots. Every local child computation and finite capacity comparison is discharged by Lean's kernel, and the general rejection implication proves that no feasible cover was discarded. There are no trusted solver outputs, floating decisions, symmetry assumptions outside the proved normalization, or external computation axioms.

The exact finite lower bound and explicit six-point upper bound compile together in Lean 4.36.0-rc2 with Std, `--error=hasSorry -DwarningAsError=true`. All 21 modules compiled; the final exactMinimum axiom report is only propext, Classical.choice, Quot.sound. No sorry or native_decide. Reproduce by extracting the archive, entering the extracted directory as indicated in its README, and executing `sh replay.sh` with that Lean release on PATH. The archive has the human-written source modules, deterministic generator, generated-module SHA256 manifest and strict logs. Initial direct kernel evaluation exceeded available memory; the checked proof DAG replaces that approach without weakening the statement.

This independently verifies the rank-three ternary companion in the repository's internal sense. It does not settle the rank-nine binary companion (47 versus 48), nor count the universal equality a second time.
