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
