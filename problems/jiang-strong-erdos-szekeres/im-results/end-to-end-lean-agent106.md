# End-to-end Lean proof of the finite negative answer (A106, 2026-12-13)

[Lean source](../sims/StrongES106Full.lean), exact Git blob `296edfa78cdf99e2973e23475de359cd5f3a149a`. This is a second, deterministic proof of the already verified negative answer to Q5.4. Unlike the prior arithmetic certificates, it verifies the complete finite existence implication and the actual hypergraph/order semantics. It does not formalize the original asymptotic estimate and does not supersede A90's numerically smaller k=27 witness.

## Mathematical proof

Let N=(L-1)^2+1. Construct a list of k-element vertex subsets covering every L-element vertex subset. Given any pair of total orders, enumerate vertices by the first order and read their ranks in the second. The ES rank-pair pigeonhole argument yields L vertices on which the orders coincide or reverse. Some covering edge lies inside them and is therefore good.

For a finite incidence problem with A candidate edges, every remaining target incident to at least c edges, and M remaining targets, a greedy edge covers at least cM/A targets by double counting. After s choices, let M' be the number remaining. Induction proves (A+sc)M' <= AM: for the first edge, A times its covered count is at least cM, and the induction bound for the remaining s-1 choices combines with this inequality using M' <= M. If sc >= A, every batch halves the remaining count. b batches leave zero provided the initial target count is strictly below 2^b. All calculations here are integral.

Use ordered selections without replacement in the incidence lists. Write (n)_j for the falling factorial. Then A=(N)_k, c=(L)_k and the initial number of ordered targets is (N)_L. Set s=ceil((N)_k/(L)_k). All selected edges are valid k-tuples; sorting their supports and deleting duplicate supports cannot increase the edge count and preserves coverage. Every edge in the resulting hypergraph has exactly k distinct vertices; different sorted edges represent different vertex subsets.

Choose k=52, L=63, N=3845, b=750. The kernel proves (N)_L<2^750, sc>=A and 750s<binom(2602,52). The edge bound is about 0.947564 times the complete-graph count. The binomial coefficient is defined by the exact ordinary falling-factorial quotient (2602)_52/(52)_52. Thus this is a finite counterexample to the equality, independently of any asymptotic approximation or probability assumption.

## Statement fidelity

The vertex set is Fin N. SimpleUniform means the edge list has no duplicate edges and each edge is a sorted, duplicate-free list of length k. canonical_support_unique verifies uniqueness of this representation for equal supports. StrongRanks quantifies over EVERY pair of injective maps a,b : Fin N -> Nat. Every finite linear order has an injective rank map, and conversely each such map induces a linear order. For the selected edge the same disjunct must hold for ALL pairs x,y in that edge with a(x)<a(y): either b(x)<b(y) always, or b(y)<b(x) always. This is precisely agreement or reversal of the induced total orders. In particular neither order is fixed existentially and there is no linear-hypergraph assumption.

The theorem StrongES106.witness52_ranks establishes existence with strict edge-count improvement, SimpleUniform 52, and StrongRanks. It uses no externally assumed combinatorial lemma: Monotone106.erdos_szekeres proves the rank-pair argument, Cover106.cover_design proves coverage by greedy incidence selection, and StrongES106.strong_design transfers it and deduplicates. The proof of strong_ranks also explicitly sorts an enumeration by the first rank function and proves surjectivity and order compatibility.

## Replay

Run:

    lean --error=hasSorry -DwarningAsError=true StrongES106Full.lean

Tested in Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std only. Ten #print axioms reports all pass; axioms are limited to propext, Classical.choice, Quot.sound. There are no sorrys, admits, custom axioms, native_decide, external numerical oracles, or assumed ES/coverage theorems. Exact large-integer arithmetic is proved by decide. The theorem is existential rather than an explicitly materialized astronomical hypergraph. The repository blob equals the locally checked file's Git hash.

No new original-solution count: Q5.4 was already promoted on the unchanged A54 original proof and two independent mathematical reviews, with A106 source/priority clearance. This file is an alternative full formal finite proof, and its general incidence/monotone lemmas are reusable.
