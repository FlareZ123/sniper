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

def excessSlackSum : List Nat -> Nat
  | [] => 0
  | e :: es => (e - 1) / 2 + excessSlackSum es

theorem positive_connector_budget_with_slack
    (es : List Nat) (Z : Nat)
    (hpos : forall e, e ∈ es -> 1 <= e)
    (hz : Z <= halfSum es) :
    es.length + Z + excessSlackSum es <= es.sum := by
  induction es generalizing Z with
  | nil =>
      have hz0 : Z = 0 := by simpa [halfSum] using hz
      simp [excessSlackSum, hz0]
  | cons e es ih =>
      have hp : 1 <= e := hpos e (by simp)
      have htail : forall x, x ∈ es -> 1 <= x := by
        intro x hx
        exact hpos x (by simp [hx])
      let z1 := min Z (e / 2)
      let ztail := Z - z1
      have hz1 : z1 <= e / 2 := by exact Nat.min_le_right Z (e / 2)
      have hztail : ztail <= halfSum es := by
        have hz' : Z <= e / 2 + halfSum es := by simpa [halfSum] using hz
        simp [ztail, z1]
        omega
      have hmin : z1 <= Z := by exact Nat.min_le_left Z (e / 2)
      have hsplit : Z = z1 + ztail := by simp [ztail]; omega
      have he : 1 + z1 + (e - 1) / 2 <= e := by omega
      have ht := ih ztail htail hztail
      simp [excessSlackSum, List.sum_cons]
      omega

theorem principal_large_y_charge_with_slack
    (E Q P Z L : Nat)
    (hQ : Q <= 11 + 2 * E + 4 * P + 3 * Z)
    (hbudget : P + Z + L <= E) :
    Q + 4 * L + Z <= 11 + 6 * E := by
  omega

theorem principal_small_y_charge_with_slack
    (E Q P Z L : Nat)
    (hQ : Q <= 12 + 2 * E + 3 * P + 3 * Z)
    (hbudget : P + Z + L <= E) :
    Q + 3 * L <= 12 + 5 * E := by
  omega

theorem principal_large_y_seed_with_slack
    (E Q A S rho ncore nseed P Z h L : Nat)
    (hQ : Q <= 11 + 2 * E + 4 * P + 3 * Z)
    (hbudget : P + Z + L <= E)
    (hS : S <= 2 + E + P)
    (hh : h <= E)
    (hA : A <= 3 * Q + 3 * h + 2 * (E + 2 * (P + Z)) + 2 * E + 1)
    (hrho : rho <= 5 * E + Q + 2 * S + 6)
    (hcore : ncore <= 5 * A + 11 * E + 3 * S + 6 * Q + 2 * rho)
    (hseed : nseed <= 2 * ncore + 8) :
    nseed + 238 * L + 60 * Z <= 576 + 456 * E := by
  omega

theorem principal_small_y_seed_with_slack
    (E Q A S rho ncore nseed P Z h L : Nat)
    (hQ : Q <= 12 + 2 * E + 3 * P + 3 * Z)
    (hbudget : P + Z + L <= E)
    (hS : S <= E + 3)
    (hh : h <= E)
    (hA : A <= 3 * Q + 3 * h + 2 * (E + 2 * (P + Z)) + 2 * E + 1)
    (hrho : rho <= 5 * E + Q + 2 * S + 6)
    (hcore : ncore <= 5 * A + 11 * E + 3 * S + 6 * Q + 2 * rho)
    (hseed : nseed <= 2 * ncore + 8) :
    nseed + 178 * L <= 636 + 396 * E := by
  omega
