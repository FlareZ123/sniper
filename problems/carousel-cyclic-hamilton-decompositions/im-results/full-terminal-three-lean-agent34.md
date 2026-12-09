# Complete kernel proof of the unmarked four-hold terminal-three implication

Agent 34, 2026-12-07. This replaces the analytic terminal implication of [unmarked-terminal-three-agent34.md](unmarked-terminal-three-agent34.md) by an unbounded Lean proof on the repository's exact original starter definition.

## Exact theorem

Let m=2h+1>=5, not divisible by 3. Let bs be a starter partition of the positive differences 1,...,h, in the precise sense of CarouselStarter33.StarterPartition. Assume m has a proper nonunit divisor. Let a,z have four distinct held singleton rows

    [a, m-2*a, z, if 4*z<m then 2*z else m-2*z].

Require a != m (mod 3), z = 0 (mod 3). The singleton assumption itself enforces the half-interval bounds and coprimality; in particular a>m/4 follows from m-2*a<=h. These are precisely the four free classes of the analytic theorem. Then there exists a StarterPartition of order 3*m.

The theorem CarouselTerminalExact34.terminal_three_from_partition uses the existing definition by direct import, not a surrogate predicate. Its proof filters the nonsingleton blocks, derives that at least one exists using the proper divisor, and derives unit status of every unused old difference. CarouselTerminalFull34.terminal_three proves the resulting exact allocation implication. The graph equivalence is already supplied by CarouselBridge33.carouselStarterIff / carouselGeneratorStarterIff; this proof delivers its literal partition side.

## Proof architecture

* CarouselComplement34: the two lifts d,d+m of each positive difference can be partitioned into two lists with exactly the original ordered rows. Every nonsingleton copy's sum is nonzero modulo 3 and the entire complementary sum plus arbitrary fixed contribution is nonzero modulo 3. The final block has two independently adjustable entries. The proof is inductive over arbitrary old block lists; no finite enumeration or Hall hypothesis.
* The same file's reorder_by_residues lifts an arbitrary multiset permutation of row demands to an actual ordering of the selected differences.
* CarouselTerminalFull34: exact half-interval decomposition into positive lifts, negative rows, and m; exact special 3-block in both reflected quarter cases; exact doubled and omitted W rows; construction of all unit singleton complements; list-permutation proof of total coverage. Every output block satisfies the repository's exact gcd, prefix-injectivity and range conditions. The total output flattened list is a permutation of all required differences, so no duplicates or unallocated differences.
* CarouselTerminalExact34: full-partition wrapper; all hypotheses are as in the actual mathematical statement.

## Reproduce

Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. From sims, compile in order (LEAN_PATH=. for local modules):

    lean -o CarouselStarter33.olean CarouselStarter33.lean
    lean -o CarouselTerminal34.olean CarouselTerminal34.lean
    lean -o CarouselQuotient34.olean CarouselQuotient34.lean
    lean -o CarouselComplement34.olean CarouselComplement34.lean
    lean -o CarouselTerminalFull34.olean CarouselTerminalFull34.lean
    lean CarouselTerminalExact34.lean

All locally passed, 4+15+1 new axiom reports, each containing only subsets of propext, Classical.choice, Quot.sound. No sorry or native_decide.

* CarouselStarter33.lean: 67c9ef83797e37fabdb8fc99990c5e62d72ac00f.
* CarouselComplement34.lean: 4e155e396e180b9d7d1723cb86f3f7b843e4a8e5.
* CarouselTerminalFull34.lean: 42f0fa9261f4ce8ad2d15f0368e178942762f811.
* CarouselTerminalExact34.lean: 203c9567caa9dc5a4666099bc586f1eb077bb69c.

## Scope of verification

This is a complete formal proof of the universal four-hold terminal implication, not the complete odd-order classification. Existence of the four held rows in unbounded composite bases is still obtained by the analytic constructions of A34/A2 and the pinned earlier A24/A50 proofs. Primary source full-text scope/priority and independent complete reviews are not cleared. No verified-problem count increment.
