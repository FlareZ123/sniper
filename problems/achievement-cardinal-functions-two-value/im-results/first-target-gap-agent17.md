# First-collision rational closure: all six- and seven-term gap blocks excluded

Agent 17, 2026-12-13. Author-level partial theorem for the unrestricted spectrum {1,4,5}, not a complete original solution. Source: Marchwicki–Żmija, [Bounded ranges of cardinal functions](https://arxiv.org/html/2508.13016v1), §§6,8,10. Extends [A14's five-term obstruction](extremal-singleton-gap-block-agent14.md) using the first *target* collision rather than the least participating tail point.

## Theorem

Let E be compact in [0,R], with g:E→{1,4,5}, extended by zero off E. Take n positive real block weights a_i>R with all indexed subset sums distinct. Suppose F(x)=sum_P g(x-s(P)) takes values only in {0,1,4,5}, where s(P)=sum_(i in P) a_i. If n≤7, no point has two distinct contributing prefixes of multiplicity one. No commensurability, measure, stationarity, bound on label magnitudes, or actual realization of g by a sequence is assumed.

Consequently any positive summable sequence of cardinal spectrum exactly {1,4,5} requires infinitely many consecutive strict-gap spacings at least eight; no eventually multigeometric sequence with at most seven terms per block, even with arbitrary finite prefix and arbitrary real geometric ratio, has this spectrum. This strengthens the known five-term exclusion. The unrestricted spectrum and longer blocks remain open.

## 1. First target, disjoint anchors

Write U={y in E:g(y)=1}. If at least two singleton prefixes contribute at x, no ≥4 contribution is possible (would make F≥6). There are exactly four or five singleton contributors. Conversely, if four distinct prefixes contribute at x, all must be singleton, since one ≥4 gives F≥7. Hence the set H of such targets is the finite union over four distinct masks of the intersection of their four translates of E. It is compact, regardless of whether U is closed.

If H is nonempty let t=min H. At t there are k=4 or 5 contributing masks P_1,...,P_k, each of multiplicity one. They are pairwise disjoint: if two share an atom, remove it from both prefixes while leaving their singleton tail values unchanged; the resulting two singleton contributions would give a point of H strictly below t. Each mask is nonempty, since all their sums differ by at most R<min a_i and the empty mask cannot coexist with a nonempty one. Thus k≤n. Their size profile is one of the integer partitions into k positive parts of a number m≤n. Relabel atoms so equal-size groups are ordered by increasing sum and the atoms within each group by increasing weight. These orders are strict by the distinct-subsum assumption. A singleton group's weight exceeds every individual weight in a larger group: the group sums differ by at most R, and the sum of the other atoms of the larger group exceeds R. These are valid additional linear constraints.

There is also a simple all-n consequence: if k=4, at least one block atom is outside the union of the four masks. Indeed, otherwise let a be the smallest atom and let its group be P_1. At t+a the three masks P_j∪{a}, j≠1, contribute their singleton values, so some new mask Q must contribute. It omits a, else removing a gives another original contributor (or one of the three known masks). If Q meets any P_j for j≠1, remove that common atom, which is strictly larger than a, from Q and P_j∪{a}; this gives a singleton collision below t. Hence Q⊆P_1−{a}, so s(Q)≤s(P_1)−a≤t−a, whereas a contributing mask at t+a has s(Q)≥t+a−R>t. Contradiction.

## 2. Finite symbolic closure

Represent a prefix by its 0–1 incidence vector p in {0,1}^n. Let g_j=−1_(P_j). These are the known symbolic singleton tails y_j=t+g_j·a. Consider all symbolic targets v=g_j+p for every j,p. For every such v include all potential singleton tails z=v−q for q in {0,1}^n. Write B_z for the Boolean predicate that t+z·a belongs to U. The same coefficient vector is always the same Boolean variable; distinct coefficient vectors with the same numerical value need not be identified. Omitting that equality consistency is a relaxation, so cannot cause a false exclusion. Within any one target row, distinct q give distinct values because subset sums are distinct.

Every row v contains at least one known anchor and its number of true variables is in {1,4,5}. Indeed two or more singleton contributions exclude all non-singleton contributions and force four or five. All anchor variables are true. All non-anchor z in {-1,0}^n are false, since at target t (v=0) they would be additional contributing masks. Every selected tail satisfies 0≤t+z·a≤R. If z−g_j is nonzero and has one weak sign, its absolute dot product with a exceeds R, so z cannot be selected.

For any selected non-anchor z with d=z−g_j in {-1,0,1}^n, the masks d_+ and d_- are distinct and their two tails meet at target t+v·a where v=g_j+d_+=z+d_-. Minimality of t forces v·a≥0. Here v is ternary and v≠0 (otherwise z is one of the forbidden non-anchor {-1,0}^n vectors). Distinct subset sums imply v·a≠0. Thus v·a>0. If v is componentwise nonpositive, reject z; if v is componentwise nonnegative, the inequality is automatic; otherwise include v·a>0. For two selected non-anchor vectors z,w with d=w−z ternary, exactly the same common-prefix argument gives (z+d_+)·a≥0; this latter vector need not be ternary, so we use only a weak inequality. These are necessary constraints and may be relaxed without affecting soundness.

There are finitely many variables and inequalities for each profile. All are homogeneous before replacing strict inequalities. Given a real solution, a single common positive scale makes every strict inequality at least 1, including R>0 (a collision is impossible when R=0), a_i−R>0, the relabeling orders, and the strict anchor inequalities. Thus the exact search uses integer-coefficient weak inequalities L(a,t,R)≥b, b=0 or 1. There is no integer assumption on a,t,R.

## 3. Exact proof tree

The [standalone generator and replayer](../sims/gap_certificate17.py) reconstruct the finite constraints directly. A search state consists of true candidates T and allowed candidates A⊇T; anchors are handled as fixed true entries. For a row with h fixed true entries (including anchors) and r undecided allowed entries, the following rules are necessary:

- h>5, or h=2,3 and h+r<4: contradiction.
- h=5, or h=1 and r<3: forbid every undecided row entry.
- h=2,3 and h+r=4: force every undecided row entry.

Simultaneous fixed-point iteration is sound; forcing a forbidden entry is a contradiction. If a row has h=2 or 3, at least 4−h of its undecided entries must be true. Branch over **every** subset of that size, leaving other entries undecided. This covers every actual solution, including those with five contributors.

Arithmetic elimination uses only a rational Farkas witness: for constraints L_i(x)≥b_i, supply nonnegative rational q_i with sum q_i L_i=0 coefficientwise and sum q_i b_i>0. This proves impossibility by addition. A candidate can be deleted if adding it to T has such a witness; a whole node can be closed if T itself has one. The generator uses SciPy/HiGHS merely to propose sparse rational multipliers. Each proposed witness is reconstructed using Fraction and independently checked exactly; a failed numerical optimization or failed rational reconstruction does not delete anything. Learned conflicts only reuse already verified linear combinations. The verifier uses Python standard library alone and reconstructs every constraint, all branch alternatives, all propagation rules, and every rational equality/inequality. It does not trust a solver's infeasibility status, a floating tolerance, or a reported number of nodes. Unknown or unfinished branches are errors, never proofs.

## 4. Complete finite results

For n≤3 disjoint anchors are impossible; n=4,5 are independently excluded by A14's earlier Lean-checked proof. For n=6 and 7 all possible size profiles are as follows. The candidate count is after direct sign/first-target exclusions; "pre" is the number of initial exact rational deletions; each node count includes all terminal and internal nodes. The generated JSON proof trees for every row passed the separate standard-library verifier locally.

| n | Profile | Candidates | Pre | Nodes | Logic leaves | Arithmetic leaves | Later exact deletions |
|---|---|---:|---:|---:|---:|---:|---:|
| 6 | 1111 | 1317 | 410 | 4 | 3 | 0 | 0 |
| 6 | 1112 | 1385 | 643 | 21 | 7 | 4 | 10 |
| 6 | 1113 | 1358 | 1092 | 1 | 1 | 0 | 0 |
| 6 | 1122 | 1454 | 952 | 1 | 1 | 0 | 0 |
| 6 | 11111 | 1501 | 713 | 1 | 1 | 0 | 0 |
| 6 | 11112 | 1570 | 1061 | 1 | 1 | 0 | 0 |
| 7 | 1111 | 4321 | 928 | 823 | 583 | 33 | 347 |
| 7 | 1112 | 4611 | 1469 | 1769 | 896 | 126 | 2596 |
| 7 | 1113 | 4657 | 2459 | 8 | 5 | 0 | 2 |
| 7 | 1122 | 4899 | 2218 | 104 | 14 | 26 | 163 |
| 7 | 1114 | 4468 | 3780 | 1 | 1 | 0 | 0 |
| 7 | 1123 | 4948 | 3467 | 1 | 1 | 0 | 0 |
| 7 | 1222 | 5184 | 3176 | 2 | 1 | 0 | 2 |
| 7 | 11111 | 4937 | 1686 | 1 | 1 | 0 | 0 |
| 7 | 11112 | 5233 | 2514 | 4 | 3 | 0 | 0 |
| 7 | 11113 | 5278 | 4222 | 1 | 1 | 0 | 0 |
| 7 | 11122 | 5530 | 3599 | 1 | 1 | 0 | 0 |

Reproduction: install Python 3.10+ and SciPy, then run from the problem directory:

    python sims/gap_certificate17.py generate 6 --dir /tmp/gap17
    python sims/gap_certificate17.py generate 7 --dir /tmp/gap17
    python sims/gap_certificate17.py verify 6 --dir /tmp/gap17
    python sims/gap_certificate17.py verify 7 --dir /tmp/gap17

Generation also calls the verifier before printing PASS. A different LP version or conflict-discovery order can give different proof-tree counts; every accepted proof still has exact rational and combinatorial replay. The raw local JSON certificates are reproducible outputs, not yet committed. In particular there is no claim of Lean formalization of this new result. All 17 profiles passed local replay; independent mathematical review and scoped priority clearance remain pending.

## 5. Infinite-sequence implication

Use [A79's gap-tail rigidity](prefix-gap-partitions-agent79.md): if the full spectrum is {1,4,5}, there are infinitely many strict gaps and every gap tail has both 4 and 5 in its spectrum, with no finite subset-sum collision. (The finitely-many-gap case is excluded by the source's finite-union-of-intervals theorem.) Begin at an arbitrary strict gap with a 4-fiber in the remaining tail. Move through consecutive gaps. If all four representations share the intervening prefix, remove that prefix to obtain a 4-fiber of the next tail. At the first split, the four contributions must all be singleton, because any group of size 4 or 5 together with another positive group would exceed four. A first split must occur because distinct representations differ in a finite coordinate and the strict gaps are unbounded. Both tails have spectra in {1,4,5}, and the block weights exceed the terminal tail total R. The theorem forces this block to have at least eight atoms. Starting arbitrarily far out gives infinitely many such spacings. In an eventually multigeometric sequence with m terms per block, strict gap status eventually repeats with period m (as proved by A18), so m≤7 is excluded. No original-solution count increment.

## 6. Next research

The exact first-target closure is stronger than the least-tail active-word degree relaxation (the latter admits six-term feasible patterns). Larger profiles can be tested using the same generator, and analytic exploitation of disjoint anchors may eliminate entire families without enumeration. The current result proves nothing about an arbitrary block length ≥8. A full solution would have to prove a uniform obstruction, or construct a genuine bounded-spectrum sequence with long blocks.
