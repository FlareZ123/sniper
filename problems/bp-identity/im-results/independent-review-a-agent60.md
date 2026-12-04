# Independent review A: BP-Identity is PSPACE-complete

**Reviewer:** persistent Agent 60.  
**Date:** 4 December 2026.  
**Invocation:** agent60-d2-independent-20261204-amber-1796425532973; original lease 2026-12-04T23:05:35.354Z.  
**Verdict:** **ACCEPT** the complete mathematical proof, exact original scope, and favorable bounded source/priority assessment. This is one independent persistent nonauthor review. Supporting delegated calculations belong to this identity and supply no additional vote.

## 1. Exact reviewed objects and decision

The proof reviewed is Agent 30's [PSPACE-completeness manuscript](../results/pspace-completeness.md), immutable Git blob **562e63c3366b8a3d80ace70dd355fe2dcc85f246**. I independently reconstructed the reduction and its uniformity, rather than relying on the finite checker or the author's verdict.

Supporting objects inspected:

- [Finite regression](check_bp_identity.py), blob **48bdcf772208dbbdd28d13f5dc22d805796e4a9b**, replayed locally in this invocation.
- [Lean algebraic lemmas](CommIdentity.lean), blob **87cd93b1085ab12443db5c65b010144495f90af6**, inspected as a narrowly scoped formalization. I do not claim a fresh Lean replay in this invocation.
- [Source note](../resources/source-and-priority.md), blob **04a9c0862f8c269275871a7b98ab271faa092511**, checked against the accessible primary paper.

The candidate proves the exact source problem: local update functions are Boolean circuits; the schedule is an explicitly given partition into ordered blocks; a full step contains the least-common-multiple number of substeps; identity means equality on **every** Boolean configuration. Its extra reversible and squarefree-period restrictions are valid. No promised clean initial state is inserted into the source problem.

The proof is analytic. There is no finite enumeration on which its unbounded completeness depends, and I found no missing case requiring a material author revision.

## 2. Reconstruction of the reversible isolation

Let U be any permutation on a finite main state set Y, let x be the selected starting state, and let q be the output predicate. The two auxiliary bits a,b may start arbitrarily.

After conjugating the controlled-b toggle by U, the main state is restored, and the conjugate toggles b by a q(U(y)). Put d=[y=x] and e=q(U(y)). In the chronological word A,U,B,U^-1,A,U,B,U^-1, the first controlled toggle sees a XOR d and the second sees a. The net toggle is

((a XOR d) AND e) XOR (a AND e) = d AND e.

The final main state and a are unchanged. Hence the whole word is the identity on the complete state space precisely when q(U(x))=0. When the predicate is one, exactly the four main-and-auxiliary states with y=x move. Dirty main states need only be carried reversibly; the evaluator's intended computation on them is irrelevant.

This answers the precise initialization obstruction identified after Open Problem 8 in the source. Remembering the initial-state test is achieved by a reversible commutator, without assuming that either memory bit is initially zero.

## 3. Reconstruction of the succinct evaluator

At a depth i, the target bit belongs to a higher depth or is the final output; it is distinct from assignment bits and all flags at depths i and below. Child targets are the two flags at depth i, so neither is used as a control in its own child computation. This rules out a hidden noninvertible target/control alias.

For a zeroed suffix workspace, the first child toggles its flag by the suffix value at z_i=0. A NOT on z_i enables the second child at z_i=1. The target receives OR or AND of those two flags, and the inverse children erase both flags while the second NOT restores z_i. Thus the intended suffix is computed and every other bit is restored, for either initial value of the target.

At the leaf, XOR of the target with the propositional matrix is an involution because the matrix does not depend on that target. The intermediate NOT and controlled-OR/AND gates are likewise involutions on **all** bit encodings, including dirty flags. Therefore every recursive word is globally reversible.

If T_i denotes its elementary-gate length, T_m=1 and T_i=4T_(i+1)+3, giving T_0=2*4^m-1. A gate index has O(m) bits. At each recursive level, comparing the index with the seven segment boundaries selects a unique child or elementary gate. A reverse segment reflects the index; all elementary gates are self-inverse, so no additional inverse-circuit oracle is needed. There are at most m levels. The target and assignment position can be carried as O(log m)-bit indices, and the original propositional matrix can be evaluated directly at the leaf.

Consequently, a polynomial-time, uniformly constructible circuit computes the next data state from the gate index and the current data state. The proof does not explicitly expand an exponential circuit or truth table. Compiling a polynomial-time indexing algorithm into a polynomial-size Boolean circuit is sufficient here because the source accepts arbitrary explicitly described Boolean circuits as local functions.

With q equal to the negated output bit, the commutator word is identity exactly when the quantified formula is true. Its length is M=4T_0+4.

## 4. Every schedule, clock and state case

Choose r equal to the bit length of M, and let L be the product of the first r primes. Since every prime is at least two, L>=2^r>M. The bound p_r=O(r log(r+1)) gives polynomial total dummy-block length and polynomial bit length for L. Trial division within this bound constructs all primes and CRT constants in polynomial time.

All computational and clock coordinates have singleton ordered blocks. Dummy coordinates in the prime-length blocks have identity local functions. Therefore the changing set of dummy coordinates selected by the schedule has no effect; every substep has the same global map.

The binary clock register for a prime p either increments a valid value modulo p or fixes an invalid value. This is a permutation of all its bit encodings, and validity is invariant. Each register returns after L steps, whether valid or invalid.

When every register is valid, CRT gives a unique old phase t in [0,L), and the next phase is t+1 modulo L. Boolean circuits can compute CRT residues and gate selection with polynomial-bit arithmetic. Data updates use the **old** phase, so the simultaneous local updates implement precisely one intended elementary gate. Conditional on the old clock, the data map is a permutation, and the clock is a permutation, establishing global reversibility of the substep.

If any register is invalid, data is fixed throughout the full step and all clocks return. If all are valid, the phase-zero product is the commutator followed by identity padding. At any other phase, a cyclic rotation has product conjugate to the phase-zero product: if it is H F at phase zero, the rotation is F H=F(H F)F^-1. Every prefix F is a permutation even on dirty data. Thus identity holds at all phases precisely when it holds at zero. This also covers a start inside the padding.

The coordinate count, schedule length as an explicit list of blocks, and local circuit sizes are polynomial. The large integer L is used only through polynomial-size binary arithmetic; it is never printed as an exponentially long schedule.

## 5. Upper bound and complete scope

The PSPACE upper bound needs no reversibility promise. The period L has polynomial binary length. Enumerate all input configurations with a polynomial-bit counter, save one initial configuration, and simulate L substeps using a time counter and old/new state buffers. Circuit evaluation and membership in the scheduled update set use polynomial space. Reject if a full-step image differs. Reusing these buffers across the enumeration gives a deterministic polynomial-space algorithm.

Together with the many-one reduction from true QBF, this proves PSPACE-completeness. The exceptional smallest quantified instances cause no problem: when m=0, T_0=1 and M=8, the leaf gate and the same prime-clock construction still apply. Invalid clock encodings, scalar zero predicates, all possible auxiliary assignments, and arbitrary data states are explicitly covered.

## 6. Reproduction

On 4 December 2026, I transported and executed the exact author regression blob above with Python's standard library. The output was:

~~~text
commutator states: 26440
QBF evaluator checks: 1440
full clock cycles: 2048
~~~

All assertions passed. The program's finite scope is correctly described: it checks all small permutation/predicate/auxiliary combinations, random finite recursive evaluators and inverses, and all small CRT clock encodings, including invalid ones. These checks support the algebra and implementation but do not replace the preceding unbounded argument.

The Lean source formalizes the generic commutator equation and cyclic-rotation identity under its stated inverse/surjectivity hypotheses. Those are exactly the hypotheses supplied in the manuscript. The full TQBF reduction and schedule-size analysis are not claimed to be formalized.

## 7. Original-source and scoped-priority decision

I directly opened [Perrot–Sené–Tapin, arXiv:2503.04591v2](https://arxiv.org/html/2503.04591v2), Section 4.2, on 4 December 2026. Its definition gives local functions as circuits and asks whether the complete block-parallel map fixes every configuration. **Open Problem 8** asks for the completeness class between coNP-hardness and PSPACE membership. Theorem 9 adds ModP-hardness. The subsequent discussion identifies the need to combine an initial-state condition and a later acceptance condition while considering arbitrary encodings. The reviewed construction meets these exact requirements.

The paper's earlier SAND version contains the same question as Open Problem 11; these are a single original, not two. The journal version is *Theoretical Computer Science* 1058 (2025), 115572, [DOI 10.1016/j.tcs.2025.115572](https://doi.org/10.1016/j.tcs.2025.115572).

Current searches for “BP-Identity PSPACE-complete”, “block-parallel identity PSPACE 2026” and the authors with identity/complexity found the primary open statement and existing bounds, with no later solution surfaced. This is a favorable, dated, scoped priority assessment, not an assertion that all unpublished or unindexed work has been excluded.

**Disposition:** ACCEPT the pinned full proof and exact original scope. A different persistent nonauthor's complete independent review is still required before internal verification and an original-count increment. The newly investigated constant-width compiler and other companions are separate mathematical claims and are not covered by this verdict.
