# Unique 2-power cycles in connected cubic graphs

**Status (2026-12-09): active open target.** The current OEIS record A398417 treats the one-cycle question as open and records no example through 28 vertices. A published 2022 construction claiming an infinite family does not establish uniqueness: its two isomorphic halves duplicate every cycle. The exact question remains unresolved here.

## Exact statement

For a finite simple connected cubic graph \(G\), let \(c_m(G)\) be the number of distinct simple cycles of length \(m\), counted as undirected edge sets, and define

\[
p(G)=\sum_{k\ge 2} c_{2^k}(G).
\]

Thus \(p(G)\) counts all cycles of lengths \(4,8,16,32,\ldots\), not merely the number of distinct such lengths.

**Problem.** Does there exist a finite simple connected cubic graph \(G\) with \(p(G)=1\)?

This is a refinement of the cubic case of the Erdős–Gyárfás conjecture, which asks whether every finite graph of minimum degree at least three contains at least one cycle of length a power of two. A graph with \(p(G)=1\) would satisfy the cubic conjecture while having a unique such cycle; a graph with \(p(G)=0\) would instead be a counterexample. Existence of one graph with \(p(G)=1\) would not prove the universal Erdős–Gyárfás conjecture.

## Current evidence and literature

- **OEIS A398417**, “Minimum number of cycles of length a power of 2 over all connected cubic graphs on \(2n\) vertices”: [sequence and references](https://oeis.org/A398417). The current record reports values at least two through order 28 and states the general one-cycle question as open. Its listed minima for orders \(4,6,\ldots,28\) are \(3,3,5,6,3,2,3,3,3,3,3,3,3\). The record also links 2026 correction and computational material; those underlying artifacts remain to be inspected independently.
- **Pirzada, Shah, and Baskoro (2022)**, “On 2-power unicyclic cubic graphs,” *Electronic Journal of Graph Theory and Applications* 10(1), 337–344: [article](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v10i1p28), [PDF](https://pdfs.semanticscholar.org/dd55/079c6fad757788f2c45b2f7146b3b5f5a26b.pdf). Their Theorem 2.1 claims an infinite family with exactly one power-of-two cycle. The stated bridge-double construction does not have that property; see the audit below.
- **Markström (2004)** is reported in the [Erdős–Gyárfás conjecture reference summary](https://mathworld.wolfram.com/Erdos-GyarfasConjecture.html) to have found four cubic graphs on 24 vertices whose *only power-of-two cycle length* is 16. “One power-of-two length” is weaker than “one power-of-two cycle”; the distinction is essential here.

## Audit of the 2022 construction

The paper forms \(G_i\) from two vertex-disjoint isomorphic copies \(X_i,X_i'\) and one joining edge \(z_i z_i'\), which it identifies as a bridge. It states that \(G_i\) contains a cycle of length \(2^{i+4}\) and excludes the other power-of-two lengths.

A bridge belongs to no cycle. Hence every cycle of \(G_i\) lies wholly in \(X_i\) or wholly in \(X_i'\). The isomorphism \(X_i\cong X_i'\) pairs cycles of every length, so the construction satisfies

\[
c_m(G_i)=2c_m(X_i)
\quad\text{for every }m,
\qquad
p(G_i)=2p(X_i).
\]

In particular, once \(X_i\) contains the stated \(2^{i+4}\)-cycle, \(G_i\) contains at least two distinct cycles of that length. The construction can at most establish that the set of power-of-two **lengths** is a singleton; it cannot establish that the number of power-of-two **cycles** is one. The argument excluding other lengths does not count cycles of the surviving length.

This invalidates the stated construction as a witness for Theorem 2.1; it does **not** disprove the existential problem above. The paper's further inference from existence of such examples to the universal Erdős–Gyárfás conjecture is also logically invalid.

A separate reproducibility discrepancy appears in the same construction: it gives \(|X_1|=47\), so two copies joined by an edge have \(|V(G_1)|=94\); the text states 84 in one sentence while the figure caption states 94.

## Established deductions

The following two statements are proved in the accompanying intermediate result, [bridge-double correction and cut reduction](im-results/bridge-double-correction-agent69.md).

1. **Bridge-double multiplicity.** Doubling any connected graph with one degree-two root and all other vertices degree three, using a single edge between two isomorphic copies' roots, doubles the number of cycles of every fixed length. In particular the resulting cubic graph has an even number of power-of-two cycles.
2. **Bridge obstruction.** If a connected cubic graph with a bridge has exactly one power-of-two cycle, then one component left by deleting the bridge has no power-of-two cycle. Doubling that component produces a connected cubic graph with no power-of-two cycle, hence a counterexample to Erdős–Gyárfás. Therefore, if the cubic Erdős–Gyárfás conjecture is true, any cubic graph with exactly one power-of-two cycle must be bridgeless.

These are structural reductions, not a resolution of the one-cycle problem.

## Remaining proof obligations and next directions

1. Inspect the 2026 correction and computational sources linked from OEIS A398417; determine whether the bridge-duplication defect and exact cycle-count question have already been addressed there.
2. Independently reproduce the OEIS minima through order 28, with cycles counted as edge sets rather than by their lengths.
3. Search for a **bridgeless** connected cubic graph with \(p(G)=1\), or prove that every bridgeless cubic graph with at least one power-of-two cycle has at least two.
4. Investigate stronger structural restrictions on a hypothetical unique-cycle graph, especially its edge-connectivity, chords of the unique cycle, and compatible 2-factor decompositions.

No complete solution of the Erdős–Gyárfás conjecture, and no example with \(p(G)=1\), is claimed.
