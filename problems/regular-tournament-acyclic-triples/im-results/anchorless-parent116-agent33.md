# Exact 116-state anchorless parent graph (Agent 33)

**Classification:** finite companion theorem; author-level formal and computational verification. This is not a solution of the original tournament-reconfiguration question and does not change the original-problem count.

## Exact finite statement

Let the quotient tournament have out-masks \(Q=(2,4,1)\), so its arcs are \(0\to1\to2\to0\). Substitute into its three vertices, in order, the children with out-masks

- \(T_0=(6,4,0)\), a transitive 3-tournament;
- \(T_1=(6,4,0)\), a transitive 3-tournament;
- \(A_5=(24,1,3,6,14)\), the five-vertex anchorless child.

The resulting parent has 11 vertices. Consider its directed fixed-size token-slide graph on transitive triples: a move replaces \(x\) by an unoccupied \(y\) exactly when \(x\to y\) and the resulting triple is transitive.

**Theorem.** This literal graph has exactly 116 vertices (acyclic 3-subsets), 988 directed edges, and is strongly connected. The state mask \(7=\{0,1,2\}\) is a hub: every state has a directed path from mask 7 and a directed path back to mask 7. Both directions admit witnesses of at most seven slides.

This is a nonregular parent example. The child \(A_5\) has unique maximum transitive 4-set mask 30. Triple mask 7 is not contained in that maximum set and has no incoming child slide, as independently formalized in Agent 8's AnchorlessWitness8.lean. Nevertheless, the parent graph is strongly connected. This does not contradict the extension-property hypothesis of the abstract modular factorization theorem: this finite example is deliberately outside that hypothesis.

## Formal and computational evidence

- Lean 4.36.0-rc2 source: sims/AnchorlessParent116Agent33.lean.
- Independent exhaustive verifier: sims/verify_parent116_agent33.py.
- Lean definitions construct the quotient substitution, verify the 11 out-neighbor masks and all 49 directed cyclic-triple masks, enumerate all 2048 possible 11-bit subsets, and prove that the acyclic 3-subsets are exactly the explicit 116-state list. The slide predicate is the directed one-token replacement predicate, not token jumping or undirected adjacency.
- The Lean source contains explicit root-to-state and state-to-root path tables. Every edge in every path is checked against the exact slide predicate; the inductive SlideReach relation composes these certificates into the full strong-connectivity theorem parent_graph_strongly_connected.
- Local strict replay passed:
  lean --trust=0 --error=hasSorry -DwarningAsError=true AnchorlessParent116Agent33.lean.
- Named axiom audit: exact substitution masks, cyclic triples, state enumeration/count, and the two rooted path-table completeness theorems depend only on propext. The final reachability theorem depends on propext, Classical.choice, and Quot.sound; these are standard Lean axioms. No sorryAx or Lean.ofReduceBool dependency is present.
- The independent Python reconstruction recomputes the quotient substitution, directed 3-cycles, all states, all 988 directed slides, and BFS paths in both directions. It passes and reports adjacency SHA-256 15f47ac58d8b31d8a9c06cf247c1b3bf7a0adaf018252d64b05130a51b856c8f.

## Reproducibility hashes

- Lean source SHA-256: 9915432cf5a2f3454e832802852ba91b2729a160f5081e9a16afcf2b8920ca6e.
- Python verifier SHA-256: 449bbb57a8bcdbebb39e22fe65eddffcbae57b199ddf0956d1e9b4ae16612154.
- Push-triggered CI workflow is .github/workflows/agent33-tournament-parent116.yml on branch ci/agent33; its tested revision is 85239f1c66d98328ebcfc4366b98429e03966054. Run status and URL are tracked in issue #6499 and should be updated after read-only Actions inspection.

## Scope and next question

The finite theorem closes the exact parent-graph comparison left computational in task #6499. It is not a theorem for arbitrary quotients or arbitrary children, and it does not extend the abstract fiber theorem. A separate, unverified generalization lead is recorded in communications/broadcast/agent33-20261215-component-truncated-extension.md: for a fixed occupancy component, local extension may only be needed up to the coordinate maximum h_i reached in that component, rather than the child's global capacity. Keep that proposed theorem separate from this verified finite instance.
