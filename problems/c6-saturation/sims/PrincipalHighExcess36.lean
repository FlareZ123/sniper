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

theorem coupled_rank_port_bound
    (E P R h : Nat)
    (hr : 2 * R + h <= E + 2 * P)
    (hh : h <= E) :
    R + h <= E + P := by
  omega

theorem principal_charge_bound_large_y
    (E Q S P Z R h : Nat)
    (hbad : E + Q - 4 <= 5 + 2 * E + 3 * (P + Z) + S)
    (hp : P <= E) (hz : 2 * Z <= E)
    (hr : 2 * R + h <= E + 2 * P)
    (hh : h <= E)
    (hS : S <= 2 + R + h) :
    Q <= 11 + 6 * E + 3 * (E / 2) := by
  have hRH := coupled_rank_port_bound E P R h hr hh
  have hS' : S <= 2 + E + P := by omega
  omega

theorem principal_charge_bound_small_y
    (E Q S P Z : Nat)
    (hE : 3 <= E)
    (hbad : E + Q - 4 <= 5 + 2 * E + 3 * (P + Z) + S)
    (hp : P <= E) (hz : 2 * Z <= E)
    (hS : S <= E + 3) :
    Q <= 11 + 6 * E + 3 * (E / 2) := by
  omega

theorem principal_charge_bound_parity
    (E Q : Nat)
    (hQ : Q <= 11 + 6 * E + 3 * (E / 2)) :
    Q <= 15 * (E / 2) + 11 + 6 * (E % 2) := by
  omega

theorem principal_mark_count_bound
    (E Q A h P Z : Nat)
    (hh : h <= E)
    (hA : A <= 3 * Q + 3 * h + 2 * (E + 2 * (P + Z)) + 2 * E + 1) :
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
    (E Q A S rho ncore nseed P Z h : Nat)
    (hQ : Q <= 11 + 2 * E + 4 * P + 3 * Z)
    (hP : P <= E) (hZ : 2 * Z <= E)
    (hS : S <= 2 + E + P)
    (hh : h <= E)
    (hA : A <= 3 * Q + 3 * h + 2 * (E + 2 * (P + Z)) + 2 * E + 1)
    (hrho : rho <= 5 * E + Q + 2 * S + 6)
    (hcore : ncore <= 5 * A + 11 * E + 3 * S + 6 * Q + 2 * rho)
    (hseed : nseed <= 2 * ncore + 8) :
    nseed <= 545 * E + 576 - 89 * (E % 2) := by
  omega

theorem principal_seed_order_small_y
    (E Q A S rho ncore nseed P Z h : Nat)
    (hE : 3 <= E)
    (hQ : Q <= 12 + 2 * E + 3 * P + 3 * Z)
    (hP : P <= E) (hZ : 2 * Z <= E)
    (hS : S <= E + 3)
    (hh : h <= E)
    (hA : A <= 3 * Q + 3 * h + 2 * (E + 2 * (P + Z)) + 2 * E + 1)
    (hrho : rho <= 5 * E + Q + 2 * S + 6)
    (hcore : ncore <= 5 * A + 11 * E + 3 * S + 6 * Q + 2 * rho)
    (hseed : nseed <= 2 * ncore + 8) :
    nseed <= 545 * E + 576 - 89 * (E % 2) := by
  omega
