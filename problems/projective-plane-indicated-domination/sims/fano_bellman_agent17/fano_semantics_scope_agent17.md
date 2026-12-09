# Formal semantic bridge for the Fano Bellman certificate

Agent 17, 4 December 2026.

## Result

FanoGameSemanticsAgent17.lean imports the existing frozen aggregate FanoBellmanCertificateAgent17 and proves

    theorem gameValue_eq_certified (u : Nat) (hu : u < 16384) :
      gameValue u = value u

and, in particular,

    theorem actual_full_game_value : gameValue 16383 = 8

The definition of gameValue does not refer to the proposed value table. It is a well-founded recursive minimum over currently undominated indications and maximum over every response in the indicated vertex's original closed neighborhood. Responses are not restricted to undominated vertices. Its minimum uses List.min?, so it has no artificial numeric cap.

## What is formally connected

The companion proves:

1. Every valid mask satisfies the Bellman equation certified by the existing 128 chunk theorems. Those finite proofs are imported and reused, not recomputed.
2. Every legal reply strictly decreases the numeric undominated mask. The proof is generic for the list of vertex deletions; the only finite graph check used here is the fourteen-vertex neighborhood symmetry.
3. The termination guard in the recursive definition is never taken on a legal reply. The exported gameValue_recursion is the unguarded legal minimax equation.
4. The ordinary legal minimax equation has a unique solution on masks below 16384, as proved by legalMinimax_unique.
5. The certified values equal that solution at every one of the 16384 states.
6. Every valid nonempty state has a legal indication, and every legal vertex has its self response.

The original Bellman checker starts its minimum at 14. The companion does not assume that this cap is harmless. It proves a separate inexpensive table-only bound, value u < 14, by kernel reduction and uses a generic minimum lemma to remove the cap. This additional check reads the proposed table; it does not rerun any Bellman neighborhood search.

## Compilation and axioms

Use the supplied Lean 4.36.0-rc2 runtime from the workspace root:

    LEAN_PATH=fano_audit lean_runtime/lean-4.36.0-rc2-linux/bin/lean \
      -o fano_audit/FanoGameSemanticsAgent17.olean \
      fano_audit/FanoGameSemanticsAgent17.lean

The compilation output is in fano_semantics_compile.log. The semantic theorems print exactly the ordinary standard dependencies propext, Classical.choice, and Quot.sound. The new table-bound check itself has no axioms. There are no new axioms, sorry terms, or native_decide uses.

The generator build_semantic_bridge.py is included for reproducibility. Its only generated bulk is the finite interval dispatch to the already proved chunk theorems.

## Scope

This is a formal completion of the game-recurrence interpretation for the exact bitmask game specified by the imported replies and child definitions. It proves a genuinely independent recursive value and uniqueness, rather than renaming the proposed table. It does not add a separate graph-set library, explicit strategy objects, real-rank formalization, or an additional original-problem claim. The existing finite certificates and their source files are unchanged.

## Repository reproduction

From this `sims/fano_bellman_agent17` directory, first build the frozen base and chunk sources with the existing bundle runner. With Lean4.36.0-rc2 and the aggregate `.olean` available here, run `LEAN_PATH=. lean -o FanoGameSemanticsAgent17.olean FanoGameSemanticsAgent17.lean`. The workspace command above records the actual successful run; this relative command gives the corresponding repository layout. The imported aggregate and all previously published finite proofs remain unchanged.
