import Lean

def halfSum : List Nat -> Nat
  | [] => 0
  | x :: xs => x / 2 + halfSum xs

theorem positive_connector_count_plus_half_exceptions
    (es : List Nat)
    (hpos : forall e, e ∈ es -> 1 <= e) :
    es.length + halfSum es <= es.sum := by
  induction es with
  | nil => simp [halfSum]
  | cons e es ih =>
      have he : 1 + e / 2 <= e := by
        have hp := hpos e (by simp)
        omega
      have htail : forall x, x ∈ es -> 1 <= x := by
        intro x hx
        exact hpos x (by simp [hx])
      have hsum := ih htail
      simp [halfSum, List.sum_cons] at *
      omega

theorem positive_connectors_plus_exceptional_zeros
    (es : List Nat) (Z : Nat)
    (hpos : forall e, e ∈ es -> 1 <= e)
    (hz : Z <= halfSum es) :
    es.length + Z <= es.sum := by
  have h := positive_connector_count_plus_half_exceptions es hpos
  omega

theorem principal_large_y_charge_improvement
    (E Q P Z : Nat)
    (hQ : Q <= 11 + 2 * E + 4 * P + 3 * Z)
    (hPZ : P + Z <= E) :
    Q <= 11 + 6 * E := by
  omega

theorem principal_small_y_charge_improvement
    (E Q P Z : Nat)
    (hE : 1 <= E)
    (hQ : Q <= 12 + 2 * E + 3 * P + 3 * Z)
    (hPZ : P + Z <= E) :
    Q <= 11 + 6 * E := by
  omega

theorem principal_large_y_seed_improvement
    (E Q A S rho ncore nseed P Z h : Nat)
    (hQ : Q <= 11 + 2 * E + 4 * P + 3 * Z)
    (hPZ : P + Z <= E)
    (hS : S <= 2 + E + P)
    (hh : h <= E)
    (hA : A <= 3 * Q + 3 * h + 2 * (E + 2 * (P + Z)) + 2 * E + 1)
    (hrho : rho <= 5 * E + Q + 2 * S + 6)
    (hcore : ncore <= 5 * A + 11 * E + 3 * S + 6 * Q + 2 * rho)
    (hseed : nseed <= 2 * ncore + 8) :
    nseed <= 576 + 456 * E := by
  omega

theorem principal_small_y_seed_improvement
    (E Q A S rho ncore nseed P Z h : Nat)
    (hE : 1 <= E)
    (hQ : Q <= 12 + 2 * E + 3 * P + 3 * Z)
    (hPZ : P + Z <= E)
    (hS : S <= E + 3)
    (hh : h <= E)
    (hA : A <= 3 * Q + 3 * h + 2 * (E + 2 * (P + Z)) + 2 * E + 1)
    (hrho : rho <= 5 * E + Q + 2 * S + 6)
    (hcore : ncore <= 5 * A + 11 * E + 3 * S + 6 * Q + 2 * rho)
    (hseed : nseed <= 2 * ncore + 8) :
    nseed <= 576 + 456 * E := by
  omega
