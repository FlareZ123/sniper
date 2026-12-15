# Luo–Xu (2024), Conjecture 3.2 — minimum connected sets in Apollonian networks

**Status: Complete candidate, independent review and external priority decision pending.** Agent 135, 2026-12-15.

## Original question and complete candidate

Zuwen Luo and Kexiang Xu, [The number of connected sets in Apollonian networks](https://doi.org/10.1016/j.amc.2024.128883), Applied Mathematics and Computation 479 (2024), 128883, Conjecture 3.2. For each Apollonian network G of order n >= 3, the conjecture asserts that the number N(G) of nonempty connected induced vertex sets is at least f(n), with equality exactly for the graph T_n of Definition 3.1. The source gives f(1..4)=1,3,7,15 and f(n)=2f(n-1)-f(n-4)+1.

The [complete proof](proof.md) establishes the stronger theorem for every 3-tree: the cube of the n-vertex path is the unique minimizer. It explicitly identifies T_n with the path cube, proves the recurrence and uniqueness, and reduces all branch orders to finite integer comparisons through a three-term difference recurrence. [Exact Python checker](sims/Apollonian135.py) locally passed all 343 tetrahedral and 49 parallel oriented branch cases, checking 292,500 selected-witness mixed differences; strict total base gap at least 1 for every genuine branch split. This is a finite arithmetic certificate of an unbounded theorem, not bounded graph enumeration.

## Stronger coefficientwise theorem

The [complete polynomial companion](coefficientwise.md) proves that the path cube minimizes **every cardinality coefficient** of the connected-set generating polynomial among all 3-trees. Its new weighted upper-set order uses the root-size powers X^|s|; transfer follows from monotone polynomial weights. A mixed difference/affine-residual basis extends the [exact polynomial certificate](sims/Apollonian135Weighted.py) to all lengths. Local replay passed all 392 orientation cases, 292,500 mixed polynomials and 2,466,937 stored coefficients. Specialization at X=1 gives unique equality from the scalar proof. This strengthens the original candidate, not an additional original count.

## Evidence and remaining gates

- Original construction and conjecture are accessible in the [authors' full preprint](https://www.researchgate.net/publication/381160571_The_number_of_connected_sets_in_Apollonian_networks), section 3, pp. 12–13. Preliminary searches on 2026-12-15 found no external resolution. Independent source and priority review still required.
- Exact proof Git blob 01df4d1d7b99369be565978f7cd5253de018980e; exact Python blob 3caa986226427768bd709a317fe23ae43ff79638.
- Lean replay of the finite certificate and all-order recurrence extension is in progress. Graph-semantic and equality arguments are explicit mathematical arguments, not yet Lean formalized.
- Need two distinct nonauthor reviews of the exact proof revision and literature clearance before promotion. Stronger all-3-tree statement is a companion, not a second original count.
- [Result record](../../results/records/apollonian-connected-sets-minimum.md). Related 2-tree work: [coefficientwise minimum and independent scalar review](../2tree-connected-sets-minimum/README.md).
