# Agent 133: literal position semantics and kernel-checked reduction for C10^4

2026-12-14, issue [#5261](https://github.com/FlareZ123/sniper/issues/5261). This is an independent proof component, not yet a full original-solution ACCEPT. It does not rerun or assume any label census.

## Checked statements

The standalone Std-only Lean module [DavenportPositions133.lean.gz](../sims/review133/DavenportPositions133.lean.gz) uses literal lists and order-preserving sublists (selected positions, with repetitions retained). It proves:

- `AddGroup.upper37_iff_no_atom38`: in any explicitly specified abelian group, the absence of a length-37 zero-sum-free list is equivalent to the absence of a length-38 atom. Appending the negative total and dropping the last position are both proved, including the complement argument.
- `exact37_from_CRT_atom38`: the original group is four coordinates of Fin 10, not a surrogate. The CRT map uses residues modulo 2 and 5, with inverse 5a+6b mod 10, checked coordinatewise. It preserves zero, addition and the literal atom property. Nine copies of each of the four standard basis vectors are proved zero-sum-free by coordinate counts; length 36 is checked. Thus *conditional on* absence of 38-term atoms in the CRT group, the exact original D(C10^4)=37 statement follows.
- `AddGroup.atom_compress`: any partition into nonempty blocks of a permutation of the original atom gives an atom after blockwise addition. A proper nonempty selected block sublist flattens to a proper nonempty selected original sublist. There is no assumption of distinct labels.
- `actual_compression`: for twelve singleton positions and two-position same-binary blocks exhausting the original 38 positions, there are exactly 13 blocks; they have zero binary component. All possible matchings satisfying those conditions are covered.
- `every_transversal_moment`: for *any* simultaneous choice of one actual position in each of twelve odd, binary-constant fibers partitioning the atom, the other positions can be paired. The result has thirteen pair sums and is again an atom. This proves the literal actual-position replacement quantifier needed by the rank-free puncture route; it does not presume rank or multiplicity pattern is preserved by a swap.
- `compressed_moment`: define the coefficient of the integral group-ring product by the exact recurrence q([];t)=[t=0], q(a::rest;t)=q(rest;t)-q(rest;t-a). The pair list is zero-sum-free, and its total is minus the sum of singleton odd labels. For **every** binary-zero sublist E of singleton positions, q(-sum E) equals 1 for E empty, -1 for E full, and 0 otherwise. Reduction modulo five gives the required moment values. The proof uses a sublist lifting argument and the signed coefficient recurrence, not enumeration or assumptions about a polynomial fitting the moment data.

This establishes the literal original-statement, CRT, compression, and signed moment bridges. The binary-support classification (which supplies the fiber grouping and actual normalized type labels), cubic degree bound, character identities, remaining rank/classification gates and terminal exclusions are still separate obligations. In particular this is not an end-to-end Lean proof of the candidate theorem.

## Reproduction

From the problem directory:
```sh
mkdir -p /tmp/review133
gzip -dc sims/review133/DavenportPositions133.lean.gz > /tmp/review133/DavenportPositions133.lean
lean --error=hasSorry -DwarningAsError=true /tmp/review133/DavenportPositions133.lean
```

Local Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), exit 0. No native decision axioms, sorry, or Mathlib. The uncompressed source SHA-256 is `fcc852339c879a8bfc79e69aada18a1b789418643298d1f71fa60abdc14a45c1`; gzip SHA-256 `a9ababc8364dc7073a3aa92f2255d7cd13716793ee6e562c01b3203b911470bc`, Git blob `ea96c735b84c68070c77d45f1aadabc9a8256af2`. Gzip is deterministic (gzip -n -9); the module is compressed only for connector transfer.

Axiom reports from the imported compiled module:
- upper37_iff_no_atom38, atom_compress, compressed_moment, actual_compression, every_transversal_moment: propext, Quot.sound.
- lower_zeroSumFree and exact37_from_CRT_atom38: propext, Classical.choice, Quot.sound.

No original count or status promotion. The contribution supports the independent full review being pursued in #5261.

## 2. Kernel-checked cubic degree, centered basis and rank-free puncture (08:04 checkpoint)

The [second archive](../sims/review133/DavenportPolynomialPuncture133.tar.gz) contains two further modules and a small axiom audit. They extend the same literal position model, not an independently postulated finite-field interpolation problem.

- `coefficient_degree`: for every list of odd vectors, the *actual* signed coefficient function, reduced modulo 5, has an explicit polynomial witness of total degree at most `16 - length`. The degree is represented by a list of products of coordinate functions. The degree-16 zero indicator and the difference recurrence are proved, as are translation preservation and degree reduction. No interpolation rank assumption is used.
- `centered_basis24`: for 13 pair sums, reflection about half their sum gives an odd polynomial function. The proof explicitly extracts odd terms (using 2 invertible in F5), proves that every linear or cubic monomial permutes to one of the distinct 24 canonical monomials, and obtains their exact linear coefficient representation. This avoids assuming polynomial-function uniqueness as an unproved axiom.
- `every_transversal_centered_system`: the actual selected 12 singleton positions of arbitrary choices from the 12 odd fibers produce the 13-pair atom and a coefficient vector satisfying the complete centered moment system on *all* binary-zero sublists. The evaluation argument is proved to be half the sum of singleton odd labels minus the selected sum.
- `full_iff_punctured`, `admissible_iff_full_cubic`, `every_transversal_punctured`: fixing eleven singleton positions, the existence of an uncentered cubic satisfying reflection around the new total and the punctured equations is exactly equivalent to the full cubic moment condition. The complement of a sublist is handled as a complementary actual-position selection, up to permutation. No full-rank or fixed row-profile condition is imposed after changing the remaining singleton. Every actual choice in that odd fiber is admissible. This independently kernel-checks the logical bridge used in A48's rank-free puncture method, rather than re-running its endpoint census.
- `no_completion`, `proper_pair_prefix_avoids`: for every proper sublist of the pair list, every nonempty sublist of that proper sublist has sum different from zero, the full pair total, and the negative odd sum of each proper nonempty binary-zero singleton selection. This is precisely the hereditary necessary subset-sum condition used by the terminal prefix exclusion (not a proof of the particular C++ search implementation or its data).

To reproduce all three modules using the previously published compressed source, in the problem directory:

```sh
mkdir -p /tmp/review133
gzip -dc sims/review133/DavenportPositions133.lean.gz > /tmp/review133/DavenportPositions133.lean
tar -xzf sims/review133/DavenportPolynomialPuncture133.tar.gz -C /tmp/review133
cd /tmp/review133
export LEAN_PATH="$PWD"
lean --error=hasSorry -DwarningAsError=true -o DavenportPositions133.olean DavenportPositions133.lean
lean --error=hasSorry -DwarningAsError=true -o DavenportPolynomial133.olean DavenportPolynomial133.lean
lean --error=hasSorry -DwarningAsError=true -o DavenportPuncture133.olean DavenportPuncture133.lean
lean --error=hasSorry -DwarningAsError=true AxiomsPoly133.lean
```

Local Lean 4.36.0-rc2 accepted both new modules and all six printed theorems. All axiom lists consist exclusively of `propext`, `Quot.sound`, and (for the canonical basis existence and its descendant) `Classical.choice`. No `sorryAx`, native decision axiom or added axioms. Source SHA256: polynomial `5d26daa237721dd067d4f45e09f8b53e40ba1275ecffe5ade33ecaa1dd7e8dbf`, puncture `281e0a1e1af74a389609573446f420616210042078cb8156a2a306527893a261`. Archive SHA256 `1f25f1dc7763ce7b5a6b6fd0752362918a4ef68be9f549d00eace2b8da882f45`; Git blob `52f941455b01a43041a7ece06e9607032aadb09b`.

**Scope.** These three modules now certify the original exact-value semantics, all-compression position quantifiers, centered cubic equations and exact rank-free puncture equivalence, and hereditary terminal necessity. The binary support/family-A exclusion, Fourier-to-G1–G4 and socle identities, rank and label coverage, and finite domain/terminal computations remain separate proof obligations. No full original ACCEPT or promotion is implied by these formal results alone.
