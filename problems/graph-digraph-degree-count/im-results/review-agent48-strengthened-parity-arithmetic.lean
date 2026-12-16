import Lean
set_option linter.unusedSimpArgs false

/-- The packing function f(r)=floor((r+1)^2/4) from the two-cut proof. -/
def packCut (r : Nat) : Nat := (r+1)^2 / 4

theorem pack_values :
    packCut 0 = 0 ∧ packCut 1 = 1 ∧ packCut 2 = 2 ∧ packCut 3 = 4 ∧
    packCut 4 = 6 ∧ packCut 5 = 9 ∧ packCut 6 = 12 ∧ packCut 7 = 16 ∧
    packCut 8 = 20 ∧ packCut 9 = 25 ∧ packCut 10 = 30 := by decide

theorem local_bound_v8 : 8 * 3^8 <= 4^8 := by decide
theorem local_bound_v9 : 13 * 3^9 <= 4^9 := by decide
theorem local_bound_v10 : 17 * 3^10 <= 4^10 := by decide
theorem local_bound_v11 : 23 * 3^11 <= 4^11 := by decide
theorem local_bound_v12 : 28 * 3^12 <= 4^12 := by decide
theorem local_bound_v13 : 33 * 3^13 <= 4^13 := by decide

theorem cycle_bound_v6 : 4 * 3^6 <= 4^6 := by decide
theorem cycle_bound_v8 : 9 * 3^8 <= 4^8 := by decide
theorem cycle_bound_v10 : 16 * 3^10 <= 4^10 := by decide
theorem cycle_bound_v12 : 25 * 3^12 <= 4^12 := by decide

theorem square_succ (v : Nat) : (v+1)^2 = v^2 + 2*v + 1 := by
  simp [Nat.pow_succ, Nat.succ_mul, Nat.mul_succ, Nat.add_mul, Nat.mul_add,
    Nat.mul_comm, Nat.mul_left_comm, Nat.mul_assoc]
  omega

theorem local_poly_growth (v : Nat) (hv : v >= 6) :
    3*((v+1)^2+4) <= 4*(v^2+4) := by
  have h6v : 6*v <= v^2 := by
    have h := Nat.mul_le_mul_left v hv
    simpa [Nat.pow_succ, Nat.mul_comm] using h
  rw [square_succ]
  omega

theorem local_poly_base14 : 50 * 3^14 <= 4^14 := by decide
theorem six_cycle_factor : 1 + 6^2/4 - 6 = 4 := by decide

theorem table_v8 :
    3*packCut 2 + packCut 1 = 7 /\
    packCut 3 + packCut 3 + packCut 1 - 2 = 7 /\
    packCut 4 + packCut 3 - 4 = 6 /\
    packCut 5 + packCut 2 - 5 = 6 := by decide

theorem table_v9 :
    2*packCut 4 = 12 /\
    packCut 5 + packCut 3 - 5 = 8 /\
    packCut 6 + packCut 2 - 6 = 8 := by decide

theorem table_v10 :
    packCut 6 + packCut 3 = 16 /\
    packCut 7 + packCut 2 - 7 = 11 := by decide

theorem table_v11 : packCut 8 + packCut 2 = 22 := by decide
theorem table_v12 : packCut 9 + packCut 2 = 27 := by decide
theorem table_v13 : packCut 10 + packCut 2 = 32 := by decide

/-- Full induction: (v^2+4)/4 <= (4/3)^v for every v >= 14. -/
theorem local_poly_exponential_bound (v : Nat) (hv : v >= 14) :
    (v^2+4) * 3^v <= 4^(v+1) := by
  induction v with
  | zero => omega
  | succ v ih =>
      by_cases hprev : v >= 14
      · have ihv := ih hprev
        have hstep := local_poly_growth v (by omega)
        calc
          ((v+1)^2+4) * 3^(v+1)
              = ((v+1)^2+4) * 3^v * 3 := by simp [Nat.pow_succ, Nat.mul_assoc]
          _ <= (4*(v^2+4)) * 3^v := by
                have h := Nat.mul_le_mul_right (3^v) hstep
                simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h
          _ <= 4 * 4^(v+1) := by
                have h := Nat.mul_le_mul_left 4 ihv
                simpa [Nat.mul_assoc] using h
          _ = 4^(v+2) := by simp [Nat.pow_succ, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
      · have hvEq : v = 13 := by omega
        subst v
        decide
