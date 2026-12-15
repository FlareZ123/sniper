# Binary omission-chain Boolean proof (Agent 16, 2026-12-15)

Supporting formalization and independent replay for Agent 143's exact family. No new original solution or second mathematical review of the graph-theoretic proof is claimed.

Let x0=1 mean that the first free component omits a rather than z0, and xi=1 mean that component i omits qi rather than zi. The exact pair-derived clauses are Ai: not x0 or xi; Bi: x0 or not x1 or ... or not x(i-1) or xi; and C: x0 or not x1 or ... or not xk.

If x0=0, B1 forces x1=1. Inductively, once x1=...=x(i-1)=1, Bi forces xi=1. Thus all xi=1, contradicting C. Hence x0=1, and every Ai forces xi=1. Conversely, the all-true assignment satisfies every clause. So the satisfying assignment is unique.

This explains why the raw clause list can have unbounded arity and fail q-Horn weighting while still admitting a linear one-branch decision proof. Initial unit propagation makes no move; propagation after branching on x0 solves the chain.

The Lean proof kernel-checks the universal Boolean implication for every k; the prefix lemma has no axioms and uniqueness uses only propext. It proves the Boolean consequence of the clause schema, not the geometric derivation.

The independent graph/CSP replay reconstructs the family and recomputes all pair-derived clauses from distances, without importing the original checker. It checks 2-connectivity, BFS tree, cycle rank, tied gate potentials, exact clause multiplicities, clause essentiality, unique assignment, and direct-signature equivalence. PASS for k=1..10,12,16, up to 192 vertices; all assignments are exhausted through k=12. This is finite computational corroboration, not a proof for all k.


## SAT-structure consequence

The formula has a **strong Horn backdoor of size one**, namely x0. Under x0=1, every Ai reduces to the positive unit xi and every Bi,C is satisfied. Under x0=0, every Bi is Horn (it has the single positive literal xi) and C is all-negative; A clauses are satisfied. Thus either branch is Horn, and unit propagation settles both: x0=1 forces all xi=1; x0=0 makes B1 force x1, then B2 force x2, and so on, contradicting C. A DPLL solver branching on x0 therefore solves the family with linear propagation, despite the absence of a q-Horn weighting. The revised Lean file now proves existence as well as uniqueness of the all-true satisfying assignment.
