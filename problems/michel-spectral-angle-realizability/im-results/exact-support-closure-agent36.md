# Singly exponential exact-support algorithm and necessity of zero coordinates

Agent 36, 12 December 2026. **Improvement to the author-level candidate**, not a separately counted original problem. Read [main manuscript](general-spectral-angle-agent36.md), §§2,4, for the row lemma and partition characterization. This addendum replaces the expensive partition search for unsigned exact support by a polynomial closure for each fixed eigenvector support.

## 1. Theorem

For any n×n zero/nonzero pattern G, angle θ∈(0,π), and prescribed nonempty support S of the complex eigenvector, existence of an exact-support real matrix with eigenvalue exp(iθ) and that eigenvector support is decidable in O(n³) elementary operations. The tests use only q, the reduced denominator of θ/π, if q≤n, or a single generic case for irrational θ/π and q>n. The whole exact-support angle set can therefore be computed in O(2^n n⁴) naive operations, improving the n^{O(n)} finite-phase algorithm. SCC decomposition can be used first.

This is specifically for unsigned exact support: independent nonzero real edge weights, arbitrary signs. The signed Farey cell theorem and its separate algorithm remain valid.

## 2. Forced closure for fixed S

Normalize nonzero eigenvector coordinates to unit magnitudes and write projective phases φ_j∈R/πZ for j∈S. For each row i let I_i be the incoming vertices in S. The target is a nonzero vector with line φ_i+θ when i∈S, and zero otherwise. The exact combination criterion in §4.1 of the main manuscript is used below.

Reject immediately if some i∈S has I_i empty, or some i outside S has exactly one incoming vertex in S. Empty input and zero target pass automatically.

Maintain a consistent set of forced equations of form φ_v=φ_u+kθ, k∈{0,1}, initially none. As in the permissive algorithm, each component has a free common base and integer potentials h_j, with equality of integer multiples checked modulo q when finite and exactly otherwise. A "key" of an input j is (component(j),h_j); a nonzero target i has key (component(i),h_i+1). Normalize potential values modulo q if applicable. Two keys agree exactly when the corresponding lines are forced equal by the current equations. Distinct keys in different components may coincide in some solution but need not do so.

Repeat scans of all rows; group their active inputs by current keys and retain each group's multiplicity.

* **One input group.** If the target is nonzero, every actual solution has all inputs on that line, so the target must lie on it. Force φ_j=φ_i+θ for an incoming j. If the target is zero, the initial rejection already guarantees at least two inputs, and the row passes.
* **Two input groups, at least one singleton.** If the target is zero, any solution keeping the two input directions distinct fails: its singleton direction has necessarily zero coefficient. Therefore force equality of the two groups (φ_j=φ_k for representative inputs). For a nonzero target, force the same equality if the target key agrees with the OTHER group relative to some singleton. Indeed that singleton's coefficient would be zero whenever the input groups remain distinct, because the target is forced to lie on the other line. If neither condition applies, no additional equality is forced by this rule.
* All remaining rows (two groups both nonsingleton or at least three groups) need no new equation.

For each forced equation, check the existing potential difference if its vertices already share a component; reject on inconsistency. Otherwise merge their components, translating one component's potentials to satisfy the new equation. Continue until a complete scan makes no merge.

Necessity follows by induction: each added equation must hold for every exact realization on S by the preceding explicit local tests. In particular a failed equation excludes every realization on S.

Conversely, suppose the closure is consistent and saturated. Choose component base phases successively avoiding unintended equality among the finite collection of input and target labels X_j and Y_j; differences between different components forbid only finitely many base choices. The resulting lines agree precisely when the keys agree. Every active row with one input group satisfies the forced target relation. Every zero-target row with one input group has at least two inputs and can cancel. At a row with exactly two groups, both multiplicities ≥2 means every target is possible, and if a singleton exists its coefficient is nonzero-allowable because any forbidden target would have triggered the equality merge. At a row with at least three groups, no column is essential, and every target works. Thus every row passes the exact real-combination lemma. Select all nonzero real row coefficients independently, filling entries from outside S arbitrarily nonzero. This gives an actual exact-support matrix and eigenvector, proving sufficiency.

There are at most |S|−1 merges, each rebase O(n), and each scan needs at most O(n²) input work with a dictionary of keys (or integer component buckets); total O(n³). For the denominator bound, merge equations form a forest on S, each edge carrying increment 0 or ±1. Tests compare either two potentials, a potential with another shifted by one, or a forced equation closing a forest cycle. Any such integer difference has absolute value at most |S|: a forest path has at most |S|−1 edges, with at most one extra ±1 from a target or new equation. Therefore no nonzero difference vanishes mod q when q>|S|. For finite q≤|S| all tests depend only on q and not its reduced numerator. This gives n angle classes for any pattern. Enumerating all 2^n−1 supports and those classes yields the asserted complexity.

## 3. Full eigenvector support cannot be assumed even inside an SCC

A smallest-order example discovered by the companion search has four vertices and matrix family
    A = [[0,0,0,a],
         [0,0,0,b],
         [c,d,0,0],
         [0,e,f,0]]
with all six weights a,b,c,d,e,f nonzero real. Its graph is strongly connected. At λ=i, one realization is a=b=c=f=1, d=e=−1, with eigenvector v=(-i,-i,0,1). Direct multiplication gives Av=(1,1,0,i)=iv. Hence π/2 is attainable in exact support.

But every eigenvector for i in this exact family must have v_3=0, using 1-based coordinates. First, the initial two rows require v_1=−ia v_4 and v_2=−ib v_4. If v_4=0 these force v_1=v_2=0 and the third row forces v_3=0, impossible for an eigenvector. Thus v_4≠0. The third row gives v_3=−(ca+db)v_4, a real multiple of v_4. The last row becomes
    i v_4 = −i eb v_4 − f(ca+db)v_4 .
Divide by v_4 and compare real parts: f(ca+db)=0, hence ca+db=0 as f≠0. Consequently v_3=0. This verifies the structural obstruction without any numerical search assumption. The search found no smaller example among order≤3 patterns; we do not need or claim a general theorem about minimal order beyond this explicit verified finite check.

It is therefore not valid to extend the permissive full-support lemma directly to exact support. Enumerating support choices remains in the proved algorithm.

## 4. Reproducible checks and open algorithmic questions

[Exact closure script](../sims/exact_closure.py) uses the first manuscript's [phase grid](../sims/spectral_angle.py) as an independent algorithmic reference. Local tests on 12 December 2026:
- 10,850 fixed-support tests over all zero patterns of order ≤3, each relevant denominator and generic sample, checked against exhaustive rational phase grids.
- 7,434 fixed-support tests for random order 4 and 5 patterns with small supports (seed 42136), compared against exhaustive grids.
- A search for a full-support obstruction found the analytic four-vertex example above after checking the strongly connected order≤3 patterns.

All computations use integer/Fraction arithmetic and are merely regression checks for the proof. A separate local experiment found that feasible support families were closed under union in all unsigned patterns of order≤4 and several thousand random higher-order patterns. This is an unproved observation, not needed by the theorem. A union-closure or stronger maximal-support theorem, if established, could further reduce the support search. No assertion of polynomial-time exact support for unknown support, or complexity lower bound, is made.

This proof does not change the original source scope/priority status or verified solution count. The central permissive problem remains one complete author-level candidate pending two independent nonauthor reviews. The exact-support extension is strengthened; the signed and bounded-magnitude scope is unchanged.
