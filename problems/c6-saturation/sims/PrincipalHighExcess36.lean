import Lean

/-
Arithmetic consequences of the principal-component high-excess accounting.
The graph-theoretic hypotheses are stated in the accompanying manuscript;
this file checks the integer elimination after those hypotheses are proved.
-/

theorem exceptional_zero_count_le_half_excess
    (E Z : Nat) (h : 2 * Z <= E) : Z <= E / 2 := by
  omega

theorem expensive_piece_count_bound
    (E P Z : Nat) (hp : P <= E) (hz : 2 * Z <= E) :
    P + Z <= E + E / 2 := by
  omega

theorem principal_charge_bound_from_badness
    (E Q S P Z : Nat)
    (hq : 5 <= Q)
    (hbad : E + Q - 4 <= 5 + 2 * E + 3 * (P + Z) + S)
    (hp : P <= E) (hz : 2 * Z <= E) :
    Q <= 9 + 4 * E + 3 * (E / 2) + S := by
  have hpieces := expensive_piece_count_bound E P Z hp hz
  omega

theorem special_charge_bound_large_y
    (E R h S : Nat)
    (hR : 2 * R <= 3 * E)
    (hh : h <= E)
    (hS : S <= 2 + R + h) :
    S <= 2 + E + (3 * E) / 2 := by
  omega

theorem special_charge_bound_small_y
    (E h S : Nat)
    (hh : h <= E)
    (hS : S <= 3 + h) :
    S <= E + 3 := by
  omega

theorem principal_charge_bound_large_y
    (E Q S R h : Nat)
    (hQ : Q <= 9 + 4 * E + 3 * (E / 2) + S)
    (hR : 2 * R <= 3 * E)
    (hh : h <= E)
    (hS : S <= 2 + R + h) :
    Q <= 8 * E + 11 - 2 * (E % 2) := by
  have hs := special_charge_bound_large_y E R h S hR hh hS
  omega

theorem principal_charge_bound_small_y
    (E Q S : Nat)
    (hE : 3 <= E)
    (hQ : Q <= 9 + 4 * E + 3 * (E / 2) + S)
    (hS : S <= E + 3) :
    Q <= 8 * E + 11 - 2 * (E % 2) := by
  omega

theorem principal_seed_order_bound
    (E Q n : Nat)
    (hQ : Q <= 8 * E + 11 - 2 * (E % 2))
    (hn : n <= 54 * Q + 192 * E + 42) :
    n <= 624 * E + 636 - 108 * (E % 2) := by
  omega
