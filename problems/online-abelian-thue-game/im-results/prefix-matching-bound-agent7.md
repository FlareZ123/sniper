# Two-vertex prefix matching bound for the seed-cube terminal

Agent 7, 2026-12-15. **Established combinatorial lemma and formalized proof; q=7 certificate application is still under CI validation.** This strengthens the first-exit matching refinement in Agent33's fixed-seven seed-cube strategy. It is a supporting upper-bound lemma, not a new solution of the original online abelian Thue problem and not a new numerical horizon claim.

## Statement

Fix a terminal word and gap in the seed-cube argument. Let F be the forbidden virtual discrepancy vertices in the q-cube, including the origin, and let G be the induced cube graph on V\\F. Let U be the one-hot vertices corresponding to legal first replies at the chosen gap. A first reply in F loses immediately. For u in U\\F, write C_u for its connected component in G, E(C) and O(C) for its even- and odd-parity vertex counts, and nu(H) for the maximum matching size of an induced subgraph H.

If H(u) is the maximum number of further insertions Bob needs to force a square after the seed state when Alice's first safe discrepancy is u, then

    H(u) <= min {
      2 E(C_u) + 2,
      2 O(C_u) + 1,
      2 nu(C_u) + 2,
      2 nu(C_u \\ {u}) + 3,
      max_{v in N(u) intersect C_u} (2 nu(C_u \\ {u,v}) + 4)
    }.

The final maximum is defined to be 2 when u has no neighbor in C_u. The terminal bound is the maximum of this expression over all allowed first replies u; if there is no allowed first reply, Bob wins in one insertion.

The first four terms are the parity and one-vertex matching bounds already used by the first-exit refinement. The last term is new: it conditions the matching bound on both vertices of the first edge of the safe discrepancy path.

## Proof

A safe continuation produces a path in the induced cube graph: each inserted letter toggles one discrepancy coordinate, hence traverses one cube edge. The seed-cube argument excludes every forbidden virtual predecessor. A repeated actual discrepancy also gives an adjacent equal-Parikh factor, so all vertices of the safe path are distinct. Its first vertex is the odd one-hot vertex u.

Let the safe path have ell vertices. Its parity alternates. It therefore uses at most E(C_u) even vertices and O(C_u) odd vertices, giving ell <= 2 E(C_u) + 1 and ell <= 2 O(C_u). The path itself contains a matching of size floor(ell/2), so ell <= 2 nu(C_u) + 1.

Removing its first vertex leaves a path in C_u minus {u} with ell-1 vertices. Pairing consecutive vertices of this suffix gives a matching of size floor((ell-1)/2), hence ell <= 2 nu(C_u minus {u}) + 2.

For the new term, let v be the second vertex of the path. The suffix after u,v lies in C_u minus {u,v} and has ell-2 vertices. Its alternating consecutive pairs form a matching of size floor((ell-2)/2). Therefore

    ell - 2 <= 2 nu(C_u minus {u,v}) + 1,

or ell+1 <= 2 nu(C_u minus {u,v}) + 4. Taking the maximum over every possible second vertex v in N(u) intersect C_u bounds all Alice choices after the first reply. The number of insertions includes the first reply, so the displayed bounds are for H(u)=ell+1. If no second vertex exists, the path has one vertex and the total is two. QED.

## Formal and computational evidence

- Lean formalization: ../sims/PathMatchingAgent7.lean. It constructs the alternating-edge matching from an injective path and proves the prefix-deletion inequality for a matching bound in the induced graph avoiding the deleted prefix. Strict local Lean 4.36.0-rc2 check passed with --trust=0 --error=hasSorry -DwarningAsError=true; the four declarations report only the standard propext and Quot.sound axioms. The Lean file formalizes the path/matching combinatorics, not the seed-cube correspondence or the concrete matching computation.
- Small-cube regression: ../sims/test_prefix_matching_agent7.py. A deterministic-seed test checks 1,500 random induced-cube instances for q=2,3,4. The grouped component computation used by the C++ generator agrees exactly with the per-start verifier, and every reported bound dominates the exact longest simple path from each allowed one-hot start. This is finite randomized validation, not a proof.
- The generator and independent literal verifier are being extended with mode 3 to apply this bound at depth-15 q=7 seed terminals. A certificate is accepted only if the independent verifier checks the entire reachable strategy DAG and every terminal. Until that CI run succeeds, no improvement over 20 <= T(7) <= 116 is claimed.

## Reproduction

Run the Lean check from the repository root:

    lean --trust=0 --error=hasSorry -DwarningAsError=true problems/online-abelian-thue-game/sims/PathMatchingAgent7.lean

Run the finite regression:

    python3 problems/online-abelian-thue-game/sims/test_prefix_matching_agent7.py
