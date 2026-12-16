import Lean

/-!
Arithmetic sublemmas for the exactly-one-C4 domination proof.

This file verifies only the integer weight estimate and final floor identity.
The graph-structural argument and the application of Cheng--Shen--Zhang
Proposition 2.1 remain in the accompanying mathematical manuscript.
-/

theorem one_cycle_weight_bound (n b : Nat) (hn : 4 <= n)
    (hb : b = 4 \/ b = 6) :
    4 * n + b - 14 <= 4 * (n - 2) := by
  omega

theorem one_cycle_floor_identity (n : Nat) (hn : 2 <= n) :
    2 + (n - 2) / 3 = (n + 4) / 3 := by
  omega

theorem shared_edge_weight_bound (n b : Nat) (hn : 4 <= n)
    (hb : b = 4 \/ b = 6) :
    4 * n + b - 12 <= 4 * n - 6 := by
  omega

theorem shared_edge_floor_identity (n : Nat) (hn : 4 <= n) :
    (4 * n - 6) / 12 = (n - 2) / 3 := by
  omega

theorem one_cycle_weight_floor_identity (n : Nat) (hn : 4 <= n) :
    (4 * n - 8) / 12 = (n - 2) / 3 := by
  omega

theorem shared_edge_weight_bound (n b : Nat) (hn : 4 <= n)
    (hb : b = 4 \/ b = 6) :
    4 * n + b - 12 <= 4 * n - 6 := by
  omega

theorem shared_edge_floor_identity (n : Nat) (hn : 4 <= n) :
    (4 * n - 6) / 12 = (n - 2) / 3 := by
  omega
