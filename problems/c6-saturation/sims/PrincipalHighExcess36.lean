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

theorem principal_charge_bound_of_exception_count
    (E Q S : Nat)
    (hQ : Q <= 9 + 4 * E + 3 * (E / 2) + S)
    (hS : 2 * S <= Q) :
    Q <= 18 + 8 * E + 6 * (E / 2) := by
  omega

theorem principal_charge_bound_linear
    (E Q : Nat)
    (hQ : Q <= 18 + 8 * E + 6 * (E / 2)) :
    Q <= 18 + 11 * E := by
  omega

theorem principal_seed_order_bound
    (E Q n : Nat)
    (hQ : Q <= 18 + 8 * E + 6 * (E / 2))
    (hn : n <= 54 * Q + 192 * E + 42) :
    n <= 1014 + 786 * E := by
  omega

theorem principal_seed_order_parity_bound
    (E Q n : Nat)
    (hQ : Q <= 18 + 8 * E + 6 * (E / 2))
    (hn : n <= 54 * Q + 192 * E + 42) :
    n <= 1014 + 786 * E - 162 * (E % 2) := by
  omega
