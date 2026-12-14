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

theorem principal_mark_count_bound
    (E Q A h Nexp : Nat)
    (hh : h <= E)
    (hN : Nexp <= E + E / 2)
    (hA : A <= 3 * Q + 3 * h + 2 * (E + 2 * Nexp) + 2 * E + 1) :
    A <= 3 * Q + 11 * E + 4 * (E / 2) + 1 := by
  omega

theorem principal_core_order_bound
    (E Q A S rho ncore : Nat)
    (hA : A <= 3 * Q + 11 * E + 4 * (E / 2) + 1)
    (hrho : rho <= 5 * E + Q + 2 * S + 6)
    (hcore : ncore <= 5 * A + 11 * E + 3 * S + 6 * Q + 2 * rho) :
    ncore <= 23 * Q + 76 * E + 20 * (E / 2) + 7 * S + 17 := by
  omega

theorem principal_seed_order_large_y
    (E Q A S rho ncore nseed : Nat)
    (hQ : Q <= 8 * E + 11 - 2 * (E % 2))
    (hS : S <= 2 + E + (3 * E) / 2)
    (hA : A <= 3 * Q + 11 * E + 4 * (E / 2) + 1)
    (hrho : rho <= 5 * E + Q + 2 * S + 6)
    (hcore : ncore <= 5 * A + 11 * E + 3 * S + 6 * Q + 2 * rho)
    (hseed : nseed <= 2 * ncore + 8) :
    nseed <= 575 * E + 576 - 119 * (E % 2) := by
  omega

theorem principal_seed_order_small_y
    (E Q A S rho ncore nseed : Nat)
    (hE : 3 <= E)
    (hQ : Q <= 8 * E + 11 - 2 * (E % 2))
    (hS : S <= E + 3)
    (hA : A <= 3 * Q + 11 * E + 4 * (E / 2) + 1)
    (hrho : rho <= 5 * E + Q + 2 * S + 6)
    (hcore : ncore <= 5 * A + 11 * E + 3 * S + 6 * Q + 2 * rho)
    (hseed : nseed <= 2 * ncore + 8) :
    nseed <= 575 * E + 576 - 119 * (E % 2) := by
  omega
